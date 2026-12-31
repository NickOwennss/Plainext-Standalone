local path
local fonts={'Consolas','Lucida Console','Courier New','Segoe UI'}
function Initialize() path=SKIN:GetVariable('@')..'Vars.inc' end
local function get(k) return SKIN:GetVariable(k) or '' end
local function save(k,v)
 v=tostring(v)
 SKIN:Bang('!WriteKeyValue','Variables',k,v,path)
 SKIN:Bang('!SetVariable',k,v)
end
local function refresh()
 SKIN:Bang('!Refresh','PlainextStandalone')
 SKIN:Bang('!Refresh')
end
function flip(k) save(k,get(k)=='1' and '0' or '1');refresh() end
function align13() save('Align',get('Align')=='Left' and 'Right' or 'Left');refresh() end
function bold13() save('FontWeight',(tonumber(get('FontWeight')) or 400)>500 and 400 or 700);refresh() end
function font13()
 local f=fonts[1];for i,n in ipairs(fonts) do if get('Font')==n then f=fonts[i % #fonts+1] end end
 save('Font',f);refresh()
end
function scale13(d)
 local v=math.floor((tonumber(get('Scale')) or 1)*10+0.5)+d
 save('Scale',math.min(30,math.max(5,v))/10); refresh()
end
function period13(d)
 local old=tonumber(get('Rm.Update')) or 350
 local n=math.max(10,5*math.floor(old/5+0.5)+d)
 if n==old then return end
 save('Rm.Update',n)
 SKIN:Bang('!SetOption','Interval13','Text',n..' ms')
 SKIN:Bang('!UpdateMeter','Interval13');SKIN:Bang('!Redraw')
 SKIN:Bang('!Refresh','PlainextStandalone')
end
function Update() return 0 end

local controls={['SwitchPrefix']='Prefix',['SwitchName']='Name',['SwitchTime']='Time',['SwitchCPU']='CPU',['SwitchRAM']='RAM',['SwitchGPU']='GPU',['SwitchDrives']='Drives',['SwitchMisc']='Misc',['VolumeA']='DiskA',['VolumeB']='DiskB',['VolumeC']='DiskC',['VolumeD']='DiskD',['VolumeE']='DiskE',['VolumeF']='DiskF',['VolumeG']='DiskG',['VolumeH']='DiskH',['VolumeI']='DiskI',['VolumeJ']='DiskJ',['VolumeK']='DiskK',['VolumeL']='DiskL',['VolumeM']='DiskM',['VolumeN']='DiskN',['VolumeO']='DiskO',['VolumeP']='DiskP',['VolumeQ']='DiskQ',['VolumeR']='DiskR',['VolumeS']='DiskS',['VolumeT']='DiskT',['VolumeU']='DiskU',['VolumeV']='DiskV',['VolumeW']='DiskW',['VolumeX']='DiskX',['VolumeY']='DiskY',['VolumeZ']='DiskZ',['OptCompactLook']='CompactLook',['OptClock24']='Clock24',['OptFontAlias']='FontAlias',['Bold13']='FontWeight' }
function tint13()
 for meter,key in pairs(controls) do
  local on=get(key)=='1'
  if key=='FontWeight' then
   on=(tonumber(get(key)) or 400)>500
   SKIN:Bang('!SetOption',meter,'Text',get(on and 'WeightOn13' or 'WeightOff13'))
  end
  SKIN:Bang('!SetOption',meter,'SolidColor',on and '105,222,185' or '45,54,70')
  SKIN:Bang('!SetOption',meter,'FontColor',on and '16,30,34' or '218,227,239')
 end
end
