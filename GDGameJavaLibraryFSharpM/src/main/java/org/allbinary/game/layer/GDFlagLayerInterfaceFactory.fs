namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 *)

[<AllowNullLiteral>]
type GDFlagLayerInterfaceFactory =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable index : int
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDFlagLayerInterfaceFactory
    static member instance with get() : GDFlagLayerInterfaceFactory = (GDFlagLayerInterfaceFactory.jclinit(); GDFlagLayerInterfaceFactory.jcell_instance) and set (jvalue: GDFlagLayerInterfaceFactory) = (GDFlagLayerInterfaceFactory.jclinit(); GDFlagLayerInterfaceFactory.jcell_instance <- jvalue)
    static member NAME : string = "GDFlagLayerInterfaceFactory"
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDFlagLayerInterfaceFactory.jclinitDone then GDFlagLayerInterfaceFactory.jclinitRun()
    static member private jclinitRun() : unit =
        GDFlagLayerInterfaceFactory.jclinitDone <- true
        try GDFlagLayerInterfaceFactory.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDFlagLayerInterfaceFactory.jcell_instance <- (new GDFlagLayerInterfaceFactory())
        ()
    member this.jfields_GDFlagLayerInterfaceFactory() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.index <- 0
        ()
    
    static member getInstance() : GDFlagLayerInterfaceFactory =
        GDFlagLayerInterfaceFactory.jclinit()
        GDFlagLayerInterfaceFactory.instance
    
    new () as this =
        GDFlagLayerInterfaceFactory.jclinit()
        {  }
        then
            this.jfields_GDFlagLayerInterfaceFactory()
    
    abstract getNextInstance : hashtable: ABHashtable * x: int * y: int * z: int -> AllBinaryLayer
    default this.getNextInstance(hashtable: ABHashtable, x: int, y: int, z: int) : AllBinaryLayer =
        let mutable gameLayerList : BasicArrayList = (new BasicArrayListD())
        let mutable gameLayerDestroyedList : BasicArrayList = (new BasicArrayListD())
        let mutable behaviorList : BasicArrayList = (new BasicArrayListD())
        let mutable groupInterface : Group[] = ([|  |] : Group[])
        let mutable animationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| NullRotationAnimationFactory.getFactoryInstance() |] : AnimationInterfaceFactoryInterface[])
        let mutable proceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = ([| NullRotationAnimationFactory.getFactoryInstance() |] : BasicAnimationInterfaceFactoryInterface[])
        let mutable layerInfo : Rectangle = RectangleFactory.SINGLETON
        let mutable rectangleArrayOfArrays : Rectangle[][] = RectangleFactory.ARRAY_OF_ARRAYS
        let mutable gameLayerFactory : GDGameLayerFactory = (new GDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance(), false))
        let mutable gdObject : GDObject = (new GDObject(0, 0, GDFlagLayerInterfaceFactory.NAME, StringUtil.getInstance().EMPTY_STRING))
        gdObject.set(StringUtil.getInstance().EMPTY_STRING, x, y, z)
        let mutable layer : GDGameLayer = gameLayerFactory.create(-1, GDFlagLayerInterfaceFactory.NAME, gdObject, 0.0f, 0.0f, (new GDConditionWithGroupActions()))
        layer.setAllBinaryGameLayerManager((box (hashtable.get(AllBinaryGameLayerManager.ID)) :?> AllBinaryGameLayerManager))
        layer
    interface LayerInterfaceFactoryInterface with
        member this.getNextInstance(jp0: ABHashtable, jp1: int, jp2: int, jp3: int) : AllBinaryLayer = this.getNextInstance(jp0, jp1, jp2, jp3)


