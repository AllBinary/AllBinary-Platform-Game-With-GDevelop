package org.allbinary.game.layout;

/** Host capability to paste into text inputs. A host without a clipboard does nothing. */
public class GDClipboard {
    private static GDClipboard instance = new GDClipboard();

    public static GDClipboard getInstance() {
        return GDClipboard.instance;
    }

    public static void install(final GDClipboard clipboard) {
        GDClipboard.instance = clipboard;
    }

    /** From now on the paste keys of the host go to GDTextInputFocus. */
    public void watchPaste() {
    }
}
