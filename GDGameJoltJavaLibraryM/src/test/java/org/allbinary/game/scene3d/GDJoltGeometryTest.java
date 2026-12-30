package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import jolt.math.FVec3;
import jolt.physics.body.MotionType;
import jolt.physics.collision.shape.CapsuleShape;
import jolt.physics.collision.shape.CylinderShape;
import jolt.physics.collision.shape.MeshShape;
import jolt.physics.collision.shape.SphereShape;
import org.allbinary.game.scene3d.GDJoglScene.Piece;
import org.junit.Assert;
import org.junit.Test;

public final class GDJoltGeometryTest implements GDSceneMeshQuery<Piece> {
    private final ArrayList<Piece> pieces = new ArrayList<>();
    private final HashMap<String, Piece> selected = new HashMap<>();
    private final ArrayList<double[]> triangles = new ArrayList<>();
    private final GDSceneSphereMotion<Piece> motion = new GDSceneSphereMotion<Piece>(this.pieces, this.selected, this);

    public ArrayList<double[]> meshBounds(final Piece piece) {
        throw new AssertionError("Unexpected bounding-box fallback");
    }

    public ArrayList<double[]> meshTriangles(final Piece piece) { return this.triangles; }
    private final GDJoltSceneBodies provider = new GDJoltSceneBodies();

    @Test
    public void liveTerrainProjectsBothTrianglesAndTracksSculpting() {
        final GDJoltBodiesTerrain terrain = new GDJoltBodiesTerrain();
        final float[] samples = {0,10,20,50};
        Assert.assertEquals(7.5,terrain.surface(samples,0,2,0.25,0.25),0.0001);
        Assert.assertEquals(32.5,terrain.surface(samples,0,2,0.75,0.75),0.0001);
        samples[3] = 100;
        Assert.assertEquals(57.5,terrain.surface(samples,0,2,0.75,0.75),0.0001);
        Assert.assertEquals(3,terrain.projections);
        Assert.assertEquals(100,terrain.surface(samples,0,2,1,1),0.0001);
        Assert.assertEquals(0,terrain.surface(samples,0,2,0,0),0.0001);
        Assert.assertEquals(10,terrain.surface(samples,0,2,1,0),0.0001);
        Assert.assertEquals(5,terrain.surface(samples,0,2,0.5,0),0.0001);
        Assert.assertEquals(55,terrain.surface(samples,0,2,1,0.5),0.0001);
        Assert.assertEquals(8,terrain.projections);
    }

    @Test
    public void controllersTestContactsAgainstAuthoredGeometry() {
        this.motion.characterMotion = true;
        final Piece actor = this.body("Driver",0,0,0,20,20,60);
        actor.characterBody = true;
        final Piece obstacle = this.body("Cone",18,18,0,20,20,60);
        obstacle.cylinder = true;
        this.tick();
        Assert.assertTrue(actor.controllerShape instanceof GDJoltShape);
        Assert.assertFalse(actor.controllerShape.intersects(actor,obstacle,true));
        obstacle.y = 0;
        Assert.assertTrue(actor.controllerShape.intersects(actor,obstacle,false));
        actor.characterBody = false;
        actor.width = 70;
        actor.angle = 90;
        obstacle.x = 0;
        obstacle.y = 40;
        this.tick();
        Assert.assertTrue(actor.controllerShape.intersects(actor,obstacle,false));
        actor.angle = 0;
        Assert.assertFalse(actor.controllerShape.intersects(actor,obstacle,true));
    }

    private Piece body(final String name, final double x, final double y, final double z,
            final double width, final double height, final double depth) {
        final Piece p = new Piece(name,"",new String[0],true,false,false,x,y,z,width,height,depth,0,0);
        p.collider = true;
        this.pieces.add(p);
        return p;
    }

