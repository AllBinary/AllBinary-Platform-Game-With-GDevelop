# Generated Code Do Not Modify
# package org.allbinary.game.init
class_name GDSwtWindow
extends GDWindow

const jinterfaces_GDSwtWindow = " "
const jclassname_GDSwtWindow = "org.allbinary.game.init.GDSwtWindow"
var isWatching_pGDSwtWindow = false

func jfields_GDSwtWindow():
    return self

func jinit_GDSwtWindow_0():
    super.jinit_GDWindow_0()
    self.jfields_GDSwtWindow()
    return self

func watchClose_0():
    var display = EclipseDisplay.getDefault_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if display.isDisposed_0():
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN97629 = GDSwtWindow.JAnon1.jnew(self, display).jinit_Runnable_0().jfields_JAnon1()
    if jexc_pending[0] and JThrowable.pending != null: return
    display.asyncExec_1(jcN97629)
    if jexc_pending[0] and JThrowable.pending != null: return

func watch_1(display):
    if ((self.isWatching_pGDSwtWindow or display.isDisposed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.isWatching_pGDSwtWindow = true
    var jcN97856 = GDSwtWindow.JAnon2.jnew(self).jinit_EclipseListener_0().jfields_JAnon2()
    if jexc_pending[0] and JThrowable.pending != null: return
    display.addFilter_2(EclipseSWT.jget_Close(), jcN97856)
    if jexc_pending[0] and JThrowable.pending != null: return

func close_0():
    var display = EclipseDisplay.getDefault_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if display.isDisposed_0():
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN98421 = GDSwtWindow.JAnon3.jnew(self, display).jinit_Runnable_0().jfields_JAnon3()
    if jexc_pending[0] and JThrowable.pending != null: return
    display.asyncExec_1(jcN98421)
    if jexc_pending[0] and JThrowable.pending != null: return

static func closeShells_1(display):
    if display.isDisposed_0():
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var shells = display.getShells_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < J.jlen(shells))):
            var jcN98646 = shells[index].isDisposed_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((not jcN98646) and (shells[index].getParent_0() == null))) and not (jexc_pending[0] and JThrowable.pending != null):
                shells[index].dispose_0()
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

class JAnon1 extends Runnable:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    var display = null
    static func jnew(jo, display):
        var r = JAnon1.new()
        r.jouter = jo
        r.display = display
        return r
    func jfields_JAnon1():
        return self
    
    func run_0():
        self.jouter.watch_1(display)
        if jexc_pending[0] and JThrowable.pending != null: return

class JAnon2 extends EclipseListener:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(jo):
        var r = JAnon2.new()
        return r
    func jfields_JAnon2():
        return self
    
    func handleEvent_1(event):
        if (not (J.jinstanceof(event.widget, "EclipseShell"))):
            return
        var shell = event.widget
        var jcN98001 = shell.getParent_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if (((jcN98001 != null) or GDProjectEditor.getInstance_0().mayClose_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        event.doit = false
        event.type = EclipseSWT.jget_None()
        if shell.getMinimized_0():
            shell.setMinimized_1(false)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        shell.setActive_0()
        if jexc_pending[0] and JThrowable.pending != null: return

class JAnon3 extends Runnable:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    var display = null
    static func jnew(jo, display):
        var r = JAnon3.new()
        r.display = display
        return r
    func jfields_JAnon3():
        return self
    
    func run_0():
        GDSwtWindow.closeShells_1(display)
        if jexc_pending[0] and JThrowable.pending != null: return

