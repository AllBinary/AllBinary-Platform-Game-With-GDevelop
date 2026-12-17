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
type GDIndividualAnimationBehavior =
    inherit GDAnimationBehaviorBase
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDIndividualAnimationBehavior
    static member instance with get() : GDIndividualAnimationBehavior = (GDIndividualAnimationBehavior.jclinit(); GDIndividualAnimationBehavior.jcell_instance) and set (jvalue: GDIndividualAnimationBehavior) = (GDIndividualAnimationBehavior.jclinit(); GDIndividualAnimationBehavior.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDIndividualAnimationBehavior.jclinitDone then
            GDIndividualAnimationBehavior.jclinitDone <- true
            GDIndividualAnimationBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        GDIndividualAnimationBehavior.jcell_instance <- (new GDIndividualAnimationBehavior())
        ()
    new () =
        { inherit GDAnimationBehaviorBase() }
    
    static member getInstance() : GDIndividualAnimationBehavior =
        GDIndividualAnimationBehavior.instance
    
    override this.animate(gdObject: GDObject, initIndexedAnimationInterfaceArray: IndexedAnimation[], timeDelta: int64) : unit =
        try
            let mutable indexedAnimation : IndexedAnimation = initIndexedAnimationInterfaceArray.[gdObject.animation]
            let mutable indexedAnimationBehavior : IndexedAnimationBehavior = (box (indexedAnimation.getAnimationBehavior()) :?> IndexedAnimationBehavior)
            if (indexedAnimationBehavior.loopTotal < 0) || (not (indexedAnimation.isLastFrame())) then
                indexedAnimationBehavior.elapsedTime <- indexedAnimationBehavior.elapsedTime + timeDelta
                if float32 (float32 (indexedAnimationBehavior.elapsedTime)) > (float32 (float32 (indexedAnimationBehavior.frameDelayTime)) / JMath.abs(gdObject.timeScale)) then
                    indexedAnimationBehavior.elapsedTime <- 0L
                    if gdObject.timeScale > float32 (0.0f) then
                        indexedAnimation.nextFrame()
                    else
                        indexedAnimation.previousFrame()
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e)
            | _ -> reraise ()


