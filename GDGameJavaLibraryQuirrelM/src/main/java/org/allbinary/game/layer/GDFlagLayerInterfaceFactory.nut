/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

::GDFlagLayerInterfaceFactory <- class(::JObject) {
    static jclassname = "GDFlagLayerInterfaceFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " LayerInterfaceFactoryInterface ";
    static jclinitstate = [0, "GDFlagLayerInterfaceFactory"];
    logUtil = null;
    index = 0;

    function initFields_GDFlagLayerInterfaceFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.index = 0;
    }
    function staticGet_instance() {
        if (::GDFlagLayerInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDFlagLayerInterfaceFactory);
            if (!("GDFlagLayerInterfaceFactory.instance" in ::jstatic)) {
                ::jstatic["GDFlagLayerInterfaceFactory.instance"] <- null;
                ::jstatic["GDFlagLayerInterfaceFactory.instance"] <- ::GDFlagLayerInterfaceFactory().jinit_GDFlagLayerInterfaceFactory_0();
            }
        }
        return ::jstatic["GDFlagLayerInterfaceFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDFlagLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::GDFlagLayerInterfaceFactory);
        ::jstatic["GDFlagLayerInterfaceFactory.instance"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("GDFlagLayerInterfaceFactory.NAME" in ::jstatic)) ::jstatic["GDFlagLayerInterfaceFactory.NAME"] <- "GDFlagLayerInterfaceFactory";
        return ::jstatic["GDFlagLayerInterfaceFactory.NAME"];
    }
    function staticSet_NAME(value) {
        if (::GDFlagLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::GDFlagLayerInterfaceFactory);
        ::jstatic["GDFlagLayerInterfaceFactory.NAME"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDFlagLayerInterfaceFactory, ["instance", "NAME"]);
    }
    

    function getInstance_0() {
        return ::GDFlagLayerInterfaceFactory.staticGet_instance();
    }
    

    function jinit_GDFlagLayerInterfaceFactory_0() {
        if (::GDFlagLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::GDFlagLayerInterfaceFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDFlagLayerInterfaceFactory();
        return this;
    }
    

    function getNextInstance_4(hashtable, x, y, z) {
        local gameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local gameLayerDestroyedList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local behaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local groupInterface = [];
        local animationInterfaceFactoryInterfaceArray = [::NullRotationAnimationFactory.getFactoryInstance_0()];
        local proceduralAnimationInterfaceFactoryInterfaceArray = [::NullRotationAnimationFactory.getFactoryInstance_0()];
        local layerInfo = ::RectangleFactory.staticGet_SINGLETON();
        local rectangleArrayOfArrays = ::RectangleFactory.staticGet_ARRAY_OF_ARRAYS();
        local gameLayerFactory = ::GDGameLayerFactory().jinit_GDGameLayerFactory_10(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, ::GDRotationBehaviorFactory.getInstance_0(), false);
        local gdObject = ::GDObject().jinit_GDObject_4(0, 0, ::GDFlagLayerInterfaceFactory.staticGet_NAME(), ::StringUtil.getInstance_0().EMPTY_STRING);
        gdObject.set_4(::StringUtil.getInstance_0().EMPTY_STRING, x, y, z);
        local layer = gameLayerFactory.create_6(::jint(-1), ::GDFlagLayerInterfaceFactory.staticGet_NAME(), gdObject, ::jtofloat(0.0), ::jtofloat(0.0), ::GDConditionWithGroupActions().jinit_GDConditionWithGroupActions_0());
        layer.setAllBinaryGameLayerManager_1(hashtable.get_1(::AllBinaryGameLayerManager.staticGet_ID()));
        return layer;
    }
}


