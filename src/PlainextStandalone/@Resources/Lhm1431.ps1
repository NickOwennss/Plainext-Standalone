# Plainext 1.4.3.1 | Windows PowerShell 5.1, STA
param([switch]$Picker,[switch]$TestOnly)
$ErrorActionPreference='Stop'
$dir=$PSScriptRoot
$sel=Join-Path $dir 'LhmSelection1431.txt'
$dat=Join-Path $dir 'Lhm143.dat'
$live=Join-Path $dir 'Lhm143.live'
$portfile=Join-Path $dir 'LhmPort.txt'
$utf=[Text.UTF8Encoding]::new($false)
$inv=[Globalization.CultureInfo]::InvariantCulture
$script:retry=[datetime]::MinValue
function ReadChoice {
    if([IO.File]::Exists($sel)){
        $a=[IO.File]::ReadAllLines($sel)
        if($a.Length -ge 2){return @($a[0],$a[1])}
    }
    return @('auto','auto')
}
function WriteLocal($path,$content){
    $tmp=$path+'.'+$PID+'.tmp'
    try {
        [IO.File]::WriteAllText($tmp,$content,$utf)
        if([IO.File]::Exists($path)){[IO.File]::Replace($tmp,$path,($tmp+'.bak'));[IO.File]::Delete($tmp+'.bak')}else{[IO.File]::Move($tmp,$path)}
    } catch {
        [IO.File]::WriteAllText($path,$content,$utf)
    } finally {if([IO.File]::Exists($tmp)){[IO.File]::Delete($tmp)}}
}
function ConvertTemp($v){
    if($null -eq $v){return '--'}
    $s=[Convert]::ToString($v,$inv).Trim().Replace(',','.').Replace('−','-')
    if($s -notmatch '^([+-]?\d+(?:\.\d+)?)\s*(?:°\s*)?([CF]?)$'){return '--'}
    $n=[double]::Parse($Matches[1],$inv)
    if($Matches[2] -eq 'F'){$n=($n-32)*5/9}
    if($n -lt -100 -or $n -gt 200){return '--'}
    return [Math]::Round($n,0,[MidpointRounding]::AwayFromZero).ToString('0',$inv)
}
function Category([string]$key){
    if($key -match '^/?(?:amdcpu|intelcpu|genericcpu|armcpu|cpu)(?:/|$)'){return 'CPU'}
    if($key -match '^/?(?:gpu[-_]?(?:amd|ati|nvidia|intel)|(?:amd|ati|intel|nvidia)gpu|gpu)(?:/|$)'){return 'GPU'}
    return ''
}
function NewReading($kind,$device,$name,$key,$value){
    if(!$kind -or !$key){return}
    $rank=50
    if($kind -eq 'CPU'){
        if($name -match 'Tctl\s*/\s*Tdie|CPU Package'){$rank=0}
        elseif($name -match 'Tdie|Package|Tctl|CPU Die'){$rank=5}
    } else {
        if($name -match '^(GPU )?(Core|Temperature|Edge)( Temperature)?$'){$rank=0}
        elseif($name -match 'Core|Edge'){$rank=5}
        elseif($name -match 'Memory|VRAM|Junction|Hot\s*Spot'){$rank=65}
        if($device -match 'Radeon.*\bRX\s*\d|GeForce|\bArc\b|RTX\s*\d'){$rank-=200}
        elseif($device -match 'Radeon(?:\(TM\))? Graphics|UHD Graphics|Vega \d+ Graphics'){$rank+=120}
    }
    $t=ConvertTemp $value
    [pscustomobject]@{Kind=$kind; Device=$device; Name=$name; Key=[string]$key; Temp=$t; Rank=$rank; Label=('{0}  /  {1}  ·  {2} °C    [{3}]' -f $device,$name,$t,$key)}
}
function WalkNode($node,[string]$device,[string]$kind,[string]$trail,[bool]$group){
    if($null -eq $node){return}
    $text=[string]$node.Text
    $icon=[string]$node.ImageURL
    $sid=[string]$node.SensorId
    if(!$sid){$sid=[string]$node.Identifier}
    $isTemp=($sid -match '/temperature/' -or $node.Type -eq 'Temperature' -or $node.SensorType -eq 'Temperature')
    $kids=@($node.Children | Where-Object { $null -ne $_ })
    if($kids.Count -gt 0){
        $own=Category ([string]$node.HardwareId)
        if(!$own -and $icon -match '(?:^|/)(cpu|gpu)(?:[-_][a-z]+)?\.png'){$own=$Matches[1].ToUpperInvariant()}
        if(!$own -and $node.HardwareType -match '^(Cpu|Gpu)'){$own=$Matches[1].ToUpperInvariant()}
        if($own){$device=$text;$kind=$own}
        elseif($icon -match '(?:^|/)(?:mainboard|motherboard|hdd|ssd|ram|chip|storage|controller|network|fancontroller)\.png'){$device='';$kind=''}
        $isGroup=($text -match '^(Temperatures?|Температур[аы])$' -or $icon -match '/temperature(?:s)?\.png')
        if($isGroup -and !$device){$device=($trail -split ' > ')[-1]}
        foreach($child in $kids){WalkNode $child $device $kind ($trail+' > '+$text) $isGroup}
        return
    }
    if(!$isTemp -and !$group){return}
    $actual=Category $sid
    if($actual){$kind=$actual}
    elseif($sid -match '^/[^/]+/\d+/'){return}
    if(!$kind){return}
    if(!$device){$device=($sid -split '/temperature/')[0]}
    if(!$sid){$sid='web:'+$trail+' > '+$text+' ['+$node.id+']'}
    if($sid -match '[\r\n]'){return}
    NewReading $kind $device $text $sid $node.Value
}
function WebSensors {
    $port=8085
    if([IO.File]::Exists($portfile)){$port=[int]([IO.File]::ReadAllText($portfile).Trim())}
    if($port -lt 1 -or $port -gt 65535){throw 'Проверьте LhmPort.txt'}
    $err=''
    foreach($addr in @('127.0.0.1','localhost')){
        $resp=$null; $reader=$null
        try {
            $req=[Net.HttpWebRequest]::Create(('http://{0}:{1}/data.json' -f $addr,$port))
            $req.Proxy=$null; $req.AllowAutoRedirect=$false; $req.Timeout=1250; $req.ReadWriteTimeout=1500; $req.KeepAlive=$false
            $resp=$req.GetResponse()
            if([int]$resp.StatusCode -ne 200){throw ('HTTP '+[int]$resp.StatusCode)}
            $reader=[IO.StreamReader]::new($resp.GetResponseStream(),[Text.Encoding]::UTF8)
            $raw=$reader.ReadToEnd()
            $tree=ConvertFrom-Json -InputObject $raw -ErrorAction Stop
            if($null -eq $tree.Children){throw 'Нет дерева датчиков'}
            $script:source='LibreHardwareMonitor  /  '+$addr+':'+$port
            WalkNode $tree '' '' '' $false
            return
        } catch {$err=$_.Exception.Message} finally {if($reader){$reader.Dispose()};if($resp){$resp.Close()}}
    }
    throw ('Порт '+$port+': '+$err)
}
function WmiSensors {
    $ns='root\LibreHardwareMonitor'
    $items=Get-CimInstance -Namespace $ns -ClassName Sensor -Filter "SensorType='Temperature'" -OperationTimeoutSec 2 -ErrorAction Stop
    $names=@{}
    try {foreach($hw in (Get-CimInstance -Namespace $ns -ClassName Hardware -OperationTimeoutSec 2 -ErrorAction Stop)){$names[[string]$hw.Identifier]=$hw.Name}}catch{}
    $script:source='LibreHardwareMonitor  /  WMI'
    foreach($x in $items){
        $k=Category $x.Identifier
        $model=$names[[string]$x.Parent];if(!$model){$model=$x.Parent}
        NewReading $k $model $x.Name $x.Identifier $x.Value
    }
}
function GetReadings {
    $script:detail='';$script:source='Нет подключения'
    try {
        $rows=@(WebSensors)
        if($rows.Count -gt 0){return $rows}
        $script:detail='В data.json нет температур CPU или GPU. Проверьте мониторинг в LibreHardwareMonitor.'
    }catch{$script:detail=$_.Exception.Message}
    if([datetime]::UtcNow -ge $script:retry){
        try {
            $rows=@(WmiSensors)
            if($rows.Count -gt 0){return $rows}
        }catch{$script:detail+='  /  WMI: '+$_.Exception.Message}
        $script:retry=[datetime]::UtcNow.AddSeconds(25)
    }
}
function Chosen($rows,$kind,$key){
    $part=@($rows | Where-Object {$_.Kind -eq $kind})
    if($key -and $key -ne 'auto'){$part=@($part | Where-Object {$_.Key -eq $key})}
    $best=$part | Where-Object {$_.Temp -ne '--'} | Sort-Object -Property Rank,Key | Select-Object -First 1
    if($null -eq $best){return '--'}
    return $best.Temp
}
function MakeLine($rows,$choice){
    $cpu=Chosen $rows 'CPU' $choice[0]
    $gpu=Chosen $rows 'GPU' $choice[1]
    $now=[DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
    return "$now|$cpu|$gpu"
}
if($TestOnly){return}
if(!$Picker){
    $started=[datetime]::UtcNow
    while($true){
        $tick=[datetime]::UtcNow
        $stamp=[IO.File]::GetLastWriteTimeUtc($live)
        if(($tick-$started).TotalSeconds -gt 35 -and ($tick-$stamp).TotalSeconds -gt 35){break}
        try {
            $readings=@(GetReadings)
            $choice=ReadChoice
            WriteLocal $dat (MakeLine $readings $choice)
        }catch{try{WriteLocal $dat (([DateTimeOffset]::UtcNow.ToUnixTimeSeconds()).ToString()+'|--|--')}catch{}}
        $pause=[Math]::Max(100.0,(1000.0-([datetime]::UtcNow-$tick).TotalMilliseconds))
        Start-Sleep -Milliseconds ([int]$pause)
    }
    return
}
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[Windows.Forms.Application]::EnableVisualStyles()
$form=[Windows.Forms.Form]::new()
$form.Text='Plainext 1.4.3.1   /   Температуры CPU и GPU'
$form.StartPosition='CenterScreen';$form.FormBorderStyle='FixedDialog';$form.MaximizeBox=$false
$form.Font=[Drawing.Font]::new('Segoe UI',10)
$form.BackColor=[Drawing.Color]::FromArgb(17,23,31);$form.ForeColor=[Drawing.Color]::WhiteSmoke
$form.ClientSize=[Drawing.Size]::new(790,390)
$mint=[Drawing.Color]::FromArgb(104,218,190)
function Widget($type,$caption,$x,$y,$w,$h){
    $c=New-Object -TypeName ('System.Windows.Forms.'+$type)
    $c.SetBounds($x,$y,$w,$h);$c.Text=$caption
    if($type -eq 'Button'){$c.FlatStyle='Flat';$c.BackColor=[Drawing.Color]::FromArgb(45,53,69)}
    if($type -eq 'ComboBox'){$c.DropDownStyle='DropDownList';$c.DisplayMember='Label';$c.DropDownWidth=900;$c.MaxDropDownItems=12}
    $form.Controls.Add($c)
    return $c
}
$title=Widget Label 'LIBREHARDWAREMONITOR    /    ДАТЧИКИ ТЕМПЕРАТУРЫ' 20 14 750 25
$title.ForeColor=$mint
$cl=Widget Label 'CPU   /   Процессор' 20 46 750 23
$boxC=Widget ComboBox '' 20 71 750 29
$gl=Widget Label 'GPU   /   Видеокарта' 20 112 750 23
$boxG=Widget ComboBox '' 20 137 750 29
$state=Widget Label 'Подключение…' 20 185 750 75
$help=Widget Label 'Если список пуст: в LibreHardwareMonitor включите веб-сервер только для этого ПК, затем нажмите «Обновить список». Порт по умолчанию: 8085.' 20 262 750 58
$help.ForeColor=[Drawing.Color]::LightGray
$refreshBtn=Widget Button 'Обновить список' 20 332 190 38
$applyBtn=Widget Button 'Применить' 462 332 150 38
$applyBtn.ForeColor=$mint
$cancelBtn=Widget Button 'Отмена' 624 332 146 38
$form.CancelButton=$cancelBtn
function FillBox($box,$kind,$key,$rows){
    $box.Items.Clear()
    [void]$box.Items.Add([pscustomobject]@{Label=('Авто — подходящий датчик '+$kind);Key='auto'})
    $idx=0
    foreach($item in ($rows | Where-Object {$_.Kind -eq $kind} | Sort-Object -Property Rank,Key)){
        $i=$box.Items.Add($item)
        if($item.Key -eq $key){$idx=$i}
    }
    $count=$box.Items.Count-1
    if($key -and $key -ne 'auto' -and $idx -eq 0){$idx=$box.Items.Add([pscustomobject]@{Label=('Недоступен: '+$key);Key=$key})}
    $box.SelectedIndex=$idx
    return $count
}
function ReloadSensors {
    $refreshBtn.Enabled=$false;$applyBtn.Enabled=$false;$form.UseWaitCursor=$true
    $state.Text='Запрашиваю температуры LibreHardwareMonitor…';$form.Refresh()
    try {
        $choice=ReadChoice
        if($boxC.SelectedItem){$choice[0]=$boxC.SelectedItem.Key}
        if($boxG.SelectedItem){$choice[1]=$boxG.SelectedItem.Key}
        $script:retry=[datetime]::MinValue
        $rows=@(GetReadings)
        $nc=FillBox $boxC 'CPU' $choice[0] $rows
        $ng=FillBox $boxG 'GPU' $choice[1] $rows
        if($rows.Count -gt 0){
            $state.ForeColor=$mint;$state.Text=($script:source+"    •    CPU: $nc    GPU: $ng")
            if(!$nc -or !$ng){$state.Text+="`r`nДля отсутствующего устройства проверьте датчики в самом LibreHardwareMonitor."}
            $applyBtn.Enabled=$true
        } else {
            $state.ForeColor=[Drawing.Color]::LightSalmon
            $state.Text='Датчики не получены. '+$script:detail
        }
    }catch{$state.Text=$_.Exception.Message}finally{$refreshBtn.Enabled=$true;$form.UseWaitCursor=$false}
}
$form.Add_Shown({ReloadSensors})
$refreshBtn.Add_Click({ReloadSensors})
$applyBtn.Add_Click({
    try {
        WriteLocal $sel ($boxC.SelectedItem.Key+"`r`n"+$boxG.SelectedItem.Key+"`r`n")
        $form.Close()
    }catch{$state.Text='Не удалось записать выбор: '+$_.Exception.Message}
})
$cancelBtn.Add_Click({$form.Close()})
[void]$form.ShowDialog();$form.Dispose()
