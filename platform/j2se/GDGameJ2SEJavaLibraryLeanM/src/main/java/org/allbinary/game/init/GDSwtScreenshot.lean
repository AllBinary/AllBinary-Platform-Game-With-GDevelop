-- Generated Code Do Not Modify
-- package org.allbinary.game.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSwtScreenshot

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_save_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filename : JV := (JR.arg jargs 0)
    let mut l_target : JV := (<- JR.call (<- JR.call (<- JR.callStatic "Paths" "get_1" #[l_filename]) "toAbsolutePath_0" #[]) "normalize_0" #[])
    let mut l_display : JV := (<- JR.callStatic "EclipseDisplay" "getDefault_0" #[])
    let mut l_loader : JV := (<- JR.new "ImageLoader" #[])
    let _ := (<- JR.call l_display "syncExec_1" #[(<- JR.newWith "GDSwtScreenshot_jAnon1" this #[("jc_loader", l_loader)] #[])])
    let _ := (<- JR.callStatic "Files" "createDirectories_1" #[(<- JR.call l_target "getParent_0" #[])])
    let _ := (<- JR.call l_loader "save_2" #[(<- JR.call l_target "toString_0" #[]), (<- JR.getStatic "SWT" "IMAGE_PNG")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDScreenshot" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSwtScreenshot",
    javaName := "org.allbinary.game.init.GDSwtScreenshot",
    super := "GDScreenshot",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("save_1", #["String"], false, m_save_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSwtScreenshot


namespace jclass_GDSwtScreenshot_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_device : JV := (<- JR.call (<- JR.callStatic "DeviceFactory" "getDevice_0" #[]) "getDeviceDisplay_0" #[])
    let mut l_frame : JV := (<- JR.call l_device "getDisplayImage_0" #[])
    if JR.truth (<- JR.cor (<- JR.eq l_frame JV.null) (do pure (<- JR.call (<- JR.getField l_frame "image") "isDisposed_0" #[]))) then
        throw (<- JR.new "IllegalStateException" #[(JV.str "No game frame available")])
    JR.setField (<- JR.getField this "jc_loader") "data" (<- JR.arrayOf "L" #[(<- JR.call (<- JR.getField l_frame "image") "getImageData_0" #[])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Runnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSwtScreenshot_jAnon1",
    javaName := "org.allbinary.game.init.GDSwtScreenshot$1",
    super := "Runnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_loader", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSwtScreenshot_jAnon1


