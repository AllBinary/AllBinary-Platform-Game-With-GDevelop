# Starts the game from the AllBinary package precompiled at build time (precompile.jl) into <application>/depot.
pushfirst!(DEPOT_PATH, normpath(joinpath(@__DIR__, "..", "depot")))
pushfirst!(LOAD_PATH, joinpath(@__DIR__, "pkg"))
using AllBinary
include(joinpath(@__DIR__, "DesktopSpriteBuffers.jl"))
# Request finer scheduling while the game is running.
if Sys.iswindows() && ccall((:timeBeginPeriod, "winmm"), UInt32, (UInt32,), 1) == 0
    atexit(() -> ccall((:timeEndPeriod, "winmm"), UInt32, (UInt32,), 1))
end
# Log lines are written synchronously (game threads print with Base.println; the asynchronous stdout kept them)
AllBinary.jUseSyncStdio()
AllBinary.main(AllBinary.NativeBareMain, String[])
