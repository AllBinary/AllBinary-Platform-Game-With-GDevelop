/*
 *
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
// Generated Code Do Not Modify
// package org.allbinary.game.layer.behavior

class DestroyOutsideBehavior : GDBehavior
{
    GDUtil@ gdUtil_DestroyOutsideBehavior;

    // Java field initializers run after the super constructor
    void jfields_DestroyOutsideBehavior()
    {
    @this.gdUtil_DestroyOutsideBehavior = GDUtil::getInstance();
    }

    DestroyOutsideBehavior@ jinit_DestroyOutsideBehavior()
    {
        this.jinit_GDBehavior();
        this.jfields_DestroyOutsideBehavior();
        return this;
    }
    

    bool process(BasicArrayList@ gameLayerList, int index, Graphics@ graphics)
    {
        return this.process(gameLayerList, index, graphics, 0);
    }
    

    bool process(BasicArrayList@ gameLayerList, int index, Graphics@ graphics, double border)
    {
        auto jo1 = this.SceneWindowWidth(); return this.process(gameLayerList, index, graphics, border, jo1, this.SceneWindowHeight());
    }
    

    bool process(BasicArrayList@ gameLayerList, int index, Graphics@ graphics, double border, int sceneWidth, int sceneHeight)
    {
        GDGameLayer@ gameLayer = cast<GDGameLayer>(gameLayerList.get(index));
        GDObject@ gdObject = gameLayer.gdObject;
        if (gdObject is null) {
            return false;
        }
        if (double(sceneWidth + gdObject.Width(graphics)) + border < double(gdObject.xP)) {
            return true;
        }
        if (double(sceneHeight + gdObject.Height(graphics)) + border < double(gdObject.yP)) {
            return true;
        }
        if (double(gdObject.yP + gdObject.Height(graphics)) < -border) {
            return true;
        }
        if (double(gdObject.xP + gdObject.Width(graphics)) < -border) {
            return true;
        }
        return false;
    }
    

    int SceneWindowWidth()
    {
        return this.gdUtil_DestroyOutsideBehavior.SceneWindowWidth();
    }
    

    int SceneWindowHeight()
    {
        return this.gdUtil_DestroyOutsideBehavior.SceneWindowHeight();
    }
}

