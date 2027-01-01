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

@:allow(org.allbinary.game.init) class GDSwtPointer extends GDPointer {
    private var tracking : Bool = false;
    public override function watchButtons() : Void {
        final display : Display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new GDSwtPointer_Anon_watchButtons_1(display, this));
    }

    private function track(display : Display) : Void {
        if (this.tracking || display.isDisposed()) {
            return;
        }
        this.tracking = true;
        display.addFilter(SWT.MouseDown, new GDSwtPointer_Anon_track_1(this));
    }

    public override function updateCursor(show : Bool) : Void {
        final display : Display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new GDSwtPointer_Anon_updateCursor_1(display, show, this));
    }

    private function updateShells(display : Display, show : Bool) : Void {
        final key : String = std.Type.getClassName(GDSwtPointer);
        for (jforeachN66469 in jre.lang.JavaIterable.of(display.getShells())) {
            var shell : Shell = jforeachN66469;
            if (shell.isDisposed() || shell.getParent() != null) {
                continue;
            }
            if (show) {
                if (Std.isOfType(shell.getData(key), Cursor)) {
                    shell.setCursor((cast shell.getData(key + ".original") : Cursor));
                }
            } else {
                if (!(Std.isOfType(shell.getData(key), Cursor))) {
                    shell.setData(key, this.hiddenCursor(display, shell));
                }
                if (shell.getCursor() != shell.getData(key)) {
                    shell.setData(key + ".original", shell.getCursor());
                    shell.setCursor((cast shell.getData(key) : Cursor));
                }
            }
        }
    }

    private function hiddenCursor(display : Display, shell : Shell) : Cursor {
        final image : ImageData = new ImageData(16, 16, 24, new PaletteData(0xff0000, 0xff00, 0xff));
        image.alphaData = haxe.ds.Vector.fromArrayCopy([for (index in 0...256) 0]);
        final hidden : Cursor = new Cursor(display, image, 0, 0);
        shell.addListener(SWT.Dispose, new GDSwtPointer_Anon_hiddenCursor_1(hidden));
        return hidden;
    }

    public function new() {
        super();
    }
}

