local proc,src,prev
local values={}
local text='--'
function Initialize()
 src=SKIN:GetMeasure('PXSnapshot12')
 local name=SELF:GetOption('Source','')
 if name~='' then proc=SKIN:GetMeasure(name) end
end
local function clean(s)
 return ((s or ''):lower():gsub('^%s+',''):gsub('%s+$',''):gsub('#%d+$',''):gsub('%.exe$',''))
end
local function fmt(n)
 if n>=1073741824 then return string.format('%.1f GB',n/1073741824) end
 if n>=1048576 then return string.format('%.1f MB',n/1048576) end
 if n>=1024 then return string.format('%.1f KB',n/1024) end
 return tostring(n)..' B'
end
function Update()
 local raw=src and src:GetStringValue() or ''
 if raw~=prev then
  prev=raw; values={}
  for app,bytes in raw:gmatch('G|([^|\r\n]+)|(%d+)') do
   local k=clean(app); values[k]=(values[k] or 0)+tonumber(bytes)
  end
 end
 if proc then
  local n=values[clean(proc:GetStringValue())]
  text=n and fmt(n) or '--'
  return text
 end
 local a,b=raw:match('S|(%d+)|(%d+)')
 if a and b then
  text=fmt(tonumber(a)*1048576)
 else text='--' end
 return text
end
