-- registra as escritas no YM2151 por musica: linhas "t_us reg dado"
local OUT=os.getenv("GA_OUT"); local m=manager.machine
local cpu=m.devices[":maincpu"]; local mem=cpu.spaces["program"]
local io_=m.devices[":soundcpu"].spaces["io"]
local n,i,prox,f=0,0,nil,nil
local LACO=0xffbf00+0x4000-0x100
local reg=0; local t0=0
tap=io_:install_write_tap(0,0xff,"ym",function(o,d,mask)
  local p=o&0xff
  if p==0 then reg=d elseif p==1 then if f then f:write(string.format("%d %02x %02x\n",math.floor((m.time:as_double()-t0)*1e6),reg,d)) end end
end)
local L={}; for c=0xc0,0xcc do L[#L+1]=c end
for c=0x81,0x8f do L[#L+1]=c end
emu.register_frame_done(function()
  n=n+1; if n<200 then return end
  if n==200 then mem:write_u16(LACO,0x60fe); cpu.state["SR"].value=0x2700; cpu.state["PC"].value=LACO; mem:write_u8(0xfe0007,0); prox=m.time:as_double()+0.5; return end
  local t=m.time:as_double(); if t<prox then return end
  if f then f:close(); f=nil; mem:write_u8(0xfe0007,0); prox=t+0.3; return end
  i=i+1; if not L[i] then m:exit(); return end
  f=io.open(string.format("%s/%02x.txt",OUT,L[i]),"w"); t0=t; mem:write_u8(0xfe0007,L[i]); prox=t+(L[i]>=0xc0 and 200 or 3)
end,"ym")
