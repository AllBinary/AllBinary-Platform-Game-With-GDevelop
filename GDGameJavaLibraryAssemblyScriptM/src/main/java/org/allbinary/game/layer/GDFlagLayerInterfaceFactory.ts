/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.animation.NullRotationAnimationFactory
// import org.allbinary.game.identification.Group
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layout.GDObject
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.RectangleFactory
// import org.allbinary.layer.AllBinaryLayer
// import org.allbinary.layer.LayerInterfaceFactoryInterface
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.util.ABHashtable
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

@global export class GDFlagLayerInterfaceFactory extends JObject implements LayerInterfaceFactoryInterface {

    jclassName(): string {
        return "org.allbinary.game.layer.GDFlagLayerInterfaceFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDFlagLayerInterfaceFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDFlagLayerInterfaceFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDFlagLayerInterfaceFactory.jclinitDone = true;
        GDFlagLayerInterfaceFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDFlagLayerInterfaceFactory | null = null;
    static get instance(): GDFlagLayerInterfaceFactory | null {
        GDFlagLayerInterfaceFactory.jclinit();
        return GDFlagLayerInterfaceFactory.jv_instance;
    }
    static set instance(value: GDFlagLayerInterfaceFactory | null) {
        GDFlagLayerInterfaceFactory.jclinit();
        GDFlagLayerInterfaceFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDFlagLayerInterfaceFactory.jv_instance = new GDFlagLayerInterfaceFactory().jinit_GDFlagLayerInterfaceFactory_0();
    }
    @lazy static readonly NAME: string | null = "GDFlagLayerInterfaceFactory";
    logUtil: LogUtil | null = null;
    index: i32 = 0;

    jfields_GDFlagLayerInterfaceFactory(): void {
    this.logUtil = LogUtil.getInstance();
    this.index = 0;
    }
    

    static getInstance(): GDFlagLayerInterfaceFactory | null {
        return GDFlagLayerInterfaceFactory.instance;
    }
    

    jinit_GDFlagLayerInterfaceFactory_0(): GDFlagLayerInterfaceFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDFlagLayerInterfaceFactory();
        return this;
    }
    

    getNextInstance(hashtable: ABHashtable | null, x: i32, y: i32, z: i32): AllBinaryLayer | null {
        if (JThrowable.pending !== null) return null;
        let gameLayerList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return null;
        let gameLayerDestroyedList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return null;
        let behaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return null;
        let groupInterface: StaticArray<Group | null> | null = StaticArray.fromArray<Group | null>([]);
        let animationInterfaceFactoryInterfaceArray: StaticArray<AnimationInterfaceFactoryInterface | null> | null = StaticArray.fromArray<AnimationInterfaceFactoryInterface | null>([NullRotationAnimationFactory.getFactoryInstance()]); if (JThrowable.pending !== null) return null;
        let proceduralAnimationInterfaceFactoryInterfaceArray: StaticArray<BasicAnimationInterfaceFactoryInterface | null> | null = StaticArray.fromArray<BasicAnimationInterfaceFactoryInterface | null>([NullRotationAnimationFactory.getFactoryInstance()]); if (JThrowable.pending !== null) return null;
        let layerInfo: Rectangle | null = RectangleFactory.SINGLETON;
        let rectangleArrayOfArrays: StaticArray<StaticArray<Rectangle | null> | null> | null = RectangleFactory.ARRAY_OF_ARRAYS;
        let gameLayerFactory: GDGameLayerFactory | null = new GDGameLayerFactory().jinit_GDGameLayerFactory_10(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance(), false); if (JThrowable.pending !== null) return null;
        let gdObject: GDObject | null = new GDObject().jinit_GDObject_4(0, 0, GDFlagLayerInterfaceFactory.NAME, jnp(StringUtil.getInstance()).EMPTY_STRING); if (JThrowable.pending !== null) return null;
        gdObject!.set_4_Stringintintint(jnp(StringUtil.getInstance()).EMPTY_STRING, x, y, z); if (JThrowable.pending !== null) return null;
        let layer: GDGameLayer | null = gameLayerFactory!.create(-1, GDFlagLayerInterfaceFactory.NAME, gdObject, (<f32>0.0), (<f32>0.0), new GDConditionWithGroupActions().jinit_GDConditionWithGroupActions_0()); if (JThrowable.pending !== null) return null;
        layer!.setAllBinaryGameLayerManager(changetype<AllBinaryGameLayerManager | null>(hashtable!.get(AllBinaryGameLayerManager.ID))); if (JThrowable.pending !== null) return null;
        return layer;
    }
}

