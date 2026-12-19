--!nonstrict
local JR = require("./allbinary_java")
local hostIO = getfenv().io
JR.openWave = getfenv().__allbinaryOpenWave
JR.resourceRoot = "./"
JR.io.open = hostIO.open
JR.io.list = hostIO.list
local native = require("./DesktopJavaNative")
JR.loaded["java.lang.JavaNative"] = native
JR.require("java.lang.String")
local Thread = require("./DesktopThread")
JR.loaded["java.lang.Thread"] = Thread
JR.loaded["java.io.File"] = require("./DesktopFile")
local System = JR.require("java.lang.System")
local property = System.getProperty
JR.currentTimeMillis = native.currentTimeMillis
System.currentTimeMillis = native.currentTimeMillis
System.nanoTime = native.nanoTime
System.getProperty = function(name, default)
    if name == "user.home" then return os.getenv("USERPROFILE") or os.getenv("HOME") or "." end
    if name == "swt.library.path" then return os.getenv("SWT_LIBRARY_PATH") end
    if name == "java.class.path" then return "." end
    return property(name, default)
end
local Display = JR.require("org.eclipse.swt.widgets.Display")
-- 0 ms continuations through asyncExec: timerExec(0) waits for the next timer tick (a frame rate cap)
Thread.setScheduler(function(ms, callback) if ms > 0 then Display.getCurrent():timerExec(ms, {run = callback}) else Display.getCurrent():asyncExec({run = callback}) end end)
-- native GDI+ image decode for unread image files (load time)
JR.require("org.microemu.app.ui.swt.SwtDeviceComponentFastPath")
-- premultiplied alpha images cached as DIBs and drawn with AlphaBlend (frame rate)
JR.require("org.eclipse.swt.graphics.GCAlphaBlendFastPath")
JR.require("org.microemu.app.BareMain").main2({}, "GDGameMIDlet", "/gd_icon.ico", 1280, 720, false, false)