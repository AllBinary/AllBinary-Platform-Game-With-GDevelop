package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import jolt.math.FVec3;
import jolt.math.Quat;
import jolt.physics.Activation;
import jolt.physics.body.Body;
import jolt.physics.body.BodyInterface;
import jolt.physics.body.MotionType;
import jolt.physics.body.MutableBody;
import jolt.physics.collision.ContactListener;
import jolt.physics.collision.ContactListenerFn;
import jolt.physics.collision.ContactManifold;
import jolt.physics.collision.ContactSettings;
import jolt.physics.collision.ShapeContact;
import jolt.physics.collision.ValidateResult;
import jolt.physics.collision.shape.HeightFieldShape;

/** Sync event edits before stepping, then return GD coordinates and selections to the scene. */
public final class GDJoltBodies<Piece extends GDSceneBody> extends GDSceneSphereMotion.Solver<Piece> implements ContactListenerFn {
    /** Project on the live height cell, including newly sculpted terrain and moving procedural tiles. */
    static final class Terrain extends GDSceneBody.ControllerShape {
        private final FVec3 result = FVec3.of();
        private final float[] patch = new float[9];
        private HeightFieldShape field = HeightFieldShape.of(this.patch,FVec3.of(),FVec3.of(1),3);
        int projections;

        @Override
        double surface(final float[] samples, final int at, final int stride, final double x, final double y) {
            // The flipped row order maps GD's top-right to bottom-left diagonal to Jolt's 00 to 11 diagonal.
            if (this.patch[0] != samples[at+stride] || this.patch[1] != samples[at+stride+1]
                    || this.patch[3] != samples[at] || this.patch[4] != samples[at+1]) {
                this.patch[0] = samples[at+stride];
                this.patch[1] = samples[at+stride+1];
                this.patch[3] = samples[at];
                this.patch[4] = samples[at+1];
                // Repeat the far row and column. Jolt's half-open grid now includes both edges
                // of the authored cell, including a stationary controller on an exact grid line.
                this.patch[2] = this.patch[1];
                this.patch[5] = this.patch[4];
                this.patch[6] = this.patch[3];
                this.patch[7] = this.patch[4];
                this.patch[8] = this.patch[4];
                this.field = HeightFieldShape.of(this.patch,FVec3.of(),FVec3.of(1),3);
            }
            if (!this.field.projectOntoSurface(FVec3.of((float) x,0,(float) (1-y)),this.result)) {
                return super.surface(samples,at,stride,x,y);
            }
            this.projections++;
            return this.result.getY();
        }
    }

    private final Terrain terrain = new Terrain();
    private final class Entry {
        final Piece piece;
        final int id;
        final GDJoltShape geometry;

        Entry(final Piece piece, final GDJoltPhysics physics, final GDSceneSphereMotion<Piece> scene) {
            this.piece = piece;
            this.geometry = new GDJoltShape(piece,scene);
            final Quat rotation = GDJoltShape.rotation(piece);
            this.id = physics.addBody(this.geometry.shape,this.geometry.position(piece,rotation),
                    rotation.mul(this.geometry.localRotation),this.geometry.motion,(float) this.geometry.mass);
        }

        boolean matches(final Piece current) {
            return this.piece == current && this.geometry.matches(current);
        }
    }

    private final ArrayList<Entry> entries=new ArrayList<>();
    private final HashMap<Integer,Piece> owners=new HashMap<>();
    private final HashSet<Long> seen=new HashSet<>();
    private final ArrayList<Piece> contacts=new ArrayList<>();
    private final ArrayList<Piece> active=new ArrayList<>();
    private float scale=100;
    private GDJoltPhysics physics=new GDJoltPhysics(1,100);

    public int getBodyCount() { return this.entries.size(); }

    /** Cumulative counts on shapes that still belong to this scene. */
    @Override
    String statistics(final ArrayList<Piece> actors) {
        int queries = 0;
        int hits = 0;
        for (final Piece actor : actors) {
            if (actor.controllerShape instanceof GDJoltShape) {
                final GDJoltShape shape = (GDJoltShape) actor.controllerShape;
                queries += shape.controllerQueries;
                hits += shape.controllerHits;
            }
        }
        return "Jolt bodies=" + this.getBodyCount() + " queries=" + queries
                + " hits=" + hits + " heightSamples=" + this.terrain.projections;
    }

