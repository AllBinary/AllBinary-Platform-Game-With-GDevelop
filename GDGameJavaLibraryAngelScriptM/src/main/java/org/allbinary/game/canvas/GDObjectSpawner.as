// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
class GDObjectSpawner : JObjectBase
{
    ArrayList@ children_GDObjectSpawner;
    int maximum_GDObjectSpawner;
    int offsetX_GDObjectSpawner;
    int offsetY_GDObjectSpawner;
    int64 last_GDObjectSpawner;
    bool full_GDObjectSpawner;
    bool unlimited_GDObjectSpawner;
    int capacity_jfield;
    double period_jfield;
    bool spawned;

    // Java field initializers run after the super constructor
    void jfields_GDObjectSpawner()
    {
    @this.children_GDObjectSpawner = ArrayList().jinit_ArrayList();
    
    
    
    
    
    
    
    
    
    }

    GDObjectSpawner@ jinit_GDObjectSpawner()
    {
        this.jfields_GDObjectSpawner();
        return this;
    }
    

    void configure(double period, int capacity, int maximum, int offsetX, int offsetY, bool unlimited)
    {
        this.period_jfield = period;
        this.capacity_jfield = capacity;
        this.maximum_GDObjectSpawner = maximum;
        this.offsetX_GDObjectSpawner = offsetX;
        this.offsetY_GDObjectSpawner = offsetY;
        this.unlimited_GDObjectSpawner = unlimited;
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
        return this.children_GDObjectSpawner.size();
    }
    

    void spawn(GDInstructionState@ state, GDGameLayer@ owner, GDExtensionObjectList@ target)
    {
        this.spawned = false;
        int64 now = state.sceneTime();
        for (int i = this.children_GDObjectSpawner.size() - 1; i >= 0; i--) {
            GDGameLayer@ child = cast<GDGameLayer>(this.children_GDObjectSpawner.get(i));
            if (child.isDestroyed() || !target.instances.contains(child)) {
                this.children_GDObjectSpawner.remove(i);
            }
        }
        if (this.maximum_GDObjectSpawner > 0 && this.children_GDObjectSpawner.size() >= this.maximum_GDObjectSpawner) {
            this.full_GDObjectSpawner = true;
            return;
        }
        if (this.full_GDObjectSpawner || now < this.last_GDObjectSpawner) {
            this.last_GDObjectSpawner = now;
            this.full_GDObjectSpawner = false;
        }
        if ((!this.unlimited_GDObjectSpawner && this.capacity_jfield <= 0) || double(now - this.last_GDObjectSpawner) <= 1000.0 * this.period_jfield) {
            return;
        }
        GDGameLayer@ child = target.create(state, owner.gdObject.BoundingBoxCenterX() + this.offsetX_GDObjectSpawner, owner.gdObject.BoundingBoxCenterY() + this.offsetY_GDObjectSpawner, owner.gdObject.gdLayerName);
        child.linkedGDGameLayerList.add(owner);
        owner.linkedGDGameLayerList.add(child);
        this.children_GDObjectSpawner.add(child);
        if (!this.unlimited_GDObjectSpawner) {
            this.capacity_jfield--;
        }
        this.last_GDObjectSpawner = now;
        this.spawned = true;
    }
}

