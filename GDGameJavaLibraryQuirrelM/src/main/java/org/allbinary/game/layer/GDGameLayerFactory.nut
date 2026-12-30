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

::GDGameLayerFactory <- class(::JObject) {
    static jclassname = "GDGameLayerFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    logUtil = null;
    behaviorList = null;
    groupInterface = null;
    animationInterfaceFactoryInterfaceArray = null;
    proceduralAnimationInterfaceFactoryInterfaceArray = null;
    layerInfo = null;
    rectangleArrayOfArrays = null;
    animationBehaviorFactory = null;
    gameLayerList = null;
    gameLayerDestroyedList = null;
    resetAnimationBehavior = false;

    function initFields_GDGameLayerFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_GDGameLayerFactory_10(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, resetAnimationBehavior) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGameLayerFactory();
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
        return this;
    }
    

    function create_6(layoutIndex, name, gdObject, scaleX, scaleY, collidableBehavior) {
        if (!::jcall(name, "startsWith_1", gdObject.name)) {
            local animationName = ((this.animationInterfaceFactoryInterfaceArray.len() > 0) ? ::jcall(this.animationInterfaceFactoryInterfaceArray[0], "toString_0") : "empty");
            this.logUtil.put_4(::jcall(::StringMaker().jinit_StringMaker_0().append_1(name).append_1(" GDObject name: ").append_1(gdObject.name).append_1(" animationInterfaceFactoryInterfaceArray size: ").appendint_1(this.animationInterfaceFactoryInterfaceArray.len()).append_1(" animationInterfaceFactoryInterfaceArray[0]: ").append_1(animationName), "toString_0"), this, "create", ::Exception().jinit_Exception_0());
        }
        local rectangle = ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, ::jd2i((::jtofloat(::jtofloat(this.layerInfo.getWidth_0()) * scaleX))), ::jd2i((::jtofloat(::jtofloat(this.layerInfo.getHeight_0()) * scaleY))));
        gdObject.updateScale_2(scaleX, scaleY);
        local gameLayer = ::GDGameLayer().jinit_GDGameLayer_16(::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, ::VelocityProperties().jinit_VelocityProperties_2(9600, 9600), ::RemoteInfo.staticGet_REMOTE_INFO(), this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, ::ViewPosition.getInstanceD_0(), gdObject, this.animationBehaviorFactory.create_0(), this.resetAnimationBehavior);
        return gameLayer;
    }
}


