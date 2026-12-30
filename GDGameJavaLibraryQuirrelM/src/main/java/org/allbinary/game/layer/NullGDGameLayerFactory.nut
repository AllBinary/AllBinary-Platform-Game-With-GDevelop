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

::NullGDGameLayerFactory <- class(::GDGameLayerFactory) {
    static jclassname = "NullGDGameLayerFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullGDGameLayerFactory"];

    function initFields_NullGDGameLayerFactory() {
    }
    function staticGet_NULL_GD_GAME_LAYER_FACTORY() {
        if (::NullGDGameLayerFactory.jclinitstate[0] != 3) {
            ::jclinit(::NullGDGameLayerFactory);
            if (!("NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY" in ::jstatic)) {
                ::jstatic["NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY"] <- null;
                ::jstatic["NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY"] <- ::NullGDGameLayerFactory().jinit_NullGDGameLayerFactory_0();
            }
        }
        return ::jstatic["NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY"];
    }
    function staticSet_NULL_GD_GAME_LAYER_FACTORY(value) {
        if (::NullGDGameLayerFactory.jclinitstate[0] != 3) ::jclinit(::NullGDGameLayerFactory);
        ::jstatic["NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullGDGameLayerFactory, ["NULL_GD_GAME_LAYER_FACTORY"]);
    }
    

    function jinit_NullGDGameLayerFactory_0() {
        if (::NullGDGameLayerFactory.jclinitstate[0] != 3) ::jclinit(::NullGDGameLayerFactory);
        ::GDGameLayerFactory.jinit_GDGameLayerFactory_10.call(this, ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0(), ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0(), ::GroupFactory.getInstance_0().NULL_GROUP_ARRAY, ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0(), [::NullRotationAnimationFactory.getFactoryInstance_0()], [::NullRotationAnimationFactory.getFactoryInstance_0()], ::RectangleFactory.staticGet_SINGLETON(), ::RectangleFactory.staticGet_ARRAY_OF_ARRAYS(), ::GDRotationBehaviorFactory.getInstance_0(), false);
        this.initFields_NullGDGameLayerFactory();
        return this;
    }
    

    function create_1(gdObject) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


