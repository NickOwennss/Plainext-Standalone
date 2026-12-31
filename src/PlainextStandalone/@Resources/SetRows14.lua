function Update() return 0 end
local function value(k,default) return tonumber(SKIN:GetVariable(k,'')) or default end
local function commit(k,n)
 SKIN:Bang('!WriteKeyValue','Variables',k,tostring(n),SKIN:GetVariable('@')..'Rows14.inc')
 SKIN:Bang('!SetVariable',k,tostring(n))
 SKIN:Bang('!UpdateMeter','*')
 SKIN:Bang('!Redraw')
 SKIN:Bang('!Refresh','PlainextStandalone')
end
function toggle14() commit('PX14Auto',1-value('PX14Auto',1)) end
function step14(device,d)
 if device=='CPU' and value('PX14Auto',1)==1 then return end
 local k='PX14'..device..'Rows'
 local n=value(k,6);local nextn=math.max(1,math.min(16,n+d))
 if nextn~=n then commit(k,nextn) end
end
