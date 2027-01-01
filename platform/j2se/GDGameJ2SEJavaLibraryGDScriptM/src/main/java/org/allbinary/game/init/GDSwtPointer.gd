# Generated Code Do Not Modify
# package org.allbinary.game.init
class_name GDSwtPointer
extends GDPointer

const jinterfaces_GDSwtPointer = " "
const jclassname_GDSwtPointer = "org.allbinary.game.init.GDSwtPointer"
var tracking_pGDSwtPointer = false

func jfields_GDSwtPointer():
    return self

func jinit_GDSwtPointer_0():
    super.jinit_GDPointer_0()
    self.jfields_GDSwtPointer()
    return self

func watchButtons_0():
    var display = EclipseDisplay.getDefault_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if display.isDisposed_0():
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN99095 = GDSwtPointer.JAnon1.jnew(self, display).jinit_Runnable_0().jfields_JAnon1()
    if jexc_pending[0] and JThrowable.pending != null: return
    display.asyncExec_1(jcN99095)
    if jexc_pending[0] and JThrowable.pending != null: return

func track_1(display):
    if ((self.tracking_pGDSwtPointer or display.isDisposed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.tracking_pGDSwtPointer = true
    var jcN99322 = GDSwtPointer.JAnon2.jnew(self).jinit_EclipseListener_0().jfields_JAnon2()
    if jexc_pending[0] and JThrowable.pending != null: return
    display.addFilter_2(EclipseSWT.jget_MouseDown(), jcN99322)
    if jexc_pending[0] and JThrowable.pending != null: return

func updateCursor_1(show):
    var display = EclipseDisplay.getDefault_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if display.isDisposed_0():
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN99598 = GDSwtPointer.JAnon3.jnew(self, display, show).jinit_Runnable_0().jfields_JAnon3()
    if jexc_pending[0] and JThrowable.pending != null: return
    display.asyncExec_1(jcN99598)
    if jexc_pending[0] and JThrowable.pending != null: return
func updateCursor_1_boolean(show):
    return updateCursor_1(show)

func updateShells_2(display, show):
    var key = J.jclassof("GDSwtPointer").getName_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    for shell in J.jiterable(display.getShells_0()):
        var jcN99819 = shell.isDisposed_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((jcN99819 or (shell.getParent_0() != null))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if show:
            if (J.jinstanceof(shell.getData_1(key), "EclipseCursor")) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN100261 = shell.getData_1((J.jstrs(key) + J.jstrs(".original")))
                if jexc_pending[0] and JThrowable.pending != null: return
                shell.setCursor_1(jcN100261)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            if ((not (J.jinstanceof(shell.getData_1(key), "EclipseCursor")))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN99971 = hiddenCursor_2(display, shell)
                if jexc_pending[0] and JThrowable.pending != null: return
                shell.setData_2(key, jcN99971)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN100014 = shell.getCursor_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if (not J.jsame(jcN100014, shell.getData_1(key))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN100100 = shell.getCursor_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                shell.setData_2((J.jstrs(key) + J.jstrs(".original")), jcN100100)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN100142 = shell.getData_1(key)
                if jexc_pending[0] and JThrowable.pending != null: return
                shell.setCursor_1(jcN100142)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func hiddenCursor_2(display, shell):
    var jcN100479 = EclipsePaletteData.new().jinit_EclipsePaletteData_3(0xff0000, 0xff00, 0xff)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var image = EclipseImageData.new().jinit_EclipseImageData_4(16, 16, 24, jcN100479)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    image.alphaData = J.jnewarray(256, 0)
    var hidden = EclipseCursor.new().jinit_EclipseCursor_4(display, image, 0, 0)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN100677 = GDSwtPointer.JAnon4.jnew(self, hidden).jinit_EclipseListener_0().jfields_JAnon4()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    shell.addListener_2(EclipseSWT.jget_Dispose(), jcN100677)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return hidden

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
        self.jouter.track_1(display)
        if jexc_pending[0] and JThrowable.pending != null: return

class JAnon2 extends EclipseListener:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(jo):
        var r = JAnon2.new()
        r.jouter = jo
        return r
    func jfields_JAnon2():
        return self
    
    func handleEvent_1(event):
        self.jouter.recordButton_1(event.button)
        if jexc_pending[0] and JThrowable.pending != null: return

class JAnon3 extends Runnable:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    var display = null
    var show = null
    static func jnew(jo, display, show):
        var r = JAnon3.new()
        r.jouter = jo
        r.display = display
        r.show = show
        return r
    func jfields_JAnon3():
        return self
    
    func run_0():
        self.jouter.updateShells_2(display, show)
        if jexc_pending[0] and JThrowable.pending != null: return

class JAnon4 extends EclipseListener:
    const jinterfaces_JAnon4 = " "
    const jclassname_JAnon4 = "JAnon4"
    var jouter = null
    var hidden = null
    static func jnew(jo, hidden):
        var r = JAnon4.new()
        r.hidden = hidden
        return r
    func jfields_JAnon4():
        return self
    
    func handleEvent_1(event):
        hidden.dispose_0()
        if jexc_pending[0] and JThrowable.pending != null: return

