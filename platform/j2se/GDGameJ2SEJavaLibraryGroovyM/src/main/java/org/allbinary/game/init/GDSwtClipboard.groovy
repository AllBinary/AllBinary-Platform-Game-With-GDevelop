/* Generated Code Do Not Modify */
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

@groovy.transform.CompileStatic
public final class GDSwtClipboard extends GDClipboard {
    private boolean isWatching;

    @Override
    public void watchPaste() {
        final Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new Runnable() {
                @Override
                public void run() {
                    GDSwtClipboard.this.watch(display);
                }

            });
    }

    private void watch(final Display display) {
        if (this.isWatching || display.isDisposed()) {
            return;
        }
        this.@isWatching = true;
        display.addFilter(SWT.KeyDown, new Listener() {
                @Override
                public void handleEvent(final Event event) {
                    if (GDSwtClipboard.isTaken(display, event)) {
                        // The key itself must not reach the game too.
                        event.@type = SWT.None;
                        event.@doit = false;
                    }
                }

            });
    }

    private static boolean isTaken(final Display display, final Event event) {
        final int keys = event.@stateMask & SWT.MODIFIER_MASK;
        final boolean isControl = keys == SWT.MOD1 || keys == (SWT.MOD1 | SWT.SHIFT);
        if (keys == SWT.MOD1 && event.@keyCode == ((int) ('v' as char)) || keys == SWT.SHIFT && event.@keyCode == SWT.INSERT) {
            return GDSwtClipboard.paste(display);
        }
        if (keys == SWT.MOD1 && (event.@keyCode == ((int) ('c' as char)) || event.@keyCode == ((int) ('x' as char)))) {
            final String text = GDTextInputFocus.getInstance().copy(event.@keyCode == ((int) ('x' as char)));
            if (text.length() > 0) {
                GDSwtClipboard.copy(display, text);
                return true;
            }
        }
        // With Ctrl the character is a control code, so the letter of the key is given.
        final char typed = ((char) (isControl && event.@keyCode > 31 && event.@keyCode < 127 ? ((char) event.@keyCode) : event.@character));
        return GDTextInputFocus.getInstance().key(GDSwtClipboard.key(event.@keyCode), ((int) typed) < 32 || ((int) typed) == 127 ? ((char) 0) : typed, (keys & SWT.SHIFT) != 0, isControl);
    }

    private static int key(final int code) {
        if (code == ((int) SWT.BS)) {
            return GDTextInputFocus.KEY_BACKSPACE;
        }
        if (code == ((int) SWT.DEL)) {
            return GDTextInputFocus.KEY_DELETE;
        }
        if (code == SWT.ARROW_LEFT) {
            return GDTextInputFocus.KEY_LEFT;
        }
        if (code == SWT.ARROW_RIGHT) {
            return GDTextInputFocus.KEY_RIGHT;
        }
        if (code == SWT.HOME) {
            return GDTextInputFocus.KEY_HOME;
        }
        if (code == SWT.END) {
            return GDTextInputFocus.KEY_END;
        }
        if (code == ((int) SWT.CR) || code == SWT.KEYPAD_CR) {
            return GDTextInputFocus.KEY_ENTER;
        }
        return code == ((int) SWT.ESC) ? GDTextInputFocus.KEY_ESCAPE : GDTextInputFocus.KEY_NONE;
    }

    private static void copy(final Display display, final String text) {
        final Clipboard clipboard = new Clipboard(display);
        try {
            clipboard.setContents(new Object[] {text}, new Transfer[] {TextTransfer.getInstance()});
        } finally {
            clipboard.dispose();
        }
    }

    private static boolean paste(final Display display) {
        final Clipboard clipboard = new Clipboard(display);
        try {
            final Object text = clipboard.getContents(TextTransfer.getInstance());
            // Without text the editor can still paste what was copied in its tree.
            return GDTextInputFocus.getInstance().paste(text == null ? '' : text.toString());
        } finally {
            clipboard.dispose();
        }
    }

}


