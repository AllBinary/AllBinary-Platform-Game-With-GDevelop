// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;

namespace org.allbinary.game.canvas;

// State for the RoomBasedCameraMovement extension in one scene. 
public class GDRoomCamera
{
    private readonly ArrayList<GDGameLayer> active = new ArrayList<GDGameLayer>();
    private double centerX = 0.0;
    private double centerY = 0.0;
    public bool changed = false;
    public bool moving = false;
    public bool zooming = false;
    public virtual void reset()
    {
        this.active.clear();
        this.changed = false;
        this.moving = false;
        this.zooming = false;
    }

    private static double target(double position, int start, int size, int view, double margin)
    {
        if (((double) size) + 2.0 * margin <= ((double) view)) {
            return ((double) start) + ((double) size) * 0.5;
        }
        return Math.Max(((double) start) - margin + ((double) view) * 0.5, Math.Min(position, ((double) (start + size)) + margin - ((double) view) * 0.5));
    }

    // throws Exception
    public virtual void follow(GDInstructionState state, ArrayList<GDGameLayer> rooms, GDObject trigger, string camera, double speed, double maxZoom, double minZoom, double margin, int width, int height)
    {
        this.changed = false;
        this.moving = false;
        this.zooming = false;
        int x = trigger.CenterX();
        int y = trigger.CenterY();
        foreach (GDGameLayer layer in rooms) {
            GDObject room = layer.gdObject;
            if (layer.isDestroyed() || x < room.X() || x >= room.X() + room.width || y < room.Y() || y >= room.Y() + room.height) {
                continue;
            }
            if (this.active.isEmpty()) {
                this.centerX = state.cameraLeft(camera) + ((double) width) * 0.5;
                this.centerY = state.cameraTop(camera) + ((double) height) * 0.5;
            } else if (this.active.get(0) != layer) {
                this.changed = true;
            }
            this.active.clear();
            this.active.add(layer);
            double goalX = GDRoomCamera.target(x, room.X(), room.width, width, margin);
            double goalY = GDRoomCamera.target(y, room.Y(), room.height, height, margin);
            double fit = Math.Min(JavaOps.div(width, (room.width + 2.0 * margin)), JavaOps.div(height, (room.height + 2.0 * margin)));
            double goalZoom = Math.Max(minZoom, Math.Min((maxZoom > 0.0 ? maxZoom : 1), fit));
            double ratio = (speed > 0.0 ? speed : 0.1);
            double zoom = state.cameraZoom(camera);
            double nextZoom = Math.Ceiling((zoom + (goalZoom - zoom) * ratio) * 1000.0) / 1000;
            double nextX = Math.Ceiling((this.centerX + (goalX - this.centerX) * ratio) * 100.0) / 100;
            double nextY = Math.Ceiling((this.centerY + (goalY - this.centerY) * ratio) * 100.0) / 100;
            this.moving = nextX != this.centerX || nextY != this.centerY;
            this.zooming = nextZoom != zoom;
            this.centerX = nextX;
            this.centerY = nextY;
            state.easeView(camera, nextX - ((double) width) * 0.5, nextY - ((double) height) * 0.5, nextZoom, 1);
            return;
        }
    }

}

