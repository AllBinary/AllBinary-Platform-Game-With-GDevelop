package org.allbinary.game.scene3d;

import org.junit.Assert;
import org.junit.Test;

public final class GDPartialFromJoltPhysicsTest {
    @Test
    public void boxMassAndVerticalMotion() {
        final GDPartialFromJoltPhysics game = new GDPartialFromJoltPhysics(100);
        final GDSceneBody item = game.addBox(20,40,300,100,200,50,0,true,25);
        Assert.assertEquals(25,game.getMass(item),0.001);
        game.setVelocity(item,10,20,0);
        game.step(0.1f);
        Assert.assertTrue(item.x > 20 && item.y > 40 && item.z < 300);
        game.remove(item);
        game.close();
    }
}
