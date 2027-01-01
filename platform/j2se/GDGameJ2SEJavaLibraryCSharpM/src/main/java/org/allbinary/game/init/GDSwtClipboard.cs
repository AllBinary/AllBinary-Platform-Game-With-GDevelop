// Generated Code Do Not Modify

using System;
using System.Linq;
using GDTextInputFocus = org.allbinary.game.canvas.GDTextInputFocus;
using GDClipboard = org.allbinary.game.layout.GDClipboard;
using SWT = org.eclipse.swt.SWT;
using Clipboard = org.eclipse.swt.dnd.Clipboard;
using TextTransfer = org.eclipse.swt.dnd.TextTransfer;
using Transfer = org.eclipse.swt.dnd.Transfer;
using Display = org.eclipse.swt.widgets.Display;
using Event = org.eclipse.swt.widgets.Event;
using Listener = org.eclipse.swt.widgets.Listener;

namespace org.allbinary.game.init;

public class GDSwtClipboard : GDClipboard
{
    private bool isWatching = false;
    public override void watchPaste()
    {
        Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new __SwtClosure_N65993((__swtSelf_N65993) => {
                this.watch(display);
            }));
    }

    private void watch(Display display)
    {
        if (this.isWatching || display.isDisposed()) {
            return;
        }
        this.isWatching = true;
        display.addFilter(SWT.KeyDown, new __SwtClosure_N66220((__swtSelf_N66220, @event) => {
                if (GDSwtClipboard.isTaken(display, @event)) {
                    @event.type = SWT.None;
                    @event.doit = false;
                }
            }));
    }

    private static bool isTaken(Display display, Event @event)
    {
        int keys = @event.stateMask & SWT.MODIFIER_MASK;
        bool isControl = keys == SWT.MOD1 || keys == (SWT.MOD1 | SWT.SHIFT);
        if (keys == SWT.MOD1 && @event.keyCode == 'v' || keys == SWT.SHIFT && @event.keyCode == SWT.INSERT) {
            return GDSwtClipboard.paste(display);
        }
        if (keys == SWT.MOD1 && (@event.keyCode == 'c' || @event.keyCode == 'x')) {
            string text = GDTextInputFocus.getInstance().copy(@event.keyCode == 'x');
            if (text.Length > 0) {
                GDSwtClipboard.copy(display, text);
                return true;
            }
        }
        char typed = (isControl && @event.keyCode > 31 && @event.keyCode < 127 ? ((char) @event.keyCode) : @event.character);
        return GDTextInputFocus.getInstance().key(GDSwtClipboard.key(@event.keyCode), (typed < 32 || typed == 127 ? unchecked(((char) 0)) : typed), (keys & SWT.SHIFT) != 0, isControl);
    }

    private static int key(int code)
    {
        if (code == SWT.BS) {
            return GDTextInputFocus.KEY_BACKSPACE;
        }
        if (code == SWT.DEL) {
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
        if (code == SWT.CR || code == SWT.KEYPAD_CR) {
            return GDTextInputFocus.KEY_ENTER;
        }
        return (code == SWT.ESC ? GDTextInputFocus.KEY_ESCAPE : GDTextInputFocus.KEY_NONE);
    }

    private static void copy(Display display, string text)
    {
        Clipboard clipboard = new Clipboard(display);
        try {
            clipboard.setContents(new object[] { text }, new Transfer[] { TextTransfer.getInstance() });
        } finally {
            clipboard.dispose();
        }
    }

    private static bool paste(Display display)
    {
        Clipboard clipboard = new Clipboard(display);
        try {
            object text = clipboard.getContents(TextTransfer.getInstance());
            return GDTextInputFocus.getInstance().paste((text == null ? "" : JavaText.toString(text)));
        } finally {
            clipboard.dispose();
        }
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

}

