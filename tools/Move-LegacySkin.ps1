[CmdletBinding()]
param([switch]$Apply)
$ErrorActionPreference = 'Stop'
function Invoke-CheckedGit {
    param([string[]]$GitArgs)
    $result = & git @GitArgs
    if ($LASTEXITCODE -ne 0) { throw "git $GitArgs failed" }
    $result
}
$root = Invoke-CheckedGit @('rev-parse','--show-toplevel')
if ((Resolve-Path -LiteralPath $root).Path -ne (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path) { throw 'Run inside the repository containing this script.' }
Push-Location -LiteralPath $root
try {
    $source = @('@Resources','@Start','Core','Main')
    $target = 'legacy/Plainext'
    if (Test-Path -LiteralPath $target) { throw "$target already exists." }
    foreach ($name in $source) {
        if (!(Test-Path -LiteralPath $name -PathType Container)) { throw "Missing directory: $name" }
        if (!(Invoke-CheckedGit @('ls-files','--',$name))) { throw "No tracked files in $name" }
        Write-Host "$name -> $target/$name"
    }
    if (!$Apply) { Write-Host 'Preview only. Verify the original module and workflow paths before passing -Apply.'; return }
    if ((Invoke-CheckedGit @('branch','--show-current')) -ne 'chore/repository-restructure') { throw 'Switch to chore/repository-restructure first.' }
    if (Invoke-CheckedGit @('status','--porcelain','--untracked-files=all')) { throw 'A clean working tree is required.' }
    if (Invoke-CheckedGit (@('ls-files','--others','--ignored','--exclude-standard','--') + $source)) { throw 'Remove local ignored files from the source directories before migration.' }
    New-Item -ItemType Directory -Path $target | Out-Null
    Invoke-CheckedGit (@('mv','--') + $source + @("$target/"))
    $delta = Invoke-CheckedGit @('diff','--cached','--name-status','--find-renames=100%')
    $delta
    if (!$delta -or ($delta | Where-Object { $_ -notmatch '^R100\s' })) { throw 'Unexpected staged changes. Inspect git status before continuing.' }
    Write-Host 'Renames staged only. Review the staged diff before committing.'
} finally { Pop-Location }
