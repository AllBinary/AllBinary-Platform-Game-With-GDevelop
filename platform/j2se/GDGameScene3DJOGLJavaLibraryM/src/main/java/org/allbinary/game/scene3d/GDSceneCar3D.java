package org.allbinary.game.scene3d;

import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** Desktop PhysicsCar3D controller. Wheelbase kinematics and ground contacts use scene units. */
final class GDSceneCar3D {
    private final GDJoglScene scene;
    private final Piece body;
    private final String[] controls;
    private final double limit;
    private final double startSteer;
    private final double endSteer;
    private final double returnSteer;
    private final double mass;
    private final double engineTorque;
    private final double redline;
    private final double brakeTorque;
    private final double parkTorque;
    private final double radius;
    private final double wheelbase;
    private final double lift;
    private final double shiftUp;
    private final double shiftDown;
    private final double shiftDuration;
    private final double cornering;
    private final double gravity;
    private final double[] gears;
    private final double[] settings;
    private int gear=1;
    private double shifting;
    private double steering;
    private double vertical;
    private double speed;
    private boolean grounded;

    GDSceneCar3D(final GDJoglScene scene,final Piece body,final String[] controls,final double[] settings,final double[] gears) {
        this.scene=scene;
        this.body=body;
        this.controls=controls;
        this.limit=settings[0];
        this.startSteer=settings[1];
        this.endSteer=settings[2];
        this.returnSteer=settings[3];
        this.mass=settings[4];
        this.engineTorque=settings[5];
        this.redline=settings[6];
        this.brakeTorque=settings[7];
        this.parkTorque=settings[8];
        this.radius=settings[9];
        this.wheelbase=body.width-2*this.radius+settings[10]+settings[11];
        this.lift=this.radius+settings[12];
        this.shiftUp=settings[13];
        this.shiftDown=settings[14];
        this.shiftDuration=settings[15];
        this.cornering=settings[16];
        this.gravity=settings[17]*body.worldScale;
        this.gears=gears;
        this.settings=settings;
        if (this.radius<=0 || this.mass<=0 || this.limit<=0 || this.wheelbase<=0 || this.gravity<=0) {
            throw new IllegalArgumentException("Invalid PhysicsCar3D settings");
        }
    }

    GDSceneCar3D copyFor(final Piece piece) {
        return new GDSceneCar3D(this.scene,piece,this.controls,this.settings,this.gears);
    }

    private static double toward(final double current,final double target,final double amount) {
        return current+Math.max(-amount,Math.min(amount,target-current));
    }

    void reset() {
        this.gear=1;
        this.shifting=0;
        this.steering=0;
        this.speed=0;
        this.vertical=0;
        this.grounded=false;
    }

    private double driveInput;
    private double steeringInput;
    private boolean steeringSet;
    private boolean driveSet;
    void simulate(final boolean drive,final double value) {
        if (drive) { this.driveInput=value; this.driveSet=true; }
        else { this.steeringInput=value; this.steeringSet=true; }
    }

    void update(final double seconds) {
        final double steer=Math.max(-1,Math.min(1,(this.scene.key(this.controls[3])?1:0)
                -(this.scene.key(this.controls[2])?1:0)+(this.steeringSet ? this.steeringInput : this.scene.axis(true))));
        final int drive=(int)Math.signum((this.scene.key(this.controls[0])?1:0)-(this.scene.key(this.controls[1])?1:0)
                +(this.driveSet ? this.driveInput : -this.scene.axis(false,"Secondary")));
        this.steeringSet=false;
        this.driveSet=false;
        final boolean hand=this.scene.key(this.controls[4]);
        final int steps=Math.max(1,(int)Math.ceil(seconds*120));
        for (int i=0;i<steps;i++) { this.move(seconds/steps,drive,steer,hand); }
        this.scene.vehicleSpeed=this.speed;
        this.scene.steerAngle=this.steering;
    }