    @Test
    public void controllerChecksFloorAndCeilingAtTheCrossing() {
        this.motion.characterMotion = true;
        final Piece player = this.body("Player",25,25,-40,20,20,50);
        player.characterBody = true;
        final Piece slab = this.body("Slab",0,0,0,100,100,5);
        this.tick();
        Assert.assertTrue(player.controllerShape.supports(player,slab,5,false));
        Assert.assertTrue(player.controllerShape.supports(player,slab,0,true));
        Assert.assertEquals(-40,player.z,0);
        slab.shapeOffsetX = 200;
        Assert.assertFalse(player.controllerShape.supports(player,slab,5,false));
        Assert.assertFalse(player.controllerShape.supports(player,slab,0,true));
    }

    private Piece ball(final double x, final double y, final double z) {
        final Piece p = this.body("Ball", x,y,z,10,10,10);
        p.pushable = true;
        p.centerAtOrigin = true;
        p.sphere = true;
        this.motion.active = true;
        return p;
    }

    @Test
    public void controllerHitsOnlyTheStem() {
        this.motion.characterMotion = true;
        final Piece player = this.body("Player", 0, 0, 0, 20, 20, 60);
        player.characterBody = true;
        player.centerAtOrigin = true;
        final Piece tree = this.body("Tree", 24, 0, 0, 100, 100, 120);
        tree.centerAtOrigin = true;
        tree.trunk = 10;
        this.tick();
        Assert.assertTrue(tree.controllerShape instanceof GDJoltShape);
        Assert.assertFalse(player.controllerShape.intersects(player,tree,true));
        tree.trunk = 40;
        this.tick();
        Assert.assertTrue(player.controllerShape.intersects(player,tree,false));
    }

    @Test
    public void controllerQueriesStaticMeshFaces() {
        this.motion.characterMotion = true;
        final Piece surface = this.body("Ramp",0,0,0,100,100,1);
        surface.centerAtOrigin = true;
        surface.meshCollider = true;
        // With the origin at the capsule centre, z=10.5 puts its lower tip 2 pixels through the face.
        final Piece player = this.body("Player",20,20,10.5,10,10,25);
        player.characterBody = true;
        player.centerAtOrigin = true;
        this.triangles.add(new double[]{0,0,0, 0,100,0, 100,0,0});
        this.tick();
        Assert.assertTrue(surface.controllerShape instanceof GDJoltShape);
        Assert.assertTrue(player.controllerShape.intersects(player,surface,false));
        player.z = -2;
        Assert.assertFalse(player.controllerShape.intersects(player,surface,true));
        player.z = 10.5;
        player.x = 80;
        player.y = 80;
        Assert.assertFalse(player.controllerShape.intersects(player,surface,true));
    }

    private void tick() {
        this.provider.update(this.pieces, this.motion, 1.0 / 120, false);
    }

    @Test
    public void roundedCapRejectsCornerAndRecordsKinematicHits() {
        final Piece capsule = this.body("Keeper",0,0,0,20,20,60);
        capsule.capsule = true;
        capsule.kinematic = true;
        capsule.collider = false;
        final GDJoltShape geometry = GDJoltShape.fromScene(capsule, this.motion);
        Assert.assertTrue(geometry.shape instanceof CapsuleShape);
        Assert.assertEquals(MotionType.KINEMATIC, geometry.motion);
        final Piece ball = this.ball(13,0,58);
        this.tick();
        Assert.assertFalse(this.motion.collision("Keeper","Ball"));
        ball.x = 10;
        this.tick();
        Assert.assertTrue(this.motion.collision("Keeper","Ball"));
        Assert.assertEquals(1,this.motion.strikes);
        Assert.assertSame(capsule, this.selected.get("Keeper"));
        Assert.assertTrue(ball.x > 10 || ball.z > 58);
    }

