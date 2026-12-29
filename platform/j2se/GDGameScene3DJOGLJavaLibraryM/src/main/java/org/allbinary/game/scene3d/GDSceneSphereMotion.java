package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.function.Function;

/** Physics3D spheres, with contact selection retained until the end of each event. */
final class GDSceneSphereMotion<Piece extends GDSceneBody> {
    private final ArrayList<Piece> pieces;
    private final HashMap<String,Piece> selection;
    private final Function<Piece,ArrayList<double[]>> meshBounds;
    private Function<Piece,ArrayList<double[]>> meshTriangles;
    private Solver<Piece> solver = new Solver<>();
    private final ArrayList<Piece> contacts=new ArrayList<>();
    private final HashMap<Piece,ArrayList<double[]>> faces=new HashMap<>();
    boolean active;
    boolean characterMotion;
    GDSceneBody.ControllerShape terrain = GDSceneBody.DEFAULT_SHAPE;
    int strikes;
    GDSceneSphereMotion(final ArrayList<Piece> pieces,final HashMap<String,Piece> selection,
            final Function<Piece,ArrayList<double[]>> meshBounds) {
        this(pieces,selection,meshBounds,piece -> new ArrayList<>());
    }

    GDSceneSphereMotion(final ArrayList<Piece> pieces,final HashMap<String,Piece> selection,
            final Function<Piece,ArrayList<double[]>> meshBounds,
            final Function<Piece,ArrayList<double[]>> meshTriangles) {
        this.pieces=pieces;
        this.selection=selection;
        this.meshBounds=meshBounds;
        this.meshTriangles=meshTriangles;
    }

    ArrayList<double[]> triangles(final Piece piece) { return this.meshTriangles.apply(piece); }

    /** The shared scene stays usable without a dependency on an optional solver. */
    static class Solver<Actor extends GDSceneBody> {
        String statistics(final ArrayList<Actor> actors) { return ""; }
        void update(final ArrayList<Actor> actors, final GDSceneSphereMotion<Actor> scene,
                final double seconds, final boolean projectiles) {
            scene.update(seconds);
        }
    }

    boolean customSolver;
    String statistics() {
        final String readings=this.solver.statistics(this.pieces);
        if (this.characterMotion || readings.isEmpty()) { return readings; }
        String moving="";
        String paddle="";
        for (final Piece body : this.pieces) {
            if (!body.physicsActive || !body.carControllers.isEmpty()) { continue; }
            if (body.pushable && moving.isEmpty()) {
                moving=" dynamic="+body.name+" at="+Math.round(body.x)+","+Math.round(body.y)+","+Math.round(body.z);
            } else if (body.kinematic && paddle.isEmpty()) {
                paddle=" kinematic="+body.name+" at="+Math.round(body.x)+","+Math.round(body.y)+","+Math.round(body.z);
            }
        }
        return readings+moving+paddle;
    }
    void useSolver(final Solver<Piece> solver) {
        this.solver = solver;
        this.customSolver = true;
    }
    void useTriangles(final Function<Piece,ArrayList<double[]>> triangles) { this.meshTriangles = triangles; }
    void step(final double seconds, final boolean projectiles, final boolean hasCharacters) {
        this.characterMotion = hasCharacters;
        this.advanceKinematic(seconds);
        this.solver.update(this.pieces, this, seconds, projectiles);
    }

    // A kinematic body can be positioned directly or driven by a velocity action.
    // Advance only the latter before the solver calculates contact velocities.
    void advanceKinematic(final double seconds) {
        for (final Piece piece : this.pieces) {
            if (!piece.velocityDriven || !piece.kinematic || !piece.physicsActive) { continue; }
            piece.x+=piece.vx*seconds;
            piece.y+=piece.vy*seconds;
            piece.z-=piece.falling*seconds;
        }
    }

    void velocity(final Piece piece,final boolean angular,final int axis,final double speed) {
        if (!angular && piece.kinematic) { piece.velocityDriven=true; }
        if (angular) { piece.spin[axis]=speed; }
        else if (axis==0) { piece.vx=speed; }
        else if (axis==1) { piece.vy=speed; }
        else { piece.falling=-speed; }
    }

    boolean collision(final String name,final String other) {
        for (int i=0;i<this.contacts.size();i+=2) {
            final Piece p=this.contacts.get(i);
            final Piece q=this.contacts.get(i+1);
            final boolean forward=p.matches(name) && q.matches(other);
            if (forward || (q.matches(name) && p.matches(other))) {
                this.selection.put(name,forward?p:q);
                this.selection.put(other,forward?q:p);
                return true;
            }
        }
        for (final Piece actor : this.pieces) {
            if (!actor.characterBody || !actor.physicsActive || actor.characterContacts.isEmpty()) { continue; }
            final boolean first=actor.matches(name);
            final boolean second=actor.matches(other);
            if (!first && !second) { continue; }
            for (final Piece obstacle : this.pieces) {
                if (!obstacle.physicsActive || !actor.characterContacts.contains(obstacle)) { continue; }
                final boolean forward=first && obstacle.matches(other);
                if (forward || second && obstacle.matches(name)) {
                    this.selection.put(name,forward ? actor : obstacle);
                    this.selection.put(other,forward ? obstacle : actor);
                    return true;
                }
            }
        }
        return false;
    }

