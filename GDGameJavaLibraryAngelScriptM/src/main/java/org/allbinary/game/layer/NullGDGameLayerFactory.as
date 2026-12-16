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

class NullGDGameLayerFactory : GDGameLayerFactory
{
    

    NullGDGameLayerFactory@ jinit_NullGDGameLayerFactory()
    {
        this.jinit_GDGameLayerFactory(BasicArrayListUtil::getInstance().getImmutableInstance(), BasicArrayListUtil::getInstance().getImmutableInstance(), GroupFactory::getInstance().NULL_GROUP_ARRAY, BasicArrayListUtil::getInstance().getImmutableInstance(), array<AnimationInterfaceFactoryInterface@> = {NullRotationAnimationFactory::getFactoryInstance()}, array<BasicAnimationInterfaceFactoryInterface@> = {NullRotationAnimationFactory::getFactoryInstance()}, RectangleFactory::SINGLETON, RectangleFactory::ARRAY_OF_ARRAYS, GDRotationBehaviorFactory::getInstance(), false);
        return this;
    }
    

    GDGameLayer@ create(GDObject@ gdObject)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
}

namespace NullGDGameLayerFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_GD_GAME_LAYER_FACTORY = NullGDGameLayerFactory().jinit_NullGDGameLayerFactory();
    }

    NullGDGameLayerFactory@ jcell_NULL_GD_GAME_LAYER_FACTORY;
    NullGDGameLayerFactory@ get_NULL_GD_GAME_LAYER_FACTORY() property { jclinit(); return jcell_NULL_GD_GAME_LAYER_FACTORY; }
    void set_NULL_GD_GAME_LAYER_FACTORY(NullGDGameLayerFactory@ value) property { jclinit(); @jcell_NULL_GD_GAME_LAYER_FACTORY = value; }
}