    @Override public ValidateResult onContactValidate(final Body a, final Body b, final ShapeContact hit) {
        final Piece first=this.owners.get(a.getId());
        final Piece second=this.owners.get(b.getId());
        if ((first.layers&second.masks)==0 || (second.layers&first.masks)==0) {
            return ValidateResult.REJECT_ALL_CONTACTS_FOR_THIS_BODY_PAIR;
        }
        return ValidateResult.ACCEPT_ALL_CONTACTS_FOR_THIS_BODY_PAIR;
    }

    @Override public void onContactAdded(final Body a, final Body b, final ContactManifold hit, final ContactSettings settings) {
        final long pair=((long)Math.min(a.getId(),b.getId())<<32) | (Math.max(a.getId(),b.getId())&0xffffffffL);
        if (this.seen.add(pair)) {
            this.contacts.add(this.owners.get(a.isDynamic() ? a.getId() : b.getId()));
            this.contacts.add(this.owners.get(a.isDynamic() ? b.getId() : a.getId()));
        }
    }

    @Override public void onContactPersisted(final Body a, final Body b, final ContactManifold hit, final ContactSettings settings) {
        this.onContactAdded(a,b,hit,settings);
    }

    private boolean supported(final ArrayList<Piece> pieces) {
        this.active.clear();
        boolean moving = false;
        for (final Piece p : pieces) {
            if (!p.physicsActive || (!p.collider && !p.kinematic && !p.pushable)) { continue; }
            if (!p.carControllers.isEmpty() || p.meshCollider && (!p.model || p.pushable || p.kinematic)
                    || p.density <= 0 || p.worldScale <= 0 || p.restitution < 0 || p.restitution > 1
                    || p.drag < 0 || p.bodyFriction < 0) { return false; }
            if (!this.active.isEmpty() && p.worldScale != this.active.get(0).worldScale) { return false; }
            this.active.add(p);
            moving |= p.pushable;
        }
        return moving;
    }

    private void syncShapes(final GDSceneSphereMotion<Piece> scene) {
        final float units = (float) this.active.get(0).worldScale;
        boolean rebuild = this.scale != units || this.active.size() != this.entries.size();
        for (int i = 0; !rebuild && i < this.active.size(); i++) {
            rebuild = !this.entries.get(i).matches(this.active.get(i));
        }
        if (!rebuild) { return; }
        this.physics.close();
        this.scale = units;
        this.physics = new GDJoltPhysics(this.active.size(), units);
        this.physics.setGravity(0, 0, -1);
        this.physics.getWorld().setContactListener(ContactListener.of(this));
        this.entries.clear();
        this.owners.clear();
        for (final Piece p : this.active) {
            final Entry entry = new Entry(p, this.physics, scene);
            this.entries.add(entry);
            this.owners.put(entry.id, p);
        }
    }

