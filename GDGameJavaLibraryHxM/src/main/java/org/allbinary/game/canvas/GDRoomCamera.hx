// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
using StringTools;
using jre.lang.JavaStringMethods;

// State for the RoomBasedCameraMovement extension in one scene. 
class GDRoomCamera {
    private final active : ArrayList<GDGameLayer> = new ArrayList();
    private var centerX : Float = 0.0;
    private var centerY : Float = 0.0;
    public var changed : Bool = false;
    public var moving : Bool = false;
    public var zooming : Bool = false;
    public function reset() : Void {
        this.active.clear();
        this.changed = false;
        this.moving = false;
        this.zooming = false;
    }

    private static function target(position : Float, start : Int, size : Int, view : Int, margin : Float) : Float {
        if (size + 2.0 * margin <= view) {
            return start + size * 0.5;
        }
        return jre.lang.JavaMath.dmax(start - margin + view * 0.5, jre.lang.JavaMath.dmin(position, start + size + margin - view * 0.5));
    }

    // throws Exception
    public function follow(state : GDInstructionState, rooms : ArrayList<GDGameLayer>, trigger : GDObject, camera : String, speed : Float, maxZoom : Float, minZoom : Float, margin : Float, width : Int, height : Int) : Void {
        this.changed = false;
        this.moving = false;
        this.zooming = false;
        final x : Int = trigger.CenterX();
        final y : Int = trigger.CenterY();
        for (jforeachN66486 in jre.lang.JavaIterable.of(rooms)) {
            var layer : GDGameLayer = jforeachN66486;
            final room : GDObject = layer.gdObject;
            if (layer.isDestroyed() || x < room.X() || x >= room.X() + room.width || y < room.Y() || y >= room.Y() + room.height) {
                continue;
            }
            if (this.active.isEmpty()) {
                this.centerX = state.cameraLeft(camera) + width * 0.5;
                this.centerY = state.cameraTop(camera) + height * 0.5;
            } else if (this.active.get(0) != layer) {
                this.changed = true;
            }
            this.active.clear();
            this.active.add(layer);
            final goalX : Float = jre.lang.JavaNumber.toFloat(GDRoomCamera.target(x, room.X(), room.width, width, margin));
            final goalY : Float = jre.lang.JavaNumber.toFloat(GDRoomCamera.target(y, room.Y(), room.height, height, margin));
            final fit : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.min(jre.lang.JavaNumber.divide(width, (room.width + 2.0 * margin)), jre.lang.JavaNumber.divide(height, (room.height + 2.0 * margin))));
            final goalZoom : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(minZoom, jre.lang.JavaMath.min((maxZoom > 0.0 ? maxZoom : 1), fit)));
            final ratio : Float = (speed > 0.0 ? speed : 0.1);
            final zoom : Float = jre.lang.JavaNumber.toFloat(state.cameraZoom(camera));
            final nextZoom : Float = Math.fceil((zoom + (goalZoom - zoom) * ratio) * 1000.0) / 1000.0;
            final nextX : Float = Math.fceil((this.centerX + (goalX - this.centerX) * ratio) * 100.0) / 100.0;
            final nextY : Float = Math.fceil((this.centerY + (goalY - this.centerY) * ratio) * 100.0) / 100.0;
            this.moving = nextX != this.centerX || nextY != this.centerY;
            this.zooming = nextZoom != zoom;
            this.centerX = nextX;
            this.centerY = nextY;
            state.easeView(camera, nextX - width * 0.5, nextY - height * 0.5, nextZoom, 1);
            return;
        }
    }

    public function new() {
    }
}

