// Generated Code Do Not Modify
package org.allbinary.game.init;

import org.allbinary.game.canvas.GDProjectEditor;
import org.allbinary.game.layout.GDWindow;
import org.eclipse.swt.SWT;
import org.eclipse.swt.widgets.Display;
import org.eclipse.swt.widgets.Event;
import org.eclipse.swt.widgets.Listener;
import org.eclipse.swt.widgets.Shell;

@:allow(org.allbinary.game.init) class GDSwtWindow_Anon_watchClose_1 implements Runnable {
    public var display : Display;
    public var jouter : GDSwtWindow;
    public function new(display : Display, jouter : GDSwtWindow) {
        this.display = display;
        this.jouter = jouter;
    }

    public function run() : Void {
        jouter.watch(display);
    }

}

