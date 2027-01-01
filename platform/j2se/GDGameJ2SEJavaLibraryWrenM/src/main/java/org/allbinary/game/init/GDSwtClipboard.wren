// Generated Code Do Not Modify
// package org.allbinary.game.init

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/game/layout/GDClipboard" for GDClipboard

class GDSwtClipboard is GDClipboard {
  javaClassName { "org.allbinary.game.init.GDSwtClipboard" }

  static instance { GDClipboard.instance }
  static instance=(v) { GDClipboard.instance = v }
  isWatching { _isWatching }
  isWatching=(value) { _isWatching = value }

  initZeroes_GDSwtClipboard() {
    _isWatching = false
  }
  initFields_GDSwtClipboard() {
        
  }

  construct new() {
    initZeroes_GDSwtClipboard()
    super()
    initFields_GDSwtClipboard()
  }
    

    watchPaste() {
        var display = Display.getDefault()
        if (display.isDisposed()) {
            return
        }
        display.asyncExec(GDSwtClipboard_GDSwtClipboard_Anon_watchPaste_1.new(display, this))
    }
    

    watch(display) {
        if ((_isWatching || display.isDisposed())) {
            return
        }
        _isWatching = true
        display.addFilter(SWT.KeyDown, GDSwtClipboard_GDSwtClipboard_Anon_watch_1.new(display))
    }
    

    static isTaken(display, event) {
        var keys = JR.and(event.stateMask, SWT.MODIFIER_MASK)
        var isControl = ((keys == SWT.MOD1) || (keys == (JR.or(SWT.MOD1, SWT.SHIFT))))
        if ((((keys == SWT.MOD1) && (event.keyCode == "v".bytes[0])) || ((keys == SWT.SHIFT) && (event.keyCode == SWT.INSERT)))) {
            return GDSwtClipboard.paste(display)
        }
        if (((keys == SWT.MOD1) && (((event.keyCode == "c".bytes[0]) || (event.keyCode == "x".bytes[0]))))) {
            var text = GDTextInputFocus.getInstance().copy((event.keyCode == "x".bytes[0]))
            if ((JR.length(text) > 0)) {
                GDSwtClipboard.copy(display, text)
                return true
            }
        }
        var typed = (((isControl && (event.keyCode > 31)) && (event.keyCode < 127)) ? JR.char(event.keyCode) : event.character)
        return GDTextInputFocus.getInstance().key(GDSwtClipboard.key(event.keyCode), (((typed < 32) || (typed == 127)) ? JR.char(0) : typed), ((JR.and(keys, SWT.SHIFT)) != 0), isControl)
    }
    

    static key(code) {
        if ((code == SWT.BS)) {
            return GDTextInputFocus.KEY_BACKSPACE
        }
        if ((code == SWT.DEL)) {
            return GDTextInputFocus.KEY_DELETE
        }
        if ((code == SWT.ARROW_LEFT)) {
            return GDTextInputFocus.KEY_LEFT
        }
        if ((code == SWT.ARROW_RIGHT)) {
            return GDTextInputFocus.KEY_RIGHT
        }
        if ((code == SWT.HOME)) {
            return GDTextInputFocus.KEY_HOME
        }
        if ((code == SWT.END)) {
            return GDTextInputFocus.KEY_END
        }
        if (((code == SWT.CR) || (code == SWT.KEYPAD_CR))) {
            return GDTextInputFocus.KEY_ENTER
        }
        return ((code == SWT.ESC) ? GDTextInputFocus.KEY_ESCAPE : GDTextInputFocus.KEY_NONE)
    }
    

    static copy(display, text) {
        var clipboard = Clipboard.new(display)
        var jerror0 = Fiber.new {
            clipboard.setContents([text], [TextTransfer.getInstance()])
        }.try()
        if (true) {
            clipboard.dispose()
        }
        if (jerror0 != null) Fiber.abort(jerror0)
    }
    

    static paste(display) {
        var clipboard = Clipboard.new(display)
        var jerror1 = Fiber.new {
            var text = clipboard.getContents(TextTransfer.getInstance())
            return JR.methodReturn(GDTextInputFocus.getInstance().paste(((text == null) ? "" : JR.objectString(text))))
        }.try()
        if (true) {
            clipboard.dispose()
        }
        if (jerror1 != null && !JR.isMethodReturn(jerror1)) Fiber.abort(jerror1)
        if (JR.isMethodReturn(jerror1)) return jerror1.value
    }
}

import "../../../../org/allbinary/game/canvas/GDTextInputFocus" for GDTextInputFocus
import "../../../../org/eclipse/swt/SWT" for SWT
import "../../../../org/eclipse/swt/dnd/Clipboard" for Clipboard
import "../../../../org/eclipse/swt/dnd/TextTransfer" for TextTransfer
import "../../../../org/eclipse/swt/widgets/Display" for Display
import "../../../../org/eclipse/swt/widgets/Listener" for Listener

class GDSwtClipboard_GDSwtClipboard_Anon_watchPaste_1 is JObject {
  javaClassName { "org.allbinary.game.init.GDSwtClipboard_GDSwtClipboard_Anon_watchPaste_1" }

  display { _display }
  display=(value) { _display = value }
  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GDSwtClipboard_GDSwtClipboard_Anon_watchPaste_1() {
    _display = null
    _jouter = null
  }
  initFields_GDSwtClipboard_GDSwtClipboard_Anon_watchPaste_1() {
            
            
  }
        
        construct new(display, jouter) {
    initZeroes_GDSwtClipboard_GDSwtClipboard_Anon_watchPaste_1()
        super()
        initFields_GDSwtClipboard_GDSwtClipboard_Anon_watchPaste_1()
            _display = display
            _jouter = jouter
        }
        

        run() {
            _jouter.watch(_display)
        }
}

class GDSwtClipboard_GDSwtClipboard_Anon_watch_1 is Listener {
  javaClassName { "org.allbinary.game.init.GDSwtClipboard_GDSwtClipboard_Anon_watch_1" }

  display { _display }
  display=(value) { _display = value }

  initZeroes_GDSwtClipboard_GDSwtClipboard_Anon_watch_1() {
    _display = null
  }
  initFields_GDSwtClipboard_GDSwtClipboard_Anon_watch_1() {
            
  }
        
        construct new(display) {
    initZeroes_GDSwtClipboard_GDSwtClipboard_Anon_watch_1()
            super()
            initFields_GDSwtClipboard_GDSwtClipboard_Anon_watch_1()
            _display = display
        }
        

        handleEvent(event) {
            if (GDSwtClipboard.isTaken(_display, event)) {
                event.type = SWT.None
                event.doit = false
            }
        }
}

