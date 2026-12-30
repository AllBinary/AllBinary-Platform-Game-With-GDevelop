-- Generated Code Do Not Modify
-- package org.allbinary.game.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSwtPointer

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_watchButtons_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_display : JV := (<- JR.callStatic "EclipseDisplay" "getDefault_0" #[])
    if JR.truth (<- JR.call l_display "isDisposed_0" #[]) then
        return JV.null
    let _ := (<- JR.call l_display "asyncExec_1" #[(<- JR.newWith "GDSwtPointer_jAnon1" this #[("jc_display", l_display)] #[])])
    pure JV.null


def m_updateCursor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_show : JV := (JR.arg jargs 0)
    let mut l_display : JV := (<- JR.callStatic "EclipseDisplay" "getDefault_0" #[])
    if JR.truth (<- JR.call l_display "isDisposed_0" #[]) then
        return JV.null
    let _ := (<- JR.call l_display "asyncExec_1" #[(<- JR.newWith "GDSwtPointer_jAnon3" this #[("jc_show", l_show), ("jc_display", l_display)] #[])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDPointer" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSwtPointer",
    javaName := "org.allbinary.game.init.GDSwtPointer",
    super := "GDPointer",
    interfaces := #[],
    isInterface := false,
    fields := #[("tracking", (JV.bool false))],
    statics := #[],
    methods := #[
        ("watchButtons_0", #[], false, m_watchButtons_0), 
        ("updateCursor_1", #["boolean"], false, m_updateCursor_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSwtPointer


namespace jclass_GDSwtPointer_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cor (<- JR.getField (<- JR.outer this 1) "tracking") (do pure (<- JR.call (<- JR.getField this "jc_display") "isDisposed_0" #[]))) then
        return JV.null
    JR.setField (<- JR.outer this 1) "tracking" (JV.bool true)
    let _ := (<- JR.call (<- JR.getField this "jc_display") "addFilter_2" #[(<- JR.getStatic "SWT" "MouseDown"), (<- JR.newWith "GDSwtPointer_jAnon2" this #[] #[])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Runnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSwtPointer_jAnon1",
    javaName := "org.allbinary.game.init.GDSwtPointer$1",
    super := "Runnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_display", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSwtPointer_jAnon1


namespace jclass_GDSwtPointer_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_handleEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 2) "recordButton_1" #[(<- JR.getField l_event "button")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Listener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSwtPointer_jAnon2",
    javaName := "org.allbinary.game.init.GDSwtPointer$2",
    super := "Listener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("handleEvent_1", #["Event"], false, m_handleEvent_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSwtPointer_jAnon2


namespace jclass_GDSwtPointer_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    for jeach0 in (<- JR.elements (<- JR.call (<- JR.getField this "jc_display") "getShells_0" #[])) do
        let mut l_shell : JV := jeach0
        if JR.truth (<- JR.cor (<- JR.call l_shell "isDisposed_0" #[]) (do pure (<- JR.ne (<- JR.call l_shell "getParent_0" #[]) JV.null))) then
            continue
        let mut l_key : JV := (<- JR.call (<- JR.classOf "GDSwtPointer") "getName_0" #[])
        if JR.truth (<- JR.getField this "jc_show") then
            if JR.truth (<- JR.instanceOf (<- JR.call l_shell "getData_1" #[l_key]) "Cursor") then
                let _ := (<- JR.call l_shell "setCursor_1" #[(<- JR.call l_shell "getData_1" #[(<- JR.concat l_key (JV.str ".original"))])])
                pure ()
            pure ()
        else
            if JR.truth (JR.not ((<- JR.instanceOf (<- JR.call l_shell "getData_1" #[l_key]) "Cursor"))) then
                let mut l_image : JV := (<- JR.new "ImageData" #[(JV.int 16), (JV.int 16), (JV.int 24), (<- JR.new "PaletteData" #[(JV.int (JR.wrapI 0xff0000)), (JV.int (JR.wrapI 0xff00)), (JV.int (JR.wrapI 0xff))])])
                JR.setField l_image "alphaData" (<- JR.newArray "B" 1 #[(JV.int 256)])
                let mut l_hidden : JV := (<- JR.new "Cursor" #[(<- JR.getField this "jc_display"), l_image, (JV.int 0), (JV.int 0)])
                let _ := (<- JR.call l_shell "setData_2" #[l_key, l_hidden])
                let _ := (<- JR.call l_shell "addListener_2" #[(<- JR.getStatic "SWT" "Dispose"), (<- JR.newWith "GDSwtPointer_jAnon4" this #[("jc_hidden", l_hidden)] #[])])
                pure ()
            if JR.truth (<- JR.ne (<- JR.call l_shell "getCursor_0" #[]) (<- JR.call l_shell "getData_1" #[l_key])) then
                let _ := (<- JR.call l_shell "setData_2" #[(<- JR.concat l_key (JV.str ".original")), (<- JR.call l_shell "getCursor_0" #[])])
                let _ := (<- JR.call l_shell "setCursor_1" #[(<- JR.call l_shell "getData_1" #[l_key])])
                pure ()
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Runnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSwtPointer_jAnon3",
    javaName := "org.allbinary.game.init.GDSwtPointer$3",
    super := "Runnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_show", JV.null), ("jc_display", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSwtPointer_jAnon3


namespace jclass_GDSwtPointer_jAnon4

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_handleEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "jc_hidden") "dispose_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Listener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSwtPointer_jAnon4",
    javaName := "org.allbinary.game.init.GDSwtPointer$4",
    super := "Listener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_hidden", JV.null)],
    statics := #[],
    methods := #[
        ("handleEvent_1", #["Event"], false, m_handleEvent_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSwtPointer_jAnon4


