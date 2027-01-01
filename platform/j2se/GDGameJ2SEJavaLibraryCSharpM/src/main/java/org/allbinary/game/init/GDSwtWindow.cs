// Generated Code Do Not Modify

using System;
using System.Linq;
using GDProjectEditor = org.allbinary.game.canvas.GDProjectEditor;
using GDWindow = org.allbinary.game.layout.GDWindow;
using SWT = org.eclipse.swt.SWT;
using Display = org.eclipse.swt.widgets.Display;
using Event = org.eclipse.swt.widgets.Event;
using Listener = org.eclipse.swt.widgets.Listener;
using Shell = org.eclipse.swt.widgets.Shell;

namespace org.allbinary.game.init;

public class GDSwtWindow : GDWindow
{
    private bool isWatching = false;
    public override void watchClose()
    {
        Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new __SwtClosure_N65933((__swtSelf_N65933) => {
                this.watch(display);
            }));
    }

    private void watch(Display display)
    {
        if (this.isWatching || display.isDisposed()) {
            return;
        }
        this.isWatching = true;
        display.addFilter(SWT.Close, new __SwtClosure_N66160((__swtSelf_N66160, @event) => {
                if (!(@event.widget is Shell)) {
                    return;
                }
                Shell shell = ((Shell) @event.widget);
                if (shell.getParent() != null || GDProjectEditor.getInstance().mayClose()) {
                    return;
                }
                @event.doit = false;
                @event.type = SWT.None;
                if (shell.getMinimized()) {
                    shell.setMinimized(false);
                }
                shell.setActive();
            }));
    }

    public override void close()
    {
        Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new __SwtClosure_N66725((__swtSelf_N66725) => {
                GDSwtWindow.closeShells(display);
            }));
    }

    private static void closeShells(Display display)
    {
        if (display.isDisposed()) {
            return;
        }
        Shell[] shells = display.getShells();
        for (int index = 0; index < shells.Length; index++) {
            if (!shells[index].isDisposed() && shells[index].getParent() == null) {
                shells[index].dispose();
            }
        }
    }

    private sealed class __SwtClosure_N65933 : global::java.lang.Runnable
    {
        private readonly global::System.Action<__SwtClosure_N65933> callback1;

        public __SwtClosure_N65933(global::System.Action<__SwtClosure_N65933> callback1)
        {
            this.callback1 = callback1;
        }

        public void run() => callback1(this);
    }

    private sealed class __SwtClosure_N66160 : Listener
    {
        private readonly global::System.Action<__SwtClosure_N66160, Event> callback1;

        public __SwtClosure_N66160(global::System.Action<__SwtClosure_N66160, Event> callback1)
        {
            this.callback1 = callback1;
        }

        public void handleEvent(Event @event) => callback1(this, @event);
    }

    private sealed class __SwtClosure_N66725 : global::java.lang.Runnable
    {
        private readonly global::System.Action<__SwtClosure_N66725> callback1;

        public __SwtClosure_N66725(global::System.Action<__SwtClosure_N66725> callback1)
        {
            this.callback1 = callback1;
        }

        public void run() => callback1(this);
    }

}

