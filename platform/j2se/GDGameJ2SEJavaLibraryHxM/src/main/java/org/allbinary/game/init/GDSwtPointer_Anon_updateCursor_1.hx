// Generated Code Do Not Modify
package org.allbinary.game.init;

import org.allbinary.game.layout.GDPointer;
import org.eclipse.swt.SWT;
import org.eclipse.swt.graphics.Cursor;
import org.eclipse.swt.graphics.ImageData;
import org.eclipse.swt.graphics.PaletteData;
import org.eclipse.swt.widgets.Display;
import org.eclipse.swt.widgets.Event;
import org.eclipse.swt.widgets.Listener;
import org.eclipse.swt.widgets.Shell;

@:allow(org.allbinary.game.init) class GDSwtPointer_Anon_updateCursor_1 implements Runnable {
    public var display : Display;
    public var show : Bool;
    public var jouter : GDSwtPointer;
    public function new(display : Display, show : Bool, jouter : GDSwtPointer) {
        this.display = display;
        this.show = show;
        this.jouter = jouter;
    }

    public function run() : Void {
        jouter.updateShells(display, show);
    }

}

