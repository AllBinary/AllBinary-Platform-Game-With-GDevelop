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
package org.allbinary.game.layer.form;

import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

class GDSliderAnimationBehavior extends GDItemAnimationBehavior implements GDGameLayerItemStateListener {
    public function new() {
        super();
    }

    public override function init(gdObject : GDObject, animationInterfaceFactoryInterfaceArray : haxe.ds.Vector<AnimationInterfaceFactoryInterface>) : haxe.ds.Vector<IndexedAnimation> {
        throw new jre.lang.JavaException();
    }

    public override function setAnimationArray(animationArray : haxe.ds.Vector<IndexedAnimation>) : Void {
    }

    public function setValue(value : Int) : Void {
    }

    public override function add(gameLayer : GDGameLayer) : Void {
    }

    public function itemStateChanged(gameLayerAsItem : GDGameLayer) : Void {
    }

    public function Value() : Int {
        throw new jre.lang.JavaException();
    }

}

