package org.allbinary.game.scene3d;

import jolt.Jolt;

import jolt.math.FVec3;
import jolt.math.Quat;
import jolt.physics.Activation;
import jolt.physics.PhysicsSystem;
import jolt.physics.body.BodyCreationSettings;
import jolt.physics.body.BodyInterface;
import jolt.physics.body.MotionType;
import jolt.physics.body.OverrideMassProperties;
import jolt.physics.collision.shape.BoxShape;
import jolt.physics.collision.shape.ConvexShape;
import jolt.physics.collision.shape.Shape;
import jolt.physics.collision.shape.SphereShape;

/** GD positions are centres in pixels with Z up. Jolt uses metres with Y up. */
public final class GDJoltPhysics {
    private final PhysicsSystem world;
    private final float scale;

    public GDJoltPhysics(final int maxBodies, final float pixelsPerMetre) {
        if (!Jolt.isFinite(pixelsPerMetre) || pixelsPerMetre <= 0) {
            throw new IllegalArgumentException("pixelsPerMetre");
        }
        this.world = PhysicsSystem.withCapacity(maxBodies);
        this.scale = pixelsPerMetre;
    }

    public PhysicsSystem getWorld() { return this.world; }
    public void setGravity(final float x, final float y, final float z) {
        this.world.setGravity(FVec3.of(x,z,-y));
    }
    private FVec3 toMetres(final float x, final float y, final float z) {
        return FVec3.of(x/this.scale,z/this.scale,-y/this.scale);
    }
    private int add(final ConvexShape shape, final float x, final float y, final float z,
            final float angle, final boolean dynamic, final float density) {
        if (!Jolt.isFinite(density) || density <= 0) { throw new IllegalArgumentException("density"); }
        shape.setDensity(density);
        final Quat rotation = Quat.ofRotation(FVec3.sAxisY(),(float) Math.toRadians(angle));
        return this.addBody(shape,this.toMetres(x,y,z),rotation,dynamic ? MotionType.DYNAMIC : MotionType.STATIC,0);
    }
    int addBody(final Shape shape, final FVec3 position, final Quat rotation, final MotionType motion, final float mass) {
        final BodyCreationSettings settings = BodyCreationSettings.of(shape,position,rotation,motion,
                (short) (motion == MotionType.STATIC ? 0 : 1));
        if (motion == MotionType.DYNAMIC && mass > 0) {
            settings.setOverrideMassProperties(OverrideMassProperties.CALCULATE_INERTIA);
            settings.getMassPropertiesOverride().setMass(mass);
        }
        return this.world.getBodyInterface().createAndAddBody(settings,
                motion == MotionType.STATIC ? Activation.DONT_ACTIVATE : Activation.ACTIVATE);
    }
    public int addBox(final float x, final float y, final float z, final float width, final float height,
            final float depth, final float angle, final boolean dynamic, final float density) {
        final FVec3 halfExtent = FVec3.of(width,depth,height).mul(0.5f/this.scale);
        return this.add(BoxShape.of(halfExtent,0),x,y,z,angle,dynamic,density);
    }
    public int addSphere(final float x, final float y, final float z, final float radius,
            final boolean dynamic, final float density) {
        return this.add(SphereShape.of(radius/this.scale),x,y,z,0,dynamic,density);
    }
    public void setVelocity(final int id, final float x, final float y, final float z) {
        this.world.getBodyInterface().setLinearVelocity(id,this.toMetres(x,y,z));
    }
    public float[] getPosition(final int id) {
        final FVec3 p = this.world.getBodyInterface().getBody(id).getPosition();
        return new float[]{p.getX()*this.scale,-p.getZ()*this.scale,p.getY()*this.scale};
    }
    public float getMass(final int id) {
        final float inverse = this.world.getBodyInterface().getBody(id).getInverseMass();
        if (inverse > 0) { return 1 / inverse; }
        return this.world.getBodyInterface().getShape(id).getMass();
    }
    public void remove(final int id) {
        final BodyInterface bodies = this.world.getBodyInterface();
        bodies.removeBody(id);
        bodies.destroyBody(id);
    }
    public void step(final float seconds) {
        this.world.update(seconds,Math.max(1,(int)Math.ceil(seconds*60)));
    }
    public void close() { this.world.delete(); }
}
