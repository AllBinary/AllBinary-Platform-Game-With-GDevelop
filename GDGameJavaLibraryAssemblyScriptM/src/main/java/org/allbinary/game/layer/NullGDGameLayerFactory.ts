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
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// import org.allbinary.animation.NullRotationAnimationFactory
// import org.allbinary.game.identification.GroupFactory
// import org.allbinary.game.layout.GDObject
// import org.allbinary.graphics.RectangleFactory
// import org.allbinary.util.BasicArrayListUtil

@global export class NullGDGameLayerFactory extends GDGameLayerFactory {

    jclassName(): string {
        return "org.allbinary.game.layer.NullGDGameLayerFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (NullGDGameLayerFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); NullGDGameLayerFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        NullGDGameLayerFactory.jclinitDone = true;
        NullGDGameLayerFactory.jclinit_NULL_GD_GAME_LAYER_FACTORY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NULL_GD_GAME_LAYER_FACTORY: NullGDGameLayerFactory | null = null;
    static get NULL_GD_GAME_LAYER_FACTORY(): NullGDGameLayerFactory | null {
        NullGDGameLayerFactory.jclinit();
        return NullGDGameLayerFactory.jv_NULL_GD_GAME_LAYER_FACTORY;
    }
    static set NULL_GD_GAME_LAYER_FACTORY(value: NullGDGameLayerFactory | null) {
        NullGDGameLayerFactory.jclinit();
        NullGDGameLayerFactory.jv_NULL_GD_GAME_LAYER_FACTORY = value;
    }
    static jclinit_NULL_GD_GAME_LAYER_FACTORY(): void {
        NullGDGameLayerFactory.jv_NULL_GD_GAME_LAYER_FACTORY = new NullGDGameLayerFactory().jinit_NullGDGameLayerFactory_0();
    }
    

    jinit_NullGDGameLayerFactory_0(): NullGDGameLayerFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDGameLayerFactory_10(jnp(BasicArrayListUtil.getInstance()).getImmutableInstance(), jnp(BasicArrayListUtil.getInstance()).getImmutableInstance(), jnp(GroupFactory.getInstance()).NULL_GROUP_ARRAY, jnp(BasicArrayListUtil.getInstance()).getImmutableInstance(), StaticArray.fromArray<AnimationInterfaceFactoryInterface | null>([NullRotationAnimationFactory.getFactoryInstance()]), StaticArray.fromArray<BasicAnimationInterfaceFactoryInterface | null>([NullRotationAnimationFactory.getFactoryInstance()]), RectangleFactory.SINGLETON, RectangleFactory.ARRAY_OF_ARRAYS, GDRotationBehaviorFactory.getInstance(), false); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    create_1(gdObject: GDObject | null): GDGameLayer | null {
        if (JThrowable.pending !== null) return null;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return null; }
        return null;
    }
}

