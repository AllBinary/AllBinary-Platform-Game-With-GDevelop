// Generated Code Do Not Modify
package org.allbinary.game.init;

import org.allbinary.game.canvas.GDTextInputFocus;
import org.allbinary.game.layout.GDClipboard;
import org.eclipse.swt.SWT;
import org.eclipse.swt.dnd.Clipboard;
import org.eclipse.swt.dnd.TextTransfer;
import org.eclipse.swt.dnd.Transfer;
import org.eclipse.swt.widgets.Display;
import org.eclipse.swt.widgets.Event;
import org.eclipse.swt.widgets.Listener;

@:allow(org.allbinary.game.init) class GDSwtClipboard_Anon_watch_1 implements Listener {
    public var display : Display;
    public function new(display : Display) {
        this.display = display;
    }

    public function handleEvent(event : Event) : Void {
        if (GDSwtClipboard.isTaken(display, event)) {
            event.type = SWT.None;
            event.doit = false;
        }
    }

}

