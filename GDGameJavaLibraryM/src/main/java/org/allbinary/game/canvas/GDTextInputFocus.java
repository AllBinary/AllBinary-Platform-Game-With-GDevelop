package org.allbinary.game.canvas;

import org.allbinary.game.layer.GDGameLayer;

/** Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. */
public class GDTextInputFocus {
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

    /** Puts text of the clipboard into the text input that has the keys. False when there is none. */
    public boolean paste(final String text) {
        return false;
    }
}
