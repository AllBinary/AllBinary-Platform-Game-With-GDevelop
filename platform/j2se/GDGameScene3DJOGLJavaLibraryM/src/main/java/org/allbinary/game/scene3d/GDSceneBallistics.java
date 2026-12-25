package org.allbinary.game.scene3d;

import java.util.LinkedHashMap;
import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** Substepped projectile contacts and impulse-driven movement for Physics3D vehicles. */
final class GDSceneBallistics {
    private final GDJoglScene scene;
    private final LinkedHashMap<Piece,String> hits=new LinkedHashMap<>();

    GDSceneBallistics(final GDJoglScene scene) { this.scene=scene; }

    static double mass(final Piece piece) {
        if (piece.massOverride>0) { return piece.massOverride; }
        double volume=piece.width*piece.depth*piece.height;
        if (piece.sphere) { volume*=Math.PI/6; }
        if (piece.capsule) {
            final double radius=Math.min(piece.width,Math.min(piece.height,piece.depth))/2;
            final double length=Math.max(piece.width,Math.max(piece.height,piece.depth));
            volume=Math.PI*radius*radius*(length-2*radius/3);
        }
        return volume*piece.density/Math.pow(piece.worldScale,3);
    }

    boolean contact(final String first,final String second) {
        for (final Piece piece : this.hits.keySet()) {
            if (piece.matches(first) && this.scene.belongs(this.hits.get(piece),second)) {
                this.scene.selection.put(first,piece);
                return true;
            }
        }
        return false;
    }

    private boolean intersects(final Piece shot,final Piece body,final double radius) {
        if (body==shot || !body.collider || (body.masks&shot.layers)==0 || (shot.masks&body.layers)==0) { return false; }
        final double x=shot.x-GDJoglScene.centerX(body);
        final double y=shot.y-GDJoglScene.centerY(body);
        final double z=shot.z-body.centerZ();
        final double yaw=Math.toRadians(body.angle);
        final double pitch=Math.toRadians(body.rotationY);
        final double along=x*Math.cos(yaw)+y*Math.sin(yaw);
        return Math.abs(y*Math.cos(yaw)-x*Math.sin(yaw))<=body.height/2+radius
                && Math.abs(along*Math.cos(pitch)-z*Math.sin(pitch))<=body.width/2+radius
                && Math.abs(along*Math.sin(pitch)+z*Math.cos(pitch))<=body.depth/2+radius;
    }

    void update(final double seconds) {
        this.hits.keySet().retainAll(this.scene.pieces);
        if (!this.scene.hasProjectileBodies) { return; }
        for (final Piece body : this.scene.pieces) {
            if (!body.physicsActive || !body.pushable || !body.carControllers.isEmpty() || this.hits.containsKey(body)) { continue; }
            final double radius=Math.min(body.depth,body.height)/2;
            final double velocity=Math.hypot(Math.hypot(body.vx,body.vy),body.falling);
            final int steps=Math.max(1,(int)Math.ceil(seconds*velocity/Math.max(1,radius)));
            final double dt=seconds/steps;
            for (int i=0;i<steps;i++) {
                body.falling+=body.bodyGravity*dt;
                body.x+=body.vx*dt;
                body.y+=body.vy*dt;
                body.z-=body.falling*dt;
                final double drag=Math.exp(-body.drag*dt);
                body.vx*=drag;
                body.vy*=drag;
                body.falling*=drag;
                if (body.bullet) {
                    for (final Piece obstacle : this.scene.pieces) {
                        if (this.intersects(body,obstacle,radius)) { this.hits.put(body,obstacle.name); break; }
                    }
                    if (!this.hits.containsKey(body)) {
                        for (final String name : this.scene.grounds.keySet()) {
                            if (body.z-radius<=this.scene.terrainZ(name,body.x,body.y)) { this.hits.put(body,name); break; }
                        }
                    }
                    if (this.hits.containsKey(body)) { break; }
                } else {
                    final double ground=this.scene.terrainZ(body.x,body.y);
                    if (body.z<=ground) {
                        body.z=ground;
                        body.falling=0;
                        body.vx*=Math.exp(-5*dt);
                        body.vy*=Math.exp(-5*dt);
                    }
                }
            }
        }
    }
}
