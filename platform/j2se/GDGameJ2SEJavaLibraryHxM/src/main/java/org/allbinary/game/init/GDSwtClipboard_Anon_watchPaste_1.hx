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

@:allow(org.allbinary.game.init) class GDSwtClipboard_Anon_watchPaste_1 implements Runnable {
    public var display : Display;
    public var jouter : GDSwtClipboard;
    public function new(display : Display, jouter : GDSwtClipboard) {
        this.display = display;
        this.jouter = jouter;
    }

    public function run() : Void {
        jouter.watch(display);
    }

}

