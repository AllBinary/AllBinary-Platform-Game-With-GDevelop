-- image loading makes large short lived tables: with the default pause (200) the heap passed 4 GB
collectgarbage("setpause", 110)
collectgarbage("setstepmul", 400)
local Display = require("org.eclipse.swt.widgets.Display")
require("org.eclipse.swt.graphics.GCAlphaBlendFastPath")
require("org.microemu.app.ui.swt.SwtDeviceComponentFastPath")
require("org.eclipse.swt.widgets.DisplayThreadScheduler").install()
require("org.microemu.app.BareMain").main2({}, "GDGameMIDlet", "/gd_icon.ico", 1280, 720, false, false)
error("MicroEmulator returned before the SWT event loop completed")
