// Generated Code Do Not Modify
// package org.allbinary.game.init

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/game/layout/GDPointer" for GDPointer

class GDSwtPointer is GDPointer {
  javaClassName { "org.allbinary.game.init.GDSwtPointer" }

  static instance { GDPointer.instance }
  static instance=(v) { GDPointer.instance = v }
  tracking { _tracking }
  tracking=(value) { _tracking = value }

  initZeroes_GDSwtPointer() {
    _tracking = false
  }
  initFields_GDSwtPointer() {
        
  }

  construct new() {
    initZeroes_GDSwtPointer()
    super()
    initFields_GDSwtPointer()
  }
    

    watchButtons() {
        var display = Display.getDefault()
        if (display.isDisposed()) {
            return
        }
        display.asyncExec(GDSwtPointer_GDSwtPointer_Anon_watchButtons_1.new(display, this))
    }
    

    track(display) {
        if ((_tracking || display.isDisposed())) {
            return
        }
        _tracking = true
        display.addFilter(SWT.MouseDown, GDSwtPointer_GDSwtPointer_Anon_track_1.new(this))
    }
    

    updateCursor(show) {
        var display = Display.getDefault()
        if (display.isDisposed()) {
            return
        }
        display.asyncExec(GDSwtPointer_GDSwtPointer_Anon_updateCursor_1.new(display, show, this))
    }
    

    updateShells(display, show) {
        var key = "org.allbinary.game.init.GDSwtPointer"
        for (shell in JR.iterable(display.getShells())) {
            if ((shell.isDisposed() || (shell.getParent() != null))) {
                continue
            }
            if (show) {
                if ((shell.getData(key) is Cursor)) {
                    shell.setCursor(shell.getData(JR.str(key) + ".original"))
                }
            } else {
                if (!((shell.getData(key) is Cursor))) {
                    shell.setData(key, this.hiddenCursor(display, shell))
                }
                if ((shell.getCursor() != shell.getData(key))) {
                    shell.setData(JR.str(key) + ".original", shell.getCursor())
                    shell.setCursor(shell.getData(key))
                }
            }
        }
    }
    

    hiddenCursor(display, shell) {
        var image = ImageData.new(16, 16, 24, PaletteData.new(0xff0000, 0xff00, 0xff))
        image.alphaData = List.filled(256, 0)
        var hidden = Cursor.new(display, image, 0, 0)
        shell.addListener(SWT.Dispose, GDSwtPointer_GDSwtPointer_Anon_hiddenCursor_1.new(hidden))
        return hidden
    }
}

import "../../../../org/eclipse/swt/SWT" for SWT
import "../../../../org/eclipse/swt/graphics/Cursor" for Cursor
import "../../../../org/eclipse/swt/graphics/ImageData" for ImageData
import "../../../../org/eclipse/swt/graphics/PaletteData" for PaletteData
import "../../../../org/eclipse/swt/widgets/Display" for Display
import "../../../../org/eclipse/swt/widgets/Listener" for Listener

class GDSwtPointer_GDSwtPointer_Anon_watchButtons_1 is JObject {
  javaClassName { "org.allbinary.game.init.GDSwtPointer_GDSwtPointer_Anon_watchButtons_1" }

  display { _display }
  display=(value) { _display = value }
  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GDSwtPointer_GDSwtPointer_Anon_watchButtons_1() {
    _display = null
    _jouter = null
  }
  initFields_GDSwtPointer_GDSwtPointer_Anon_watchButtons_1() {
            
            
  }
        
        construct new(display, jouter) {
    initZeroes_GDSwtPointer_GDSwtPointer_Anon_watchButtons_1()
        super()
        initFields_GDSwtPointer_GDSwtPointer_Anon_watchButtons_1()
            _display = display
            _jouter = jouter
        }
        

        run() {
            _jouter.track(_display)
        }
}

class GDSwtPointer_GDSwtPointer_Anon_track_1 is Listener {
  javaClassName { "org.allbinary.game.init.GDSwtPointer_GDSwtPointer_Anon_track_1" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GDSwtPointer_GDSwtPointer_Anon_track_1() {
    _jouter = null
  }
  initFields_GDSwtPointer_GDSwtPointer_Anon_track_1() {
            
  }
        
        construct new(jouter) {
    initZeroes_GDSwtPointer_GDSwtPointer_Anon_track_1()
            super()
            initFields_GDSwtPointer_GDSwtPointer_Anon_track_1()
            _jouter = jouter
        }
        

        handleEvent(event) {
            _jouter.recordButton(event.button)
        }
}

class GDSwtPointer_GDSwtPointer_Anon_updateCursor_1 is JObject {
  javaClassName { "org.allbinary.game.init.GDSwtPointer_GDSwtPointer_Anon_updateCursor_1" }

  display { _display }
  display=(value) { _display = value }
  show { _show }
  show=(value) { _show = value }
  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GDSwtPointer_GDSwtPointer_Anon_updateCursor_1() {
    _display = null
    _show = false
    _jouter = null
  }
  initFields_GDSwtPointer_GDSwtPointer_Anon_updateCursor_1() {
            
            
            
  }
        
        construct new(display, show, jouter) {
    initZeroes_GDSwtPointer_GDSwtPointer_Anon_updateCursor_1()
        super()
        initFields_GDSwtPointer_GDSwtPointer_Anon_updateCursor_1()
            _display = display
            _show = show
            _jouter = jouter
        }
        

        run() {
            _jouter.updateShells(_display, _show)
        }
}

class GDSwtPointer_GDSwtPointer_Anon_hiddenCursor_1 is Listener {
  javaClassName { "org.allbinary.game.init.GDSwtPointer_GDSwtPointer_Anon_hiddenCursor_1" }

  hidden { _hidden }
  hidden=(value) { _hidden = value }

  initZeroes_GDSwtPointer_GDSwtPointer_Anon_hiddenCursor_1() {
    _hidden = null
  }
  initFields_GDSwtPointer_GDSwtPointer_Anon_hiddenCursor_1() {
            
  }
        
        construct new(hidden) {
    initZeroes_GDSwtPointer_GDSwtPointer_Anon_hiddenCursor_1()
            super()
            initFields_GDSwtPointer_GDSwtPointer_Anon_hiddenCursor_1()
            _hidden = hidden
        }
        

        handleEvent(event) {
            _hidden.dispose()
        }
}

