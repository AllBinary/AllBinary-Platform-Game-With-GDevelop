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
type GDSceneGlobals =
    [<DefaultValue(false)>] val mutable instructions : GDInstructionState
    [<DefaultValue(false)>] val mutable anyKeyProcessorArray : GameInputProcessor[]
    [<DefaultValue(false)>] val mutable inputProcessorArray : GameInputProcessor[]
    [<DefaultValue(false)>] val mutable unmappedInputProcessorArray : GameInputProcessor[]
    [<DefaultValue(false)>] static val mutable private jcell_ACTIVE : ThreadLocal
    static member ACTIVE with get() : ThreadLocal = (GDSceneGlobals.jclinit(); GDSceneGlobals.jcell_ACTIVE) and set (jvalue: ThreadLocal) = (GDSceneGlobals.jclinit(); GDSceneGlobals.jcell_ACTIVE <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSceneGlobals.jclinitDone then GDSceneGlobals.jclinitRun()
    static member private jclinitRun() : unit =
        GDSceneGlobals.jclinitDone <- true
        try GDSceneGlobals.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDSceneGlobals.jcell_ACTIVE <- (new ThreadLocal())
        ()
    new () as this =
        GDSceneGlobals.jclinit()
        {  }
        then
            this.jfields_GDSceneGlobals()
    member this.jfields_GDSceneGlobals() : unit =
        this.instructions <- (new GDInstructionState())
        this.anyKeyProcessorArray <- (Array.zeroCreate<GameInputProcessor> (1))
        this.inputProcessorArray <- (Array.zeroCreate<GameInputProcessor> (InputFactory.getInstance().MAX))
        this.unmappedInputProcessorArray <- (Array.zeroCreate<GameInputProcessor> (InputFactory.getInstance().MAX))
        ()
    
    static member hasCurrent() : bool =
        GDSceneGlobals.jclinit()
        not (JR.same(((box (GDSceneGlobals.ACTIVE.get()) :?> GDSceneGlobals)), null))
    
    abstract deactivate : unit -> unit
    default this.deactivate() : unit =
        if (JR.same(((box (GDSceneGlobals.ACTIVE.get()) :?> GDSceneGlobals)), this)) then
            GDSceneGlobals.ACTIVE.remove()
    
    static member current() : GDSceneGlobals =
        GDSceneGlobals.jclinit()
        let mutable globals : GDSceneGlobals = (box (GDSceneGlobals.ACTIVE.get()) :?> GDSceneGlobals)
        if (JR.same(globals, null)) then
            raise ((new JIllegalStateException("No active GDevelop scene")))
        globals
    
    abstract activate : unit -> unit
    default this.activate() : unit =
        GDSceneGlobals.ACTIVE.set(this)
        ()


[<AllowNullLiteral>]
type VariablePoint =
    [<DefaultValue(false)>] val mutable X : float
    [<DefaultValue(false)>] val mutable Y : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not VariablePoint.jclinitDone then
            VariablePoint.jclinitDone <- true
            VariablePoint.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (x: float, y: float) as this =
        {  }
        then
            this.jctor1(x, y)
    member this.jctor1(x: float, y: float) : unit =
        this.X <- x
        this.Y <- y
        ()


