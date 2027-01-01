/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.HashSet;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

/** Tracks the drag preview independently of the committed selection. */
@groovy.transform.CompileStatic
final class GDRtsSelection {
    private final HashSet<GDGameLayer> selected = new HashSet<>();

    private final HashSet<GDGameLayer> preview = new HashSet<>();

    private int startX;

    private int startY;

    private boolean dragging;

    private boolean additive;

    private boolean subtractive;

    @groovy.transform.PackageScope void reset() {
        this.selected.clear();
        this.preview.clear();
        this.@dragging = false;
    }

    @groovy.transform.PackageScope boolean contains(final GDGameLayer unit, final boolean pending) {
        return (pending ? this.preview : this.selected).contains(unit);
    }

    @groovy.transform.PackageScope void update(final GDInstructionState state, final ArrayList<GDGameLayer> units, final GDGameLayer painter, final int x, final int y, final String button, final String add, final String subtract, final int color) throws Exception {
        painter.control().beginFrame();
        final boolean pressed = state.pointerDown(button);
        if (pressed && !this.dragging) {
            this.@dragging = true;
            this.@startX = x;
            this.@startY = y;
            this.@additive = state.held(add);
            this.@subtractive = state.held(subtract);
            if (!this.additive && !this.subtractive) {
                this.selected.clear();
            }
        }
        if (!this.dragging) {
            return;
        }
        final int left = Math.min(this.startX, x);
        final int right = Math.max(this.startX, x);
        final int top = Math.min(this.startY, y);
        final int bottom = Math.max(this.startY, y);
        final boolean box = left != right && top != bottom;
        if (pressed && box) {
            painter.control().rectangle(left, top, right, bottom, color);
        }
        this.preview.clear();
        for (final GDGameLayer unit : units) {
            if (unit.isDestroyed()) {
                this.selected.remove(unit);
                continue;
            }
            final GDObject anyType = unit.@gdObject;
            final int centerX = anyType.CenterX() - unit.spriteOriginX();
            final int centerY = anyType.CenterY() - unit.spriteOriginY();
            final boolean contains = box ? centerX >= left && centerX <= right && centerY >= top && centerY <= bottom : unit.pathContains(x, y);
            if (contains) {
                this.preview.add(unit);
            }
        }
        if (!pressed) {
            if (this.subtractive) {
                this.selected.removeAll(this.preview);
            } else {
                this.selected.addAll(this.preview);
            }
            this.preview.clear();
            this.@dragging = false;
        }
    }

}


