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
// import org.allbinary.animation.NullAnimationFactory
// import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.identification.Group
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.multiplayer.layer.RemoteInfo
// import org.allbinary.game.physics.velocity.VelocityProperties
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.BasicArrayList
// import org.allbinary.view.ViewPosition

@global export class GDGameLayerFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDGameLayerFactory";
    }
    logUtil: LogUtil | null = null;
    behaviorList: BasicArrayList | null = null;
    groupInterface: StaticArray<Group | null> | null = null;
    animationInterfaceFactoryInterfaceArray: StaticArray<AnimationInterfaceFactoryInterface | null> | null = null;
    proceduralAnimationInterfaceFactoryInterfaceArray: StaticArray<BasicAnimationInterfaceFactoryInterface | null> | null = null;
    layerInfo: Rectangle | null = null;
    rectangleArrayOfArrays: StaticArray<StaticArray<Rectangle | null> | null> | null = null;
    animationBehaviorFactory: GDAnimationBehaviorBaseFactory | null = null;
    gameLayerList: BasicArrayList | null = null;
    gameLayerDestroyedList: BasicArrayList | null = null;
    resetAnimationBehavior: bool = false;

    jfields_GDGameLayerFactory(): void {
    this.logUtil = LogUtil.getInstance();
    
    
    
    
    
    
    
    
    
    
    }
    

    jinit_GDGameLayerFactory_10(gameLayerList: BasicArrayList | null, gameLayerDestroyedList: BasicArrayList | null, groupInterface: StaticArray<Group | null> | null, behaviorList: BasicArrayList | null, animationInterfaceFactoryInterfaceArray: StaticArray<AnimationInterfaceFactoryInterface | null> | null, proceduralAnimationInterfaceFactoryInterfaceArray: StaticArray<BasicAnimationInterfaceFactoryInterface | null> | null, layerInfo: Rectangle | null, rectangleArrayOfArrays: StaticArray<StaticArray<Rectangle | null> | null> | null, animationBehaviorFactory: GDAnimationBehaviorBaseFactory | null, resetAnimationBehavior: bool): GDGameLayerFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDGameLayerFactory();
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
    

    create(layoutIndex: i32, name: string | null, gdObject: GDObject | null, scaleX: f32, scaleY: f32, collidableBehavior: GDConditionWithGroupActions | null): GDGameLayer | null {
        if (JThrowable.pending !== null) return null;
        if (!JString.startsWith1(name, gdObject!.name)) { if (JThrowable.pending !== null) return null;
            let animationName: string | null = (this.animationInterfaceFactoryInterfaceArray!.length > 0 ? JObject.jtoString(JArrays.get(this.animationInterfaceFactoryInterfaceArray, 0)) : "empty"); if (JThrowable.pending !== null) return null;
            this.logUtil!.put(JObject.jtoString(jnp(jnp(jnp(jnp(jnp(jnp(new StringMaker().jinit_StringMaker_0()!.append(name)).append(" GDObject name: ")).append(gdObject!.name)).append(" animationInterfaceFactoryInterfaceArray size: ")).appendint(this.animationInterfaceFactoryInterfaceArray!.length)).append(" animationInterfaceFactoryInterfaceArray[0]: ")).append(animationName)), this, "create", new JException().jinit_JException_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        let rectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(jnp(PointFactory.getInstance()).ZERO_ZERO, (<i32>((f32(this.layerInfo!.getWidth()) * scaleX))), (<i32>((f32(this.layerInfo!.getHeight()) * scaleY)))); if (JThrowable.pending !== null) return null;
        gdObject!.updateScale(scaleX, scaleY); if (JThrowable.pending !== null) return null;
        let gameLayer: GDGameLayer | null = new GDGameLayer().jinit_GDGameLayer_16(jnp(NullAnimationFactory.getFactoryInstance()).getInstance1(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, new VelocityProperties().jinit_VelocityProperties_2(9600, 9600), RemoteInfo.REMOTE_INFO, this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, this.animationBehaviorFactory!.create(), this.resetAnimationBehavior); if (JThrowable.pending !== null) return null;
        return gameLayer;
    }
}

