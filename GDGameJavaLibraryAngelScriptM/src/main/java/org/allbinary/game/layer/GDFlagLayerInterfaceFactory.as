/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

class GDFlagLayerInterfaceFactory : JObjectBase, LayerInterfaceFactoryInterface
{
    LogUtil@ logUtil;
    int index_GDFlagLayerInterfaceFactory;

    // Java field initializers run after the super constructor
    void jfields_GDFlagLayerInterfaceFactory()
    {
    @this.logUtil = LogUtil::getInstance();
    this.index_GDFlagLayerInterfaceFactory = 0;
    }
    

    GDFlagLayerInterfaceFactory@ jinit_GDFlagLayerInterfaceFactory()
    {
        this.jfields_GDFlagLayerInterfaceFactory();
        return this;
    }
    

    AllBinaryLayer@ getNextInstance(ABHashtable@ hashtable, int x, int y, int z)
    {
        BasicArrayList@ gameLayerList = BasicArrayListD().jinit_BasicArrayListD();
        BasicArrayList@ gameLayerDestroyedList = BasicArrayListD().jinit_BasicArrayListD();
        BasicArrayList@ behaviorList = BasicArrayListD().jinit_BasicArrayListD();
        Group@[]@ groupInterface = array<Group@> = {};
        AnimationInterfaceFactoryInterface@[]@ animationInterfaceFactoryInterfaceArray = array<AnimationInterfaceFactoryInterface@> = {NullRotationAnimationFactory::getFactoryInstance()};
        BasicAnimationInterfaceFactoryInterface@[]@ proceduralAnimationInterfaceFactoryInterfaceArray = array<BasicAnimationInterfaceFactoryInterface@> = {NullRotationAnimationFactory::getFactoryInstance()};
        Rectangle@ layerInfo = RectangleFactory::SINGLETON;
        Rectangle@[]@[]@ rectangleArrayOfArrays = RectangleFactory::ARRAY_OF_ARRAYS;
        GDGameLayerFactory@ gameLayerFactory = GDGameLayerFactory().jinit_GDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance(), false);
        GDObject@ gdObject = GDObject().jinit_GDObject(0, 0, GDFlagLayerInterfaceFactory::NAME, StringUtil::getInstance().EMPTY_STRING);
        gdObject.set(StringUtil::getInstance().EMPTY_STRING, x, y, z);
        GDGameLayer@ layer = gameLayerFactory.create(-1, GDFlagLayerInterfaceFactory::NAME, gdObject, 0.0f, 0.0f, GDConditionWithGroupActions().jinit_GDConditionWithGroupActions());
        layer.setAllBinaryGameLayerManager(cast<AllBinaryGameLayerManager>(hashtable.get(AllBinaryGameLayerManager::ID)));
        return layer;
    }
}

namespace GDFlagLayerInterfaceFactory
{
    const string NAME = "GDFlagLayerInterfaceFactory";

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDFlagLayerInterfaceFactory().jinit_GDFlagLayerInterfaceFactory();
        
    }

    GDFlagLayerInterfaceFactory@ jcell_instance;
    GDFlagLayerInterfaceFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDFlagLayerInterfaceFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDFlagLayerInterfaceFactory@ getInstance()
    {
        return GDFlagLayerInterfaceFactory::instance;
    }
}

