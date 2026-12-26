package org.allbinary.game.scene3d;

import java.util.ArrayList;

/** Shared drag rectangle and selection modifiers for mouse and touchscreen scenes. */
final class GDSceneSelection {
    private double selectX;
    private double selectY;
    private boolean selecting;

    void update(final ArrayList<? extends GDSceneBody> pieces,final String name,final boolean pressed,
            final double cursorX,final double cursorY,final boolean add,final boolean subtract) {
        if (pressed && !this.selecting) {
            this.selecting=true;
            this.selectX=cursorX;
            this.selectY=cursorY;
            if (!add && !subtract) {
                for (final GDSceneBody actor : pieces) {
                    if (actor.matches(name)) { actor.selectedUnit=false; }
                }
            }
        }
        if (!this.selecting) { return; }
        final boolean dragging=Math.abs(cursorX-this.selectX)>0.001 && Math.abs(cursorY-this.selectY)>0.001;
        for (final GDSceneBody actor : pieces) {
            if (!actor.matches(name)) { continue; }
            final double x=actor.centerX();
            final double y=actor.centerY();
            actor.pendingUnit=dragging ? x>=Math.min(this.selectX,cursorX) && x<=Math.max(this.selectX,cursorX)
                    && y>=Math.min(this.selectY,cursorY) && y<=Math.max(this.selectY,cursorY)
                    : Math.abs(x-cursorX)<=actor.width/2 && Math.abs(y-cursorY)<=actor.height/2;
            if (!pressed) {
                if (actor.pendingUnit) { actor.selectedUnit=!subtract && !(add && actor.selectedUnit); }
                actor.pendingUnit=false;
            }
        }
        if (!pressed) { this.selecting=false; }
    }
}
