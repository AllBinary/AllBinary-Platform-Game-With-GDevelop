package org.allbinary.game.scene3d;

import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** An upright character moving among rotated static boxes in GDevelop coordinates. */
final class GDSceneCharacter3D {
    private final GDJoglScene scene;
    final Piece actor;
    void reset() {
        this.forward=0;
        this.sideways=0;
        this.verticalVelocity=0;
        this.remaining=0;
        this.held=false;
        this.onFloor=false;
        this.actor.rotationY=0;
    }
    private final double gravity;
    private final double jumpHeight;
    private final double sustain;
    private final double fallLimit;
    private final double step;
    private final double lateralMax;
    private final double lateralAcceleration;
    private final double lateralDeceleration;
    private final double forwardMax;
    private final double forwardAcceleration;
    private final double forwardDeceleration;
    private final boolean platformer;
    private final double horizontal;
    private final double vertical;
    private final double minimum;
    private final double maximum;
    private final double eyeOffset;
    private final String[] controls;
    private double forward;
    private double sideways;
    private double verticalVelocity;
    private double remaining;
    boolean platformCamera;
    private int extraJumps;
    private int usedJumps;
    private double grace;
    private double groundTime;
    private boolean remember;
    private double safeX;
    private double safeY;
    private double safeZ;
    private String floorName="";
    private double impulseX;
    private double impulseY;

    void advanced(final int extra,final double coyoteTime) {
        this.extraJumps=extra;
        this.grace=coyoteTime;
    }
    void rememberFloor() {
        this.remember=true;
        this.safeX=this.actor.x;
        this.safeY=this.actor.y;
        this.safeZ=this.actor.z;
    }
    boolean grounded() { return this.onFloor; }
    boolean falling() { return !this.onFloor && this.verticalVelocity<0; }
    boolean standingOn(final String name) { return this.onFloor && this.floorName.equals(name); }
    boolean supportedBy(final Piece platform) {
        return this.standingOn(platform.name) && Math.abs(this.actor.z-platform.z-platform.depth)<0.1
            && Math.abs(this.actor.x-GDJoglScene.centerX(platform))<platform.width/2+this.actor.width/2
            && Math.abs(this.actor.y-GDJoglScene.centerY(platform))<platform.height/2+this.actor.height/2;
    }
    void steam(final String type, final double seconds) {
        for (final Piece p : this.scene.pieces) {
            if (!p.matches(type) || Math.hypot(this.actor.x-GDJoglScene.centerX(p),this.actor.y-GDJoglScene.centerY(p))>=100) { continue; }
            final double rise=this.actor.z-p.z-p.depth;
            if (rise>0 && rise<500 && this.verticalVelocity<1000) {
                final double force=80*(1-rise/500);
                this.verticalVelocity+=force*force*seconds;
                this.usedJumps=Math.max(0,this.usedJumps-1);
            }
        }
    }
    void pushBack(final Piece p,final double speed,final double lift) {
        if (!p.physicsActive) { return; }
        final double away=Math.atan2(this.actor.y-GDJoglScene.centerY(p),this.actor.x-GDJoglScene.centerX(p));
        this.impulseX=Math.cos(away)*speed;
        this.impulseY=Math.sin(away)*speed;
        this.verticalVelocity+=lift;
    }

    private boolean onFloor;
    private boolean held;

    GDSceneCharacter3D(final GDJoglScene scene,final Piece actor,final double[] physics,
            final double[] pointer,final String[] controls) {
        this.scene=scene;
        this.actor=actor;
        this.gravity=physics[0];
        this.jumpHeight=physics[1];
        this.sustain=physics[2];
        this.fallLimit=physics[3];
        this.step=physics[4];
        this.lateralMax=physics[5];
        this.lateralAcceleration=physics[6];
        this.lateralDeceleration=physics[7];
        this.forwardMax=physics[8];
        this.forwardAcceleration=physics[9];
        this.forwardDeceleration=physics[10];
        this.platformer=pointer.length==0;
        this.horizontal=this.platformer ? 0 : pointer[0];
        this.vertical=this.platformer ? 0 : pointer[1];
        this.minimum=this.platformer ? 0 : pointer[2];
        this.maximum=this.platformer ? 0 : pointer[3];
        this.eyeOffset=this.platformer ? 0 : pointer[4];
        this.controls=controls;
    }

