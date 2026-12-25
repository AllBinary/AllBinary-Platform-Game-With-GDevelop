

/*
* AllBinary Open License Version 1
* Copyright (c) 2011 AllBinary
*
* By agreeing to this license you and any business entity you represent are
* legally bound to the AllBinary Open License Version 1 legal agreement.
*
* You may obtain the AllBinary Open License Version 1 legal agreement from
* AllBinary or the root directory of AllBinary's AllBinary Platform repository.
*
* Created By: Travis Berthelot
*
*/
package org.allbinary.graphics.threed.min3d;

import org.allbinary.graphics.threed.world.ForestWorld;
import org.allbinary.graphics.threed.world.TreeTrunk;
import org.allbinary.graphics.threed.world.WorldWalker;

/**
 * Counts the metres and leaps of the walker for the achievements
 */
public class GDGameWalkerCounter
{
    //Farther in one tick is a new place and not a way
    private static final float FAR = 100;
    //A cactus is no tree and no tower
    private static final float HIGH = 300;

    private final GDGameAchievementScene gdGameAchievementScene;
    private final WorldWalker worldWalker;

    private int mode;
    private float x;
    private float y;
    private float z;
    private float leapX;
    private float leapZ;
    private boolean isLeaping;
    private boolean isAtTop;
    private boolean isFromTrunk;
    private TreeTrunk treeTrunk;

    public GDGameWalkerCounter(final GDGameAchievementScene gdGameAchievementScene, final WorldWalker worldWalker)
    {
        this.gdGameAchievementScene = gdGameAchievementScene;
        this.worldWalker = worldWalker;
    }

    public void count(final float seconds, final boolean isDryLand)
    {
        final int newMode = this.worldWalker.getMode();
        final float wayX = this.worldWalker.getX() - this.x;
        final float wayY = this.worldWalker.getY() - this.y;
        final float wayZ = this.worldWalker.getZ() - this.z;
        final float way = (float) Math.sqrt(wayX * wayX + wayZ * wayZ);
        this.gdGameAchievementScene.add("seconds", seconds);
        if (way < FAR) {
            if (newMode == WorldWalker.GROUND && this.mode == WorldWalker.GROUND) {
                this.gdGameAchievementScene.add(this.worldWalker.isSwimming() ? "swim" : this.worldWalker.isOnIce() ? "slide" : "run", way / ForestWorld.UNITS);
            } else if (newMode == WorldWalker.TRUNK && this.mode == WorldWalker.TRUNK && wayY > 0) {
                this.gdGameAchievementScene.add("climb", wayY / ForestWorld.UNITS);
            }
        }
        //A fall from an edge goes down at once
        if (newMode == WorldWalker.AIR && this.mode != WorldWalker.AIR && wayY > 0) {
            this.isLeaping = true;
            this.isFromTrunk = this.mode == WorldWalker.TRUNK;
            this.leapX = this.x;
            this.leapZ = this.z;
            this.gdGameAchievementScene.add("leaps", 1);
        }
        if (newMode != WorldWalker.AIR && this.isLeaping) {
            this.isLeaping = false;
            final float leapX = this.worldWalker.getX() - this.leapX;
            final float leapZ = this.worldWalker.getZ() - this.leapZ;
            this.gdGameAchievementScene.setMost("leap", (int) (Math.sqrt(leapX * leapX + leapZ * leapZ) / ForestWorld.UNITS));
            if (newMode == WorldWalker.TRUNK && this.isFromTrunk && this.treeTrunk != this.worldWalker.getTreeTrunk()) {
                this.gdGameAchievementScene.add("trees", 1);
            }
        }
        if (newMode == WorldWalker.TRUNK) {
            this.treeTrunk = this.worldWalker.getTreeTrunk();
        }
        final boolean isAtTopNow = this.worldWalker.isAtTop() && this.worldWalker.getTreeTrunk().height > HIGH;
        if (isAtTopNow && !this.isAtTop) {
            this.gdGameAchievementScene.add(isDryLand ? "towers" : "tops", 1);
        }
        //Counts again after it was off the trunk
        this.isAtTop = isAtTopNow || this.isAtTop && newMode == WorldWalker.TRUNK;
        this.mode = newMode;
        this.x += wayX;
        this.y += wayY;
        this.z += wayZ;
    }
}
