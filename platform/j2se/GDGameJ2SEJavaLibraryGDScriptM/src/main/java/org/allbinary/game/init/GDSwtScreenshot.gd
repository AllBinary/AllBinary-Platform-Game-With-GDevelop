# Generated Code Do Not Modify
# package org.allbinary.game.init
class_name GDSwtScreenshot
extends GDScreenshot

const jinterfaces_GDSwtScreenshot = " "
const jclassname_GDSwtScreenshot = "org.allbinary.game.init.GDSwtScreenshot"

func jfields_GDSwtScreenshot():
    return self

func jinit_GDSwtScreenshot_0():
    super.jinit_GDScreenshot_0()
    self.jfields_GDSwtScreenshot()
    return self

func save_1(filename):
    var jcN108689 = Paths.get_1(filename)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN108682 = jcN108689.toAbsolutePath_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var target = jcN108682.normalize_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var display = EclipseDisplay.getDefault_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var loader = EclipseImageLoader.new().jinit_EclipseImageLoader_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN108850 = GDSwtScreenshot.JAnon1.jnew(self, loader).jinit_Runnable_0().jfields_JAnon1()
    if jexc_pending[0] and JThrowable.pending != null: return
    display.syncExec_1(jcN108850)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN109201 = target.getParent_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    Files.createDirectories_1(jcN109201)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN109240 = J.d_toString_0(target)
    if jexc_pending[0] and JThrowable.pending != null: return
    loader.save_2_String_int(jcN109240, EclipseSWT.jget_IMAGE_PNG())
    if jexc_pending[0] and JThrowable.pending != null: return
func save_1_String(filename):
    return save_1(filename)

class JAnon1 extends Runnable:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    var loader = null
    static func jnew(jo, loader):
        var r = JAnon1.new()
        r.loader = loader
        return r
    func jfields_JAnon1():
        return self
    
    func run_0():
        var jcN108899 = DeviceFactory.getDevice_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var device = jcN108899.getDeviceDisplay_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var frame = device.getDisplayImage_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if (((frame == null) or frame.image.isDisposed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1("No game frame available"))
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN109109 = frame.image.getImageData_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        loader.data = [jcN109109]
        if jexc_pending[0] and JThrowable.pending != null: return

