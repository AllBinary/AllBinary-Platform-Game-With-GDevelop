/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import org.allbinary.game.layer.GDGameLayer;

/** Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. */
@groovy.transform.CompileStatic
public final class GDObjectSpawner {
    private final ArrayList<GDGameLayer> children = new ArrayList<>();

    private int maximum;

    private int offsetX;

    private int offsetY;

    private long last;

    private boolean full;

    private boolean unlimited;

    @groovy.transform.PackageScope int capacity;

    @groovy.transform.PackageScope double period;

    @groovy.transform.PackageScope boolean spawned;

    public void configure(final double period, final int capacity, final int maximum, final int offsetX, final int offsetY, final boolean unlimited) {
        this.@period = period;
        this.@capacity = capacity;
        this.@maximum = maximum;
        this.@offsetX = offsetX;
        this.@offsetY = offsetY;
        this.@unlimited = unlimited;
    }

    public int capacity() {
        return this.capacity;
    }

    public double period() {
        return this.period;
    }

    public int active() {
        return this.children.size();
    }

    @groovy.transform.PackageScope void spawn(final GDInstructionState state, final GDGameLayer owner, final GDExtensionObjectList target) throws Exception {
        this.@spawned = false;
        final long now = state.sceneTime();
        for (int i = this.children.size() - 1; i >= 0; i--) {
            final GDGameLayer child = this.children.get(i);
            if (child.isDestroyed() || !target.@instances.contains(child)) {
                this.children.remove(i);
            }
        }
        if (this.maximum > 0 && this.children.size() >= this.maximum) {
            this.@full = true;
            return;
        }
        if (this.full || now < this.last) {
            this.@last = now;
            this.@full = false;
        }
        if ((!this.unlimited && this.capacity <= 0) || now - this.last <= 1000 * this.period) {
            return;
        }
        final GDGameLayer child = target.create(state, owner.@gdObject.BoundingBoxCenterX() + this.offsetX, owner.@gdObject.BoundingBoxCenterY() + this.offsetY, owner.@gdObject.@gdLayerName);
        child.@linkedGDGameLayerList.add(owner);
        owner.@linkedGDGameLayerList.add(child);
        this.children.add(child);
        if (!this.unlimited) {
            this.capacity--;
        }
        this.@last = now;
        this.@spawned = true;
    }

}


