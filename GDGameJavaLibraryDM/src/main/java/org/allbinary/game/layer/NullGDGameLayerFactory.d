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
module org_allbinary_game_layer_NullGDGameLayerFactory;

import jall;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_BasicAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_NullRotationAnimationFactory;
static import org_allbinary_game_identification_GroupFactory;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_graphics_RectangleFactory;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_game_layer_GDGameLayerFactory;
static import org_allbinary_game_layer_GDRotationBehaviorFactory;
static import org_allbinary_game_layer_GDGameLayer;

class NullGDGameLayerFactory : org_allbinary_game_layer_GDGameLayerFactory.GDGameLayerFactory
{
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias BasicAnimationInterfaceFactoryInterface = org_allbinary_animation_BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface;
    alias NullRotationAnimationFactory = org_allbinary_animation_NullRotationAnimationFactory.NullRotationAnimationFactory;
    alias GroupFactory = org_allbinary_game_identification_GroupFactory.GroupFactory;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias RectangleFactory = org_allbinary_graphics_RectangleFactory.RectangleFactory;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias GDGameLayerFactory = org_allbinary_game_layer_GDGameLayerFactory.GDGameLayerFactory;
    alias GDRotationBehaviorFactory = org_allbinary_game_layer_GDRotationBehaviorFactory.GDRotationBehaviorFactory;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    private static __gshared NullGDGameLayerFactory jcell_NULL_GD_GAME_LAYER_FACTORY;
    static ref NullGDGameLayerFactory NULL_GD_GAME_LAYER_FACTORY() { jclinit(); return jcell_NULL_GD_GAME_LAYER_FACTORY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GD_GAME_LAYER_FACTORY = new NullGDGameLayerFactory();
}
    static if (__traits(hasMember, org_allbinary_game_layer_GDGameLayerFactory.GDGameLayerFactory, "create") && __traits(getOverloads, org_allbinary_game_layer_GDGameLayerFactory.GDGameLayerFactory, "create").length > 0) alias create = org_allbinary_game_layer_GDGameLayerFactory.GDGameLayerFactory.create;
    

    this()
    {
        super(BasicArrayListUtil.getInstance().getImmutableInstance(), BasicArrayListUtil.getInstance().getImmutableInstance(), GroupFactory.getInstance().NULL_GROUP_ARRAY, BasicArrayListUtil.getInstance().getImmutableInstance(), jtyped(cast(AnimationInterfaceFactoryInterface[])[NullRotationAnimationFactory.getFactoryInstance()]), jtyped(cast(BasicAnimationInterfaceFactoryInterface[])[NullRotationAnimationFactory.getFactoryInstance()]), RectangleFactory.SINGLETON, RectangleFactory.ARRAY_OF_ARRAYS, GDRotationBehaviorFactory.getInstance(), false);
    }
    

    GDGameLayer create(GDObject gdObject)
    {
        throw jthrowable(new JRuntimeException());
    }
}

