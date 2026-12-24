package org.allbinary.game.init;

import org.allbinary.game.layout.GDPointer;
import org.eclipse.swt.SWT;
import org.eclipse.swt.graphics.Cursor;
import org.eclipse.swt.graphics.ImageData;
import org.eclipse.swt.graphics.PaletteData;
import org.eclipse.swt.widgets.Display;
import org.eclipse.swt.widgets.Shell;

public final class GDSwtPointer extends GDPointer {
    private boolean tracking;

    @Override
    public void watchButtons() {
        final Display display = Display.getDefault();
        if (display.isDisposed()) { return; }
        display.asyncExec(() -> {
            if (this.tracking || display.isDisposed()) { return; }
            this.tracking = true;
            // MicroEmulator forwards only pointer coordinates. Capture the originating
            // SWT button before the mouse listener queues the game gesture.
            display.addFilter(SWT.MouseDown, event -> this.recordButton(event.button));
        });
    }

    @Override
    protected void updateCursor(final boolean show) {
        final Display display = Display.getDefault();
        if (display.isDisposed()) { return; }
        display.asyncExec(() -> {
            for (final Shell shell : display.getShells()) {
                if (shell.isDisposed() || shell.getParent() != null) { continue; }
                final String key = GDSwtPointer.class.getName();
                if (show) {
                    if (shell.getData(key) instanceof Cursor) {
                        shell.setCursor((Cursor)shell.getData(key + ".original"));
                    }
                } else {
                    if (!(shell.getData(key) instanceof Cursor)) {
                        final ImageData image = new ImageData(16,16,24,new PaletteData(0xff0000,0xff00,0xff));
                        image.alphaData = new byte[256];
                        final Cursor hidden = new Cursor(display,image,0,0);
                        shell.setData(key,hidden);
                        shell.addListener(SWT.Dispose,event -> hidden.dispose());
                    }
                    if (shell.getCursor() != shell.getData(key)) {
                        shell.setData(key + ".original",shell.getCursor());
                        shell.setCursor((Cursor)shell.getData(key));
                    }
                }
            }
        });
    }
}
