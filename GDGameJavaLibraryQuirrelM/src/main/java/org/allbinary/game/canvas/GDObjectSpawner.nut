// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
::GDObjectSpawner <- class(::JObject) {
    static jclassname = "GDObjectSpawner";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    children = null;
    maximum = 0;
    offsetX = 0;
    offsetY = 0;
    last = 0;
    full = false;
    unlimited = false;
    capacity = 0;
    period = 0.0;
    spawned = false;

    function initFields_GDObjectSpawner() {
        this.children = ::ArrayList().jinit_ArrayList_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }

    function jinit_GDObjectSpawner_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDObjectSpawner();
        return this;
    }
    

    function configure_6(period, capacity, maximum, offsetX, offsetY, unlimited) {
        this.period = period;
        this.capacity = capacity;
        this.maximum = maximum;
        this.offsetX = offsetX;
        this.offsetY = offsetY;
        this.unlimited = unlimited;
    }
    

    function capacity_0() {
        return this.capacity;
    }
    

    function period_0() {
        return this.period;
    }
    

    function active_0() {
        return this.children.size_0();
    }
    

    function spawn_3(state, owner, target) {
        this.spawned = false;
        local now = state.sceneTime_0();
        for (local i = ::jint(this.children.size_0() - 1); (i >= 0); i--) {
            local child = this.children.get_1(i);
            if ((child.isDestroyed_0() || !::jcall(target.instances, "contains_1", child))) {
                this.children.remove_1(i);
            }
        }
        if (((this.maximum > 0) && (this.children.size_0() >= this.maximum))) {
            this.full = true;
            return;
        }
        if ((this.full || (now < this.last))) {
            this.last = now;
            this.full = false;
        }
        if ((((!this.unlimited && (this.capacity <= 0))) || (((now - this.last)).tofloat() <= (1000.0 * this.period)))) {
            return;
        }
        local child = target.create_4(state, ::jint(owner.gdObject.BoundingBoxCenterX_0() + this.offsetX), ::jint(owner.gdObject.BoundingBoxCenterY_0() + this.offsetY), owner.gdObject.gdLayerName);
        child.linkedGDGameLayerList.add_1(owner);
        owner.linkedGDGameLayerList.add_1(child);
        this.children.add_1(child);
        if (!this.unlimited) {
            this.capacity -= (this.capacity != -2147483648 ? 1 : -4294967295);
        }
        this.last = now;
        this.spawned = true;
    }
}


