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
module org_allbinary_game_layer_GDRectOnlyPrimitiveDrawingAnimationFactory;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_game_layer_GDRectOnlyPrimitiveDrawing;

class GDRectOnlyPrimitiveDrawingAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface, org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias GDRectOnlyPrimitiveDrawing = org_allbinary_game_layer_GDRectOnlyPrimitiveDrawing.GDRectOnlyPrimitiveDrawing;
    

    Animation getInstance(int instanceId)
    {
        return new GDRectOnlyPrimitiveDrawing();
    }
    

    Animation getInstanceAnimation(Animation animationInterface)
    {
        return new GDRectOnlyPrimitiveDrawing();
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
    }
}

