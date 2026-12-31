local home,kind,last,beat,launch,value
function Initialize()
 home=SKIN:ReplaceVariables('#@#')
 kind=SELF:GetOption('Sensor')
 last,beat,launch,value=0,0,0,'--'
end
function Update()
 local now=os.time()
 if now==last then return value end
 last=now
 if kind=='CPU' and (now-beat>=8 or now<beat) then
  local f=io.open(home..'Lhm143.live','wb')
  if f then f:write(tostring(now));f:close();beat=now end
 end
 local f=io.open(home..'Lhm143.dat','rb')
 local row=''
 if f then row=f:read('*l') or ''; f:close() end
 local stamp,c,g=row:match('(%d+)|([%d%-]+)|([%d%-]+)$')
 local age=now-(tonumber(stamp) or 0)
 value='--'
 if stamp and age>=0 and age<=4 then
  local n=tonumber(kind=='CPU' and c or g)
  if n and n>=-50 and n<=200 then value=tostring(n) end
 end
 if kind=='CPU' and (launch==0 or ((not stamp or age>6 or age<0) and (now-launch>12 or now<launch))) then
  launch=now
  SKIN:Bang('!CommandMeasure','PXLhm143','Run')
 end
 return value
end
