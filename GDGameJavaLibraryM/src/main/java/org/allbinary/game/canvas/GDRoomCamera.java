package org.allbinary.game.canvas;

import java.util.ArrayList;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

/** State for the RoomBasedCameraMovement extension in one scene. */
public final class GDRoomCamera {
    private final ArrayList<GDGameLayer> active = new ArrayList<>();
    private double centerX;
    private double centerY;
    boolean changed;
    boolean moving;
    boolean zooming;

    void reset() {
        this.active.clear();
        this.changed = false;
        this.moving = false;
        this.zooming = false;
    }

    private static double target(final double position, final int start, final int size, final int view, final double margin) {
        if (size+2*margin<=view) { return start+size*0.5; }
        return Math.max(start-margin+view*0.5,Math.min(position,start+size+margin-view*0.5));
    }

    void follow(final GDInstructionState state, final ArrayList<GDGameLayer> rooms, final GDObject trigger,
            final String camera, final double speed, final double maxZoom, final double minZoom, final double margin,
            final int width, final int height) throws Exception {
        this.changed = false;
        this.moving = false;
        this.zooming = false;
        final int x = trigger.CenterX();
        final int y = trigger.CenterY();
        for (final GDGameLayer layer : rooms) {
            final GDObject room = layer.gdObject;
            if (layer.isDestroyed() || x<room.X() || x>=room.X()+room.width || y<room.Y() || y>=room.Y()+room.height) { continue; }
            if (this.active.isEmpty()) {
                this.centerX = state.cameraLeft(camera)+width*0.5;
                this.centerY = state.cameraTop(camera)+height*0.5;
            } else if (this.active.get(0)!=layer) { this.changed = true; }
            this.active.clear();
            this.active.add(layer);
            final double goalX = GDRoomCamera.target(x,room.X(),room.width,width,margin);
            final double goalY = GDRoomCamera.target(y,room.Y(),room.height,height,margin);
            final double fit = Math.min(width/(room.width+2*margin),height/(room.height+2*margin));
            final double goalZoom = Math.max(minZoom,Math.min(maxZoom>0 ? maxZoom : 1,fit));
            final double ratio = speed>0 ? speed : 0.1;
            final double zoom = state.cameraZoom(camera);
            final double nextZoom = Math.ceil((zoom+(goalZoom-zoom)*ratio)*1000)/1000;
            final double nextX = Math.ceil((this.centerX+(goalX-this.centerX)*ratio)*100)/100;
            final double nextY = Math.ceil((this.centerY+(goalY-this.centerY)*ratio)*100)/100;
            this.moving = nextX!=this.centerX || nextY!=this.centerY;
            this.zooming = nextZoom!=zoom;
            this.centerX = nextX;
            this.centerY = nextY;
            state.easeView(camera,nextX-width*0.5,nextY-height*0.5,nextZoom,1);
            return;
        }
    }
}
