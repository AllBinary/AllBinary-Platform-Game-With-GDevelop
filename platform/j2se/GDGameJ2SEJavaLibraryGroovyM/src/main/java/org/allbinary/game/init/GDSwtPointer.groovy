/* Generated Code Do Not Modify */
package org.allbinary.game.init;

import org.allbinary.game.layout.GDPointer;
import org.eclipse.swt.SWT;
import org.eclipse.swt.graphics.Cursor;
import org.eclipse.swt.graphics.ImageData;
import org.eclipse.swt.graphics.PaletteData;
import org.eclipse.swt.widgets.Display;
import org.eclipse.swt.widgets.Event;
import org.eclipse.swt.widgets.Listener;
import org.eclipse.swt.widgets.Shell;

@groovy.transform.CompileStatic
public final class GDSwtPointer extends GDPointer {
    private boolean tracking;

    @Override
    public void watchButtons() {
        final Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new Runnable() {
                @Override
                public void run() {
                    GDSwtPointer.this.track(display);
                }

            });
    }

    private void track(final Display display) {
        if (this.tracking || display.isDisposed()) {
            return;
        }
        this.@tracking = true;
        // SWT button before the mouse listener queues the game gesture.
        display.addFilter(SWT.MouseDown, new Listener() {
                @Override
                public void handleEvent(final Event event) {
                    GDSwtPointer.this.recordButton(event.@button);
                }

            });
    }

    @Override
    protected void updateCursor(final boolean show) {
        final Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new Runnable() {
                @Override
                public void run() {
                    GDSwtPointer.this.updateShells(display, show);
                }

            });
    }

    private void updateShells(final Display display, final boolean show) {
        final String key = GDSwtPointer.class.getName();
        for (final Shell shell : display.getShells()) {
            if (shell.isDisposed() || shell.getParent() != null) {
                continue;
            }
            if (show) {
                if (shell.getData(key) instanceof Cursor) {
                    shell.setCursor(((Cursor) shell.getData(key + '.original')));
                }
            } else {
                if (!(shell.getData(key) instanceof Cursor)) {
                    shell.setData(key, this.hiddenCursor(display, shell));
                }
                if (shell.getCursor() != shell.getData(key)) {
                    shell.setData(key + '.original', shell.getCursor());
                    shell.setCursor(((Cursor) shell.getData(key)));
                }
            }
        }
    }

    private Cursor hiddenCursor(final Display display, final Shell shell) {
        final ImageData image = new ImageData(16, 16, 24, new PaletteData(0xff0000, 0xff00, 0xff));
        image.@alphaData = new byte[256];
        final Cursor hidden = new Cursor(display, image, 0, 0);
        shell.addListener(SWT.Dispose, new Listener() {
                @Override
                public void handleEvent(final Event event) {
                    hidden.dispose();
                }

            });
        return hidden;
    }

}


