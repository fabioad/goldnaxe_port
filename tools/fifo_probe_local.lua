-- Read-only additional-tick FIFO monitor. Uses real enqueue/service instruction
-- fences, not g_tage (which resets after each service).
dofile('/home/oldman/sfc/build/continue-20261206-claude-usf2-front/tools/async_probe.lua')
local S,L={},{}
for l in io.lines(assert(os.getenv('SFC_SYM')))do
 local a,k=l:match('^(%x+) (%S+)$');if a and #a==8 then S[k]=tonumber(a,16)end
 local b,p,k=l:match('^(%x%x):(%x%x%x%x) (%S+)$');if b then L[k]=tonumber(b..p,16)end
end
local W,M=emu.memType.snesWorkRam,emu.memType.snesMemory
local function u(a)return emu.read(a,W)|(emu.read(a+1,W)<<8)end
local function g(k)return u(assert(S[k],k))end
local fields,finished=0,false
local fifo,errors={},{}
local stats={enqueued=0,served=0,max_debt=0,max_wait_fields=0,max_pending_fields=0,cleared=0}
local started=false;local firstExtra=0
-- This exact runtime reserves AS_ELAPSED at TURBO_SNAPSHOT=$7F:AA80.
local elapsed=S.AS_ELAPSED and S.AS_ELAPSED-0x7e0000 or 0x1aa80
local out=assert(os.getenv('SFC_OUT'));local tag=os.getenv('SFC_TAG')or(os.getenv('SFC_PAIR')or'run'):gsub(',','_')
local log=assert(io.open(out..'/fifo_'..tag..'.tsv','w'))
log:write('event\tfield\tdue_epoch\tnow_epoch\twait_fields\tpending\n')
local function active()return fields>250 and g('g_menu')==0 and g('g_turbo')>0 end
local function begin()if not started then started=true;firstExtra=g('g_textra')end end
local function pendingAge()
 if #fifo>0 then stats.max_pending_fields=math.max(stats.max_pending_fields,(g('nmicnt')-fifo[1])&0xffff)end
end
local stores=0
for a=L.TurboTick,L.TurboRun-3 do
 if emu.read(a,M)==0x8d and(emu.read(a+1,M)|(emu.read(a+2,M)<<8))==S.g_tdebt then
  stores=stores+1
  emu.addMemoryCallback(function()
   if finished then return end
   if not active()then fifo={};return end
   begin()
   local desired=emu.getState()['cpu.a']&0xffff
   if desired==#fifo+1 then
    local due=(g('g_sched_epoch')-u(elapsed))&0xffff
    fifo[#fifo+1]=due;stats.enqueued=stats.enqueued+1;stats.max_debt=math.max(stats.max_debt,#fifo)
    log:write(string.format('enqueue\t%d\t%d\t%d\t0\t%d\n',fields,due,g('nmicnt'),#fifo))
   elseif desired~=#fifo then
    errors[#errors+1]='unexpected enqueue depth '..desired..' vs '..#fifo..' field '..fields
   end
   pendingAge()
  end,emu.callbackType.exec,a,a,emu.cpuType.snes,M)
 end
end
assert(stores==1,'expected one final TurboTick debt store')
local services=0
for _,r in ipairs({{L.TurboRun,L.SetPair-1},{L.AsyncTailL,L.atl_out+1}})do
 for a=r[1],r[2]-2 do
  if emu.read(a,M)==0xee and(emu.read(a+1,M)|(emu.read(a+2,M)<<8))==S.g_textra then
   services=services+1
   emu.addMemoryCallback(function()
    if finished then return end
    if not active()then fifo={};return end
    begin();local due=table.remove(fifo,1);stats.served=stats.served+1
    if not due then errors[#errors+1]='service without enqueue field '..fields;return end
    local now=g('nmicnt');local wait=(now-due)&0xffff
    stats.max_wait_fields=math.max(stats.max_wait_fields,wait)
    log:write(string.format('service\t%d\t%d\t%d\t%d\t%d\n',fields,due,now,wait,#fifo))
    pendingAge()
   end,emu.callbackType.exec,a,a,emu.cpuType.snes,M)
  end
 end
end
assert(services==2,'expected two extra-service increment fences')
emu.addEventCallback(function()
 if finished then return end
 fields=fields+1;pendingAge()
end,emu.eventType.endFrame)
local function json(v)
 if type(v)=='table'then local a=#v>0;local q={}
  if a then for _,x in ipairs(v)do q[#q+1]=json(x)end;return'['..table.concat(q,',')..']'end
  for k,x in pairs(v)do q[#q+1]=string.format('%q',k)..':'..json(x)end;return'{'..table.concat(q,',')..'}'
 elseif type(v)=='string'then return string.format('%q',v)else return tostring(v)end
end
emu.addEventCallback(function()
 finished=true;pendingAge();log:close()
 stats.pending=#fifo;stats.raw_pending=g('g_tdebt');stats.raw_executed=started and((g('g_textra')-firstExtra)&0xffff)or 0
 stats.dropped=u(0x79a);stats.errors=errors;stats.pending_due_epochs=fifo
 stats.counter_consistent=stats.served==stats.raw_executed and stats.pending==stats.raw_pending
 local f=assert(io.open(out..'/fifo_'..tag..'.json','w'));f:write(json(stats));f:close()
 print(string.format('FIFO enqueued=%d served=%d pending=%d max_debt=%d max_wait_fields=%d max_pending_fields=%d errors=%d consistent=%s',stats.enqueued,stats.served,stats.pending,stats.max_debt,stats.max_wait_fields,stats.max_pending_fields,#errors,tostring(stats.counter_consistent)))
end,emu.eventType.scriptEnded)
