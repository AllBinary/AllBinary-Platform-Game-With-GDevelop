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

@:allow(org.allbinary.game.init) class GDSwtClipboard extends GDClipboard {
    private var isWatching : Bool = false;
    public override function watchPaste() : Void {
        final display : Display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new GDSwtClipboard_Anon_watchPaste_1(display, this));
    }

    private function watch(display : Display) : Void {
        if (this.isWatching || display.isDisposed()) {
            return;
        }
        this.isWatching = true;
        display.addFilter(SWT.KeyDown, new GDSwtClipboard_Anon_watch_1(display));
    }

    private static function isTaken(display : Display, event : Event) : Bool {
        final keys : Int = event.stateMask & SWT.MODIFIER_MASK;
        final isControl : Bool = jre.lang.JavaNumber.promoted(keys == SWT.MOD1) || keys == (SWT.MOD1 | SWT.SHIFT);
        if (jre.lang.JavaNumber.promoted(keys == SWT.MOD1) && jre.lang.JavaNumber.promoted(event.keyCode == "v".code) || jre.lang.JavaNumber.promoted(keys == SWT.SHIFT) && jre.lang.JavaNumber.promoted(event.keyCode == SWT.INSERT)) {
            return GDSwtClipboard.paste(display);
        }
        if (jre.lang.JavaNumber.promoted(keys == SWT.MOD1) && (jre.lang.JavaNumber.promoted(event.keyCode == "c".code) || jre.lang.JavaNumber.promoted(event.keyCode == "x".code))) {
            final text : String = GDTextInputFocus.getInstance().copy(jre.lang.JavaNumber.promoted(event.keyCode == "x".code));
            if (text.length > 0) {
                GDSwtClipboard.copy(display, text);
                return true;
            }
        }
        final typed : Int = (isControl && event.keyCode > 31 && event.keyCode < 127 ? ((jre.lang.JavaNumber.toInt(event.keyCode)) & 0xFFFF) : event.character);
        return GDTextInputFocus.getInstance().key(GDSwtClipboard.key(event.keyCode), (typed < 32 || typed == 127 ? 0 : typed), (keys & SWT.SHIFT) != 0, isControl);
    }

    private static function key(code : Int) : Int {
        if (jre.lang.JavaNumber.promoted(code == SWT.BS)) {
            return GDTextInputFocus.KEY_BACKSPACE;
        }
        if (jre.lang.JavaNumber.promoted(code == SWT.DEL)) {
            return GDTextInputFocus.KEY_DELETE;
        }
        if (jre.lang.JavaNumber.promoted(code == SWT.ARROW_LEFT)) {
            return GDTextInputFocus.KEY_LEFT;
        }
        if (jre.lang.JavaNumber.promoted(code == SWT.ARROW_RIGHT)) {
            return GDTextInputFocus.KEY_RIGHT;
        }
        if (jre.lang.JavaNumber.promoted(code == SWT.HOME)) {
            return GDTextInputFocus.KEY_HOME;
        }
        if (jre.lang.JavaNumber.promoted(code == SWT.END)) {
            return GDTextInputFocus.KEY_END;
        }
        if (jre.lang.JavaNumber.promoted(code == SWT.CR) || jre.lang.JavaNumber.promoted(code == SWT.KEYPAD_CR)) {
            return GDTextInputFocus.KEY_ENTER;
        }
        return (jre.lang.JavaNumber.promoted(code == SWT.ESC) ? GDTextInputFocus.KEY_ESCAPE : GDTextInputFocus.KEY_NONE);
    }

    private static function copy(display : Display, text : String) : Void {
        final clipboard : Clipboard = new Clipboard(display);
        var jfin_N67901 : Int = 0; var jfinExc_N67901 : Dynamic = null;
        do {
            try {
            {
            clipboard.setContents(haxe.ds.Vector.fromArrayCopy(([text] : Array<Any>)), haxe.ds.Vector.fromArrayCopy(([TextTransfer.getInstance()] : Array<Transfer>)));
        }
            } catch (jfinx_N67901 : Dynamic) { jfin_N67901 = 1; jfinExc_N67901 = jfinx_N67901; }
        } while (false);
        {
            clipboard.dispose();
        }
        if (jfin_N67901 == 1) throw jfinExc_N67901;
    }

    private static function paste(display : Display) : Bool {
        final clipboard : Clipboard = new Clipboard(display);
        var jfin_N68173 : Int = 0; var jfinExc_N68173 : Dynamic = null; var jfinRet_N68173 : Bool = false;
        do {
            try {
            {
            final text : Any = clipboard.getContents(TextTransfer.getInstance());
            { jfinRet_N68173 = GDTextInputFocus.getInstance().paste((text == null ? "" : Std.string(text))); jfin_N68173 = 2; break; }
        }
            } catch (jfinx_N68173 : Dynamic) { jfin_N68173 = 1; jfinExc_N68173 = jfinx_N68173; }
        } while (false);
        {
            clipboard.dispose();
        }
        if (jfin_N68173 == 1) throw jfinExc_N68173;
        return jfinRet_N68173;
    }

    public function new() {
        super();
    }
}

