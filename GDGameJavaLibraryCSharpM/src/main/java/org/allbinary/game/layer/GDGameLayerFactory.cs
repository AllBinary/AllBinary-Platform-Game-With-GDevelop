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
using NullAnimationFactory = org.allbinary.animation.NullAnimationFactory;
//using ProceduralAnimationInterfaceFactoryInterface = org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
using GDObject = org.allbinary.game.layout.GDObject;
using Group = org.allbinary.game.identification.Group;
using GDConditionWithGroupActions = org.allbinary.game.layer.special.GDConditionWithGroupActions;
using RemoteInfo = org.allbinary.game.multiplayer.layer.RemoteInfo;
using VelocityProperties = org.allbinary.game.physics.velocity.VelocityProperties;
using PointFactory = org.allbinary.graphics.PointFactory;
using Rectangle = org.allbinary.graphics.Rectangle;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using ViewPosition = org.allbinary.view.ViewPosition;

namespace org.allbinary.game.layer;

public class GDGameLayerFactory
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    public readonly BasicArrayList behaviorList;
    public readonly Group[] groupInterface;
    public readonly AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray;
    public readonly BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray;
    public readonly Rectangle layerInfo;
    public readonly Rectangle[][] rectangleArrayOfArrays;
    public readonly GDAnimationBehaviorBaseFactory animationBehaviorFactory;
    public readonly BasicArrayList gameLayerList;
    public readonly BasicArrayList gameLayerDestroyedList;
    public readonly bool resetAnimationBehavior;
    public GDGameLayerFactory(BasicArrayList gameLayerList, BasicArrayList gameLayerDestroyedList, Group[] groupInterface, BasicArrayList behaviorList, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle layerInfo, Rectangle[][] rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory animationBehaviorFactory, bool resetAnimationBehavior)
    {
        this.groupInterface = groupInterface;
        this.behaviorList = behaviorList;
        this.animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray;
        this.proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray;
        this.layerInfo = layerInfo;
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.gameLayerList = gameLayerList;
        this.gameLayerDestroyedList = gameLayerDestroyedList;
        this.resetAnimationBehavior = resetAnimationBehavior;
    }

    // throws Exception
    public virtual GDGameLayer create(int layoutIndex, string name, GDObject gdObject, float scaleX, float scaleY, GDConditionWithGroupActions collidableBehavior)
    {
        if (!name.startsWith(gdObject.name)) {
            string animationName = (this.animationInterfaceFactoryInterfaceArray.Length > 0 ? JavaText.toString(this.animationInterfaceFactoryInterfaceArray[0]) : "empty");
            this.logUtil.put(new StringMaker().append(name).append(" GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(this.animationInterfaceFactoryInterfaceArray.Length).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(animationName).ToString(), this, "create", new Exception());
        }
        Rectangle rectangle = new Rectangle(PointFactory.getInstance().ZERO_ZERO, ((int) (this.layerInfo.getWidth() * scaleX)), ((int) (this.layerInfo.getHeight() * scaleY)));
        gdObject.updateScale(scaleX, scaleY);
        GDGameLayer gameLayer = new GDGameLayer(NullAnimationFactory.getFactoryInstance().getInstance(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, new VelocityProperties(9600, 9600), RemoteInfo.REMOTE_INFO, this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, this.animationBehaviorFactory.create(), this.resetAnimationBehavior);
        return gameLayer;
    }

}

