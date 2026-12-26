package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.concurrent.ThreadLocalRandom;

/** Motions in the XY, XZ and YZ planes, plus the related platform contacts. */
final class GDScenePlatformMotion<Piece extends GDSceneBody> {
    private final class Ellipse {
        final Piece item;
        final String plane;
        final double radiusX;
        final double radiusY;
        final double velocity;
        final double offset;
        final boolean rotate;
        final double centerH;
        final double centerV;
        double theta;
        Ellipse(final Piece item,final String plane,final double width,final double height,final double duration,
                final double initial,final boolean left,final boolean rotate,final double offset) {
            this.item=item;
            this.plane=plane;
            this.radiusX=width/2;
            this.radiusY=height/2;
            this.velocity=(left?-1:1)*2*Math.PI/Math.max(0.001,duration);
            this.theta=Math.toRadians(initial);
            this.rotate=rotate;
            this.offset=offset;
            this.centerH=("X".equals(plane)?item.y:item.x)-this.radiusX*Math.cos(this.theta);
            this.centerV=("Z".equals(plane)?item.y:item.z)-this.radiusY*Math.sin(this.theta);
        }
        void step(final double seconds) {
            this.theta+=seconds*this.velocity;
            final double h=this.centerH+this.radiusX*Math.cos(this.theta);
            final double v=this.centerV+this.radiusY*Math.sin(this.theta);
            if ("X".equals(this.plane)) { this.item.y=h; } else { this.item.x=h; }
            if ("Z".equals(this.plane)) { this.item.y=v; } else { this.item.z=v; }
            if (this.rotate) {
                this.item.angle=this.offset+Math.toDegrees(this.theta)+(this.velocity>0?90:-90);
            }
        }
    }
    private final GDSceneEventState<Piece> scene;
    private final ArrayList<? extends GDSceneCharacterMotion<Piece>> controllers;
    private final HashMap<Piece,Ellipse> motion=new HashMap<>();
    private final ArrayList<Piece> collectibles=new ArrayList<>();
    GDScenePlatformMotion(final GDSceneEventState<Piece> scene,final ArrayList<? extends GDSceneCharacterMotion<Piece>> controllers) {
        this.scene=scene;
        this.controllers=controllers;
    }

    void ellipse(final Piece p,final String plane,final double width,final double height,final double duration,
            final double initial,final boolean left,final boolean rotate,final double offset) {
        this.motion.put(p,new Ellipse(p,plane,width,height,duration,initial,left,rotate,offset));
    }
    void spin(final Piece p) { this.collectibles.add(p); }
    void advance(final double seconds) {
        for (final Piece p : this.collectibles) { p.angle=(p.angle+seconds*45)%360; }
        for (final Ellipse orbit : this.motion.values()) {
            final Piece p=orbit.item;
            final double x=p.x;
            final double y=p.y;
            final double z=p.z;
            orbit.step(seconds);
            for (final GDSceneCharacterMotion<Piece> controller : this.controllers) {
                if (controller.supportedBy(p)) {
                    controller.actor.x+=p.x-x;
                    controller.actor.y+=p.y-y;
                    controller.actor.z+=p.z-z;
                }
            }
        }
    }

    void explode(final String group,final String emitter) {
        for (final Piece p : new ArrayList<>(this.scene.events.selected(group))) {
            this.scene.emit(emitter,p.centerX(),p.centerY());
            this.scene.emitterHeight(emitter,p.centerZ());
            this.collectibles.remove(p);
            this.scene.removeBody(p);
        }
    }
    void flatten(final Piece p) {
        if (p.physicsActive) {
            this.motion.remove(p);
            p.physicsActive=false;
            p.depth=Math.max(1,p.depth*0.2);
            p.shakeUntil=this.scene.timeFromStart()+0.25;
        }
    }

    void cylinder(final String type,final int count,final double x,final double y,
            final double near,final double far,final double low,final double high) {
        final ThreadLocalRandom random=ThreadLocalRandom.current();
        for (int i=0;i<count;i++) {
            final double angle=2*Math.PI*(i+random.nextDouble())/count;
            final double radius=near+(far-near)*random.nextDouble();
            this.scene.createObject(type,x+Math.cos(angle)*radius,y+Math.sin(angle)*radius);
            this.scene.pieces.get(this.scene.pieces.size()-1).z=low+(high-low)*random.nextDouble();
        }
        this.scene.selection.remove(type);
    }

    void avoidOcclusion(final Piece p) {
        final double[] origin={p.x,p.y,p.centerZ()};
        final double x=this.scene.cameraX-p.x;
        final double y=this.scene.cameraY-p.y;
        final double z=this.scene.cameraZ-origin[2];
        final double length=Math.sqrt(x*x+y*y+z*z);
        if (length<1 || p.cameraConfig.length<3) { return; }
        final double[] direction={x/length,y/length,z/length};
        double distance=p.cameraConfig[2];
        for (final Piece box : this.scene.pieces) {
            if (box==p || !box.collider || !box.physicsActive) { continue; }
            final double hit=box.hit(origin,direction);
            if (hit>0 && hit<distance) { distance=Math.max(32,hit-8); }
        }
        p.distance=distance;
    }
}
