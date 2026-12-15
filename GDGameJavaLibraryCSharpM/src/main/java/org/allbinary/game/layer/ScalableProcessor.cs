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

using System;
using System.Linq;
using IndexedAnimation = org.allbinary.animation.IndexedAnimation;
using GDObject = org.allbinary.game.layout.GDObject;

namespace org.allbinary.game.layer;

public class ScalableProcessor : ScalableBaseProcessor
{
    private static readonly ScalableProcessor instance = new ScalableProcessor();
    public new static ScalableProcessor getInstance()
    {
        return ScalableProcessor.instance;
    }

    public override void process(GDGameLayer gameLayer, IndexedAnimation initIndexedAnimationInterface)
    {
        GDObject gdObject = gameLayer.gdObject;
        initIndexedAnimationInterface.setScale(gdObject.scaleX, gdObject.scaleY);
    }

}

