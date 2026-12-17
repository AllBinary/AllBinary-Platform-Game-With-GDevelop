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
type GDRectOnlyPrimitiveDrawing =
    inherit Animation
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable rectangleFilledAnimation : ARectangleFilledAnimation
    [<DefaultValue(false)>] val mutable x : int
    [<DefaultValue(false)>] val mutable y : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDRectOnlyPrimitiveDrawing.jclinitDone then
            GDRectOnlyPrimitiveDrawing.jclinitDone <- true
            GDRectOnlyPrimitiveDrawing.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        { inherit Animation() }
        then
            this.jfields_GDRectOnlyPrimitiveDrawing()
    member this.jfields_GDRectOnlyPrimitiveDrawing() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.rectangleFilledAnimation <- (new ARectangleFilledAnimation())
        ()
    
    override this.nextFrame() : unit =
        ()
    
    abstract addFillColor : basicColor: BasicColor -> unit
    default this.addFillColor(basicColor: BasicColor) : unit =
        this.rectangleFilledAnimation.setBasicColorP(basicColor)
        ()
    
    abstract addFillRectangle : x: int * y: int * x2: int * y2: int -> unit
    default this.addFillRectangle(x: int, y: int, x2: int, y2: int) : unit =
        this.rectangleFilledAnimation.x <- x
        this.rectangleFilledAnimation.y <- y
        this.rectangleFilledAnimation.setWidth((x2 - x))
        this.rectangleFilledAnimation.setHeight((y2 - y))
        ()
    
    override this.paintXY(graphics: Graphics, x: int, y: int) : unit =
        this.rectangleFilledAnimation.paintXY(graphics, this.x, this.y)
        ()
    
    override this.paintThreedXYZ(graphics: Graphics, x: int, y: int, z: int) : unit =
        ()


