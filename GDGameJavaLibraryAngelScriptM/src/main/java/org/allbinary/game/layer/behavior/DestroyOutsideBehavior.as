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
    GameTickDisplayInfoSingleton@ gameTickDisplayInfoSingleton_DestroyOutsideBehavior;

    // Java field initializers run after the super constructor
    void jfields_DestroyOutsideBehavior()
    {
    @this.gameTickDisplayInfoSingleton_DestroyOutsideBehavior = GameTickDisplayInfoSingleton::getInstance();
    }

    DestroyOutsideBehavior@ jinit_DestroyOutsideBehavior()
    {
        this.jinit_GDBehavior();
        this.jfields_DestroyOutsideBehavior();
        return this;
    }
    

    bool process(BasicArrayList@ gameLayerList, int index, Graphics@ graphics)
    {
        GDGameLayer@ gameLayer = cast<GDGameLayer>(gameLayerList.get(index));
        GDObject@ gdObject = gameLayer.gdObject;
        if (gdObject is null) {
            return false;
        }
        if (gdObject.xP > this.SceneWindowWidth() + gdObject.Width(graphics)) {
            return true;
        }
        if (gdObject.yP > this.SceneWindowHeight() + gdObject.Width(graphics)) {
            return true;
        }
        if (gdObject.yP < -gdObject.Width(graphics)) {
            return true;
        }
        if (gdObject.xP < -gdObject.Height(graphics)) {
            return true;
        }
        return false;
    }
    

    int SceneWindowWidth()
    {
        return this.gameTickDisplayInfoSingleton_DestroyOutsideBehavior.getLastWidth();
    }
    

    int SceneWindowHeight()
    {
        return this.gameTickDisplayInfoSingleton_DestroyOutsideBehavior.getLastHeight();
    }
}

