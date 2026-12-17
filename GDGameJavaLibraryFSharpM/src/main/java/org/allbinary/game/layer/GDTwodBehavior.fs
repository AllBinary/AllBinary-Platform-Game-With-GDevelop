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
type GDTwodBehavior =
    [<DefaultValue(false)>] val mutable animationBehavior : GDAnimationBehaviorBase
    [<DefaultValue(false)>] val mutable rotationRemainder : float32
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDTwodBehavior.jclinitDone then
            GDTwodBehavior.jclinitDone <- true
            GDTwodBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (animationBehavior: GDAnimationBehaviorBase) as this =
        {  }
        then
            this.jctor1(animationBehavior)
    member this.jctor1(animationBehavior: GDAnimationBehaviorBase) : unit =
        this.animationBehavior <- animationBehavior
        ()
    
    abstract process_ : gdObject: GDObject * rotationAnimation: RotationAnimation -> unit
    default this.process_(gdObject: GDObject, rotationAnimation: RotationAnimation) : unit =
        ()
    
    abstract reset : gameLayer: GDGameLayer * gdObject: GDObject -> unit
    default this.reset(gameLayer: GDGameLayer, gdObject: GDObject) : unit =
        this.rotationRemainder <- 0.0f
        ignore (this.animationBehavior.set(gameLayer, gdObject))
        ()
    
    abstract updateRotation : gameLayer: GDGameLayer * timeDelta: int64 -> unit
    default this.updateRotation(gameLayer: GDGameLayer, timeDelta: int64) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        let mutable newPortion : float32 = ((gdObject.rotationP * float32 (float32 (timeDelta))) / 1000.0f)
        this.rotationRemainder <- this.rotationRemainder + newPortion
        let mutable angleAdjustment : int16 = int16 (JR.d2i(float (this.rotationRemainder)))
        if int (int (angleAdjustment)) <> 0 then
            let mutable adjustedAngle2 : int = int (gdObject.angleP) + int (angleAdjustment)
            while adjustedAngle2 > 359 do
                adjustedAngle2 <- adjustedAngle2 - 360
            while adjustedAngle2 < 0 do
                adjustedAngle2 <- adjustedAngle2 + 360
            gdObject.setAngle(int16 (adjustedAngle2))
            gdObject.angleP <- int16 (adjustedAngle2)
            this.getAnimationBehavior().setRotation(gameLayer, angleAdjustment)
            this.rotationRemainder <- this.rotationRemainder - float32 (angleAdjustment)
        else
            ()
    
    abstract getAnimationBehavior : unit -> GDAnimationBehaviorBase
    default this.getAnimationBehavior() : GDAnimationBehaviorBase =
        this.animationBehavior


