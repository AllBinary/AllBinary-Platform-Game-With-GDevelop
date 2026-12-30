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

@:allow(org.allbinary.game.init) class GDSwtPointer_Anon_updateCursor_1_0z1ja3i implements Listener {
    public var hidden : Cursor;
    public function new(hidden : Cursor) {
        this.hidden = hidden;
    }

    public function handleEvent(event : Event) : Void {
        hidden.dispose();
    }

}

