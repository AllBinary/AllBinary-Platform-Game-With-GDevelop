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
type GDPrimitiveDrawingAnimationFactory =
    [<DefaultValue(false)>] val mutable clearBetweenFrames : bool
    [<DefaultValue(false)>] val mutable absolute : bool
    [<DefaultValue(false)>] val mutable filled : bool
    [<DefaultValue(false)>] val mutable outlineSize : int
    [<DefaultValue(false)>] val mutable outlineColor : int
    [<DefaultValue(false)>] val mutable fillColor : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPrimitiveDrawingAnimationFactory.jclinitDone then
            GDPrimitiveDrawingAnimationFactory.jclinitDone <- true
            GDPrimitiveDrawingAnimationFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new () =
        GDPrimitiveDrawingAnimationFactory(false, true, 1, 0, 0xffffff)
    
    new (absolute: bool, filled: bool, outlineSize: int, outlineColor: int, fillColor: int) =
        GDPrimitiveDrawingAnimationFactory(absolute, filled, outlineSize, outlineColor, fillColor, true)
    
    new (absolute: bool, filled: bool, outlineSize: int, outlineColor: int, fillColor: int, clearBetweenFrames: bool) as this =
        {  }
        then
            this.jctor3(absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames)
    member this.jctor3(absolute: bool, filled: bool, outlineSize: int, outlineColor: int, fillColor: int, clearBetweenFrames: bool) : unit =
        this.clearBetweenFrames <- clearBetweenFrames
        this.absolute <- absolute
        this.filled <- filled
        this.outlineSize <- JMath.max(0, outlineSize)
        this.outlineColor <- outlineColor
        this.fillColor <- fillColor
        ()
    
    member this.drawing() : GDPrimitiveDrawing =
        let mutable drawing : GDPrimitiveDrawing = (new GDPrimitiveDrawing())
        drawing.clearBetweenFrames <- this.clearBetweenFrames
        drawing.absolute <- this.absolute
        drawing.filled <- this.filled
        drawing.outlineSize <- this.outlineSize
        drawing.color(false, this.outlineColor)
        drawing.color(true, this.fillColor)
        drawing
    
    abstract getInstance : instanceId: int -> Animation
    default this.getInstance(instanceId: int) : Animation =
        this.drawing()
    
    abstract getInstanceAnimation : animationInterface: Animation -> Animation
    default this.getInstanceAnimation(animationInterface: Animation) : Animation =
        this.drawing()
    
    abstract setInitialScale : scaleProperties: ScaleProperties -> unit
    default this.setInitialScale(scaleProperties: ScaleProperties) : unit =
        ()
    interface AnimationInterfaceFactoryInterface with
        member this.getInstance(jp0: int) : Animation = this.getInstance(jp0)
        member this.setInitialScale(jp0: ScaleProperties) : unit = this.setInitialScale(jp0)
    interface ProceduralAnimationInterfaceFactoryInterface with
        member this.getInstanceAnimation(jp0: Animation) : Animation = this.getInstanceAnimation(jp0)
    interface BasicAnimationInterfaceFactoryInterface