    void resolve(final Piece ball,final Piece obstacle,final double radius) {
        final double dx=ball.x-obstacle.centerX();
        final double dy=ball.y-obstacle.centerY();
        final double dz=ball.centerZ()-obstacle.centerZ();
        if (Math.abs(dx)>obstacle.width/2+radius && Math.abs(dx)>obstacle.height/2+radius) { return; }
        final double heading=Math.toRadians(obstacle.angle);
        final double c=Math.cos(heading);
        final double s=Math.sin(heading);
        final double x=c*dx+s*dy;
        final double y=c*dy-s*dx;
        if (obstacle.meshCollider && obstacle.model) {
            final ArrayList<double[]> bounds=this.faces.computeIfAbsent(obstacle,this.meshBounds);
            final double height=ball.centerZ()-obstacle.z;
            for (final double[] box : bounds) {
                final double u=x-Math.max(box[0],Math.min(x,box[3]));
                final double v=y-Math.max(box[1],Math.min(y,box[4]));
                final double w=height-Math.max(box[2],Math.min(height,box[5]));
                if (u*u+v*v+w*w<radius*radius) {
                    this.respond(ball,obstacle,radius,c,s,u,v,w);
                    return;
                }
            }
            return;
        }
        final double gapX=x-Math.max(-obstacle.width/2,Math.min(obstacle.width/2,x));
        final double gapY=y-Math.max(-obstacle.height/2,Math.min(obstacle.height/2,y));
        final double gapZ=dz-Math.max(-obstacle.depth/2,Math.min(obstacle.depth/2,dz));
        this.respond(ball,obstacle,radius,c,s,gapX,gapY,gapZ);
    }

    private void respond(final Piece ball,final Piece obstacle,final double radius,final double c,final double s,
            final double gapX,final double gapY,final double gapZ) {
        final double distance=Math.sqrt(gapX*gapX+gapY*gapY+gapZ*gapZ);
        if (distance>=radius) { return; }
        this.recordContact(ball,obstacle);
        if (distance<1e-8) { return; }
        final double nx=(c*gapX-s*gapY)/distance;
        final double ny=(s*gapX+c*gapY)/distance;
        final double nz=gapZ/distance;
        ball.x+=nx*(radius-distance);
        ball.y+=ny*(radius-distance);
        ball.z+=nz*(radius-distance);
        final double inward=ball.vx*nx+ball.vy*ny-ball.falling*nz;
        if (inward<0) {
            final double impulse=-inward*(1+Math.max(ball.restitution,obstacle.restitution));
            ball.vx+=nx*impulse;
            ball.vy+=ny*impulse;
            ball.falling-=nz*impulse;
        }
    }

    void recordContact(final Piece ball,final Piece obstacle) {
        this.contacts.add(ball);
        this.contacts.add(obstacle);
        if (obstacle.kinematic) { this.strikes++; }
    }

    void clearContacts() {
        this.contacts.clear();
    }

    void update(final double seconds) {
        this.clearContacts();
        if (!this.active || seconds<=0) { return; }
        for (final Piece ball : this.pieces) {
            ball.rotationX+=ball.spin[0]*seconds;
            ball.rotationY+=ball.spin[1]*seconds;
            ball.angle+=ball.spin[2]*seconds;
            if (!ball.sphere || !ball.pushable || !ball.physicsActive) { continue; }
            final double radius=Math.min(ball.width,Math.min(ball.height,ball.depth))/2;
            final double velocity=Math.hypot(Math.hypot(ball.vx,ball.vy),ball.falling);
            final int steps=(int)Math.ceil(seconds*Math.max(120,velocity/Math.max(1,radius*0.5)));
            final double dt=seconds/steps;
            for (int i=0;i<steps;i++) {
                ball.falling+=ball.bodyGravity*dt;
                ball.x+=ball.vx*dt;
                ball.y+=ball.vy*dt;
                ball.z-=ball.falling*dt;
                final double drag=Math.exp(-ball.drag*dt);
                ball.vx*=drag;
                ball.vy*=drag;
                ball.falling*=drag;
                for (final Piece other : this.pieces) {
                    if (other==ball || (!other.collider && !other.kinematic)
                            || (ball.layers&other.masks)==0 || (other.layers&ball.masks)==0) { continue; }
                    this.resolve(ball,other,radius);
                }
            }
        }
    }
}
