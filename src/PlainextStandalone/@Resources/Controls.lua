local path, root
local function val(k) return SKIN:GetVariable(k,'') end
function Initialize()
    root=val('ROOTCONFIG')
    path=val('ROOTCONFIGPATH')..'@Resources\\Vars.inc'
end
function Update() return 0 end
local function write(k,v)
    SKIN:Bang('!WriteKeyValue','Variables',k,tostring(v),path)
end
local function reload()
    if val('CURRENTCONFIG')~=root then SKIN:Bang('!Refresh',root) end
    SKIN:Bang('!Refresh')
end
function flip(k)
    write(k,val(k)=='1' and '0' or '1'); reload()
end
function align()
    write('Align',val('Align')=='Left' and 'Right' or 'Left'); reload()
end
function step(k,d,lo,hi)
    local v=math.max(lo,math.min(hi,(tonumber(val(k)) or lo)+d))
    write(k,math.floor(v*100+0.5)/100);reload()
end
function cycle(k)
    local opts={Font={'Consolas','Lucida Console','Courier New','Segoe UI'},

      Accent={'255,255,255','105,233,168','104,197,255','255,185,90','236,144,240'},
      FontColor={'255,255,255','199,220,241','116,244,162','30,34,42'},
      BarColor={'150,150,150','71,86,106','53,121,97','185,193,205'}}
    local t=opts[k]; if not t then return end
    local nextval=t[1]
    for i,v in ipairs(t) do if v==val(k) then nextval=t[(i % #t)+1] end end
    write(k,nextval);reload()
end

function step12(delta)
 local old=tonumber(SKIN:GetVariable('Rm.Update')) or 500
 local n=math.max(10,5*math.floor(old/5+0.5)+delta)
 if n==old then return end
 local path=SKIN:GetVariable('@')..'Vars.inc'
 SKIN:Bang('!WriteKeyValue','Variables','Rm.Update',tostring(n),path)
 SKIN:Bang('!SetVariable','Rm.Update',tostring(n))
 SKIN:Bang('!SetOption','PXPeriodText12','Text',tostring(n)..' ms')
 SKIN:Bang('!UpdateMeter','PXPeriodText12')
 SKIN:Bang('!Redraw')
 SKIN:Bang('!Refresh','PlainextStandalone')
end
