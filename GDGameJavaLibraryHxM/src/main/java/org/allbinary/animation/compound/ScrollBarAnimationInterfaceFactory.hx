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
package org.allbinary.animation.compound;

import org.allbinary.animation.Animation;
import org.allbinary.animation.AnimationBehaviorFactory;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.media.ScaleProperties;

class ScrollBarAnimationInterfaceFactory extends CompoundAnimationInterfaceFactory {
    private var width : Int;
    private var height : Int;
    public var scaleProperties : ScaleProperties;
    public function new(basicAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector<AnimationInterfaceFactoryInterface>, width : Int, height : Int, animationBehaviorFactory : AnimationBehaviorFactory) {
        super(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory);
        this.scaleProperties = ScaleProperties.instance;
        this.width = width;
        this.height = height;
    }

    public override function createArray(size : Int) : haxe.ds.Vector<Animation> {
        return haxe.ds.Vector.fromArrayCopy([for (index in 0...size) null]);
    }

    public override function createAnimation(animationInterfaceArray : haxe.ds.Vector<Animation>) : Animation {
        return new ScrollBarAnimation((cast animationInterfaceArray : haxe.ds.Vector<IndexedAnimation>), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance());
    }

    public override function setInitialScale(scaleProperties : ScaleProperties) : Void {
        this.scaleProperties = scaleProperties;
    }

}

