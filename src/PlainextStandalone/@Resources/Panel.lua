local mode, drives, last, prev
function Initialize()
 mode=SELF:GetOption('Mode')
 drives={}; last={}; prev=''
 if mode=='drives' then
  for i=65,90 do
   local c=string.char(i)
   if SKIN:GetVariable('Disk'..c)=='1' then drives[#drives+1]=c end
  end
 end
end
local function num(k)
 local m=SKIN:GetMeasure('PX'..k)
 if not m then return 0 end
 local x=m:GetValue() or 0
 if x~=x or x<0 then return 0 end
 return x
end
local function txt(k)
 local m=SKIN:GetMeasure('PX'..k)
 if not m then return '' end
 return (tostring(m:GetStringValue() or ''):gsub('^%s+',''):gsub('%s+$',''))
end
local function fmt(x,rate)
 local u={'','k','M','G','T','P'};local i=1
 while x>=1024 and i<6 do x=x/1024;i=i+1 end
 return string.format('%.1f',x)..((rate and i==1) and '' or ' '..u[i]..(rate and '' or 'B'))
end
local function driveLines()
 local lines={}
 for _,c in ipairs(drives) do
  local size=num('Total'..c)
  if size>0 then
   local free=math.min(size,num('Free'..c)); local pct=100*(1-free/size)
   local f=math.floor(pct/5+0.5)
   if last[c]~=f then SKIN:Bang('!SetVariable','PXFill'..c,tostring(f));last[c]=f end
   lines[#lines+1]=c..': '..string.rep('/',20)..string.format(' %.1f%%',pct)
   if SKIN:GetVariable('CompactLook')~='1' then
    lines[#lines+1]='F: '..fmt(free,false)..' T: '..fmt(size,false)..' | R: '..fmt(num('Read'..c),true)..'  W: '..fmt(num('Write'..c),true)
   end
  end
 end
 if #lines==0 then return 'Drives: --' end
 return table.concat(lines,'\r\n')
end
local function fallback(s) if not s or s=='' or s=='0' then return '--' end return s end
function Update()
 if mode=='drives' then return driveLines() end
 if mode=='os' then
  local build=tonumber(txt('Build')) or num('Build');local rel=txt('Release');local rev=tonumber(txt('Revision')) or num('Revision')
  local bits=txt('Bits'):match('%d+') or tostring(num('Bits'))
  local osname=build>=22000 and 'Windows 11' or (build>=10240 and 'Windows 10' or 'Windows')
  return osname..((bits=='64' or bits=='32') and ' '..bits..' bits' or '')..(rel~='' and ' '..rel or '')..(build>0 and ' '..tostring(build)..'.'..tostring(rev) or '')
 end
 local data=txt('Inventory');local fields={}
 for x in (data..'|'):gmatch('([^|]*)|') do fields[#fields+1]=x end
 if #fields<5 then fields={} end
 if mode=='cores' then return 'Physical.'..fallback(fields[1])..' Virtual.'..fallback(fields[2]) end
 if mode=='adapter' then
  local state=num('Connected')>0 and 'Connected' or 'Offline'
  return state..((fields[6] and fields[6]~='') and '  -'..fields[6] or '')
 end
 return 'CPU | '..fallback(fields[3])..'\r\nGPU | '..fallback(fields[4])..'\r\nMBD | '..fallback(fields[5])
end
