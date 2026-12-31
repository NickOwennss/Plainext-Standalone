param([Parameter(Mandatory=$true)][string]$Field,[string]$Player)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName PresentationFramework,PresentationCore,WindowsBase
try {
$vars=Join-Path $PSScriptRoot 'Vars.inc'
$enc=[Text.Encoding]::Unicode
function GetSetting([string]$key){
 $data=[IO.File]::ReadAllText($vars,$enc)
 $m=[regex]::Match($data,'(?im)^'+[regex]::Escape($key)+'=([^\r\n]*)')
 if(!$m.Success){throw "Нет параметра $key в Vars.inc"}
 return $m.Groups[1].Value
}
function Store([string]$key,[string]$s){
 $data=[IO.File]::ReadAllText($vars,$enc)
 $rx=[regex]('(?im)^'+[regex]::Escape($key)+'=[^\r\n]*')
 if(!$rx.IsMatch($data)){throw "Не найден параметр $key"}
 $data=$rx.Replace($data,($key+'='+$s.Replace('$','$$')),1)
 if($key -eq 'PrefixText'){
  $flag=if([string]::IsNullOrWhiteSpace($s)){'0'}else{'1'}
  $data=[regex]::Replace($data,'(?im)^Prefix=[01]','Prefix='+$flag)
 }
 $tmp=$vars+'.'+[guid]::NewGuid().ToString('N')+'.tmp'
 [IO.File]::WriteAllText($tmp,$data,$enc)
 try {[IO.File]::Replace($tmp,$vars,($tmp+'.bak'));[IO.File]::Delete($tmp+'.bak')} finally {if([IO.File]::Exists($tmp)){[IO.File]::Delete($tmp)}}
}
$prefix=$Field -eq 'PrefixText'
$labels=@{'PrefixText'='Префикс';'Accent'='Заполнение';'FontColor'='Текст';'BarColor'='Остаток шкалы'}
if(!$labels.ContainsKey($Field)){throw 'Неизвестный параметр'}
$old=GetSetting $Field
[xml]$layout=@'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" SizeToContent="Height" Width="484" ResizeMode="NoResize" WindowStartupLocation="CenterScreen" Background="#111820" Foreground="#E6EFF9" FontFamily="Segoe UI" FontSize="14" Topmost="True">
 <Window.Resources><Style TargetType="Button"><Setter Property="Padding" Value="15,6"/><Setter Property="BorderThickness" Value="0"/><Setter Property="Margin" Value="8,0,0,0"/><Setter Property="Background" Value="#344153"/><Setter Property="Foreground" Value="White"/></Style></Window.Resources>
 <StackPanel Margin="22">
  <TextBlock Name="title" FontSize="19" FontWeight="SemiBold" Margin="0,0,0,14"/>
  <StackPanel Name="words">
   <TextBox Name="editor" Foreground="White" Background="#222D3C" BorderBrush="#69DDB8" FontFamily="Consolas" AcceptsReturn="True" AcceptsTab="True" VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Auto" Height="202" Padding="9"/>
   <TextBlock Text="Enter — новая строка. Пустой текст отключит префикс." Foreground="#ABBDCF" Margin="0,9,0,0"/>
  </StackPanel>
  <StackPanel Name="colors">
   <Grid Height="300"><Grid.ColumnDefinitions><ColumnDefinition/><ColumnDefinition Width="38"/></Grid.ColumnDefinitions>
    <Grid Name="sv" Background="Red" Cursor="Cross" ClipToBounds="True"><Rectangle><Rectangle.Fill><LinearGradientBrush StartPoint="0,0" EndPoint="1,0"><GradientStop Color="White"/><GradientStop Color="#00FFFFFF" Offset="1"/></LinearGradientBrush></Rectangle.Fill></Rectangle><Rectangle><Rectangle.Fill><LinearGradientBrush StartPoint="0,0" EndPoint="0,1"><GradientStop Color="#00000000"/><GradientStop Color="Black" Offset="1"/></LinearGradientBrush></Rectangle.Fill></Rectangle><Canvas IsHitTestVisible="False"><Ellipse Name="point" Width="13" Height="13" Stroke="White" StrokeThickness="2" Fill="#20000000"><Ellipse.Effect><DropShadowEffect ShadowDepth="0" BlurRadius="3"/></Ellipse.Effect></Ellipse></Canvas></Grid>
    <Grid Name="hue" Grid.Column="1" Margin="12,0,0,0" Cursor="Hand"><Grid.Background><LinearGradientBrush StartPoint="0,0" EndPoint="0,1"><GradientStop Color="Red"/><GradientStop Color="Magenta" Offset="0.166667"/><GradientStop Color="Blue" Offset="0.333333"/><GradientStop Color="Cyan" Offset="0.5"/><GradientStop Color="Lime" Offset="0.666667"/><GradientStop Color="Yellow" Offset="0.833333"/><GradientStop Color="Red" Offset="1"/></LinearGradientBrush></Grid.Background><Canvas IsHitTestVisible="False"><Border Name="line" Width="30" Height="6" BorderThickness="2" BorderBrush="White" Background="#60000000" Canvas.Left="-2"/></Canvas></Grid>
   </Grid>
   <Grid Name="alpha" Height="24" Margin="0,15,0,10" Cursor="Hand"><Grid.Background><DrawingBrush TileMode="Tile" Viewport="0,0,16,16" ViewportUnits="Absolute"><DrawingBrush.Drawing><DrawingGroup><GeometryDrawing Brush="#707782" Geometry="M0,0 H16 V16 H0 Z"/><GeometryDrawing Brush="#C8CBD0" Geometry="M0,0 H8 V8 H0 Z M8,8 H16 V16 H8 Z"/></DrawingGroup></DrawingBrush.Drawing></DrawingBrush></Grid.Background><Rectangle Name="tint"/><Canvas IsHitTestVisible="False"><Border Name="tick" Width="6" Height="28" Canvas.Top="-2" Background="#80000000" BorderBrush="White" BorderThickness="2"/></Canvas></Grid>
   <StackPanel Orientation="Horizontal"><Border Name="before" Width="46" Height="33" ToolTip="Было"/><Border Name="after" Width="46" Height="33" ToolTip="Стало"/><TextBlock Name="rgba" VerticalAlignment="Center" Margin="14,0,0,0" FontFamily="Consolas"/></StackPanel>
  </StackPanel>
  <StackPanel Orientation="Horizontal" HorizontalAlignment="Right" Margin="0,19,0,0"><Button Name="cancel" Content="Отмена" IsCancel="True"/><Button Name="apply" Background="#69DDB8" Foreground="#101B23" Content="Применить"/></StackPanel>
 </StackPanel>
</Window>
'@
$w=[Windows.Markup.XamlReader]::Load([Xml.XmlNodeReader]::new($layout))
foreach($node in $layout.SelectNodes('//*[@Name]')){$id=$node.GetAttribute('Name');Set-Variable -Name $id -Value ($w.FindName($id))}
$w.Title='Plainext 1.3   /   '+$labels[$Field];$title.Text=$labels[$Field]
function rgb([double]$h,[double]$s,[double]$v,[byte]$a){
 $q=($h%360)/60.0; $i=[int][math]::Floor($q);$f=$q-$i
 $x=$v*(1-$s);$y=$v*(1-$s*$f);$z=$v*(1-$s*(1-$f))
 $red=@($v,$y,$x,$x,$z,$v)[$i];$green=@($z,$v,$v,$y,$x,$x)[$i];$blue=@($x,$x,$z,$v,$v,$y)[$i]
 return [Windows.Media.Color]::FromArgb($a,[byte](255*$red),[byte](255*$green),[byte](255*$blue))
}
function paint {
 $p=$script:state
 $sv.Background=[Windows.Media.SolidColorBrush]::new((rgb $p.h 1 1 255))
 [Windows.Controls.Canvas]::SetLeft($point,($p.s*$sv.ActualWidth-6.5));[Windows.Controls.Canvas]::SetTop($point,((1-$p.v)*$sv.ActualHeight-6.5))
 [Windows.Controls.Canvas]::SetTop($line,((1-$p.h/360)*$hue.ActualHeight-3));[Windows.Controls.Canvas]::SetLeft($tick,($p.a/255*$alpha.ActualWidth-3))
 $c=rgb $p.h $p.s $p.v $p.a
 $after.Background=[Windows.Media.SolidColorBrush]::new($c)
 $tint.Fill=[Windows.Media.LinearGradientBrush]::new((rgb $p.h $p.s $p.v 0),(rgb $p.h $p.s $p.v 255),[double]0)
 $p.value=(@($c.R,$c.G,$c.B,$c.A) -join ',');$rgba.Text='RGBA  '+$p.value
}
function pick($obj,$e){
 $pos=$e.GetPosition($obj);$x=[math]::Min(1.0,[math]::Max(0.0,$pos.X/$obj.ActualWidth));$y=[math]::Min(1.0,[math]::Max(0.0,$pos.Y/$obj.ActualHeight))
 $p=$script:state
 switch($obj.Name){'sv' {$p.s=$x;$p.v=1-$y} 'hue' {$p.h=360*(1-$y)} 'alpha' {$p.a=[byte](255*$x)}}
 paint
}
if($prefix){
 $colors.Visibility='Collapsed';$editor.Text=$old.Replace('#CRLF#',"`r`n");$w.Add_ContentRendered({[void]$editor.Focus()})
}else{
 $words.Visibility='Collapsed';if($old -match '^#?([0-9a-fA-F]{6})([0-9a-fA-F]{2})?$'){
  $hex=$old.TrimStart('#');$old=(@(for($j=0;$j -lt $hex.Length;$j+=2){[Convert]::ToByte($hex.Substring($j,2),16)}) -join ',')
 };$parts=$old.Split(',');$opacity=255;if($parts.Count -gt 3){$opacity=[byte]$parts[3]}
 $rr=[double]$parts[0];$gg=[double]$parts[1];$bb=[double]$parts[2];$max=[math]::Max($rr,[math]::Max($gg,$bb));$delta=$max-[math]::Min($rr,[math]::Min($gg,$bb));$hh=360.0;$ss=0.0
 if($delta -gt 0){$ss=$delta/$max;if($max -eq $rr){$hh=60*(($gg-$bb)/$delta)}elseif($max -eq $gg){$hh=60*(2+($bb-$rr)/$delta)}else{$hh=60*(4+($rr-$gg)/$delta)};if($hh -le 0){$hh+=360}}
 $script:state=@{h=$hh;s=$ss;v=($max/255);a=$opacity;value=$old}
 $before.Background=[Windows.Media.SolidColorBrush]::new((rgb $hh $ss ($max/255) $opacity))
 foreach($obj in @($sv,$hue,$alpha)){
  $obj.Add_MouseLeftButtonDown({param($sender,$evt) [void]$sender.CaptureMouse();pick $sender $evt})
  $obj.Add_MouseMove({param($sender,$evt) if($sender.IsMouseCaptured){pick $sender $evt}})
  $obj.Add_MouseLeftButtonUp({param($sender,$evt) $sender.ReleaseMouseCapture()})
 }
 $w.Add_ContentRendered({paint})
}
$apply.Add_Click({try{
 if($prefix){$result=$editor.Text -replace '\r\n|\r|\n','#CRLF#'}else{$result=$script:state.value}
 if($result.Length -gt 3500){throw 'Сократите текст до 3500 знаков с учётом переносов.'}
 Store $Field $result
 $w.DialogResult=$true
}catch{[void][Windows.MessageBox]::Show($_.Exception.Message,'Plainext')}})
if($w.ShowDialog() -eq $true){
 if($Player -and ([IO.Path]::GetFileName($Player) -eq 'Rainmeter.exe') -and (Test-Path -LiteralPath $Player)){
  Start-Process -FilePath $Player -ArgumentList '[!Refresh "PlainextStandalone"][!Refresh "PlainextStandalone\Settings"]'
 }
}
}catch{[void][Windows.MessageBox]::Show($_.Exception.Message,'Plainext 1.3')}
