local row=[=[[PXCPUProc~]
Measure=Plugin
Plugin=UsageMonitor
Alias=CPU
Index=~
Percent=0
Blacklist=_Total|Idle
Substitute="":"."

[PXCPUProc~Val]
Measure=Calc
Formula=Clamp(PXCPUProc~ / Max(1,PXThreads12),0,100)

[PXLineCPUProc~]
Meter=String
MeterStyle=Text | ProcessAlign:#Align#
MeasureName=PXCPUProc~
W=(225*#Scale#)
ClipString=1
ToolTipText=[PXCPUProc~]
DynamicVariables=1

[PXLineCPUProc~Val]
Meter=String
MeterStyle=Text | ValueAlign:#Align#
Y=0r
MeasureName=PXCPUProc~Val
Text=| %1%
NumOfDecimals=1

]=]
local done=false
local threads=tonumber(os.getenv('NUMBER_OF_PROCESSORS')) or 1
function Update()
 if done then return threads end
 local m=SKIN:GetMeasure('PXInventory')
 local a,b=string.match(m and m:GetStringValue() or '', '(%d+)|(%d+)|')
 local n=tonumber(a)
 if not n or n<1 or not tonumber(b) or tonumber(b)<1 then return threads end
 threads=tonumber(b)
 done=true
 if SKIN:GetVariable('PX14Auto','1')=='0' then n=tonumber(SKIN:GetVariable('PX14CPURows','8')) or 8 end
 n=math.max(1,math.min(16,math.floor(n)))
 local path=SKIN:GetVariable('@')..'Details\\Rows.inc'
 local f=io.open(path,'rb')
 local first=''
 if f then first=f:read('*l') or ''; f:close() end
 if tonumber(string.match(first,'layout140; cores=(%d+)'))==n then return threads end
 local t={' ; layout140; cores='..n..'\n\n'}
 for i=1,n do t[i+1]=string.gsub(row,'~',tostring(i)) end
 t[n+2]=[=[[PXLineRuleCPU]
Meter=String
MeterStyle=Text | FirstAlign:#Align#
Text=#BreakerString#
FontWeight=900
]=]
 local data=table.concat(t):gsub('^ ',''):gsub('\r',''):gsub('\n','\r\n')
 local tmp=path..'.new'
 f=io.open(tmp,'wb')
 if f then
  local ok=f:write(data);local closed=f:close()
  if ok and closed then
   os.remove(path..'.bak')
   local moved=os.rename(path,path..'.bak')
   if os.rename(tmp,path) then
    os.remove(path..'.bak'); if tonumber(SKIN:GetVariable('PX14Auto','1'))~=0 then SKIN:Bang('!Refresh') end; return threads
   elseif moved then os.rename(path..'.bak',path) end
  end
 end
 SKIN:Bang('!Log','Plainext: cannot rewrite Details/Rows.inc. Check write permissions.','Error')
 return threads
end