    private static double approach(final double value,final double target,final double amount) {
        return value+Math.max(-amount,Math.min(amount,target-value));
    }

    private void advance(final double dt,final double forward,final double sideways) {
        final double acceleration=forward==0 ? this.forwardDeceleration : this.forwardAcceleration;
        final double sideAcceleration=sideways==0 ? this.lateralDeceleration : this.lateralAcceleration;
        this.forward=approach(this.forward,forward*this.forwardMax,acceleration*dt);
        this.sideways=approach(this.sideways,sideways*this.lateralMax,sideAcceleration*dt);
        final Piece body=this.actor;
        final double yaw=Math.toRadians(body.angle);
        final double c=Math.cos(yaw);
        final double s=Math.sin(yaw);
        body.x+=(this.forward*c-this.sideways*s)*dt;
        body.y+=(this.forward*s+this.sideways*c)*dt;
        body.x+=this.impulseX*dt;
        body.y+=this.impulseY*dt;
        this.impulseX*=Math.exp(-6*dt);
        this.impulseY*=Math.exp(-6*dt);
        final boolean grounded=this.onFloor;
        for (final Piece box : this.scene.pieces) {
            if (box==body || !box.pushable || !box.physicsActive) { continue; }
            if (box.vx!=0 || box.vy!=0) {
                this.advance(box,dt,true);
                this.advance(box,dt,false);
            }
            box.angle+=box.angularSpeed*dt;
            final double attenuation=Math.exp(-box.drag*dt);
            box.vx*=attenuation;
            box.vy*=attenuation;
            box.angularSpeed*=attenuation;
            final double bx=GDJoglScene.centerX(box);
            final double by=GDJoglScene.centerY(box);
            double base=this.scene.terrainZ(bx,by);
            for (final Piece support : this.scene.pieces) {
                if (!support.collider || support==box || support.z+support.depth>box.z+0.01) { continue; }
                if (Math.abs(bx-GDJoglScene.centerX(support))<(span(support,true)+span(box,true))/2
                        && Math.abs(by-GDJoglScene.centerY(support))<(span(support,false)+span(box,false))/2) {
                    base=Math.max(base,support.z+support.depth);
                }
            }
            box.falling+=this.gravity*dt;
            box.z=Math.max(base,box.z-box.falling*dt);
            if (box.z==base) { box.falling=0; }
        }
        final double previous=body.z;
        if (this.remaining>0) { this.remaining-=dt; }
        else { this.verticalVelocity=Math.max(-this.fallLimit,this.verticalVelocity-this.gravity*dt); }
        body.z+=this.verticalVelocity*dt;
        this.onFloor=false;
        final double radius=Math.min(body.width,body.height)*0.5;
        for (final Piece box : this.scene.pieces) {
            if (box==body || !box.physicsActive || !box.collider || (body.layers&box.masks)==0 || (box.layers&body.masks)==0) { continue; }
            final double angle=Math.toRadians(box.angle);
            final double cosine=Math.cos(angle);
            final double sine=Math.sin(angle);
            final double dx=GDJoglScene.centerX(body)-GDJoglScene.centerX(box);
            final double dy=GDJoglScene.centerY(body)-GDJoglScene.centerY(box);
            final double x=dx*cosine+dy*sine;
            final double y=dy*cosine-dx*sine;
            final double excessX=x-Math.max(-box.width/2,Math.min(box.width/2,x));
            final double excessY=y-Math.max(-box.height/2,Math.min(box.height/2,y));
            final double distance=Math.hypot(excessX,excessY);
            if (distance>=radius) { continue; }
            final double surface=box.z+box.depth;
            if (this.verticalVelocity<=0 && previous+(grounded?this.step:0)>=surface-0.001 && body.z<=surface) {
                body.z=surface;
                this.verticalVelocity=0;
                this.onFloor=true;
                this.floorName=box.name;
                if (this.remember) { this.scene.touch(box); }
                continue;
            }
            if (previous+body.depth<=box.z && body.z+body.depth>box.z) {
                body.z=box.z-body.depth;
                this.verticalVelocity=0;
                this.remaining=0;
                continue;
            }
            if (body.z>=surface || body.z+body.depth<=box.z) { continue; }
            double pushX;
            double pushY;
            if (distance>1e-7) {
                pushX=excessX*(radius-distance)/distance;
                pushY=excessY*(radius-distance)/distance;
            } else if (box.width/2-Math.abs(x)<box.height/2-Math.abs(y)) {
                pushX=Math.copySign(box.width/2+radius,x)-x;
                pushY=0;
            } else {
                pushY=Math.copySign(box.height/2+radius,y)-y;
                pushX=0;
            }
            final double worldX=cosine*pushX-sine*pushY;
            final double worldY=sine*pushX+cosine*pushY;
            if (box.pushable) {
                box.x-=worldX*0.7;
                box.y-=worldY*0.7;
            }
            body.x+=worldX*(box.pushable?0.3:1);
            body.y+=worldY*(box.pushable?0.3:1);
            this.scene.touch(box);
            this.scene.contacts++;
        }
        final double terrain=this.scene.terrainZ(GDJoglScene.centerX(body),GDJoglScene.centerY(body));
        if (body.z<=terrain && this.verticalVelocity<=0) {
            body.z=terrain;
            this.verticalVelocity=0;
            this.onFloor=true;
        }
        if (!grounded && this.onFloor) { this.scene.landings++; }
    }

