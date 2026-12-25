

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

/**
 * For a scene that only has texts, like the one after a level: shows them over the forest of the scene before it
 */
public class GDGameLastForestWorld extends GDGameWorld
{
    private GDGameForestWorld gdGameForestWorld = GDGameForestWorld.getLastWorld();

    /**
     * The generated camera setup overrides this for a scene that shows achievements
     */
    protected GDGameAchievementScene getAchievementScene()
    {
        return GDGameAchievementScene.NULL_OBJECT;
    }

    @Override
    public void open() throws Exception
    {
        this.gdGameForestWorld = GDGameForestWorld.getLastWorld();
        this.getAchievementScene().open();
        if (!this.gdGameForestWorld.showAgain()) {
            super.open();
        }
    }

    @Override
    public void processTick(final float seconds)
    {
        this.getAchievementScene().processTick(seconds);
        this.gdGameForestWorld.rest(seconds);
    }

    @Override
    public boolean getCamera(final float cameraDistance, final float cameraHeight, final float targetHeight, final float[] positionArray, final float[] targetArray)
    {
        return this.gdGameForestWorld.getCamera(cameraDistance, cameraHeight, targetHeight, positionArray, targetArray);
    }
}
