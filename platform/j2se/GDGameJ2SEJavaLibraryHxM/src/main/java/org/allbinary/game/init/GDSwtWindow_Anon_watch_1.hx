// Generated Code Do Not Modify
package org.allbinary.game.init;

import org.allbinary.game.canvas.GDProjectEditor;
import org.allbinary.game.layout.GDWindow;
import org.eclipse.swt.SWT;
import org.eclipse.swt.widgets.Display;
import org.eclipse.swt.widgets.Event;
import org.eclipse.swt.widgets.Listener;
import org.eclipse.swt.widgets.Shell;

@:allow(org.allbinary.game.init) class GDSwtWindow_Anon_watch_1 implements Listener {
    public function new() {
    }

    public function handleEvent(event : Event) : Void {
        if (!(Std.isOfType(event.widget, Shell))) {
            return;
        }
        final shell : Shell = (cast event.widget : Shell);
        if (shell.getParent() != null || GDProjectEditor.getInstance().mayClose()) {
            return;
        }
        event.doit = false;
        event.type = SWT.None;
        if (shell.getMinimized()) {
            shell.setMinimized(false);
        }
        shell.setActive();
    }

}

