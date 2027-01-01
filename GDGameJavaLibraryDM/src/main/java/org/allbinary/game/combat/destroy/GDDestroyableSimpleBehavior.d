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
module org_allbinary_game_combat_destroy_GDDestroyableSimpleBehavior;

import jall;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_game_combat_destroy_DestroyableSimpleBehavior;

class GDDestroyableSimpleBehavior : org_allbinary_game_combat_destroy_DestroyableSimpleBehavior.DestroyableSimpleBehavior
{
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias DestroyableSimpleBehavior = org_allbinary_game_combat_destroy_DestroyableSimpleBehavior.DestroyableSimpleBehavior;
    LogUtil logUtil; alias logUtil_jfield = logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDDestroyableSimpleBehavior()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_combat_destroy_DestroyableSimpleBehavior.DestroyableSimpleBehavior, "setDestroyed") && __traits(getOverloads, org_allbinary_game_combat_destroy_DestroyableSimpleBehavior.DestroyableSimpleBehavior, "setDestroyed").length > 0) alias setDestroyed = org_allbinary_game_combat_destroy_DestroyableSimpleBehavior.DestroyableSimpleBehavior.setDestroyed;
    

    this(CollidableCompositeLayer ownerLayer)
    {
        super(ownerLayer);
        this.jfields_GDDestroyableSimpleBehavior();
    }
    

    override void setDestroyed(bool destroyed)
    {
        super.setDestroyed(destroyed);
    }
}

