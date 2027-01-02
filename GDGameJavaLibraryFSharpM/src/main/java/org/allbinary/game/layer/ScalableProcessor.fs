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
type ScalableProcessor =
    inherit ScalableBaseProcessor
    [<DefaultValue(false)>] static val mutable private jcell_instance : ScalableProcessor
    static member instance with get() : ScalableProcessor = (ScalableProcessor.jclinit(); ScalableProcessor.jcell_instance) and set (jvalue: ScalableProcessor) = (ScalableProcessor.jclinit(); ScalableProcessor.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not ScalableProcessor.jclinitDone then ScalableProcessor.jclinitRun()
    static member private jclinitRun() : unit =
        ScalableProcessor.jclinitDone <- true
        try ScalableProcessor.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        ScalableProcessor.jcell_instance <- (new ScalableProcessor())
        ()
    new () =
        ScalableProcessor.jclinit()
        { inherit ScalableBaseProcessor() }
    
    static member getInstance() : ScalableProcessor =
        ScalableProcessor.jclinit()
        ScalableProcessor.instance
    
    override this.process_(gameLayer: GDGameLayer, initIndexedAnimationInterface: IndexedAnimation) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        initIndexedAnimationInterface.setScale(gdObject.scaleX, gdObject.scaleY)
        ()


