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
type GDPrimitiveDrawingLinesOnly =
    inherit Animation
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable pointFactory : PointFactory
    [<DefaultValue(false)>] val mutable NULL_ALLBINARY_LAYER : AllBinaryLayer
    [<DefaultValue(false)>] val mutable colorAnimation : Animation
    [<DefaultValue(false)>] val mutable linePathAnimation : LinePathAnimation
    [<DefaultValue(false)>] val mutable pointList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPrimitiveDrawingLinesOnly.jclinitDone then
            GDPrimitiveDrawingLinesOnly.jclinitDone <- true
            GDPrimitiveDrawingLinesOnly.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        { inherit Animation() }
        then
            this.jfields_GDPrimitiveDrawingLinesOnly()
    member this.jfields_GDPrimitiveDrawingLinesOnly() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.pointFactory <- PointFactory.getInstance()
        this.NULL_ALLBINARY_LAYER <- AllBinaryLayer.NULL_ALLBINARY_LAYER
        this.colorAnimation <- (new Animation())
        this.linePathAnimation <- (new LinePathAnimation())
        this.pointList <- (new BasicArrayListD())
        ()
    
    override this.nextFrame() : unit =
        ()
    
    abstract clear : unit -> unit
    default this.clear() : unit =
        this.pointList.clear()
        ()
    
    abstract addFillColor : basicColor: BasicColor -> unit
    default this.addFillColor(basicColor: BasicColor) : unit =
        this.colorAnimation.setBasicColorP(basicColor)
        ()
    
    abstract addLineV2 : x: int * y: int * x2: int * y2: int * thickness: int -> unit
    default this.addLineV2(x: int, y: int, x2: int, y2: int, thickness: int) : unit =
        ignore (this.pointList.add(this.pointFactory.createXY(x, y)))
        ignore (this.pointList.add(this.pointFactory.createXY(x2, y2)))
        ()
    
    override this.paintXY(graphics: Graphics, x: int, y: int) : unit =
        this.colorAnimation.paintXY(graphics, x, y)
        let mutable size : int = this.pointList.size()
        let mutable point : GPoint = null
        let mutable nextPoint : GPoint = null
        let mutable index : int = 1
        while index < size do
            point <- (box (this.pointList.get((index - 1))) :?> GPoint)
            nextPoint <- (box (this.pointList.get(index)) :?> GPoint)
            this.linePathAnimation.paint(graphics, point, nextPoint, this.NULL_ALLBINARY_LAYER)
            index <- index + 2
    
    override this.paintThreedXYZ(graphics: Graphics, x: int, y: int, z: int) : unit =
        ()