    void update(final double seconds) {
        if (!this.actor.physicsActive) { this.reset(); return; }
        if (this.platformCamera) {
            if (!this.scene.targeted) { this.scene.targetAngle(this.actor.angle); }
            if (this.scene.pointerLocked) {
                this.scene.targetAngle(this.scene.targetAngle+this.scene.deltaX*180/this.scene.width);
                this.scene.elevationOffset=Math.max(-85,Math.min(85,this.scene.elevationOffset+this.scene.deltaY*90/this.scene.height));
            }
        }
        if (this.onFloor) {
            this.usedJumps=0;
            this.groundTime=this.grace;
            if (this.remember && this.actor.z>=0) { this.rememberFloor(); }
        } else { this.groundTime=Math.max(0,this.groundTime-seconds); }
        if (this.remember && this.actor.z< -800) {
            this.reset();
            this.actor.x=this.safeX;
            this.actor.y=this.safeY;
            this.actor.z=this.safeZ;
            this.impulseX=0;
            this.impulseY=0;
            this.scene.restarts++;
        }
        if (!this.platformer && this.scene.pointerLocked && this.scene.axis(true)==0 && this.scene.axis(false)==0) {
            this.actor.angle+=this.scene.deltaX*this.horizontal/(this.scene.height*16.0/9.0);
            this.actor.rotationY=Math.max(this.minimum,Math.min(this.maximum,
                    this.actor.rotationY+this.scene.deltaY*this.vertical/this.scene.height));
        }
        final boolean manual=this.controls.length==0;
        final double forward=manual ? (this.actor.simulated.contains("Forward")?1:0)-(this.actor.simulated.contains("Backward")?1:0)
                : (this.actor.keyboardMapped ? (this.scene.key(this.controls[0])?1:0)-(this.scene.key(this.controls[1])?1:0) : 0)
                -(this.actor.joystickMapped ? this.scene.axis(false) : 0);
        final double side=manual ? (this.actor.simulated.contains("Right")?1:0)-(this.actor.simulated.contains("Left")?1:0)
                : (this.actor.keyboardMapped ? (this.scene.key(this.controls[3])?1:0)-(this.scene.key(this.controls[2])?1:0) : 0)
                +(this.actor.joystickMapped ? this.scene.axis(true) : 0);
        final boolean jump=manual ? this.actor.simulated.contains("Jump") : (this.actor.keyboardMapped && this.scene.key(this.controls[4]))
                || (this.actor.joystickMapped && this.scene.jumpingButton());
        this.actor.simulated.clear();
        if (jump && !this.held && (this.onFloor || this.groundTime>0 || this.usedJumps<this.extraJumps)) {
            if (!this.onFloor && this.groundTime<=0) { this.usedJumps++; }
            this.groundTime=0;
            final double sustainedDrop=this.gravity*this.sustain;
            this.verticalVelocity=Math.sqrt(sustainedDrop*sustainedDrop+2*this.gravity*this.jumpHeight)-sustainedDrop;
            this.remaining=this.sustain;
            this.onFloor=false;
            this.scene.jumps++;
        }
        this.held=jump;
        if (!jump) { this.remaining=0; }
        final double length=Math.max(1,Math.hypot(forward,side));
        final int steps=Math.max(1,(int)Math.ceil(seconds*120));
        if (manual) {
            for (int i=0;i<steps;i++) { this.advance(seconds/steps,forward/length,side/length); }
            return;
        }
        if (this.platformer) {
            final double force=Math.min(1,Math.hypot(forward,side));
            if (force>0) {
                final double angle=this.scene.viewAngle()+Math.toDegrees(Math.atan2(-forward,side));
                if (Math.abs(Math.IEEEremainder(angle-this.actor.angle,360))>112.5) { this.forward=-this.forward; }
                this.actor.angle=angle;
            }
            for (int i=0;i<steps;i++) { this.advance(seconds/steps,force,0); }
            return;
        }
        for (int i=0;i<steps;i++) { this.advance(seconds/steps,forward/length,side/length); }
        this.scene.cameraX=GDJoglScene.centerX(this.actor);
        this.scene.cameraY=GDJoglScene.centerY(this.actor);
        this.scene.cameraZ=this.actor.z+this.actor.depth+this.eyeOffset;
        this.scene.yaw=Math.toRadians(this.actor.angle);
        this.scene.pitch=Math.toRadians(this.actor.rotationY);
    }

