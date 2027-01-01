// Generated Code Do Not Modify

using System;
using System.Linq;
using GDPointer = org.allbinary.game.layout.GDPointer;
using SWT = org.eclipse.swt.SWT;
using Cursor = org.eclipse.swt.graphics.Cursor;
using ImageData = org.eclipse.swt.graphics.ImageData;
using PaletteData = org.eclipse.swt.graphics.PaletteData;
using Display = org.eclipse.swt.widgets.Display;
using Event = org.eclipse.swt.widgets.Event;
using Listener = org.eclipse.swt.widgets.Listener;
using Shell = org.eclipse.swt.widgets.Shell;

namespace org.allbinary.game.init;

public class GDSwtPointer : GDPointer
{
    private bool tracking = false;
    public override void watchButtons()
    {
        Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new __SwtClosure_N65993((__swtSelf_N65993) => {
                this.track(display);
            }));
    }

    private void track(Display display)
    {
        if (this.tracking || display.isDisposed()) {
            return;
        }
        this.tracking = true;
        display.addFilter(SWT.MouseDown, new __SwtClosure_N66220((__swtSelf_N66220, @event) => {
                this.recordButton(@event.button);
            }));
    }

    public override void updateCursor(bool show)
    {
        Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new __SwtClosure_N66496((__swtSelf_N66496) => {
                this.updateShells(display, show);
            }));
    }

    private void updateShells(Display display, bool show)
    {
        string key = typeof(GDSwtPointer).getName();
        foreach (Shell shell in display.getShells()) {
            if (shell.isDisposed() || shell.getParent() != null) {
                continue;
            }
            if (show) {
                if (shell.getData(key) is Cursor) {
                    shell.setCursor(((Cursor) shell.getData(JavaText.of(key) + ".original")));
                }
            } else {
                if (!(shell.getData(key) is Cursor)) {
                    shell.setData(key, this.hiddenCursor(display, shell));
                }
                if (shell.getCursor() != shell.getData(key)) {
                    shell.setData(JavaText.of(key) + ".original", shell.getCursor());
                    shell.setCursor(((Cursor) shell.getData(key)));
                }
            }
        }
    }

    private Cursor hiddenCursor(Display display, Shell shell)
    {
        ImageData image = new ImageData(16, 16, 24, new PaletteData(0xff0000, 0xff00, 0xff));
        image.alphaData = new sbyte[256];
        Cursor hidden = new Cursor(display, image, 0, 0);
        shell.addListener(SWT.Dispose, new __SwtClosure_N67575((__swtSelf_N67575, @event) => {
                hidden.dispose();
            }));
        return hidden;
    }

    private sealed class __SwtClosure_N65993 : global::java.lang.Runnable
    {
        private readonly global::System.Action<__SwtClosure_N65993> callback1;

        public __SwtClosure_N65993(global::System.Action<__SwtClosure_N65993> callback1)
        {
            this.callback1 = callback1;
        }

        public void run() => callback1(this);
    }

    private sealed class __SwtClosure_N66220 : Listener
    {
        private readonly global::System.Action<__SwtClosure_N66220, Event> callback1;

        public __SwtClosure_N66220(global::System.Action<__SwtClosure_N66220, Event> callback1)
        {
            this.callback1 = callback1;
        }

        public void handleEvent(Event @event) => callback1(this, @event);
    }

    private sealed class __SwtClosure_N66496 : global::java.lang.Runnable
    {
        private readonly global::System.Action<__SwtClosure_N66496> callback1;

        public __SwtClosure_N66496(global::System.Action<__SwtClosure_N66496> callback1)
        {
            this.callback1 = callback1;
        }

        public void run() => callback1(this);
    }

    private sealed class __SwtClosure_N67575 : Listener
    {
        private readonly global::System.Action<__SwtClosure_N67575, Event> callback1;

        public __SwtClosure_N67575(global::System.Action<__SwtClosure_N67575, Event> callback1)
        {
            this.callback1 = callback1;
        }

        public void handleEvent(Event @event) => callback1(this, @event);
    }

}

