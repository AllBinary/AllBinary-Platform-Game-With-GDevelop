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

using System;
using System.Linq;
using AnimationInterfaceFactoryInterface = org.allbinary.animation.AnimationInterfaceFactoryInterface;
using BasicAnimationInterfaceFactoryInterface = org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
using NullRotationAnimationFactory = org.allbinary.animation.NullRotationAnimationFactory;
using GroupFactory = org.allbinary.game.identification.GroupFactory;
using GDObject = org.allbinary.game.layout.GDObject;
using RectangleFactory = org.allbinary.graphics.RectangleFactory;
using BasicArrayListUtil = org.allbinary.util.BasicArrayListUtil;

namespace org.allbinary.game.layer;

public class NullGDGameLayerFactory : GDGameLayerFactory
{
    public static readonly NullGDGameLayerFactory NULL_GD_GAME_LAYER_FACTORY = new NullGDGameLayerFactory();
    private NullGDGameLayerFactory() : base(BasicArrayListUtil.getInstance().getImmutableInstance(), BasicArrayListUtil.getInstance().getImmutableInstance(), GroupFactory.getInstance().NULL_GROUP_ARRAY, BasicArrayListUtil.getInstance().getImmutableInstance(), new AnimationInterfaceFactoryInterface[] { NullRotationAnimationFactory.getFactoryInstance() }, new BasicAnimationInterfaceFactoryInterface[] { NullRotationAnimationFactory.getFactoryInstance() }, RectangleFactory.SINGLETON, RectangleFactory.ARRAY_OF_ARRAYS, GDRotationBehaviorFactory.getInstance(), false)
    {
        // Constructor invocation emitted in the initializer.
    }

    public virtual GDGameLayer create(GDObject gdObject)
    {
        throw new SystemException();
    }

}

