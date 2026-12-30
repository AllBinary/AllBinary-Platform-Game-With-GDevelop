// Generated Code Do Not Modify
package org.allbinary.game.init;

import org.allbinary.game.layout.GDPointer;
import org.eclipse.swt.SWT;
import org.eclipse.swt.graphics.Cursor;
import org.eclipse.swt.graphics.ImageData;
import org.eclipse.swt.graphics.PaletteData;
import org.eclipse.swt.widgets.Display;
import org.eclipse.swt.widgets.Shell;
import org.eclipse.swt.widgets.Listener;
import org.eclipse.swt.widgets.Event;

@:allow(org.allbinary.game.init) class GDSwtPointer_Anon_watchButtons_1 implements Runnable {
    public var display : Display;
    public var jouter : GDSwtPointer;
    public function new(display : Display, jouter : GDSwtPointer) {
        this.display = display;
        this.jouter = jouter;
    }

    public function run() : Void {
        if (jouter.tracking || display.isDisposed()) {
            return;
        }
        jouter.tracking = true;
        display.addFilter(SWT.MouseDown, new GDSwtPointer_Anon_watchButtons_1_1361ev3(this));
    }

}

