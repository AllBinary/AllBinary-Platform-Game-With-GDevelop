package org.allbinary.game.scene3d;

/** An upright character moving among rotated static boxes in GDevelop coordinates. */
class GDSceneCharacterMotion<Piece extends GDSceneBody> {
    private final GDSceneEventState<Piece> scene;
    final Piece actor;
    void reset() {
        this.laneRemaining=0;
        this.forwardMax=this.initialForwardMax;
        this.fallLimit=this.initialFallLimit;
        this.jumpSpeed=this.initialJumpSpeed;
        this.permittedJump=false;
        this.forward=0;
        this.sideways=0;
        this.verticalVelocity=0;
        this.remaining=0;
        this.held=false;
        this.onFloor=false;
        this.actor.rotationY=0;
    }
    private final double gravity;
    private final double initialJumpSpeed;
    double jumpSpeed;
    private boolean permittedJump;
    void allowJump() { this.permittedJump=true; }
    private final double sustain;
    private final double initialFallLimit;
    double fallLimit;
    private final double step;
    private final double lateralMax;
    private final double lateralAcceleration;
    private final double lateralDeceleration;
    private final double initialForwardMax;
    double forwardMax;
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
            && Math.abs(this.actor.x-platform.centerX())<platform.width/2+this.actor.width/2
            && Math.abs(this.actor.y-platform.centerY())<platform.height/2+this.actor.height/2;
    }
    void steam(final String type, final double seconds) {
        for (final Piece p : this.scene.pieces) {
            if (!p.matches(type) || Math.hypot(this.actor.x-p.centerX(),this.actor.y-p.centerY())>=100) { continue; }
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
        final double away=Math.atan2(this.actor.y-p.centerY(),this.actor.x-p.centerX());
        this.impulseX=Math.cos(away)*speed;
        this.impulseY=Math.sin(away)*speed;
        this.verticalVelocity+=lift;
    }

    private boolean onFloor;
    private boolean held;
    private double laneDepth;
    private double laneDuration;
    private double laneRemaining;
    private int minimumLane;
    private int maximumLane;
    private int targetedLane;

    void configureLanes(final double depth, final int minimum, final int maximum, final double duration) {
        if (!(depth>0) || minimum>maximum || duration<0) { throw new IllegalArgumentException("Invalid lane configuration"); }
        this.laneDepth=depth;
        this.laneDuration=duration;
        this.minimumLane=minimum;
        this.maximumLane=maximum;
        this.laneRemaining=0;
    }

    void moveLane(final int direction) {
        if (this.laneDepth<=0 || this.laneRemaining>0) { return; }
        final int lane=(int)Math.floor(this.actor.centerY()/this.laneDepth);
        final int next=lane+direction;
        if (next<this.minimumLane || next>this.maximumLane) { return; }
        this.targetedLane=next;
        this.laneRemaining=this.laneDuration;
        if (this.laneDuration==0) { this.actor.y+=(next+0.5)*this.laneDepth-this.actor.centerY(); }
    }

    void advanceLane(final double seconds) {
        if (this.laneRemaining<=0 || seconds<=0) { return; }
        final double distance=(this.targetedLane+0.5)*this.laneDepth-this.actor.centerY();
        this.actor.y+=distance*Math.min(1,seconds/this.laneRemaining);
        this.laneRemaining=Math.max(0,this.laneRemaining-seconds);
    }

    GDSceneCharacterMotion(final GDSceneEventState<Piece> scene,final Piece actor,final double[] physics,
            final double[] pointer,final String[] controls) {
        this.scene=scene;
        this.actor=actor;
        this.actor.characterBody=true;
        this.gravity=physics[0];
        this.sustain=physics[2];
        final double sustainedDrop=this.gravity*this.sustain;
        this.initialJumpSpeed=Math.sqrt(sustainedDrop*sustainedDrop+2*this.gravity*physics[1])-sustainedDrop;
        this.jumpSpeed=this.initialJumpSpeed;
        this.initialFallLimit=physics[3];
        this.fallLimit=physics[3];
        this.step=physics[4];
        this.lateralMax=physics[5];
        this.lateralAcceleration=physics[6];
        this.lateralDeceleration=physics[7];
        this.initialForwardMax=physics[8];
        this.forwardMax=this.initialForwardMax;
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
        this.advanceLane(dt);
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
            final double bx=box.centerX();
            final double by=box.centerY();
            double base=this.scene.terrainZ(bx,by);
            for (final Piece support : this.scene.pieces) {
                if (!support.collider || support==box || support.z+support.depth>box.z+0.01) { continue; }
                if (Math.abs(bx-support.centerX())<(span(support,true)+span(box,true))/2
                        && Math.abs(by-support.centerY())<(span(support,false)+span(box,false))/2) {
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
            final double dx=body.centerX()-box.centerX();
            final double dy=body.centerY()-box.centerY();
            final double x=dx*cosine+dy*sine;
            final double y=dy*cosine-dx*sine;
            final double excessX=x-Math.max(-box.width/2,Math.min(box.width/2,x));
            final double excessY=y-Math.max(-box.height/2,Math.min(box.height/2,y));
            final double distance=Math.hypot(excessX,excessY);
            if (distance>=radius) { continue; }
            final double surface=box.z+box.depth;
            if (this.verticalVelocity<=0 && previous+(grounded?this.step:0)>=surface-0.001 && body.z<=surface) {
                if (!body.controllerShape.supports(body, box, surface, false)) { continue; }
                body.z=surface;
                this.verticalVelocity=0;
                this.onFloor=true;
                this.floorName=box.name;
                body.characterContact(box);
                if (this.remember) { this.scene.touch(box); }
                continue;
            }
            if (previous+body.depth<=box.z && body.z+body.depth>box.z) {
                if (!body.controllerShape.supports(body, box, box.z, true)) { continue; }
                body.z=box.z-body.depth;
                body.characterContact(box);
                this.verticalVelocity=0;
                this.remaining=0;
                continue;
            }
            if (body.z>=surface || body.z+body.depth<=box.z) { continue; }
            // Keep step-up, floor snapping and ceilings in the controller. Filter side contacts by the authored solids.
            if (!body.controllerShape.intersects(body,box,true)) { continue; }
            body.characterContact(box);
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
        final double terrain=this.scene.terrainZ(body.centerX(),body.centerY());
        if (body.z<=terrain && this.verticalVelocity<=0) {
            body.z=terrain;
            this.verticalVelocity=0;
            this.onFloor=true;
        }
        if (!grounded && this.onFloor) { this.scene.landings++; }
    }

    void update(final double seconds) {
        this.actor.characterContacts.clear();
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
        final boolean jump=this.actor.simulated.contains("Jump") || !manual && ((this.actor.keyboardMapped && this.scene.key(this.controls[4]))
                || (this.actor.joystickMapped && this.scene.jumpingButton()));
        this.actor.simulated.clear();
        if (jump && (this.permittedJump || !this.held && (this.onFloor || this.groundTime>0 || this.usedJumps<this.extraJumps))) {
            if (!this.onFloor && this.groundTime<=0) { this.usedJumps++; }
            this.groundTime=0;
            this.verticalVelocity=this.jumpSpeed;
            this.permittedJump=false;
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
        this.scene.cameraX=this.actor.centerX();
        this.scene.cameraY=this.actor.centerY();
        this.scene.cameraZ=this.actor.z+this.actor.depth+this.eyeOffset;
        this.scene.yaw=Math.toRadians(this.actor.angle);
        this.scene.pitch=Math.toRadians(this.actor.rotationY);
    }

    private static double span(final GDSceneBody box,final boolean horizontal) {
        final double angle=Math.toRadians(box.angle);
        final double c=Math.abs(Math.cos(angle));
        final double s=Math.abs(Math.sin(angle));
        return horizontal ? c*box.width+s*box.height : c*box.height+s*box.width;
    }

    private void advance(final Piece piece,final double dt,final boolean horizontal) {
        double travel=(horizontal ? piece.vx : piece.vy)*dt;
        final double x=piece.centerX();
        final double y=piece.centerY();
        for (final Piece other : this.scene.pieces) {
            if (other==piece || other==this.actor || !other.collider || (piece.layers&other.masks)==0 || (other.layers&piece.masks)==0
                    || piece.z>=other.z+other.depth || other.z>=piece.z+piece.depth) { continue; }
            final double dx=other.centerX()-x;
            final double dy=other.centerY()-y;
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

}
