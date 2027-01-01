// Generated Code Do Not Modify
// package org.allbinary.game.init

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/game/layout/GDWindow" for GDWindow

class GDSwtWindow is GDWindow {
  javaClassName { "org.allbinary.game.init.GDSwtWindow" }

  static instance { GDWindow.instance }
  static instance=(v) { GDWindow.instance = v }
  isWatching { _isWatching }
  isWatching=(value) { _isWatching = value }

  initZeroes_GDSwtWindow() {
    _isWatching = false
  }
  initFields_GDSwtWindow() {
        
  }

  construct new() {
    initZeroes_GDSwtWindow()
    super()
    initFields_GDSwtWindow()
  }
    

    watchClose() {
        var display = Display.getDefault()
        if (display.isDisposed()) {
            return
        }
        display.asyncExec(GDSwtWindow_GDSwtWindow_Anon_watchClose_1.new(display, this))
    }
    

    watch(display) {
        if ((_isWatching || display.isDisposed())) {
            return
        }
        _isWatching = true
        display.addFilter(SWT.Close, GDSwtWindow_GDSwtWindow_Anon_watch_1.new())
    }
    

    close() {
        var display = Display.getDefault()
        if (display.isDisposed()) {
            return
        }
        display.asyncExec(GDSwtWindow_GDSwtWindow_Anon_close_1.new(display))
    }
    

    static closeShells(display) {
        if (display.isDisposed()) {
            return
        }
        var shells = display.getShells()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < shells.count))) break
            if ((!shells[index].isDisposed() && (shells[index].getParent() == null))) {
                shells[index].dispose()
            }
            }
        }
    }
}

import "../../../../org/allbinary/game/canvas/GDProjectEditor" for GDProjectEditor
import "../../../../org/eclipse/swt/SWT" for SWT
import "../../../../org/eclipse/swt/widgets/Display" for Display
import "../../../../org/eclipse/swt/widgets/Listener" for Listener
import "../../../../org/eclipse/swt/widgets/Shell" for Shell

class GDSwtWindow_GDSwtWindow_Anon_watchClose_1 is JObject {
  javaClassName { "org.allbinary.game.init.GDSwtWindow_GDSwtWindow_Anon_watchClose_1" }

  display { _display }
  display=(value) { _display = value }
  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GDSwtWindow_GDSwtWindow_Anon_watchClose_1() {
    _display = null
    _jouter = null
  }
  initFields_GDSwtWindow_GDSwtWindow_Anon_watchClose_1() {
            
            
  }
        
        construct new(display, jouter) {
    initZeroes_GDSwtWindow_GDSwtWindow_Anon_watchClose_1()
        super()
        initFields_GDSwtWindow_GDSwtWindow_Anon_watchClose_1()
            _display = display
            _jouter = jouter
        }
        

        run() {
            _jouter.watch(_display)
        }
}

class GDSwtWindow_GDSwtWindow_Anon_watch_1 is Listener {
  javaClassName { "org.allbinary.game.init.GDSwtWindow_GDSwtWindow_Anon_watch_1" }


  initZeroes_GDSwtWindow_GDSwtWindow_Anon_watch_1() {
  }
  initFields_GDSwtWindow_GDSwtWindow_Anon_watch_1() {
  }
        
        construct new() {
    initZeroes_GDSwtWindow_GDSwtWindow_Anon_watch_1()
            super()
        }
        

        handleEvent(event) {
            if (!((event.widget is Shell))) {
                return
            }
            var shell = event.widget
            if (((shell.getParent() != null) || GDProjectEditor.getInstance().mayClose())) {
                return
            }
            event.doit = false
            event.type = SWT.None
            if (shell.getMinimized()) {
                shell.setMinimized(false)
            }
            shell.setActive()
        }
}

class GDSwtWindow_GDSwtWindow_Anon_close_1 is JObject {
  javaClassName { "org.allbinary.game.init.GDSwtWindow_GDSwtWindow_Anon_close_1" }

  display { _display }
  display=(value) { _display = value }

  initZeroes_GDSwtWindow_GDSwtWindow_Anon_close_1() {
    _display = null
  }
  initFields_GDSwtWindow_GDSwtWindow_Anon_close_1() {
            
  }
        
        construct new(display) {
    initZeroes_GDSwtWindow_GDSwtWindow_Anon_close_1()
        super()
        initFields_GDSwtWindow_GDSwtWindow_Anon_close_1()
            _display = display
        }
        

        run() {
            GDSwtWindow.closeShells(_display)
        }
}

