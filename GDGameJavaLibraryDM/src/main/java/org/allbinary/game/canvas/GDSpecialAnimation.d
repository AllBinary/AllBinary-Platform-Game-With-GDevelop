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
module org_allbinary_game_canvas_GDSpecialAnimation;

import jall;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_special_SpecialAnimation;
static import org_allbinary_game_canvas_GDSceneGlobals;

class GDSpecialAnimation : org_allbinary_animation_special_SpecialAnimation.SpecialAnimation
{
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias SpecialAnimation = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation;
    alias GDSceneGlobals = org_allbinary_game_canvas_GDSceneGlobals.GDSceneGlobals;
    

    this()
    {
        super(AnimationBehavior.getInstance());
    }
    

    GDSceneGlobals getGlobals()
    {
        throw jthrowable(new JRuntimeException());
    }
}

