package org.allbinary.game.scene3d;

import org.allbinary.game.scene3d.GDJoglScene.Piece;
import org.junit.Assert;
import org.junit.Test;

public final class GDSceneLaneTest {
    @Test
    public void changeLanesInBothDirectionsWithoutInterruptingAnActiveMove() {
        final Piece player=new Piece("Player","",new String[0],true,false,false,0,240,0,60,60,100,0,0);
        final GDSceneCharacterMotion<Piece> movement=new GDSceneCharacterMotion<>(new GDJoglScene(),player,
                new double[]{1000,150,0,300,20,400,800,800,500,2000,1500},new double[0],new String[0]);
        movement.configureLanes(160,0,2,0.3);
        movement.moveLane(1);
        movement.advanceLane(0.15);
        Assert.assertEquals(320,player.centerY(),0.01);
        movement.moveLane(-1);
        movement.advanceLane(0.2);
        Assert.assertEquals(400,player.centerY(),0.01);
        movement.moveLane(1);
        movement.advanceLane(0.3);
        Assert.assertEquals(400,player.centerY(),0.01);
        movement.moveLane(-1);
        movement.advanceLane(0.3);
        Assert.assertEquals(240,player.centerY(),0.01);
    }
}
