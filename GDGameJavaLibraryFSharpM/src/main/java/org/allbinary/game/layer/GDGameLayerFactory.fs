namespace rec AllBinary

// Generated Code Do Not Modify
(*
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
 *)

[<AllowNullLiteral>]
type GDGameLayerFactory =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable behaviorList : BasicArrayList
    [<DefaultValue(false)>] val mutable groupInterface : Group[]
    [<DefaultValue(false)>] val mutable animationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [<DefaultValue(false)>] val mutable proceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [<DefaultValue(false)>] val mutable layerInfo : Rectangle
    [<DefaultValue(false)>] val mutable rectangleArrayOfArrays : Rectangle[][]
    [<DefaultValue(false)>] val mutable animationBehaviorFactory : GDAnimationBehaviorBaseFactory
    [<DefaultValue(false)>] val mutable gameLayerList : BasicArrayList
    [<DefaultValue(false)>] val mutable gameLayerDestroyedList : BasicArrayList
    [<DefaultValue(false)>] val mutable resetAnimationBehavior : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameLayerFactory.jclinitDone then
            GDGameLayerFactory.jclinitDone <- true
            GDGameLayerFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDGameLayerFactory() : unit =
        this.logUtil <- LogUtil.getInstance()
        ()
    
    new (gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, groupInterface: Group[], behaviorList: BasicArrayList, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[], proceduralAnimationInterfaceFactoryInterfaceArray: BasicAnimationInterfaceFactoryInterface[], layerInfo: Rectangle, rectangleArrayOfArrays: Rectangle[][], animationBehaviorFactory: GDAnimationBehaviorBaseFactory, resetAnimationBehavior: bool) as this =
        {  }
        then
            this.jfields_GDGameLayerFactory()
            this.jctor1(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, resetAnimationBehavior)
    member this.jctor1(gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, groupInterface: Group[], behaviorList: BasicArrayList, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[], proceduralAnimationInterfaceFactoryInterfaceArray: BasicAnimationInterfaceFactoryInterface[], layerInfo: Rectangle, rectangleArrayOfArrays: Rectangle[][], animationBehaviorFactory: GDAnimationBehaviorBaseFactory, resetAnimationBehavior: bool) : unit =
        this.groupInterface <- groupInterface
        this.behaviorList <- behaviorList
        this.animationInterfaceFactoryInterfaceArray <- animationInterfaceFactoryInterfaceArray
        this.proceduralAnimationInterfaceFactoryInterfaceArray <- proceduralAnimationInterfaceFactoryInterfaceArray
        this.layerInfo <- layerInfo
        this.rectangleArrayOfArrays <- rectangleArrayOfArrays
        this.animationBehaviorFactory <- animationBehaviorFactory
        this.gameLayerList <- gameLayerList
        this.gameLayerDestroyedList <- gameLayerDestroyedList
        this.resetAnimationBehavior <- resetAnimationBehavior
        ()
    
    abstract create : layoutIndex: int * name: string * gdObject: GDObject * scaleX: float32 * scaleY: float32 * collidableBehavior: GDConditionWithGroupActions -> GDGameLayer
    default this.create(layoutIndex: int, name: string, gdObject: GDObject, scaleX: float32, scaleY: float32, collidableBehavior: GDConditionWithGroupActions) : GDGameLayer =
        if not (JString.startsWith(name, gdObject.name)) then
            let mutable animationName : string = (if this.animationInterfaceFactoryInterfaceArray.Length > 0 then this.animationInterfaceFactoryInterfaceArray.[0].ToString() else "empty")
            this.logUtil.put((new StringMaker()).append(name).append(" GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(this.animationInterfaceFactoryInterfaceArray.Length).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(animationName).ToString(), this, "create", (new JException()))
        let mutable rectangle : Rectangle = (new Rectangle(PointFactory.getInstance().ZERO_ZERO, JR.d2i(float ((float32 (float32 (this.layerInfo.getWidth())) * scaleX))), JR.d2i(float ((float32 (float32 (this.layerInfo.getHeight())) * scaleY)))))
        gdObject.updateScale(scaleX, scaleY)
        let mutable gameLayer : GDGameLayer = (new GDGameLayer(NullAnimationFactory.getFactoryInstance().getInstance(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, (new VelocityProperties(9600, 9600)), RemoteInfo.REMOTE_INFO, this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, this.animationBehaviorFactory.create(), this.resetAnimationBehavior))
        gameLayer


