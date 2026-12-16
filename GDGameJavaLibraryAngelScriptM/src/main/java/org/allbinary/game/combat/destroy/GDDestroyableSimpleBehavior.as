/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.combat.destroy

class GDDestroyableSimpleBehavior : DestroyableSimpleBehavior
{
    LogUtil@ logUtil;

    // Java field initializers run after the super constructor
    void jfields_GDDestroyableSimpleBehavior()
    {
    @this.logUtil = LogUtil::getInstance();
    }
    

    GDDestroyableSimpleBehavior@ jinit_GDDestroyableSimpleBehavior(CollidableCompositeLayer@ ownerLayer)
    {
        this.jinit_DestroyableSimpleBehavior(ownerLayer);
        this.jfields_GDDestroyableSimpleBehavior();
        return this;
    }
    

    void setDestroyed(bool destroyed)
    {
        DestroyableSimpleBehavior::setDestroyed(destroyed);
    }
}

