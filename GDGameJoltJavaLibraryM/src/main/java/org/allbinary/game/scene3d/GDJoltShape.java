package org.allbinary.game.scene3d;

import java.util.ArrayList;
import jolt.math.FVec3;
import jolt.math.Quat;
import jolt.physics.body.MotionType;
import jolt.physics.collision.ShapeContact;
import jolt.physics.collision.shape.BoxShape;
import jolt.physics.collision.shape.CapsuleShape;
import jolt.physics.collision.shape.ConvexShape;
import jolt.physics.collision.shape.CylinderShape;
import jolt.physics.collision.shape.MeshShape;
import jolt.physics.collision.shape.Shape;
import jolt.physics.collision.shape.SphereShape;

/** GD geometry in pixels (Z up) mapped to Jolt meters (Y up). */
final class GDJoltShape extends GDSceneBody.ControllerShape {
    private final double scale;
    private final boolean character;
    int controllerQueries;
    private final double width;
    private final double height;
    private final double depth;
    private final double a;
    private final double b;
    private final double c;
    private final double modelRotationX;
    private final double modelRotationZ;
    private final boolean sphere;
    private final boolean capsule;
    private final boolean cylinder;
    private final boolean mesh;
    private final String orientation;
    final MotionType motion;
    final double density;
    final double mass;
    final Quat localRotation;
    final Shape shape;

    <Piece extends GDSceneBody> GDJoltShape(final Piece p, final GDSceneSphereMotion<Piece> scene) {
        this.width = p.width;
        this.scale = p.worldScale;
        this.character = p.characterBody;
        this.height = p.height;
        this.depth = p.depth;
        this.a = p.shapeDimensionA;
        this.b = p.shapeDimensionB;
        this.c = p.shapeDimensionC;
        this.modelRotationX = p.modelRotationX;
        this.modelRotationZ = p.modelRotationZ;
        this.sphere = p.sphere;
        this.capsule = p.capsule || this.character;
        this.cylinder = p.cylinder;
        this.mesh = p.meshCollider;
        this.orientation = p.shapeOrientation;
        this.motion = GDJoltShape.motion(p);
        this.density = p.density;
        this.mass = p.massOverride;
        this.localRotation = this.axialRotation();
        this.shape = this.mesh ? GDJoltShape.mesh(scene.triangles(p),p.worldScale) : this.convex(p.worldScale);
    }

    private static MotionType motion(final GDSceneBody p) {
        return p.pushable ? MotionType.DYNAMIC : p.kinematic ? MotionType.KINEMATIC : MotionType.STATIC;
    }

    boolean matches(final GDSceneBody p) {
        return this.motion == GDJoltShape.motion(p) && this.density == p.density && this.mass == p.massOverride
                && this.width == p.width && this.height == p.height && this.depth == p.depth
                && this.scale == p.worldScale && this.character == p.characterBody
                && this.sphere == p.sphere && this.capsule == (p.capsule || p.characterBody) && this.mesh == p.meshCollider
                && this.cylinder == p.cylinder && this.orientation.equals(p.shapeOrientation)
                && this.a == p.shapeDimensionA && this.b == p.shapeDimensionB && this.c == p.shapeDimensionC
                && (!this.mesh || (this.modelRotationX == p.modelRotationX && this.modelRotationZ == p.modelRotationZ));
    }

    @Override
    boolean intersects(final GDSceneBody actor, final GDSceneBody obstacle, final boolean approximate) {
        if (!(obstacle.controllerShape instanceof GDJoltShape) || this.scale != obstacle.worldScale) {
            return approximate;
        }
        final GDJoltShape other = (GDJoltShape) obstacle.controllerShape;
        final Quat rotation = this.character ? Quat.ofIdentity() : GDJoltShape.rotation(actor);
        final Quat otherRotation = GDJoltShape.rotation(obstacle);
        this.controllerQueries++;
        return ShapeContact.collide(this.shape, this.position(actor,rotation), rotation.mul(this.localRotation),
                other.shape, other.position(obstacle,otherRotation), otherRotation.mul(other.localRotation)).isHit();
    }

