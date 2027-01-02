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
type ScalableBaseProcessor =
    [<DefaultValue(false)>] static val mutable private jcell_instance : ScalableBaseProcessor
    static member instance with get() : ScalableBaseProcessor = (ScalableBaseProcessor.jclinit(); ScalableBaseProcessor.jcell_instance) and set (jvalue: ScalableBaseProcessor) = (ScalableBaseProcessor.jclinit(); ScalableBaseProcessor.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not ScalableBaseProcessor.jclinitDone then ScalableBaseProcessor.jclinitRun()
    static member private jclinitRun() : unit =
        ScalableBaseProcessor.jclinitDone <- true
        try ScalableBaseProcessor.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        ScalableBaseProcessor.jcell_instance <- (new ScalableBaseProcessor())
        ()
    new () =
        ScalableBaseProcessor.jclinit()
        {  }
    
    static member getInstance() : ScalableBaseProcessor =
        ScalableBaseProcessor.jclinit()
        ScalableBaseProcessor.instance
    
    abstract process_ : gameLayer: GDGameLayer * initIndexedAnimationInterface: IndexedAnimation -> unit
    default this.process_(gameLayer: GDGameLayer, initIndexedAnimationInterface: IndexedAnimation) : unit =
        ()


