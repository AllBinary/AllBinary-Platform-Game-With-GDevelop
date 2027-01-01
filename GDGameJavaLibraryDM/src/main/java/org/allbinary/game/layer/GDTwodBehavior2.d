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
module org_allbinary_game_layer_GDTwodBehavior2;

import jall;
static import org_allbinary_game_layer_GDTwodBehavior;
static import org_allbinary_game_layer_GDAnimationBehaviorBase;

class GDTwodBehavior2 : org_allbinary_game_layer_GDTwodBehavior.GDTwodBehavior
{
    alias GDTwodBehavior = org_allbinary_game_layer_GDTwodBehavior.GDTwodBehavior;
    alias GDAnimationBehaviorBase = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase;
    private float rotationRemainder = 0; alias rotationRemainder_jfield = rotationRemainder;
    

    this(GDAnimationBehaviorBase animationBehavior)
    {
        super(animationBehavior);
    }
}

