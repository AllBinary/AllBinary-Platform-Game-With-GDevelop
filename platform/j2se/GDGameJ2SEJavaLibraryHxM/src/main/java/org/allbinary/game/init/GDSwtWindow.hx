// Generated Code Do Not Modify
package org.allbinary.game.init;

import org.allbinary.game.canvas.GDProjectEditor;
import org.allbinary.game.layout.GDWindow;
import org.eclipse.swt.SWT;
import org.eclipse.swt.widgets.Display;
import org.eclipse.swt.widgets.Event;
import org.eclipse.swt.widgets.Listener;
import org.eclipse.swt.widgets.Shell;

@:allow(org.allbinary.game.init) class GDSwtWindow extends GDWindow {
    private var isWatching : Bool = false;
    public override function watchClose() : Void {
        final display : Display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new GDSwtWindow_Anon_watchClose_1(display, this));
    }

    private function watch(display : Display) : Void {
        if (this.isWatching || display.isDisposed()) {
            return;
        }
        this.isWatching = true;
        display.addFilter(SWT.Close, new GDSwtWindow_Anon_watch_1());
    }

    public override function close() : Void {
        final display : Display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new GDSwtWindow_Anon_close_1(display));
    }

    private static function closeShells(display : Display) : Void {
        if (display.isDisposed()) {
            return;
        }
        final shells : haxe.ds.Vector<Shell> = display.getShells();
        for (index in 0...shells.length) {
            if (!shells[index].isDisposed() && jre.lang.JavaNumber.promoted(shells[index].getParent() == null)) {
                shells[index].dispose();
            }
        }
    }

    public function new() {
        super();
    }
}

