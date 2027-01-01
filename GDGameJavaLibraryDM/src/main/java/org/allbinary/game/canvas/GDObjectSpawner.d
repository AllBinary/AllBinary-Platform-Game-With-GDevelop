// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDObjectSpawner;

import jall;
static import java_util_ArrayList;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDExtensionObjectList;

//Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive.
final class GDObjectSpawner : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDExtensionObjectList = org_allbinary_game_canvas_GDExtensionObjectList.GDExtensionObjectList;
    private ArrayList children; alias children_jfield = children;
    private int maximum; alias maximum_jfield = maximum;
    private int offsetX; alias offsetX_jfield = offsetX;
    private int offsetY; alias offsetY_jfield = offsetY;
    private long last; alias last_jfield = last;
    private bool full; alias full_jfield = full;
    private bool unlimited; alias unlimited_jfield = unlimited;
    int capacity_jfield;
    double period_jfield = 0;
    bool spawned; alias spawned_jfield = spawned;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDObjectSpawner()
{
    this.children = new ArrayList();
}

this()
{
    this.jfields_GDObjectSpawner();
}
    

    void configure(double period, int capacity, int maximum, int offsetX, int offsetY, bool unlimited)
    {
        this.period_jfield = period;
        this.capacity_jfield = capacity;
        this.maximum = maximum;
        this.offsetX = offsetX;
        this.offsetY = offsetY;
        this.unlimited = unlimited;
    }
    

    int capacity()
    {
        return this.capacity_jfield;
    }
    

    double period()
    {
        return this.period_jfield;
    }
    

    int active()
    {
        return this.children.size();
    }
    

    void spawn(GDInstructionState state, GDGameLayer owner, GDExtensionObjectList target)
    {
        this.spawned = false;
        long now = state.sceneTime();
        for (int i = this.children.size() - 1; i >= 0; i--) {
            GDGameLayer child = jcast!(GDGameLayer)(this.children.get(i));
            if (child.isDestroyed() || !target.instances.contains(child)) {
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
        if ((!this.unlimited && this.capacity_jfield <= 0) || cast(double) (now - this.last) <= 1000.0 * this.period_jfield) {
            return;
        }
        GDGameLayer child = target.create(state, owner.gdObject.BoundingBoxCenterX() + this.offsetX, owner.gdObject.BoundingBoxCenterY() + this.offsetY, owner.gdObject.gdLayerName);
        child.linkedGDGameLayerList.add(owner);
        owner.linkedGDGameLayerList.add(child);
        this.children.add(child);
        if (!this.unlimited) {
            this.capacity_jfield--;
        }
        this.last = now;
        this.spawned = true;
    }
}

