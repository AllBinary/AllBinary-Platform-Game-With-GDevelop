/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
// State for the RoomBasedCameraMovement extension in one scene. 
export class GDRoomCamera extends Object {
    constructor() {
        super(...arguments);
        this.active = new ArrayList();
        this.centerX = 0.0;
        this.centerY = 0.0;
        this.changed = false;
        this.moving = false;
        this.zooming = false;
    }
    static target(position, start, size, view, margin) {
        if (size + 2 * margin <= view) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return start + size * 0.5;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.max(start - margin + view * 0.5, Math.min(position, (start + size | 0) + margin - view * 0.5));
        ;
    }
    reset() {
        this.active.clear();
        this.changed = false;
        this.moving = false;
        this.zooming = false;
    }
    //@Throws(Exception.constructor)
    follow(state, rooms, trigger, camera, speed, maxZoom, minZoom, margin, width, height) {
        this.changed = false;
        this.moving = false;
        this.zooming = false;
        let x = trigger.CenterX();
        ;
        let y = trigger.CenterY();
        ;
        for (const layer of rooms) {
            let room = layer.gdObject;
            ;
            if (layer.isDestroyed() || x < room.X() || x >= (room.X() + room.width | 0) || y < room.Y() || y >= (room.Y() + room.height | 0)) {
                continue;
            }
            if (this.active.isEmpty()) {
                this.centerX = state.cameraLeft(camera) + width * 0.5;
                this.centerY = state.cameraTop(camera) + height * 0.5;
            }
            else if (this.active.get(0) != layer) {
                this.changed = true;
            }
            this.active.clear();
            this.active.add(layer);
            let goalX = GDRoomCamera.target(x, room.X(), room.width, width, margin);
            ;
            let goalY = GDRoomCamera.target(y, room.Y(), room.height, height, margin);
            ;
            let fit = Math.min(width / (room.width + 2 * margin), height / (room.height + 2 * margin));
            ;
            let goalZoom = Math.max(minZoom, Math.min((maxZoom > 0 ? maxZoom : 1), fit));
            ;
            let ratio = (speed > 0 ? speed : 0.1);
            ;
            let zoom = state.cameraZoom(camera);
            ;
            let nextZoom = Math.ceil((zoom + (goalZoom - zoom) * ratio) * 1000) / 1000;
            ;
            let nextX = Math.ceil((this.centerX + (goalX - this.centerX) * ratio) * 100) / 100;
            ;
            let nextY = Math.ceil((this.centerY + (goalY - this.centerY) * ratio) * 100) / 100;
            ;
            this.moving = nextX != this.centerX || nextY != this.centerY;
            this.zooming = nextZoom != zoom;
            this.centerX = nextX;
            this.centerY = nextY;
            state.easeView(camera, nextX - width * 0.5, nextY - height * 0.5, nextZoom, 1);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
    }
}
