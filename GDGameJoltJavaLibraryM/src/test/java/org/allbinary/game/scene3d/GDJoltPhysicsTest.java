package org.allbinary.game.scene3d;

import org.junit.Assert;
import org.junit.Test;

public final class GDJoltPhysicsTest {
    @Test
    public void boxMassAndVerticalMotion() {
        final GDJoltPhysics game = new GDJoltPhysics(32,100);
        final int item = game.addBox(20,40,300,100,200,50,0,true,25);
        Assert.assertEquals(25,game.getMass(item),0.001);
        game.setVelocity(item,10,20,0);
        game.step(0.1f);
        final float[] position = game.getPosition(item);
        Assert.assertTrue(position[0] > 20 && position[1] > 40 && position[2] < 300);
        game.remove(item);
        game.close();
    }
    @Test
    public void sphereLandsOnPlatform() {
        final GDJoltPhysics game = new GDJoltPhysics(4,100);
        game.addBox(0,0,-10,1000,800,20,0,false,1);
        final int ball = game.addSphere(0,0,140,30,true,2);
        for (int i = 0; i < 180; i++) { game.step(1f/60); }
        Assert.assertEquals(30,game.getPosition(ball)[2],4);
        game.close();
    }
}
