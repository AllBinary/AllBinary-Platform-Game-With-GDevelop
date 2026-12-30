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

@:allow(org.allbinary.game.init) class GDSwtPointer_Anon_watchButtons_1_1361ev3 implements Listener {
    public var jouter : GDSwtPointer_Anon_watchButtons_1;
    public function new(jouter : GDSwtPointer_Anon_watchButtons_1) {
        this.jouter = jouter;
    }

    public function handleEvent(event : Event) : Void {
        jouter.jouter.recordButton(event.button);
    }

}

