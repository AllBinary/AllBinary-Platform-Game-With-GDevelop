/* Generated Code Do Not Modify */
package org.allbinary.game.layout;


/** Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. */
@groovy.transform.CompileStatic
public class GDClipboard {
    private static GDClipboard instance = new GDClipboard();

    public static GDClipboard getInstance() {
        return GDClipboard.instance;
    }

    public static void install(final GDClipboard clipboard) {
        GDClipboard.instance = clipboard;
    }

    /** From now on the keys of the host go to GDTextInputFocus first. */
    public void watchPaste() {
    }

}


