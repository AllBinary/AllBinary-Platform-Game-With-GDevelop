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
        if not GDIndividualAnimationBehavior.jclinitDone then GDIndividualAnimationBehavior.jclinitRun()
    static member private jclinitRun() : unit =
        GDIndividualAnimationBehavior.jclinitDone <- true
        try GDIndividualAnimationBehavior.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDIndividualAnimationBehavior.jcell_instance <- (new GDIndividualAnimationBehavior())
        ()
    new () =
        GDIndividualAnimationBehavior.jclinit()
        { inherit GDAnimationBehaviorBase() }
    
    static member getInstance() : GDIndividualAnimationBehavior =
        GDIndividualAnimationBehavior.jclinit()
        GDIndividualAnimationBehavior.instance
    
    static member hasAnimationEnded(current: IndexedAnimation) : bool =
        GDIndividualAnimationBehavior.jclinit()
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if (not (current.isLastFrame())) || (not (((box (current.getAnimationBehavior()) :? IndexedAnimationBehavior)))) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable behavior : IndexedAnimationBehavior = (box (current.getAnimationBehavior()) :?> IndexedAnimationBehavior)
            jret <- (behavior.loopTotal >= 0) && (behavior.elapsedTime >= behavior.frameDelayTime)
            jflow <- 1
        jret
    
    override this.animate(gdObject: GDObject, initIndexedAnimationInterfaceArray: IndexedAnimation[], timeDelta: int64) : unit =
        let mutable jflow = 0
        try
            if (timeDelta <= int64 (0L)) || (gdObject.timeScale = float32 (0.0f)) then
                jflow <- 1
            if jflow = 0 then
                let mutable indexedAnimation : IndexedAnimation = initIndexedAnimationInterfaceArray.[gdObject.animation]
                let mutable expected : int = gdObject.animationFrameCount()
                if (expected > 0) && (expected <> indexedAnimation.getSize()) then
                    jflow <- 1
                if jflow = 0 then
                    let mutable timing : IndexedAnimationBehavior = (box (indexedAnimation.getAnimationBehavior()) :?> IndexedAnimationBehavior)
                    let mutable forward : bool = gdObject.timeScale > float32 (0.0f)
                    let mutable looping : bool = timing.loopTotal < 0
                    let mutable delay : int64 = timing.frameDelayTime
                    let mutable scaledDelta : int64 = JMath.round((float (float (timeDelta)) * JMath.abs(float (gdObject.timeScale))))
                    let mutable elapsed : int64 = JMath.min(timing.elapsedTime, (Long.MAX_VALUE - scaledDelta)) + scaledDelta
                    let mutable steps : int64 = (if delay > int64 (0L) then JR.idiv(elapsed, delay) else int64 (1))
                    timing.elapsedTime <- (if delay > int64 (0L) then JR.irem(elapsed, delay) else int64 (0))
                    let mutable size : int = indexedAnimation.getSize()
                    if looping && (size > 0) then
                        steps <- JR.irem(steps, int64 (size))
                    else
                        steps <- JMath.min(steps, int64 (JMath.max(1, size)))
                    while jflow = 0 && (steps > int64 (0L)) do
                        if ((not (looping)) && forward) && indexedAnimation.isLastFrame() then
                            timing.elapsedTime <- delay
                            jflow <- 100001
                        if jflow = 0 then
                            if forward then
                                indexedAnimation.nextFrame()
                            else
                                indexedAnimation.previousFrame()
                            steps <- steps - 1L
                        if jflow = 200001 then jflow <- 0
                    if jflow = 100001 then jflow <- 0
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e)
            | _ -> reraise ()


