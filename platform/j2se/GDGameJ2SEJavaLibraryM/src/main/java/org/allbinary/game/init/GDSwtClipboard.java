package org.allbinary.game.init;

import org.allbinary.game.canvas.GDTextInputFocus;
import org.allbinary.game.layout.GDClipboard;
import org.eclipse.swt.SWT;
import org.eclipse.swt.dnd.Clipboard;
import org.eclipse.swt.dnd.TextTransfer;
import org.eclipse.swt.widgets.Display;
import org.eclipse.swt.widgets.Event;
import org.eclipse.swt.widgets.Listener;

public final class GDSwtClipboard extends GDClipboard {
    private boolean isWatching;

    @Override
    public void watchPaste() {
        final Display display = Display.getDefault();
        if (display.isDisposed()) { return; }
        display.asyncExec(new Runnable() {
            @Override
            public void run() {
                GDSwtClipboard.this.watch(display);
            }
        });
    }

    private void watch(final Display display) {
        if (this.isWatching || display.isDisposed()) { return; }
        this.isWatching = true;
        display.addFilter(SWT.KeyDown, new Listener() {
            @Override
            public void handleEvent(final Event event) {
                if (GDSwtClipboard.isPaste(event) && GDSwtClipboard.paste(display)) {
                    // The key itself must not reach the text input.
                    event.type = SWT.None;
                    event.doit = false;
                }
            }
        });
    }

    private static boolean isPaste(final Event event) {
        final int keys = event.stateMask & SWT.MODIFIER_MASK;
        return keys == SWT.MOD1 && event.keyCode == 'v' || keys == SWT.SHIFT && event.keyCode == SWT.INSERT;
    }

    private static boolean paste(final Display display) {
        final Clipboard clipboard = new Clipboard(display);
        try {
            final Object text = clipboard.getContents(TextTransfer.getInstance());
            return text != null && GDTextInputFocus.getInstance().paste(text.toString());
        } finally {
            clipboard.dispose();
        }
    }
}
