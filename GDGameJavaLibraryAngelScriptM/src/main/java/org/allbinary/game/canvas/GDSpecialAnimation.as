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
// package org.allbinary.game.canvas

class GDSpecialAnimation : SpecialAnimation
{
    

    GDSpecialAnimation@ jinit_GDSpecialAnimation()
    {
        this.jinit_SpecialAnimation(AnimationBehavior::getInstance());
        return this;
    }
    

    GDSceneGlobals@ getGlobals()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
}

