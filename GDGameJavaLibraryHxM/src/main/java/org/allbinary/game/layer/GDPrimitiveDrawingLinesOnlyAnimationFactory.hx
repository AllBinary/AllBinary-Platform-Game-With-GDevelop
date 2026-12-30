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
package org.allbinary.game.layer;

import org.allbinary.animation.Animation;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.media.ScaleProperties;

class GDPrimitiveDrawingLinesOnlyAnimationFactory implements AnimationInterfaceFactoryInterface implements ProceduralAnimationInterfaceFactoryInterface {
    // throws Exception
    public function getInstanceFor(instanceId : Int) : Animation {
        return new GDPrimitiveDrawingLinesOnly();
    }

    // throws Exception
    public function getInstanceAnimation(animationInterface : Animation) : Animation {
        return new GDPrimitiveDrawingLinesOnly();
    }

    public function setInitialScale(scaleProperties : ScaleProperties) : Void {
    }

    public function new() {
    }
}

