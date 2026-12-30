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

@:allow(org.allbinary.game.init) class GDSwtPointer_Anon_updateCursor_1 implements Runnable {
    public var show : Bool;
    public var display : Display;
    public function new(show : Bool, display : Display) {
        this.show = show;
        this.display = display;
    }

    public function run() : Void {
        for (jforeachN65975 in jre.lang.JavaIterable.of(display.getShells())) {
            var shell : Shell = jforeachN65975;
            if (shell.isDisposed() || shell.getParent() != null) {
                continue;
            }
            final key : String = std.Type.getClassName(GDSwtPointer);
            if (show) {
                if (Std.isOfType(shell.getData(key), Cursor)) {
                    shell.setCursor((cast shell.getData(key + ".original") : Cursor));
                }
            } else {
                if (!(Std.isOfType(shell.getData(key), Cursor))) {
                    final image : ImageData = new ImageData(16, 16, 24, new PaletteData(0xff0000, 0xff00, 0xff));
                    image.alphaData = haxe.ds.Vector.fromArrayCopy([for (index in 0...256) 0]);
                    final hidden : Cursor = new Cursor(display, image, 0, 0);
                    shell.setData(key, hidden);
                    shell.addListener(SWT.Dispose, new GDSwtPointer_Anon_updateCursor_1_0z1ja3i(hidden));
                }
                if (shell.getCursor() != shell.getData(key)) {
                    shell.setData(key + ".original", shell.getCursor());
                    shell.setCursor((cast shell.getData(key) : Cursor));
                }
            }
        }
    }

}