    @Override
    void update(final ArrayList<Piece> pieces, final GDSceneSphereMotion<Piece> spheres,
                final double seconds, final boolean projectiles) {
        boolean controllers = spheres.characterMotion;
        for (final Piece p : pieces) {
            controllers |= !p.carControllers.isEmpty();
        }
        if (controllers) {
            spheres.terrain = this.terrain;
            // Controller solvers own acceleration, gravity and terrain. Share only the contact test.
            for (final Piece p : pieces) {
                if ((!p.characterBody && !p.collider && p.carControllers.isEmpty())
                        || p.density <= 0 || p.worldScale <= 0 || p.width <= 0 || p.height <= 0 || p.depth <= 0) {
                    p.controllerShape = GDSceneBody.DEFAULT_SHAPE;
                } else if (!(p.controllerShape instanceof GDJoltShape) || !((GDJoltShape) p.controllerShape).matches(p)) {
                    if (p.meshCollider && p.trunk <= 0) {
                        if (!p.model || p.pushable || p.kinematic) {
                            p.controllerShape = GDSceneBody.DEFAULT_SHAPE;
                            continue;
                        }
                        final ArrayList<double[]> faces = spheres.triangles(p);
                        p.controllerShape = faces.isEmpty() ? GDSceneBody.DEFAULT_SHAPE : new GDJoltShape(p,faces);
                    } else {
                        p.controllerShape = new GDJoltShape(p,spheres);
                    }
                }
            }
        }
        if (projectiles || controllers || seconds <= 0 || !this.supported(pieces)) {
            spheres.update(seconds);
            return;
        }
        this.syncShapes(spheres);
        spheres.clearContacts();
        this.seen.clear();
        this.contacts.clear();
        for (final Piece p : pieces) {
            if (p.pushable && p.physicsActive) { continue; }
            p.rotationX += p.spin[0] * seconds;
            p.rotationY += p.spin[1] * seconds;
            p.angle += p.spin[2] * seconds;
        }
        int steps = Math.max(1, (int) Math.ceil(seconds * 120));
        final BodyInterface bodies = this.physics.getWorld().getBodyInterface();
        for (final Entry entry : this.entries) {
            final Piece p = entry.piece;
            final MutableBody body = bodies.getBody(entry.id);
            final Quat pose = GDJoltShape.rotation(p);
            final FVec3 position = entry.geometry.position(p, pose);
            final Quat rotation = pose.mul(entry.geometry.localRotation);
            body.setRestitution((float) p.restitution);
            body.setFriction((float) p.bodyFriction);
            if (entry.geometry.motion == MotionType.KINEMATIC) {
                body.moveKinematic(position, rotation, (float) seconds);
                continue;
            }
            final boolean dynamic = entry.geometry.motion == MotionType.DYNAMIC;
            bodies.setPositionAndRotation(entry.id, position, rotation,
                    dynamic ? Activation.ACTIVATE : Activation.DONT_ACTIVATE);
            if (!dynamic) { continue; }
            body.setLinearDamping((float) p.drag);
            body.setGravityFactor((float) p.bodyGravity / this.scale);
            this.physics.setVelocity(entry.id, (float) p.vx, (float) p.vy, -(float) p.falling);
            body.setAngularVelocity(p.fixedRotation ? FVec3.of() : FVec3.of(
                    (float) Math.toRadians(-p.spin[0]), (float) Math.toRadians(p.spin[2]), (float) Math.toRadians(-p.spin[1])));
            final double speed = Math.hypot(Math.hypot(p.vx, p.vy), p.falling);
            final double distance = entry.geometry.shape.getInnerRadius() * this.scale * (p.bullet ? 0.25 : 0.5);
            steps = Math.max(steps, (int) Math.ceil(seconds * speed / Math.max(0.5, distance)));
        }
        final float dt = (float) (seconds / steps);
        for (int i = 0; i < steps; i++) {
            this.physics.step(dt);
            for (final Entry entry : this.entries) {
                if (entry.piece.fixedRotation && entry.geometry.motion == MotionType.DYNAMIC) {
                    bodies.getBody(entry.id).setAngularVelocity(FVec3.of());
                }
            }
        }
        for (final Entry entry : this.entries) {
            if (entry.geometry.motion == MotionType.DYNAMIC) {
                this.writeBack(entry, bodies.getBody(entry.id));
            }
        }
        for (int i = 0; i < this.contacts.size(); i += 2) {
            spheres.recordContact(this.contacts.get(i), this.contacts.get(i + 1));
        }
    }

    private void writeBack(final Entry entry, final MutableBody body) {
        final Piece p = entry.piece;
        final Quat pose = body.getRotation().mul(entry.geometry.localRotation.conjugated()).normalized();
        final FVec3 center = body.getPosition().sub(GDJoltShape.offset(p, pose));
        p.x += center.getX() * this.scale - p.centerX();
        p.y += -center.getZ() * this.scale - p.centerY();
        p.z += center.getY() * this.scale - p.centerZ();
        final FVec3 velocity = body.getLinearVelocity();
        p.vx = velocity.getX() * this.scale;
        p.vy = -velocity.getZ() * this.scale;
        p.falling = -velocity.getY() * this.scale;
        if (!p.fixedRotation) {
            final FVec3 angles = Quat.of(pose.getX(),-pose.getZ(),pose.getY(),pose.getW()).getEulerAngles();
            p.rotationX = -Math.toDegrees(angles.getX());
            p.rotationY = Math.toDegrees(angles.getY());
            p.angle = Math.toDegrees(angles.getZ());
            final FVec3 spin = body.getAngularVelocity();
            p.spin[0] = -Math.toDegrees(spin.getX());
            p.spin[1] = -Math.toDegrees(spin.getZ());
            p.spin[2] = Math.toDegrees(spin.getY());
        }
    }
}
