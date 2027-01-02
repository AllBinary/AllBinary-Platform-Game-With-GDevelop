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
type GDRotationBehavior =
    inherit GDAnimationBehaviorBase
    [<DefaultValue(false)>] val mutable frameUtil : FrameUtil
    [<DefaultValue(false)>] val mutable rotationAnimationInterfaceArrayP : RotationAnimation[]
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDRotationBehavior.jclinitDone then
            GDRotationBehavior.jclinitDone <- true
            GDRotationBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        { inherit GDAnimationBehaviorBase() }
        then
            this.jfields_GDRotationBehavior()
    member this.jfields_GDRotationBehavior() : unit =
        this.frameUtil <- FrameUtil.getInstance()
        this.rotationAnimationInterfaceArrayP <- NullRotationAnimationFactory.getFactoryInstance().NULL_ROTATION_ANIMATION_ARRAY
        ()
    
    override this.init(gdObject: GDObject, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[]) : IndexedAnimation[] =
        let mutable size : int = animationInterfaceFactoryInterfaceArray.Length
        let mutable initIndexedAnimationInterfaceArray : RotationAnimation[] = (Array.zeroCreate<RotationAnimation> (size))
        let mutable index : int = 0
        while index < size do
            try
                initIndexedAnimationInterfaceArray.[index] <- (box (animationInterfaceFactoryInterfaceArray.[index].getInstance(0)) :?> RotationAnimation)
            with jex ->
                match JR.throwable(jex) with
                | :? JException as e ->
                    let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
                    this.logUtil.put((new StringMaker()).append(animationInterfaceFactoryInterfaceArray.[index].ToString()).append(" index: ").appendint(index).ToString(), this, commonStrings.CONSTRUCTOR, e)
                    this.logUtil.put(gdObject.ToString(), this, commonStrings.CONSTRUCTOR, e)
                | _ -> reraise ()
            index <- index + 1
        this.rotationAnimationInterfaceArrayP <- initIndexedAnimationInterfaceArray
        (box (initIndexedAnimationInterfaceArray) :?> IndexedAnimation[])
    
    override this.setAnimationArray(rotationAnimationInterfaceArray: IndexedAnimation[]) : unit =
        this.rotationAnimationInterfaceArrayP <- (box (rotationAnimationInterfaceArray) :?> RotationAnimation[])
    
    abstract getRotationAnimationInterfaceArray : unit -> RotationAnimation[]
    default this.getRotationAnimationInterfaceArray() : RotationAnimation[] =
        this.rotationAnimationInterfaceArrayP
    
    override this.set(gameLayer: GDGameLayer, gdObject: GDObject) : unit =
        let mutable size : int = this.rotationAnimationInterfaceArrayP.Length
        let mutable index : int = 0
        while index < size do
            this.rotationAnimationInterfaceArrayP.[index].setFrame(this.frameUtil.getFrameForAngle(int16 (0), 1))
            index <- index + 1
    
    override this.setRotation(gameLayer: GDGameLayer, angleAdjustment: int16) : unit =
        let mutable gdObject : GDObject = gameLayer.gdObject
        let mutable rotationAnimation : RotationAnimation = null
        rotationAnimation <- this.rotationAnimationInterfaceArrayP.[gdObject.animation]
        if (int (angleAdjustment)) > 0 then
            let mutable value : int16 = angleAdjustment
            while (int (value)) > 0 do
                rotationAnimation.nextRotation()
                value <- value - 1s
        else
            let mutable value : int16 = angleAdjustment
            while (int (value)) < 0 do
                rotationAnimation.previousRotation()
                value <- value + 1s
    
    override this.toString(gdObject: GDObject, stringBuffer: StringMaker) : unit =
        let mutable rotationAnimation : RotationAnimation = this.rotationAnimationInterfaceArrayP.[gdObject.animation]
        ignore (stringBuffer.append(GraphicsStrings.getInstance().ANGLE).appendint(int (rotationAnimation.getAngleInfoP().getAngle())))
        ()


