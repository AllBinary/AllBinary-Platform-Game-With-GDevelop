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
type GDThreedBehavior =
    inherit GDTwodBehavior
    [<DefaultValue(false)>] val mutable rotationAnimationInterfaceArray : RotationAnimation[]
    [<DefaultValue(false)>] val mutable rotationRemainderZ : float32
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDThreedBehavior.jclinitDone then
            GDThreedBehavior.jclinitDone <- true
            GDThreedBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (animationBehavior: GDAnimationBehaviorBase, rotationAnimationInterfaceArray: RotationAnimation[]) as this =
        { inherit GDTwodBehavior(animationBehavior) }
        then
            this.jctor1(animationBehavior, rotationAnimationInterfaceArray)
    member this.jctor1(animationBehavior: GDAnimationBehaviorBase, rotationAnimationInterfaceArray: RotationAnimation[]) : unit =
        ()
        this.rotationAnimationInterfaceArray <- rotationAnimationInterfaceArray
        ()
    
    override this.reset(gameLayer: GDGameLayer, gdObject: GDObject) : unit =
        base.reset(gameLayer, gdObject)
        this.rotationRemainderZ <- 0.0f
    
    override this.updateRotation(gameLayer: GDGameLayer, timeDelta: int64) : unit =
        base.updateRotation(gameLayer, timeDelta)
        let mutable gdObject : GDObject = gameLayer.gdObject
        let mutable newPortion : float32 = ((gdObject.rotationZP * float32 (float32 (timeDelta))) / 1000.0f)
        this.rotationRemainderZ <- this.rotationRemainderZ + newPortion
        let mutable angleAdjustment : int16 = int16 (JR.d2i(float (this.rotationRemainderZ)))
        if int (int (angleAdjustment)) <> 0 then
            gdObject.angleP <- int16 ((int (gdObject.angleP) + int (angleAdjustment)))
            this.setRotationZ(gdObject, angleAdjustment)
            this.rotationRemainderZ <- this.rotationRemainderZ - float32 (angleAdjustment)
        else
            ()
    
    abstract setRotationZ : gdObject: GDObject * angleAdjustment: int16 -> unit
    default this.setRotationZ(gdObject: GDObject, angleAdjustment: int16) : unit =
        let mutable rotationAnimation : RotationAnimation = this.rotationAnimationInterfaceArray.[gdObject.animation]
        if int (int (angleAdjustment)) > 0 then
            let mutable value : int16 = angleAdjustment
            while int (int (value)) > 0 do
                rotationAnimation.nextRotationZ()
                value <- value - 1s
        else
            let mutable value : int16 = angleAdjustment
            while int (int (value)) < 0 do
                rotationAnimation.previousRotationZ()
                value <- value + 1s


