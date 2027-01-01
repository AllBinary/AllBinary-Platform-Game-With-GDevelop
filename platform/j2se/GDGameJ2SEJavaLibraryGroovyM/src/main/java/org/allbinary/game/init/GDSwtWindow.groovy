/* Generated Code Do Not Modify */
package org.allbinary.game.init;

import org.allbinary.game.canvas.GDProjectEditor;
import org.allbinary.game.layout.GDWindow;
import org.eclipse.swt.SWT;
import org.eclipse.swt.widgets.Display;
import org.eclipse.swt.widgets.Event;
import org.eclipse.swt.widgets.Listener;
import org.eclipse.swt.widgets.Shell;

@groovy.transform.CompileStatic
public final class GDSwtWindow extends GDWindow {
    private boolean isWatching;

    @Override
    public void watchClose() {
        final Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new Runnable() {
                @Override
                public void run() {
                    GDSwtWindow.this.watch(display);
                }

            });
    }

    private void watch(final Display display) {
        if (this.isWatching || display.isDisposed()) {
            return;
        }
        this.@isWatching = true;
        display.addFilter(SWT.Close, new Listener() {
                @Override
                public void handleEvent(final Event event) {
                    if (!(event.@widget instanceof Shell)) {
                        return;
                    }
                    final Shell shell = ((Shell) event.@widget);
                    if (shell.getParent() != null || GDProjectEditor.getInstance().mayClose()) {
                        return;
                    }
                    event.@doit = false;
                    // The other listeners of the window end the program without a look at doit.
                    event.@type = SWT.None;
                    // The question is in the window, so the user has to see it.
                    if (shell.getMinimized()) {
                        shell.setMinimized(false);
                    }
                    shell.setActive();
                }

            });
    }

    @Override
    public void close() {
        final Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new Runnable() {
                @Override
                public void run() {
                    GDSwtWindow.closeShells(display);
                }

            });
    }

    private static void closeShells(final Display display) {
        if (display.isDisposed()) {
            return;
        }
        final Shell[] shells = display.getShells();
        for (int index = 0; index < shells.length; index++) {
            if (!shells[index].isDisposed() && shells[index].getParent() == null) {
                shells[index].dispose();
            }
        }
    }

}