    @Test
    public void meshKeepsItsOpenRegionAndWinding() {
        final Piece mesh = this.body("Goal",0,0,0,100,100,1);
        mesh.meshCollider = true;
        this.triangles.add(new double[]{0,0,0, 0,100,0, 100,0,0});
        final GDJoltShape geometry = GDJoltShape.fromScene(mesh, this.motion);
        Assert.assertTrue(geometry.shape instanceof MeshShape);
        final Piece ball = this.ball(80,80,4);
        this.tick();
        Assert.assertFalse(this.motion.collision("Ball","Goal"));
        ball.x = 20;
        ball.y = 20;
        ball.z = -4;
        this.tick();
        Assert.assertFalse(this.motion.collision("Ball","Goal"));
        // A 3 pixel penetration exceeds the default 2 pixel contact slop.
        ball.z = 2;
        this.tick();
        Assert.assertTrue(this.motion.collision("Ball","Goal"));
        Assert.assertTrue(ball.z > 2);
        mesh.angle = 90;
        ball.x = -20;
        ball.z = 4;
        this.tick();
        Assert.assertTrue(this.motion.collision("Ball","Goal"));
    }

    @Test
    public void cylinderOrientationAndShapeOffsetsAreLocal() {
        final Piece cylinder = this.body("Rod",0,0,0,20,20,20);
        cylinder.cylinder = true;
        cylinder.shapeOrientation = "X";
        cylinder.shapeDimensionA = 5;
        cylinder.shapeDimensionB = 70;
        cylinder.shapeOffsetX = 15;
        cylinder.angle = 90;
        final GDJoltShape geometry = GDJoltShape.fromScene(cylinder, this.motion);
        Assert.assertTrue(geometry.shape instanceof CylinderShape);
        Assert.assertTrue(geometry.localRotation.rotateAxisY().isClose(FVec3.sAxisX()));
        final Piece ball = this.ball(0,52,10);
        this.tick();
        Assert.assertTrue(this.motion.collision("Ball","Rod"));
        cylinder.shapeOrientation = "Z";
        ball.y = 52;
        this.tick();
        Assert.assertFalse(this.motion.collision("Ball","Rod"));
        cylinder.cylinder = false;
        cylinder.capsule = true;
        cylinder.shapeDimensionB = 8;
        Assert.assertTrue(GDJoltShape.fromScene(cylinder,this.motion).shape instanceof SphereShape);
    }

    @Test
    public void dynamicBoxUsesMassOverrideAndRetainsRotation() {
        final Piece box = this.body("Crate",0,0,0,30,40,50);
        box.pushable = true;
        box.massOverride = 30;
        box.rotationX = 11;
        box.rotationY = 23;
        box.angle = 35;
        box.vx = 150;
        box.bodyGravity = 980;
        final GDJoltShape geometry = GDJoltShape.fromScene(box,this.motion);
        final GDJoltPhysics game = new GDJoltPhysics(1,100);
        final int id = game.addBody(geometry.shape,FVec3.zero(),GDJoltShape.rotation(box),geometry.motion,(float) geometry.mass);
        Assert.assertEquals(30,game.getMass(id),0.001);
        game.close();
        this.provider.update(this.pieces,this.motion,0.1,false);
        Assert.assertEquals(15,box.x,0.001);
        Assert.assertTrue(box.z < 0);
        Assert.assertEquals(11,box.rotationX,0.001);
        Assert.assertEquals(23,box.rotationY,0.001);
        Assert.assertEquals(35,box.angle,0.001);
    }

    @Test
    public void fastMovingSphereHitsThinTiltedObstacle() {
        final Piece wall = this.body("Wall",50,0,-50,1,100,100);
        wall.rotationY = 5;
        final Piece ball = this.ball(0,0,0);
        ball.vx = 10000;
        ball.bullet = true;
        this.provider.update(this.pieces,this.motion,0.01,false);
        Assert.assertTrue(this.motion.collision("Wall","Ball"));
        Assert.assertTrue(ball.x < 50);
    }
}
