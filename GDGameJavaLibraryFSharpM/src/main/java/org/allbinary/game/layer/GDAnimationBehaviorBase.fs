namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
type GDAnimationBehaviorBase =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDAnimationBehaviorBase
    static member instance with get() : GDAnimationBehaviorBase = (GDAnimationBehaviorBase.jclinit(); GDAnimationBehaviorBase.jcell_instance) and set (jvalue: GDAnimationBehaviorBase) = (GDAnimationBehaviorBase.jclinit(); GDAnimationBehaviorBase.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDAnimationBehaviorBase.jclinitDone then GDAnimationBehaviorBase.jclinitRun()
    static member private jclinitRun() : unit =
        GDAnimationBehaviorBase.jclinitDone <- true
        try GDAnimationBehaviorBase.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDAnimationBehaviorBase.jcell_instance <- (new GDAnimationBehaviorBase())
        ()
    new () as this =
        GDAnimationBehaviorBase.jclinit()
        {  }
        then
            this.jfields_GDAnimationBehaviorBase()
    member this.jfields_GDAnimationBehaviorBase() : unit =
        this.logUtil <- LogUtil.getInstance()
        ()
    
    static member getInstance() : GDAnimationBehaviorBase =
        GDAnimationBehaviorBase.jclinit()
        GDAnimationBehaviorBase.instance
    
    abstract init : gdObject: GDObject * animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[] -> IndexedAnimation[]
    default this.init(gdObject: GDObject, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[]) : IndexedAnimation[] =
        let mutable size : int = animationInterfaceFactoryInterfaceArray.Length
        let mutable initIndexedAnimationInterfaceArray : IndexedAnimation[] = (Array.zeroCreate<IndexedAnimation> (size))
        let mutable index : int = 0
        while index < size do
            try
                initIndexedAnimationInterfaceArray.[index] <- (box (animationInterfaceFactoryInterfaceArray.[index].getInstance(JR.hashCode(gdObject))) :?> IndexedAnimation)
            with jex ->
                match JR.throwable(jex) with
                | :? JException as e ->
                    let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
                    this.logUtil.put((new StringMaker()).append(animationInterfaceFactoryInterfaceArray.[index].ToString()).append(" index: ").appendint(index).ToString(), this, commonStrings.CONSTRUCTOR, e)
                    this.logUtil.put(gdObject.ToString(), this, commonStrings.CONSTRUCTOR, e)
                | _ -> reraise ()
            index <- index + 1
        initIndexedAnimationInterfaceArray
    
    abstract setAnimationArray : rotationAnimationInterfaceArray: IndexedAnimation[] -> unit
    default this.setAnimationArray(rotationAnimationInterfaceArray: IndexedAnimation[]) : unit =
        ()
    
    abstract hasFocus : unit -> bool
    default this.hasFocus() : bool =
        false
    
    abstract setFocus : focused: bool -> unit
    default this.setFocus(focused: bool) : unit =
        ()
    
    abstract add : gameLayer: GDGameLayer -> unit
    default this.add(gameLayer: GDGameLayer) : unit =
        ()
    
    abstract set : gameLayer: GDGameLayer * gdObject: GDObject -> unit
    default this.set(gameLayer: GDGameLayer, gdObject: GDObject) : unit =
        ()
    
    abstract setRotation : gameLayer: GDGameLayer * angleAdjustment: int16 -> unit
    default this.setRotation(gameLayer: GDGameLayer, angleAdjustment: int16) : unit =
        ()
    
    abstract animate : gdObject: GDObject * initIndexedAnimationInterfaceArray: IndexedAnimation[] * timeDelta: int64 -> unit
    default this.animate(gdObject: GDObject, initIndexedAnimationInterfaceArray: IndexedAnimation[], timeDelta: int64) : unit =
        ()
    
    abstract toString : gdObject: GDObject * stringBuffer: StringMaker -> unit
    default this.toString(gdObject: GDObject, stringBuffer: StringMaker) : unit =
        ()


