// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// State for the RoomBasedCameraMovement extension in one scene. 
::GDRoomCamera <- class(::JObject) {
    static jclassname = "GDRoomCamera";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    active = null;
    centerX = 0.0;
    centerY = 0.0;
    changed = false;
    moving = false;
    zooming = false;

    function initFields_GDRoomCamera() {
        this.active = ::ArrayList().jinit_ArrayList_0();
        ;
        ;
        ;
        ;
        ;
    }

    function jinit_GDRoomCamera_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDRoomCamera();
        return this;
    }
    

    function reset_0() {
        this.active.clear_0();
        this.changed = false;
        this.moving = false;
        this.zooming = false;
    }
    

    function target_5(position, start, size, view, margin) {
        if ((((size).tofloat() + (2.0 * margin)) <= (view).tofloat())) {
            return ((start).tofloat() + ((size).tofloat() * 0.5));
        }
        return ::Math.max_2((((start).tofloat() - margin) + ((view).tofloat() * 0.5)), ::Math.min_2(position, (((::jint(start + size)).tofloat() + margin) - ((view).tofloat() * 0.5))));
    }
    

    function follow_10(state, rooms, trigger, camera, speed, maxZoom, minZoom, margin, width, height) {
        this.changed = false;
        this.moving = false;
        this.zooming = false;
        local x = trigger.CenterX_0();
        local y = trigger.CenterY_0();
        foreach (layer in ::jforeach(rooms)) {
            local room = layer.gdObject;
            if (((((layer.isDestroyed_0() || (x < room.X_0())) || (x >= ::jint(room.X_0() + room.width))) || (y < room.Y_0())) || (y >= ::jint(room.Y_0() + room.height)))) {
                continue;
            }
            if (::jcall(this.active, "isEmpty_0")) {
                this.centerX = ((state.cameraLeft_1(camera)).tofloat() + ((width).tofloat() * 0.5));
                this.centerY = ((state.cameraTop_1(camera)).tofloat() + ((height).tofloat() * 0.5));
            } else if ((this.active.get_1(0) != layer)) {
                this.changed = true;
            }
            this.active.clear_0();
            this.active.add_1(layer);
            local goalX = ::GDRoomCamera.target_5(x, room.X_0(), room.width, width, margin);
            local goalY = ::GDRoomCamera.target_5(y, room.Y_0(), room.height, height, margin);
            local fit = ::Math.min_2(::jfdiv(((width).tofloat()).tofloat(), (((room.width).tofloat() + (2.0 * margin)))), ::jfdiv(((height).tofloat()).tofloat(), (((room.height).tofloat() + (2.0 * margin)))));
            local goalZoom = ::Math.max_2(minZoom, ::Math.min_2(((maxZoom > 0.0) ? maxZoom : 1), fit));
            local ratio = ((speed > 0.0) ? speed : 0.1);
            local zoom = state.cameraZoom_1(camera);
            local nextZoom = (::Math.ceil_1((((zoom + (((goalZoom - zoom)) * ratio))) * 1000.0)) / (1000.0).tofloat());
            local nextX = (::Math.ceil_1((((this.centerX + (((goalX - this.centerX)) * ratio))) * 100.0)) / (100.0).tofloat());
            local nextY = (::Math.ceil_1((((this.centerY + (((goalY - this.centerY)) * ratio))) * 100.0)) / (100.0).tofloat());
            this.moving = ((nextX != this.centerX) || (nextY != this.centerY));
            this.zooming = (nextZoom != zoom);
            this.centerX = nextX;
            this.centerY = nextY;
            state.easeView_5(camera, (nextX - ((width).tofloat() * 0.5)), (nextY - ((height).tofloat() * 0.5)), nextZoom, 1);
            return;
        }
    }
}


