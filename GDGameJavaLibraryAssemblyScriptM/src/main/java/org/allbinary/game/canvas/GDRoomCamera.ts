// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject

// State for the RoomBasedCameraMovement extension in one scene. 
@global export class GDRoomCamera extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDRoomCamera";
    }
    active: JArrayList | null = null;
    centerX: f64 = 0.0;
    centerY: f64 = 0.0;
    changed: bool = false;
    moving: bool = false;
    zooming: bool = false;

    jfields_GDRoomCamera(): void {
    this.active = new JArrayList().jinit_JArrayList_0();
    this.centerX = 0.0;
    this.centerY = 0.0;
    this.changed = false;
    this.moving = false;
    this.zooming = false;
    }

    jinit_GDRoomCamera_0(): GDRoomCamera {
        super.jinit_JObject_0();
        this.jfields_GDRoomCamera();
        return this;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.active!.clear(); if (JThrowable.pending !== null) return;
        this.changed = false;
        this.moving = false;
        this.zooming = false;
    }
    

    static target(position: f64, start: i32, size: i32, view: i32, margin: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if ((<f64>(size)) + 2.0 * margin <= (<f64>(view))) {
            return (<f64>(start)) + (<f64>(size)) * 0.5;
        }
        return JMath.max((<f64>(start)) - margin + (<f64>(view)) * 0.5, JMath.min(position, (<f64>(start + size)) + margin - (<f64>(view)) * 0.5));
    }
    

    follow(state: GDInstructionState | null, rooms: JArrayList | null, trigger: GDObject | null, camera: string | null, speed: f64, maxZoom: f64, minZoom: f64, margin: f64, width: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        this.changed = false;
        this.moving = false;
        this.zooming = false;
        let x: i32 = trigger!.CenterX(); if (JThrowable.pending !== null) return;
        let y: i32 = trigger!.CenterY(); if (JThrowable.pending !== null) return;
        const jiterable_1 = rooms;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_1.next());
            let room: GDObject | null = layer!.gdObject;
            if (layer!.isDestroyed() || x < room!.X() || x >= room!.X() + room!.width || y < room!.Y() || y >= room!.Y() + room!.height) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            if (this.active!.isEmpty()) { if (JThrowable.pending !== null) return;
                { const jt = (<f64>((<f64>(state!.cameraLeft(camera))))) + (<f64>(width)) * 0.5; if (JThrowable.pending !== null) return; this.centerX = jt; }; if (JThrowable.pending !== null) return;
                { const jt = (<f64>((<f64>(state!.cameraTop(camera))))) + (<f64>(height)) * 0.5; if (JThrowable.pending !== null) return; this.centerY = jt; }; if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (this.active!.get(0) != layer) { if (JThrowable.pending !== null) return;
                this.changed = true;
            } } if (JThrowable.pending !== null) return;
            this.active!.clear(); if (JThrowable.pending !== null) return;
            this.active!.add1(layer); if (JThrowable.pending !== null) return;
            let goalX: f64 = GDRoomCamera.target(x, room!.X(), room!.width, width, margin); if (JThrowable.pending !== null) return;
            let goalY: f64 = GDRoomCamera.target(y, room!.Y(), room!.height, height, margin); if (JThrowable.pending !== null) return;
            let fit: f64 = JMath.min((<f64>(width)) / ((<f64>(room!.width)) + 2.0 * margin), (<f64>(height)) / ((<f64>(room!.height)) + 2.0 * margin)); if (JThrowable.pending !== null) return;
            let goalZoom: f64 = JMath.max(minZoom, JMath.min((maxZoom > 0.0 ? maxZoom : 1), fit)); if (JThrowable.pending !== null) return;
            let ratio: f64 = (speed > 0.0 ? speed : 0.1);
            let zoom: f64 = state!.cameraZoom(camera); if (JThrowable.pending !== null) return;
            let nextZoom: f64 = JMath.ceil((zoom + (goalZoom - zoom) * ratio) * 1000.0) / 1000.0; if (JThrowable.pending !== null) return;
            let nextX: f64 = JMath.ceil((this.centerX + (goalX - this.centerX) * ratio) * 100.0) / 100.0; if (JThrowable.pending !== null) return;
            let nextY: f64 = JMath.ceil((this.centerY + (goalY - this.centerY) * ratio) * 100.0) / 100.0; if (JThrowable.pending !== null) return;
            this.moving = nextX != this.centerX || nextY != this.centerY;
            this.zooming = nextZoom != zoom;
            this.centerX = nextX;
            this.centerY = nextY;
            state!.easeView(camera, nextX - (<f64>(width)) * 0.5, nextY - (<f64>(height)) * 0.5, nextZoom, 1); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
    }
}

