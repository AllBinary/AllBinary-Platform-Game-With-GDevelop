/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.game.layer.GDGameLayer;

/** Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. */
@groovy.transform.CompileStatic
public class GDTextInputFocus {
    public static final int KEY_NONE = 0;

    public static final int KEY_BACKSPACE = 1;

    public static final int KEY_DELETE = 2;

    public static final int KEY_LEFT = 3;

    public static final int KEY_RIGHT = 4;

    public static final int KEY_HOME = 5;

    public static final int KEY_END = 6;

    public static final int KEY_ENTER = 7;

    public static final int KEY_ESCAPE = 8;

    private static GDTextInputFocus service = new GDTextInputFocus();

    public static void install(final GDTextInputFocus service) {
        GDTextInputFocus.service = service;
    }

    public static GDTextInputFocus getInstance() {
        return GDTextInputFocus.service;
    }

    public void focus(final GDGameLayer layer) {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(true);
    }

    /** The user clicked in this text input or somewhere else. */
    public void click(final GDGameLayer layer, final boolean inside) {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(inside);
    }

    /** Counts how often Enter was pressed in this text input since it got the focus. */
    public int submissions(final GDGameLayer layer) {
        return 0;
    }

    /** The user pressed the mouse in the text input, so many pixels behind its left side. */
    public void press(final GDGameLayer layer, final int x) {
    }

    /** A key as the host has it: one of KEY_ or a character, 0 for none. False when the host does the usual with the key. */
    public boolean key(final int key, final char character, final boolean isShift, final boolean isControl) {
        return false;
    }

    /** The selected text for the clipboard, that is also taken out when it is cut. Empty when there is none. */
    public String copy(final boolean isCut) {
        return '';
    }

    /** Puts text of the clipboard into the text input that has the keys. False when there is none. */
    public boolean paste(final String text) {
        return false;
    }

}


