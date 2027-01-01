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
// package org.allbinary.game.layer

class GDGameLayerFactory : JObjectBase
{
    LogUtil@ logUtil;
    BasicArrayList@ behaviorList;
    Group@[]@ groupInterface;
    AnimationInterfaceFactoryInterface@[]@ animationInterfaceFactoryInterfaceArray;
    BasicAnimationInterfaceFactoryInterface@[]@ proceduralAnimationInterfaceFactoryInterfaceArray;
    Rectangle@ layerInfo;
    Rectangle@[]@[]@ rectangleArrayOfArrays;
    GDAnimationBehaviorBaseFactory@ animationBehaviorFactory;
    BasicArrayList@ gameLayerList;
    BasicArrayList@ gameLayerDestroyedList;
    bool resetAnimationBehavior;

    // Java field initializers run after the super constructor
    void jfields_GDGameLayerFactory()
    {
    @this.logUtil = LogUtil::getInstance();
    
    
    
    
    
    
    
    
    
    
    }
    

    GDGameLayerFactory@ jinit_GDGameLayerFactory(BasicArrayList@ gameLayerList, BasicArrayList@ gameLayerDestroyedList, Group@[]@ groupInterface, BasicArrayList@ behaviorList, AnimationInterfaceFactoryInterface@[]@ animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface@[]@ proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle@ layerInfo, Rectangle@[]@[]@ rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory@ animationBehaviorFactory, bool resetAnimationBehavior)
    {
        this.jfields_GDGameLayerFactory();
        @this.groupInterface = groupInterface;
        @this.behaviorList = behaviorList;
        @this.animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray;
        @this.proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray;
        @this.layerInfo = layerInfo;
        @this.rectangleArrayOfArrays = rectangleArrayOfArrays;
        @this.animationBehaviorFactory = animationBehaviorFactory;
        @this.gameLayerList = gameLayerList;
        @this.gameLayerDestroyedList = gameLayerDestroyedList;
        this.resetAnimationBehavior = resetAnimationBehavior;
        return this;
    }
    

    GDGameLayer@ create(int layoutIndex, string name, GDObject@ gdObject, float scaleX, float scaleY, GDConditionWithGroupActions@ collidableBehavior)
    {
        if (!String::startsWith(name, gdObject.name)) {
            string animationName = (int(this.animationInterfaceFactoryInterfaceArray.length()) > 0 ? this.animationInterfaceFactoryInterfaceArray[0].toString() : "empty");
            this.logUtil.put(StringMaker().jinit_StringMaker().append(name).append(" GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(int(this.animationInterfaceFactoryInterfaceArray.length())).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(animationName).toString(), this, "create", Exception().jinit_Exception());
        }
        Rectangle@ rectangle = Rectangle().jinit_Rectangle(PointFactory::getInstance().ZERO_ZERO, int(jdoubleToInt((float(this.layerInfo.getWidth()) * scaleX))), int(jdoubleToInt((float(this.layerInfo.getHeight()) * scaleY))));
        gdObject.updateScale(scaleX, scaleY);
        auto jo1 = VelocityProperties().jinit_VelocityProperties(9600, 9600); auto jo2 = this.groupInterface; auto jo3 = ViewPosition::getInstanceD(); GDGameLayer@ gameLayer = GDGameLayer().jinit_GDGameLayer(NullAnimationFactory::getFactoryInstance().getInstance(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, jo1, RemoteInfo::REMOTE_INFO, jo2, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, jo3, gdObject, this.animationBehaviorFactory.create(), this.resetAnimationBehavior);
        return gameLayer;
    }
}