    private static double span(final Piece box,final boolean horizontal) {
        final double angle=Math.toRadians(box.angle);
        final double c=Math.abs(Math.cos(angle));
        final double s=Math.abs(Math.sin(angle));
        return horizontal ? c*box.width+s*box.height : c*box.height+s*box.width;
    }

    private void advance(final Piece piece,final double dt,final boolean horizontal) {
        double travel=(horizontal ? piece.vx : piece.vy)*dt;
        final double x=GDJoglScene.centerX(piece);
        final double y=GDJoglScene.centerY(piece);
        for (final Piece other : this.scene.pieces) {
            if (other==piece || other==this.actor || !other.collider || (piece.layers&other.masks)==0 || (other.layers&piece.masks)==0
                    || piece.z>=other.z+other.depth || other.z>=piece.z+piece.depth) { continue; }
            final double dx=GDJoglScene.centerX(other)-x;
            final double dy=GDJoglScene.centerY(other)-y;
            final double halfX=(span(piece,true)+span(other,true))*0.5;
            final double halfY=(span(piece,false)+span(other,false))*0.5;
            if (horizontal ? Math.abs(dy)>=halfY : Math.abs(dx)>=halfX) { continue; }
            final double delta=horizontal ? dx : dy;
            final double gap=Math.abs(delta)-(horizontal ? halfX : halfY);
            if (delta*travel>0 && gap>=-0.001 && gap<Math.abs(travel)) {
                travel=Math.copySign(Math.max(0,gap),travel);
                if (horizontal) { piece.vx=0; }
                else { piece.vy=0; }
            }
        }
        if (horizontal) { piece.x+=travel; }
        else { piece.y+=travel; }
    }