    private void move(final double dt,final int throttle,final double turn,final boolean hand) {
        final double scale=this.body.worldScale;
        final double rate=this.startSteer+(this.endSteer-this.startSteer)*Math.abs(this.steering/this.limit);
        this.steering=toward(this.steering,turn*this.limit,(turn==0?this.returnSteer:rate)*dt);
        this.shifting=Math.max(0,this.shifting-dt);
        final double rpm=Math.abs(this.speed*this.gears[this.gear])*60/(2*Math.PI*this.radius);
        if (this.shifting==0 && this.gear>0) {
            final int previous=this.gear;
            if (rpm>=this.shiftUp && this.gear+1<this.gears.length && this.gears[this.gear+1]>0) { this.gear++; }
            else if (rpm<this.shiftDown && this.gear>1) { this.gear--; }
            if (previous!=this.gear) { this.shifting=this.shiftDuration; }
        }
        if (this.grounded) {
            final double slope=this.gravity*Math.sin(Math.toRadians(this.body.rotationY));
            final double torque=hand ? this.parkTorque : this.brakeTorque;
            final double braking=Math.min(this.gravity,2*torque*scale*scale/(this.radius*this.mass));
            if (hand || (throttle*this.speed<0 && Math.abs(this.speed)>braking*dt)) {
                this.speed=toward(this.speed+slope*dt,0,braking*dt);
            } else if (throttle!=0 && this.shifting==0) {
                if (throttle<0) { this.gear=0; }
                else if (this.gear==0) { this.gear=1; }
                final double ratio=this.gears[this.gear];
                final double acceleration=Math.min(this.gravity,Math.abs(this.engineTorque*ratio)*scale*scale/(this.radius*this.mass));
                final double limit=this.redline*2*Math.PI*this.radius/(60*Math.abs(ratio));
                // A small rollback on a slope should not lock the driver in the braking branch.
                this.speed=toward(this.speed,Math.copySign(limit,ratio),acceleration*dt)+slope*dt;
            } else { this.speed+=slope*dt; }
            this.speed=toward(this.speed,0,0.015*this.gravity*dt);
            final double requested=this.speed*Math.tan(Math.toRadians(this.steering))/this.wheelbase;
            final double capacity=this.cornering*this.gravity/Math.max(1,Math.abs(this.speed));
            this.body.angle+=Math.toDegrees(Math.copySign(Math.min(capacity,Math.abs(requested)),requested)*dt);
        }
        this.speed*=Math.exp(-this.body.drag*dt);
        final double angle=Math.toRadians(this.body.angle);
        final double c=Math.cos(angle);
        final double s=Math.sin(angle);
        final double oldX=this.body.x;
        final double oldY=this.body.y;
        this.body.x+=c*this.speed*dt;
        this.body.y+=s*this.speed*dt;
        for (final Piece obstacle : this.scene.pieces) {
            if (obstacle==this.body || !obstacle.physicsActive || !obstacle.collider || (this.body.layers&obstacle.masks)==0 || (obstacle.layers&this.body.masks)==0) { continue; }
            if (obstacle.pushable) {
                this.displace(obstacle,dt,c,s);
            } else if (obstacle.rotationY==0 && obstacle.z+obstacle.depth>this.body.z+this.radius
                    && obstacle.z<this.body.z+this.body.depth
                    && Math.abs(this.body.x-GDJoglScene.centerX(obstacle))<((obstacle.trunk>0?obstacle.trunk:obstacle.width)+Math.abs(c)*this.body.width+Math.abs(s)*this.body.height)/2
                    && Math.abs(this.body.y-GDJoglScene.centerY(obstacle))<((obstacle.trunk>0?obstacle.trunk:obstacle.height)+Math.abs(s)*this.body.width+Math.abs(c)*this.body.height)/2) {
                this.body.move(oldX,oldY);
                this.speed=0;
                this.scene.contacts++;
            }
        }
        final double half=this.wheelbase/2;
        final double front=this.support(this.body.x+half*c,this.body.y+half*s);
        final double back=this.support(this.body.x-half*c,this.body.y-half*s);
        final double ground=(front+back)/2+this.lift;
        this.vertical-=this.gravity*dt;
        this.body.z+=this.vertical*dt;
        this.grounded=this.body.z<=ground;
        if (this.grounded) {
            this.body.z=ground;
            this.body.rotationY=-Math.toDegrees(Math.atan2(front-back,this.wheelbase));
            this.vertical=-this.speed*Math.sin(Math.toRadians(this.body.rotationY));
        } else {
            this.body.rotationY=toward(this.body.rotationY,0,50*dt);
        }
    }

    private double support(final double x,final double y) {
        double z=this.scene.terrainZ(x,y);
        for (final Piece ramp : this.scene.pieces) {
            if (!ramp.collider || ramp.pushable || ramp.model) { continue; }
            final double angle=Math.toRadians(ramp.angle);
            final double dx=x-GDJoglScene.centerX(ramp);
            final double dy=y-GDJoglScene.centerY(ramp);
            final double along=dx*Math.cos(angle)+dy*Math.sin(angle);
            if (Math.abs(dy*Math.cos(angle)-dx*Math.sin(angle))>ramp.height/2) { continue; }
            if (ramp.rotationY==0) {
                final double floor=ramp.z+ramp.depth;
                if (Math.abs(along)<=ramp.width/2 && floor<=this.body.z+this.radius) { z=Math.max(z,floor); }
                continue;
            }
            final double tilt=Math.toRadians(ramp.rotationY);
            final double c=Math.cos(tilt);
            final double s=Math.sin(tilt);
            if (Math.abs(along)>(Math.abs(c)*ramp.width+Math.abs(s)*ramp.depth)/2) { continue; }
            final double top=Math.min((ramp.width/2+Math.signum(s)*along*c)/Math.abs(s),
                    (ramp.depth/2-Math.signum(c)*along*s)/Math.abs(c));
            z=Math.max(z,ramp.z+ramp.depth/2+top);
        }
        return z;
    }

    private void displace(final Piece other,final double dt,final double c,final double s) {
        final double dx=GDJoglScene.centerX(other)-this.body.x;
        final double dy=GDJoglScene.centerY(other)-this.body.y;
        final double front=c*dx+s*dy;
        final double side=c*dy-s*dx;
        final double radius=Math.min(other.height,other.width)/2;
        if (Math.abs(front)<this.body.width/2+radius && Math.abs(side)<this.body.height/2+radius
                && this.body.z<other.z+other.depth && this.body.z+this.body.depth>other.z) {
            final double impulse=0.8*Math.abs(this.speed);
            if (Math.hypot(other.vx,other.vy)<impulse) {
                other.vx=c*this.speed*0.85-s*Math.copySign(impulse/2,side);
                other.vy=s*this.speed*0.85+c*Math.copySign(impulse/2,side);
                other.falling=-impulse*0.35;
                this.scene.contacts++;
            }
        }
        other.x+=other.vx*dt;
        other.y+=other.vy*dt;
        other.falling+=this.gravity*dt;
        other.z-=other.falling*dt;
        final double floor=this.support(GDJoglScene.centerX(other),GDJoglScene.centerY(other));
        if (other.z<floor) {
            other.z=floor;
            other.falling=0;
            final double attenuation=Math.exp(-3*dt);
            other.vx*=attenuation;
            other.vy*=attenuation;
        }
    }
}
