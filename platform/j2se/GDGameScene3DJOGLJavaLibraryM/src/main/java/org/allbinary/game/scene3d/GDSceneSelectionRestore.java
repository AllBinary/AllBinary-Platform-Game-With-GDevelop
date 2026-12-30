package org.allbinary.game.scene3d;

import java.util.HashMap;

/** Run a delayed scene event with the selection captured when the wait began. */
final class GDSceneSelectionRestore<Actor extends GDSceneBody> implements Runnable {
    private final HashMap<String,Actor> selection;
    private final HashMap<String,Actor> saved;
    private final Runnable action;

    GDSceneSelectionRestore(final HashMap<String,Actor> selection, final Runnable action) {
        this.selection = selection;
        this.saved = new HashMap<String,Actor>(selection);
        this.action = action;
    }

    public void run() {
        final HashMap<String,Actor> previous = new HashMap<String,Actor>(this.selection);
        this.selection.clear();
        this.selection.putAll(this.saved);
        try {
            this.action.run();
        } finally {
            this.selection.clear();
            this.selection.putAll(previous);
        }
    }
}
