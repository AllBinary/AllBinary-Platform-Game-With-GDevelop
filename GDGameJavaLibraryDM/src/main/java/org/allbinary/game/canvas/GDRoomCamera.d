// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDRoomCamera;

import jall;
static import java_util_ArrayList;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_canvas_GDInstructionState;

//State for the RoomBasedCameraMovement extension in one scene.
final class GDRoomCamera : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    private ArrayList active; alias active_jfield = active;
    private double centerX = 0; alias centerX_jfield = centerX;
    private double centerY = 0; alias centerY_jfield = centerY;
    bool changed; alias changed_jfield = changed;
    bool moving; alias moving_jfield = moving;
    bool zooming; alias zooming_jfield = zooming;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDRoomCamera()
{
    this.active_jfield = new ArrayList();
}

this()
{
    this.jfields_GDRoomCamera();
}
    

    void reset()
    {
        this.active_jfield.clear();
        this.changed_jfield = false;
        this.moving = false;
        this.zooming = false;
    }
    

    static double target(double position, int start, int size, int view, double margin)
    {
        if (cast(double) (size) + 2.0 * margin <= cast(double) (view)) {
            return cast(double) (start) + cast(double) (size) * 0.5;
        }
        return Math.max(cast(double) (start) - margin + cast(double) (view) * 0.5, Math.min(position, cast(double) (start + size) + margin - cast(double) (view) * 0.5));
    }
    

    void follow(GDInstructionState state, ArrayList rooms, GDObject trigger, string camera, double speed, double maxZoom, double minZoom, double margin, int width, int height)
    {
        this.changed_jfield = false;
        this.moving = false;
        this.zooming = false;
        int x = trigger.CenterX();
        int y = trigger.CenterY();
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(rooms)) {
            GDObject room = layer.gdObject;
            if (layer.isDestroyed() || x < room.X() || x >= room.X() + room.width_jfield || y < room.Y() || y >= room.Y() + room.height_jfield) {
                continue;
            }
            if (this.active_jfield.isEmpty()) {
                this.centerX = cast(double) (state.cameraLeft(camera)) + cast(double) (width) * 0.5;
                this.centerY = cast(double) (state.cameraTop(camera)) + cast(double) (height) * 0.5;
            } else if ((jcast!(GDGameLayer)(this.active_jfield.get(0))) !is layer) {
                this.changed_jfield = true;
            }
            this.active_jfield.clear();
            this.active_jfield.add(layer);
            double goalX = GDRoomCamera.target(x, room.X(), room.width_jfield, width, margin);
            double goalY = GDRoomCamera.target(y, room.Y(), room.height_jfield, height, margin);
            double fit = Math.min(cast(double) (width) / (cast(double) (room.width_jfield) + 2.0 * margin), cast(double) (height) / (cast(double) (room.height_jfield) + 2.0 * margin));
            double goalZoom = Math.max(minZoom, Math.min((maxZoom > 0.0 ? maxZoom : 1), fit));
            double ratio = (speed > 0.0 ? speed : 0.1);
            double zoom = state.cameraZoom(camera);
            double nextZoom = Math.ceil((zoom + (goalZoom - zoom) * ratio) * 1000.0) / 1000.0;
            double nextX = Math.ceil((this.centerX + (goalX - this.centerX) * ratio) * 100.0) / 100.0;
            double nextY = Math.ceil((this.centerY + (goalY - this.centerY) * ratio) * 100.0) / 100.0;
            this.moving = nextX != this.centerX || nextY != this.centerY;
            this.zooming = nextZoom != zoom;
            this.centerX = nextX;
            this.centerY = nextY;
            state.easeView(camera, nextX - cast(double) (width) * 0.5, nextY - cast(double) (height) * 0.5, nextZoom, 1);
            return;
        }
    }
}

