namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
type SliderAnimation =
    inherit IndexedAnimation
    [<DefaultValue(false)>] val mutable animationInterfaceArray : IndexedAnimation[]
    [<DefaultValue(false)>] val mutable width : int
    [<DefaultValue(false)>] val mutable height : int
    [<DefaultValue(false)>] val mutable dx : int
    [<DefaultValue(false)>] val mutable value : int
    [<DefaultValue(false)>] val mutable hasFocus : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not SliderAnimation.jclinitDone then
            SliderAnimation.jclinitDone <- true
            SliderAnimation.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (animationInterfaceArray: IndexedAnimation[], width: int, height: int, animationBehavior: AnimationBehavior) as this =
        { inherit IndexedAnimation(animationBehavior) }
        then
            this.jctor1(animationInterfaceArray, width, height, animationBehavior)
    member this.jctor1(animationInterfaceArray: IndexedAnimation[], width: int, height: int, animationBehavior: AnimationBehavior) : unit =
        ()
        this.animationInterfaceArray <- animationInterfaceArray
        this.dx <- this.animationInterfaceArray.[3].getDx()
        this.width <- width
        this.height <- height
        let mutable animation : Animation = this.animationInterfaceArray.[4]
        if SWTUtil.isSWT then
            let mutable h : int = this.dxhack()
            animation.setDy((((-(h)) / 3) * 2))
        else
            let mutable h : int = this.dxhack()
            animation.setDy(((-(h)) + (h / 10)))
        ()
    
    member this.dxhack() : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if J2MEUtil.isHTML() then
            jret <- (this.height * 2) / 3
            jflow <- 1
        else
            jret <- this.height
            jflow <- 1
        jret
    
    override this.setFrame(frameIndex: int) : unit =
        let mutable index : int = this.animationInterfaceArray.Length
        while ((index <- index - 1; index)) >= 0 do
            this.animationInterfaceArray.[index].setFrame(frameIndex)
    
    override this.getFrame() : int =
        this.animationInterfaceArray.[0].getFrame()
    
    override this.getSize() : int =
        this.animationInterfaceArray.[0].getSize()
    
    override this.previousFrame() : unit =
        let mutable index : int = this.animationInterfaceArray.Length
        while ((index <- index - 1; index)) >= 0 do
            this.animationInterfaceArray.[index].previousFrame()
    
    override this.setSequence(sequence: int[]) : unit =
        ()
    
    override this.getSequence() : int[] =
        PrimitiveIntUtil.getArrayInstance()
    
    override this.nextFrame() : unit =
        let mutable index : int = this.animationInterfaceArray.Length
        while ((index <- index - 1; index)) >= 0 do
            this.animationInterfaceArray.[index].nextFrame()
    
    override this.paintXY(graphics: Graphics, x: int, y: int) : unit =
        let mutable size : int = this.animationInterfaceArray.Length
        let mutable index : int = 0
        while index < size do
            this.animationInterfaceArray.[index].paintXY(graphics, x, y)
            index <- index + 1
    
    override this.paintThreedXYZ(graphics: Graphics, x: int, y: int, z: int) : unit =
        let mutable size : int = this.animationInterfaceArray.Length
        let mutable index : int = 0
        while index < size do
            this.animationInterfaceArray.[index].paintThreedXYZ(graphics, x, y, z)
            index <- index + 1
    
    abstract getAnimationInterfaceArray : unit -> IndexedAnimation[]
    default this.getAnimationInterfaceArray() : IndexedAnimation[] =
        this.animationInterfaceArray
    
    abstract setAnimationInterfaceArray : animationInterfaceArray: IndexedAnimation[] -> unit
    default this.setAnimationInterfaceArray(animationInterfaceArray: IndexedAnimation[]) : unit =
        this.animationInterfaceArray <- animationInterfaceArray
    
    abstract setValue : value: int -> unit
    default this.setValue(value: int) : unit =
        if (value >= 0) && (value < 101) then
            this.value <- value
            let mutable newDx : int = this.dx + ((value * this.width) / 100)
            this.animationInterfaceArray.[3].setDx(newDx)
            let mutable customTextAnimation : CustomTextAnimation = ((box (this.animationInterfaceArray.[4]) :?> CustomTextAnimation))
            customTextAnimation.setText(Integer.toString_jstatic(this.value))
            customTextAnimation.setDx(((newDx + (this.getThumbWidth() / 2)) - (customTextAnimation.getWidth() / 2)))
    
    abstract setValue2 : thumbX: int -> unit
    default this.setValue2(thumbX: int) : unit =
        let mutable usedThumbX : int = thumbX
        let mutable maxX : int = this.width
        if (thumbX >= this.dx) && (thumbX < (this.dx + this.width)) then
            ()
        elif thumbX < 0 then
            usedThumbX <- 0
        elif thumbX > maxX then
            usedThumbX <- maxX
        let mutable value : int = (JR.idiv((100 * usedThumbX), this.width))
        if value > 100 then
            value <- 100
        this.setValue(value)
        ()
    
    abstract getThumbDx : unit -> int
    default this.getThumbDx() : int =
        this.animationInterfaceArray.[3].getDx()
    
    abstract getThumbWidth : unit -> int
    default this.getThumbWidth() : int =
        this.animationInterfaceArray.[3].getWidth()
    
    abstract getValue : unit -> int
    default this.getValue() : int =
        this.value
    
    abstract setFocus : hasFocus: bool -> unit
    default this.setFocus(hasFocus: bool) : unit =
        this.hasFocus <- hasFocus