    private Quat axialRotation() {
        if (this.capsule || this.cylinder) {
            if ("X".equals(this.orientation)) { return Quat.sRotation(FVec3.sAxisZ(), (float) (-Math.PI / 2)); }
            if ("Y".equals(this.orientation)) { return Quat.sRotation(FVec3.sAxisX(), (float) (-Math.PI / 2)); }
        }
        return Quat.ofIdentity();
    }

    private static double dimension(final double value, final double automatic) {
        return value > 0 ? value : automatic > 0 ? automatic : 1;
    }

    private ConvexShape convex(final double scale) {
        final ConvexShape result;
        if (this.capsule || this.cylinder) {
            final double width = "X".equals(this.orientation) ? this.depth : this.width;
            final double height = "Y".equals(this.orientation) ? this.depth : this.height;
            final double depth = "X".equals(this.orientation) ? this.width : "Y".equals(this.orientation) ? this.height : this.depth;
            final float radius = (float) (this.character ? Math.min(width,height) / (2 * scale)
                    : GDJoltShape.dimension(this.a, Math.sqrt(width * height) / 2) / scale);
            final float halfHeight = (float) (GDJoltShape.dimension(this.b, depth) / (2 * scale));
            if (this.cylinder) {
                result = CylinderShape.of(halfHeight, radius, 0);
            } else if (halfHeight > radius) {
                result = CapsuleShape.of(halfHeight - radius, radius);
            } else {
                result = SphereShape.of(radius);
            }
        } else if (this.sphere) {
            final double radius = GDJoltShape.dimension(this.a, Math.cbrt(this.width * this.height * this.depth) / 2);
            result = SphereShape.of((float) (radius / scale));
        } else {
            final FVec3 extents = FVec3.of((float) GDJoltShape.dimension(this.a, this.width),
                    (float) GDJoltShape.dimension(this.c, this.depth), (float) GDJoltShape.dimension(this.b, this.height));
            result = BoxShape.of(extents.mul((float) (0.5 / scale)), 0);
        }
        result.setDensity((float) this.density);
        return result;
    }

    private static MeshShape mesh(final ArrayList<double[]> triangles, final double scale) {
        if (triangles.isEmpty()) { throw new IllegalArgumentException("A mesh collider requires indexed faces"); }
        final FVec3[] vertices = new FVec3[triangles.size() * 3];
        final int[] indices = new int[vertices.length];
        int index = 0;
        for (final double[] face : triangles) {
            if (face.length != 9) { throw new IllegalArgumentException("Expected three XYZ vertices per triangle"); }
            for (int i = 0; i < 9; i += 3) {
                vertices[index] = GDJoltShape.point(face[i], face[i+1], face[i+2], scale);
                index++;
            }
            // The GL model-to-GD Y reflection reverses winding. Restore front faces for Jolt.
            indices[index-3] = index-3;
            indices[index-2] = index-1;
            indices[index-1] = index-2;
        }
        return MeshShape.of(vertices, indices);
    }

    static FVec3 point(final double x, final double y, final double z, final double scale) {
        return FVec3.of((float) (x / scale), (float) (z / scale), (float) (-y / scale));
    }

    static Quat rotation(final GDSceneBody p) {
        // Match GDJoglScene's yaw, pitch and roll after changing the Y and Z axes.
        final Quat yaw = Quat.sRotation(FVec3.sAxisY(), (float) Math.toRadians(p.angle));
        final Quat pitch = Quat.sRotation(FVec3.sAxisZ(), (float) Math.toRadians(-p.rotationY));
        final Quat roll = Quat.sRotation(FVec3.sAxisX(), (float) Math.toRadians(-p.rotationX));
        return yaw.mul(pitch).mul(roll).normalized();
    }

    static FVec3 offset(final GDSceneBody p, final Quat pose) {
        return pose.rotate(GDJoltShape.point(p.shapeOffsetX, p.shapeOffsetY, p.shapeOffsetZ, p.worldScale));
    }

    FVec3 position(final GDSceneBody p, final Quat pose) {
        // Mesh vertices already use the GL model origin, not the box center.
        final double z = this.mesh ? (p.centeredZ ? p.z - p.depth / 2 : p.z) : p.centerZ();
        return GDJoltShape.point(p.centerX(), p.centerY(), z, p.worldScale).add(GDJoltShape.offset(p, pose));
    }
}
