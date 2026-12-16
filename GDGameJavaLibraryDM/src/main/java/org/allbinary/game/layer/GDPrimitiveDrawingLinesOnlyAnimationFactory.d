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
module org_allbinary_game_layer_GDPrimitiveDrawingLinesOnlyAnimationFactory;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_game_layer_GDPrimitiveDrawingLinesOnly;

class GDPrimitiveDrawingLinesOnlyAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface, org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias GDPrimitiveDrawingLinesOnly = org_allbinary_game_layer_GDPrimitiveDrawingLinesOnly.GDPrimitiveDrawingLinesOnly;
    

    Animation getInstance(int instanceId)
    {
        return new GDPrimitiveDrawingLinesOnly();
    }
    

    Animation getInstanceAnimation(Animation animationInterface)
    {
        return new GDPrimitiveDrawingLinesOnly();
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
    }
}