    static double hit(final Piece piece,final double[] origin,final double[] direction) {
        final double dx=GDJoglScene.centerX(piece)-origin[0];
        final double dy=GDJoglScene.centerY(piece)-origin[1];
        final double angle=Math.toRadians(piece.angle);
        final double c=Math.cos(angle);
        final double s=Math.sin(angle);
        final double[] center={dx*c+dy*s,dy*c-dx*s,piece.z+piece.depth/2-origin[2]};
        final double[] vector={direction[0]*c+direction[1]*s,direction[1]*c-direction[0]*s,direction[2]};
        final double[] half={piece.width/2,piece.height/2,piece.depth/2};
        double first=0;
        double last=Double.POSITIVE_INFINITY;
        for (int i=0;i<3;i++) {
            final double from=center[i];
            if (Math.abs(vector[i])<1e-9) {
                if (Math.abs(from)>half[i]) { return Double.POSITIVE_INFINITY; }
                continue;
            }
            final double a=(from-half[i])/vector[i];
            final double b=(from+half[i])/vector[i];
            first=Math.max(first,Math.min(a,b));
            last=Math.min(last,Math.max(a,b));
            if (first>last) { return Double.POSITIVE_INFINITY; }
        }
        return first;
    }

    static boolean raycast(final GDJoglScene scene,final String type,final double limit) {
        final double slope=Math.cos(scene.pitch);
        final double[] origin={scene.cameraX,scene.cameraY,scene.cameraZ};
        final double[] forward={Math.cos(scene.yaw)*slope,Math.sin(scene.yaw)*slope,-Math.sin(scene.pitch)};
        return cast(scene,type,origin,forward,limit);
    }

    static boolean ray(final GDJoglScene scene,final String type,final double x,final double y,final double z,
            final double heading,final double elevation,final double limit) {
        final double yaw=Math.toRadians(heading);
        final double angle=Math.toRadians(elevation);
        final double slope=Math.cos(angle);
        return cast(scene,type,new double[]{x,y,z},new double[]{Math.cos(yaw)*slope,Math.sin(yaw)*slope,Math.sin(angle)},limit);
    }

    static boolean segment(final GDJoglScene scene,final String type,final double x,final double y,final double z,
            final double targetX,final double targetY,final double targetZ) {
        final double dx=targetX-x;
        final double dy=targetY-y;
        final double dz=targetZ-z;
        final double length=Math.sqrt(dx*dx+dy*dy+dz*dz);
        if (length==0) { return false; }
        return cast(scene,type,new double[]{x,y,z},new double[]{dx/length,dy/length,dz/length},length);
    }

    static boolean cast(final GDJoglScene scene,final String type,final double[] origin,final double[] forward,final double limit) {
        double best=limit;
        scene.selection.remove(type);
        for (final Piece piece : scene.pieces) {
            if (!piece.matches(type)) { continue; }
            final double distance=hit(piece,origin,forward);
            if (distance<=best) {
                scene.selection.put(type,piece);
                best=distance;
            }
        }
        for (final String name : scene.grounds.keySet()) {
            if (!scene.belongs(name,type)) { continue; }
            final GDSceneTerrain surface=scene.grounds.get(name);
            final double step=Math.max(0.25,best/128);
            for (double d=0;d<=best;d+=step) {
                if (origin[2]+forward[2]*d>surface.ground(origin[0]+forward[0]*d,origin[1]+forward[1]*d)) { continue; }
                double low=Math.max(0,d-step);
                double high=d;
                for (int i=0;i<10;i++) {
                    final double mid=(low+high)/2;
                    if (origin[2]+forward[2]*mid>surface.ground(origin[0]+forward[0]*mid,origin[1]+forward[1]*mid)) { low=mid; }
                    else { high=mid; }
                }
                best=high;
                scene.selection.put(type,scene.bounds.get(name));
                break;
            }
        }
        if (!scene.selection.containsKey(type)) { return false; }
        scene.selectRay(scene.selection.get(type));
        scene.rayDistance=best;
        scene.rayX=origin[0]+forward[0]*best;
        scene.rayY=origin[1]+forward[1]*best;
        scene.rayZ=origin[2]+forward[2]*best;
        scene.rayHits++;
        return true;
    }
}
