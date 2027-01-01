# Generated Code Do Not Modify
# package org.allbinary.game.init
class_name GDSwtClipboard
extends GDClipboard

const jinterfaces_GDSwtClipboard = " "
const jclassname_GDSwtClipboard = "org.allbinary.game.init.GDSwtClipboard"
var isWatching_pGDSwtClipboard = false

func jfields_GDSwtClipboard():
    return self

func jinit_GDSwtClipboard_0():
    super.jinit_GDClipboard_0()
    self.jfields_GDSwtClipboard()
    return self

func watchPaste_0():
    var display = EclipseDisplay.getDefault_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if display.isDisposed_0():
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN95101 = GDSwtClipboard.JAnon1.jnew(self, display).jinit_Runnable_0().jfields_JAnon1()
    if jexc_pending[0] and JThrowable.pending != null: return
    display.asyncExec_1(jcN95101)
    if jexc_pending[0] and JThrowable.pending != null: return

func watch_1(display):
    if ((self.isWatching_pGDSwtClipboard or display.isDisposed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.isWatching_pGDSwtClipboard = true
    var jcN95328 = GDSwtClipboard.JAnon2.jnew(self, display).jinit_EclipseListener_0().jfields_JAnon2()
    if jexc_pending[0] and JThrowable.pending != null: return
    display.addFilter_2(EclipseSWT.jget_KeyDown(), jcN95328)
    if jexc_pending[0] and JThrowable.pending != null: return

static func isTaken_2(display, event):
    var keys = (event.stateMask & EclipseSWT.jget_MODIFIER_MASK())
    var isControl = ((keys == EclipseSWT.jget_MOD1()) or (keys == ((EclipseSWT.jget_MOD1() | EclipseSWT.jget_SHIFT()))))
    if (((keys == EclipseSWT.jget_MOD1()) and (event.keyCode == 118)) or ((keys == EclipseSWT.jget_SHIFT()) and (event.keyCode == EclipseSWT.jget_INSERT()))):
        return GDSwtClipboard.paste_1(display)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((keys == EclipseSWT.jget_MOD1()) and (((event.keyCode == 99) or (event.keyCode == 120)))):
        var jcN96069 = GDTextInputFocus.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var text = jcN96069.copy_1((event.keyCode == 120))
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((J.s_length_0(text) > 0)) and not (jexc_pending[0] and JThrowable.pending != null):
            GDSwtClipboard.copy_2(display, text)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var typed = (J.jchar(event.keyCode) if ((isControl and (event.keyCode > 31)) and (event.keyCode < 127)) else event.character)
    var jcN96372 = GDTextInputFocus.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN96390 = GDSwtClipboard.key_1(event.keyCode)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return jcN96372.key_4(jcN96390, (J.jchar(0) if ((typed < 32) or (typed == 127)) else typed), (((keys & EclipseSWT.jget_SHIFT())) != 0), isControl)

static func key_1(code):
    if (code == EclipseSWT.jget_BS()):
        return GDTextInputFocus.jget_KEY_BACKSPACE()
    if (code == EclipseSWT.jget_DEL()):
        return GDTextInputFocus.jget_KEY_DELETE()
    if (code == EclipseSWT.jget_ARROW_LEFT()):
        return GDTextInputFocus.jget_KEY_LEFT()
    if (code == EclipseSWT.jget_ARROW_RIGHT()):
        return GDTextInputFocus.jget_KEY_RIGHT()
    if (code == EclipseSWT.jget_HOME()):
        return GDTextInputFocus.jget_KEY_HOME()
    if (code == EclipseSWT.jget_END()):
        return GDTextInputFocus.jget_KEY_END()
    if ((code == EclipseSWT.jget_CR()) or (code == EclipseSWT.jget_KEYPAD_CR())):
        return GDTextInputFocus.jget_KEY_ENTER()
    return (GDTextInputFocus.jget_KEY_ESCAPE() if (code == EclipseSWT.jget_ESC()) else GDTextInputFocus.jget_KEY_NONE())

static func copy_2(display, text):
    var clipboard = EclipseClipboard.new().jinit_EclipseClipboard_1(display)
    if jexc_pending[0] and JThrowable.pending != null: return
    while true:
        var jcN97359 = EclipseTextTransfer.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        clipboard.setContents_2([text], [jcN97359])
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN97258 = JThrowable.take() if jexc_pending[0] else null
        clipboard.dispose_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if jfxN97258 != null: JThrowable.jraise(jfxN97258)
    if jexc_pending[0] and JThrowable.pending != null: return

static func paste_1(display):
    var clipboard = EclipseClipboard.new().jinit_EclipseClipboard_1(display)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jjrN97527 = 0
    var jrvN97527 = null
    while true:
        var jcN97597 = EclipseTextTransfer.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var text = clipboard.getContents_1(jcN97597)
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN97641 = GDTextInputFocus.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        jrvN97527 = jcN97641.paste_1(("" if (text == null) else J.d_toString_0(text)))
        if jexc_pending[0] and JThrowable.pending != null: break
        jjrN97527 = 1
        break
        break
    if true:
        var jfxN97530 = JThrowable.take() if jexc_pending[0] else null
        clipboard.dispose_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        if jfxN97530 != null: JThrowable.jraise(jfxN97530)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if jjrN97527 != 0: return jrvN97527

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
    var display = null
    static func jnew(jo, display):
        var r = JAnon2.new()
        r.display = display
        return r
    func jfields_JAnon2():
        return self
    
    func handleEvent_1(event):
        if GDSwtClipboard.isTaken_2(display, event):
            event.type = EclipseSWT.jget_None()
            event.doit = false
        if jexc_pending[0] and JThrowable.pending != null: return

