// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// State for the RoomBasedCameraMovement extension in one scene. 
class GDRoomCamera : JObjectBase
{
    ArrayList@ active_GDRoomCamera;
    double centerX_GDRoomCamera;
    double centerY_GDRoomCamera;
    bool changed;
    bool moving;
    bool zooming;

    // Java field initializers run after the super constructor
    void jfields_GDRoomCamera()
    {
    @this.active_GDRoomCamera = ArrayList().jinit_ArrayList();
    
    
    
    
    
    }

    GDRoomCamera@ jinit_GDRoomCamera()
    {
        this.jfields_GDRoomCamera();
        return this;
    }
    

    void reset()
    {
        this.active_GDRoomCamera.clear();
        this.changed = false;
        this.moving = false;
        this.zooming = false;
    }
    

    void follow(GDInstructionState@ state, ArrayList@ rooms, GDObject@ trigger, string camera, double speed, double maxZoom, double minZoom, double margin, int width, int height)
    {
        this.changed = false;
        this.moving = false;
        this.zooming = false;
        int x = trigger.CenterX();
        int y = trigger.CenterY();
        { Iterator@ jeach0 = rooms.iterator(); while (jeach0.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach0.next());
            GDObject@ room = layer.gdObject;
            if (layer.isDestroyed() || x < room.X() || x >= room.X() + room.width || y < room.Y() || y >= room.Y() + room.height) {
                continue;
            }
            if (this.active_GDRoomCamera.isEmpty()) {
                this.centerX_GDRoomCamera = double(state.cameraLeft(camera)) + double(width) * 0.5;
                this.centerY_GDRoomCamera = double(state.cameraTop(camera)) + double(height) * 0.5;
            } else if ((cast<GDGameLayer>(this.active_GDRoomCamera.get(0))) !is layer) {
                this.changed = true;
            }
            this.active_GDRoomCamera.clear();
            this.active_GDRoomCamera.add(layer);
            double goalX = GDRoomCamera::target(x, room.X(), room.width, width, margin);
            double goalY = GDRoomCamera::target(y, room.Y(), room.height, height, margin);
            double fit = Math::min(jdiv((double(room.width) + 2.0 * margin), double(width)), jdiv((double(room.height) + 2.0 * margin), double(height)));
            double goalZoom = Math::max(minZoom, Math::min((0.0 < maxZoom ? maxZoom : 1), fit));
            double ratio = (0.0 < speed ? speed : 0.1);
            double zoom = state.cameraZoom(camera);
            double nextZoom = Math::ceil((zoom + (goalZoom - zoom) * ratio) * 1000.0) / 1000.0;
            double nextX = Math::ceil((this.centerX_GDRoomCamera + (goalX - this.centerX_GDRoomCamera) * ratio) * 100.0) / 100.0;
            double nextY = Math::ceil((this.centerY_GDRoomCamera + (goalY - this.centerY_GDRoomCamera) * ratio) * 100.0) / 100.0;
            this.moving = nextX != this.centerX_GDRoomCamera || nextY != this.centerY_GDRoomCamera;
            this.zooming = nextZoom != zoom;
            this.centerX_GDRoomCamera = nextX;
            this.centerY_GDRoomCamera = nextY;
            state.easeView(camera, nextX - double(width) * 0.5, nextY - double(height) * 0.5, nextZoom, 1);
            return;
        } }
    }
}

namespace GDRoomCamera
{
    

    double target(double position, int start, int size, int view, double margin)
    {
        if (double(size) + 2.0 * margin <= double(view)) {
            return double(start) + double(size) * 0.5;
        }
        return Math::max(double(start) - margin + double(view) * 0.5, Math::min(position, double(start + size) + margin - double(view) * 0.5));
    }
}

