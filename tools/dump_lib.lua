--[[
dump_lib.lua — flat memory snapshot of a mapped shared library.

Runs inside GameGuardian (directly, or via Nexus Link POST /v1/run).
Writes one contiguous .bin covering every mapping of the library:

        <package>_<version>-<arch>.bin

Output goes to the directory containing this script (from gg.getFile()).
File offset = memory address - START, so any address A inside the span is at
file offset A - START. Unmapped gaps inside the span are zero-filled.
The dump itself is done by gg.dumpMemory (native, ~150 ms for 39 MB).

Config:
]]

local LIB             = "libcocos2dcpp.so"
local KEEP_MAPS = false     -- true also keeps GameGuardian's maps snapshot

-- Output dir is always the folder the script lives in (resolved from
-- gg.getFile()). A script run from inline source has no path and fails.

-- max gap between two mappings of the same library before refusing to dump
-- across them (would drag unrelated memory into the file)
local MAX_GAP     = 0x4000000

--[[ implementation ]]

local function script_dir()
    local src = gg.getFile()
    if type(src) ~= "string" then return nil end
    local dir = src:match("^(.*)/[^/]*$")
    if dir == nil then return nil end
    if dir == "" then dir = "/" end
    return dir
end

local OUT_DIR = script_dir()
if not OUT_DIR then
    return { ok = false, error = "cannot resolve script directory: gg.getFile() gave no path (run the script from a file, e.g. dofile)" }
end

local now
do
    local ok, S = pcall(luajava.bindClass, "java.lang.System")
    if ok then
        now = function() return S:nanoTime() / 1e6 end
    else
        now = function() return os.clock() * 1000 end
    end
end

local function fail(msg)
    return { ok = false, error = msg }
end

local function hex(a)
    return string.format("%x", a)
end

local t0 = now()

local ti = gg.getTargetInfo()
if not ti then
    return fail("no target process attached")
end
local pkg         = ti.packageName or ti.processName or ti.cmdLine
local version = ti.versionName or ("vc" .. tostring(ti.versionCode or "?"))

local ranges = gg.getRangesList(LIB)
if #ranges == 0 then
    return fail("not mapped in " .. tostring(pkg) .. ": " .. LIB)
end
table.sort(ranges, function(a, b) return a.start < b.start end)

local lo, hi = ranges[1].start, ranges[1]["end"]
local segs = {}
local prev_end
for i = 1, #ranges do
    local r = ranges[i]
    segs[i] = string.format("0x%s-0x%s %s %s", hex(r.start), hex(r["end"]), tostring(r.type), tostring(r.state))
    if prev_end and r.start - prev_end > MAX_GAP then
        return fail(string.format(
            "mappings are not contiguous (gap 0x%s between %s); refusing to dump",
            hex(r.start - prev_end), segs[i - 1]))
    end
    if not prev_end or r["end"] > prev_end then
        prev_end = r["end"]
    end
end
hi = prev_end

local span = hi - lo
local tmp    = OUT_DIR .. "/.dump_tmp"
local part = tmp .. "/" .. pkg .. "-" .. hex(lo) .. "-" .. hex(hi) .. ".bin"
local maps = tmp .. "/" .. pkg .. "-maps.txt"

os.remove(part)
os.remove(maps)

print(string.format("dumping %s %s 0x%s-0x%s (%d bytes)", LIB, pkg, hex(lo), hex(hi), span))
local ok, ret = pcall(gg.dumpMemory, lo, hi - 1, tmp)
if not ok or not ret then
    return fail("gg.dumpMemory failed on 0x" .. hex(lo) .. "-0x" .. hex(hi) .. ": " .. tostring(ret))
end

local f, err = io.open(part, "rb")
if not f then
    return fail("dump did not produce " .. part .. " (" .. tostring(err) .. ")")
end
local size = f:seek("end")
f:seek("set", 0)
local hdr = f:read(20)
f:close()

if size ~= span then
    return fail(string.format("unexpected dump size 0x%s (wanted 0x%s)", hex(size), hex(span)))
end
if not hdr or hdr:sub(1, 4) ~= "\127ELF" then
    return fail("dump does not begin with an ELF header — wrong start address?")
end

local ARCH = { [0x03] = "x86", [0x28] = "arm", [0x3E] = "x86_64", [0xB7] = "arm64" }
local em = string.unpack("<I2", hdr, 19)
local arch = ARCH[em] or string.format("e_machine_%x", em)

local base = pkg .. "_" .. version .. "-" .. arch
local base_noaddr = base
local final_path = string.format("%s/%s.bin", OUT_DIR, base)
os.remove(final_path)
local rok, rerr = os.rename(part, final_path)
if not rok then
    return fail("could not move dump to " .. final_path .. ": " .. tostring(rerr))
end

local maps_out = nil
if KEEP_MAPS then
    maps_out = string.format("%s/%s_maps.txt", OUT_DIR, base_noaddr)
    os.remove(maps_out)
    if not os.rename(maps, maps_out) then maps_out = nil end
else
    os.remove(maps)
end
os.remove(tmp)

return {
    ok             = true,
    file         = final_path,
    maps         = maps_out,
    size         = span,
    version    = version,
    arch         = arch,
    package    = pkg,
    segments = table.concat(segs, "\n"),
    ms             = string.format("%.0f", now() - t0),
}
