// Generated Code Do Not Modify
module org_allbinary_game_init_GDSwtClipboard;

import jall;
static import org_allbinary_game_canvas_GDTextInputFocus;
static import org_allbinary_game_layout_GDClipboard;
static import org_eclipse_swt_SWT;
static import org_eclipse_swt_dnd_Clipboard;
static import org_eclipse_swt_dnd_TextTransfer;
static import org_eclipse_swt_dnd_Transfer;
static import org_eclipse_swt_widgets_Display;
static import org_eclipse_swt_widgets_Event;
static import org_eclipse_swt_widgets_Listener;

final class GDSwtClipboard : org_allbinary_game_layout_GDClipboard.GDClipboard
{
    alias GDTextInputFocus = org_allbinary_game_canvas_GDTextInputFocus.GDTextInputFocus;
    alias GDClipboard = org_allbinary_game_layout_GDClipboard.GDClipboard;
    alias SWT = org_eclipse_swt_SWT.SWT;
    alias Clipboard = org_eclipse_swt_dnd_Clipboard.Clipboard;
    alias TextTransfer = org_eclipse_swt_dnd_TextTransfer.TextTransfer;
    alias Transfer = org_eclipse_swt_dnd_Transfer.Transfer;
    alias Display = org_eclipse_swt_widgets_Display.Display;
    alias Event = org_eclipse_swt_widgets_Event.Event;
    alias Listener = org_eclipse_swt_widgets_Listener.Listener;
    private bool isWatching; alias isWatching_jfield = isWatching;
    static if (__traits(hasMember, org_allbinary_game_layout_GDClipboard.GDClipboard, "watchPaste") && __traits(getOverloads, org_allbinary_game_layout_GDClipboard.GDClipboard, "watchPaste").length > 0) alias watchPaste = org_allbinary_game_layout_GDClipboard.GDClipboard.watchPaste;
    

    override void watchPaste()
    {
        Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new class JObjectBase, Runnable
        {

            override void run()
            {
                this.outer.watch(display);
            }
        });
    }
    

    private void watch(Display display)
    {
        if (this.isWatching || display.isDisposed()) {
            return;
        }
        this.isWatching = true;
        display.addFilter(SWT.KeyDown, new class JObjectBase, Listener
        {

            override void handleEvent(Event event)
            {
                if (GDSwtClipboard.isTaken(display, event)) {
                    event.type = SWT.None;
                    event.doit = false;
                }
            }
        });
    }
    

    static bool isTaken(Display display, Event event)
    {
        int keys = event.stateMask & SWT.MODIFIER_MASK;
        bool isControl = keys == SWT.MOD1 || keys == (SWT.MOD1 | SWT.SHIFT);
        if (keys == SWT.MOD1 && event.keyCode == cast(wchar) 'v' || keys == SWT.SHIFT && event.keyCode == SWT.INSERT) {
            return GDSwtClipboard.paste(display);
        }
        if (keys == SWT.MOD1 && (event.keyCode == cast(wchar) 'c' || event.keyCode == cast(wchar) 'x')) {
            string text = GDTextInputFocus.getInstance().copy(event.keyCode == cast(wchar) 'x');
            if (jlength(text) > 0) {
                GDSwtClipboard.copy(display, text);
                return true;
            }
        }
        wchar typed = (isControl && event.keyCode > 31 && event.keyCode < 127 ? cast(wchar) (event.keyCode) : event.character);
        return GDTextInputFocus.getInstance().key(GDSwtClipboard.key(event.keyCode), (typed < 32 || typed == 127 ? cast(wchar) (0) : typed), (keys & SWT.SHIFT) != 0, isControl);
    }
    

    static int key(int code)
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
    

    static void copy(Display display, string text)
    {
        Clipboard clipboard = new Clipboard(display);
        { bool jthrown0; void jfinally0() {
            clipboard.dispose();
        }
        try {
            clipboard.setContents(jobjects(text), jtyped(cast(Transfer[])[TextTransfer.getInstance()]));
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
    }
    

    static bool paste(Display display)
    {
        Clipboard clipboard = new Clipboard(display);
        { bool jthrown0; void jfinally0() {
            clipboard.dispose();
        }
        try {
            JObject text = jboxAny(clipboard.getContents(TextTransfer.getInstance()));
            return GDTextInputFocus.getInstance().paste((text is null ? "" : jstr(text)));
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
        return false;
    }
}

