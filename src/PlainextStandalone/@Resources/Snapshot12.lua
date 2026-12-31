local active=false
local due=0
local busy=0
function Initialize()
 active=SKIN:GetVariable('CompactLook')=='0' and (SKIN:GetVariable('RAM')=='1' or SKIN:GetVariable('GPU')=='1')
end
function ready()
 busy=0
end
function Update()
 if not active then return 0 end
 local now=os.time()
 if now>=due and now>=busy then
  busy=now+18; due=now+5
  SKIN:Bang('!CommandMeasure','PXSnapshot12','Run')
 end
 return 0
end
