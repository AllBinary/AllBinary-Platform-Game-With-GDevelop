package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.ServiceLoader;
import org.allbinary.game.scene3d.GDJoglScene.Piece;
import org.junit.Assert;
import org.junit.Test;

public final class GDJoltSceneBodiesTest implements GDSceneMeshQuery<Piece> {
    private final ArrayList<Piece> pieces=new ArrayList<>();
    private final HashMap<String,Piece> selected=new HashMap<>();
    private final GDSceneSphereMotion<Piece> motion=new GDSceneSphereMotion<Piece>(this.pieces,this.selected,this);

    public ArrayList<double[]> meshBounds(final Piece piece) { return new ArrayList<double[]>(); }
    public ArrayList<double[]> meshTriangles(final Piece piece) { return new ArrayList<double[]>(); }
    private final GDSceneRigidBodies provider=ServiceLoader.load(GDSceneRigidBodies.class).iterator().next();

    private Piece ball(final String name, final double x) {
        final Piece p=new Piece(name,"",new String[0],true,false,false,x,0,0,20,20,20,0,0);
        p.collider=true;
        p.sphere=true;
        p.pushable=true;
        p.restitution=1;
        this.pieces.add(p);
        this.motion.active=true;
        return p;
    }

    @Test public void equalMassCollisionTransfersVelocityAndSelectsBoth() {
        Assert.assertEquals("Jolt",this.provider.library());
        final Piece first=this.ball("A",0);
        final Piece second=this.ball("B",21);
        this.motion.velocity(first,false,0,120);
        this.provider.update(this.pieces,this.motion,0.02,false);
        Assert.assertTrue(this.motion.collision("B","A"));
        Assert.assertSame(first,this.selected.get("A"));
        Assert.assertSame(second,this.selected.get("B"));
        Assert.assertEquals(120,second.vx,0.01);
        Assert.assertEquals(0,first.vx,0.01);
    }

    @Test public void masksRemovalAndEventEdits() {
        final Piece first=this.ball("A",0);
        final Piece second=this.ball("B",21);
        second.masks=0;
        first.vx=120;
        this.provider.update(this.pieces,this.motion,0.02,false);
        Assert.assertFalse(this.motion.collision("A","B"));
        Assert.assertEquals(2.4,first.x,0.001);
        this.pieces.remove(second);
        first.x=300;
        this.motion.velocity(first,false,0,-20);
        this.motion.velocity(first,false,1,40);
        this.motion.velocity(first,false,2,80);
        this.provider.update(this.pieces,this.motion,0.1,false);
        Assert.assertEquals(298,first.x,0.001);
        Assert.assertEquals(4,first.y,0.001);
        Assert.assertEquals(8,first.z,0.001);
        Assert.assertFalse(this.motion.collision("A","B"));
    }

    @Test public void gravityAndKinematicContact() {
        final Piece first=this.ball("A",0);
        first.bodyGravity=980;
        final Piece floor=this.ball("Ground",0);
        floor.sphere=false;
        floor.pushable=false;
        floor.kinematic=true;
        floor.z=-21;
        this.provider.update(this.pieces,this.motion,0.06,false);
        Assert.assertTrue(this.motion.collision("Ground","A"));
        Assert.assertEquals(1,this.motion.strikes);
        // A drop of one pixel stays below Jolt's 1 m/s restitution threshold.
        Assert.assertEquals(0,first.falling,0.01);
        first.z=15;
        this.provider.update(this.pieces,this.motion,0.2,false);
        Assert.assertTrue(first.falling<0);
        Assert.assertEquals(-21,floor.z,0);
    }
}
