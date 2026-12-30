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

@:allow(org.allbinary.game.init) class GDSwtPointer extends GDPointer {
    private var tracking : Bool = false;
    public override function watchButtons() : Void {
        final display : Display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new GDSwtPointer_Anon_watchButtons_1(display, this));
    }

    public override function updateCursor(show : Bool) : Void {
        final display : Display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new GDSwtPointer_Anon_updateCursor_1(show, display));
    }

    public function new() {
        super();
    }
}

