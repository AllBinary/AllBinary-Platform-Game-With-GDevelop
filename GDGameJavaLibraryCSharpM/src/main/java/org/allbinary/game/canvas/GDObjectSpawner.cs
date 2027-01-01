// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;

namespace org.allbinary.game.canvas;

// Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
public class GDObjectSpawner
{
    private readonly ArrayList<GDGameLayer> children = new ArrayList<GDGameLayer>();
    private int maximum = 0;
    private int offsetX = 0;
    private int offsetY = 0;
    private long last = 0L;
    private bool full = false;
    private bool unlimited = false;
    public int capacityField = 0;
    public double periodField = 0.0;
    public bool spawned = false;
    public virtual void configure(double period, int capacity, int maximum, int offsetX, int offsetY, bool unlimited)
    {
        this.periodField = period;
        this.capacityField = capacity;
        this.maximum = maximum;
        this.offsetX = offsetX;
        this.offsetY = offsetY;
        this.unlimited = unlimited;
    }

    public virtual int capacity()
    {
        return this.capacityField;
    }

    public virtual double period()
    {
        return this.periodField;
    }

    public virtual int active()
    {
        return this.children.size();
    }

    // throws Exception
    public virtual void spawn(GDInstructionState state, GDGameLayer owner, GDExtensionObjectList target)
    {
        this.spawned = false;
        long now = state.sceneTime();
        for (int i = this.children.size() - 1; i >= 0; i--) {
            GDGameLayer child_swtLocal0 = this.children.get(i);
            if (child_swtLocal0.isDestroyed() || !target.instances.contains(child_swtLocal0)) {
                this.children.remove(i);
            }
        }
        if (this.maximum > 0 && this.children.size() >= this.maximum) {
            this.full = true;
            return;
        }
        if (this.full || now < this.last) {
            this.last = now;
            this.full = false;
        }
        if ((!this.unlimited && this.capacityField <= 0) || ((double) (now - this.last)) <= 1000.0 * this.periodField) {
            return;
        }
        GDGameLayer child_swtLocal1 = target.create(state, owner.gdObject.BoundingBoxCenterX() + this.offsetX, owner.gdObject.BoundingBoxCenterY() + this.offsetY, owner.gdObject.gdLayerName);
        child_swtLocal1.linkedGDGameLayerList.add(owner);
        owner.linkedGDGameLayerList.add(child_swtLocal1);
        this.children.add(child_swtLocal1);
        if (!this.unlimited) {
            this.capacityField--;
        }
        this.last = now;
        this.spawned = true;
    }

}

