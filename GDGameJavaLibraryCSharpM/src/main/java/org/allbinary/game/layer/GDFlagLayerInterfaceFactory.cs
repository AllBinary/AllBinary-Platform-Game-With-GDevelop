/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using AnimationInterfaceFactoryInterface = org.allbinary.animation.AnimationInterfaceFactoryInterface;
using BasicAnimationInterfaceFactoryInterface = org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using NullRotationAnimationFactory = org.allbinary.animation.NullRotationAnimationFactory;
using Group = org.allbinary.game.identification.Group;
using GDConditionWithGroupActions = org.allbinary.game.layer.special.GDConditionWithGroupActions;
using GDObject = org.allbinary.game.layout.GDObject;
using Rectangle = org.allbinary.graphics.Rectangle;
using RectangleFactory = org.allbinary.graphics.RectangleFactory;
using AllBinaryLayer = org.allbinary.layer.AllBinaryLayer;
using LayerInterfaceFactoryInterface = org.allbinary.layer.LayerInterfaceFactoryInterface;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using org.allbinary.util;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;

namespace org.allbinary.game.layer;

public class GDFlagLayerInterfaceFactory : LayerInterfaceFactoryInterface
{
    private static readonly GDFlagLayerInterfaceFactory instance = new GDFlagLayerInterfaceFactory();
    public static GDFlagLayerInterfaceFactory getInstance()
    {
        return GDFlagLayerInterfaceFactory.instance;
    }

    public readonly LogUtil logUtil = LogUtil.getInstance();
    private int index = 0;
    private GDFlagLayerInterfaceFactory()
    {
    }

    private const string NAME = "GDFlagLayerInterfaceFactory";
    // throws Exception
    public virtual AllBinaryLayer getNextInstance(ABHashtable<object, object> hashtable, int x, int y, int z)
    {
        BasicArrayList gameLayerList = new BasicArrayListD();
        BasicArrayList gameLayerDestroyedList = new BasicArrayListD();
        BasicArrayList behaviorList = new BasicArrayListD();
        Group[] groupInterface = new Group[] {  };
        AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] { NullRotationAnimationFactory.getFactoryInstance() };
        BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[] { NullRotationAnimationFactory.getFactoryInstance() };
        Rectangle layerInfo = RectangleFactory.SINGLETON;
        Rectangle[][] rectangleArrayOfArrays = RectangleFactory.ARRAY_OF_ARRAYS;
        GDGameLayerFactory gameLayerFactory = new GDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance(), false);
        GDObject gdObject = new GDObject(0, 0, GDFlagLayerInterfaceFactory.NAME, StringUtil.getInstance().EMPTY_STRING);
        gdObject.set(StringUtil.getInstance().EMPTY_STRING, x, y, z);
        GDGameLayer layer = gameLayerFactory.create(-1, GDFlagLayerInterfaceFactory.NAME, gdObject, 0.0f, 0.0f, new GDConditionWithGroupActions());
        layer.setAllBinaryGameLayerManager(((AllBinaryGameLayerManager) hashtable.get(AllBinaryGameLayerManager.ID)));
        return layer;
    }

}

