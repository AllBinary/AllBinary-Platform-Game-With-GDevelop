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
type GDPrimitiveDrawing =
    inherit Animation
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable animationListArray : BasicArrayList[]
    [<DefaultValue(false)>] val mutable circularIndexUtil : CircularIndexUtil
    [<DefaultValue(false)>] val mutable colorAnimationInUseList : BasicArrayList
    [<DefaultValue(false)>] val mutable colorAnimationCacheList : BasicArrayList
    [<DefaultValue(false)>] val mutable aRetangleFilledAnimationInUseList : BasicArrayList
    [<DefaultValue(false)>] val mutable aRetangleFilledAnimationCacheList : BasicArrayList
    [<DefaultValue(false)>] val mutable animationList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPrimitiveDrawing.jclinitDone then
            GDPrimitiveDrawing.jclinitDone <- true
            GDPrimitiveDrawing.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        { inherit Animation() }
        then
            this.jfields_GDPrimitiveDrawing()
    member this.jfields_GDPrimitiveDrawing() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.animationListArray <- ([| (new BasicArrayListD()); (new BasicArrayListD()); (new BasicArrayListD()); (new BasicArrayListD()); (new BasicArrayListD()); (new BasicArrayListD()); (new BasicArrayListD()); (new BasicArrayListD()); (new BasicArrayListD()) |] : BasicArrayList[])
        this.circularIndexUtil <- CircularIndexUtil.createInstance(this.animationListArray.Length)
        this.colorAnimationInUseList <- (new BasicArrayListD())
        this.colorAnimationCacheList <- (new BasicArrayListD())
        this.aRetangleFilledAnimationInUseList <- (new BasicArrayListD())
        this.aRetangleFilledAnimationCacheList <- (new BasicArrayListD())
        this.animationList <- this.animationListArray.[this.animationListArray.Length - 1]
        ()
    
    override this.nextFrame() : unit =
        this.animationList <- this.animationListArray.[this.circularIndexUtil.getIndex()]
        ignore (this.circularIndexUtil.next())
        this.animationListArray.[this.circularIndexUtil.getIndex()].clear()
        ignore (this.colorAnimationCacheList.addAllList(this.colorAnimationInUseList))
        this.colorAnimationInUseList.clear()
        ignore (this.aRetangleFilledAnimationCacheList.addAllList(this.aRetangleFilledAnimationInUseList))
        this.aRetangleFilledAnimationInUseList.clear()
        ()
    
    abstract addFillColor : basicColor: BasicColor -> unit
    default this.addFillColor(basicColor: BasicColor) : unit =
        if this.colorAnimationCacheList.size() = 0 then
            let mutable colorAnimation : Animation = (new Animation())
            colorAnimation.setBasicColorP(basicColor)
            ignore (this.animationListArray.[this.circularIndexUtil.getIndex()].add(colorAnimation))
            ignore (this.colorAnimationInUseList.add(colorAnimation))
        else
            let mutable colorAnimation : Animation = (box (this.colorAnimationCacheList.removeAt((this.colorAnimationCacheList.size() - 1))) :?> Animation)
            colorAnimation.setBasicColorP(basicColor)
            ignore (this.animationListArray.[this.circularIndexUtil.getIndex()].add(colorAnimation))
            ignore (this.colorAnimationInUseList.add(colorAnimation))
    
    abstract addFillRectangle : x: int * y: int * x2: int * y2: int -> unit
    default this.addFillRectangle(x: int, y: int, x2: int, y2: int) : unit =
        if this.aRetangleFilledAnimationCacheList.size() = 0 then
            let mutable rectangleFilledAnimation : ARectangleFilledAnimation = (new ARectangleFilledAnimation())
            rectangleFilledAnimation.x <- x
            rectangleFilledAnimation.y <- y
            rectangleFilledAnimation.setWidth((x2 - x))
            rectangleFilledAnimation.setHeight((y2 - y))
            ignore (this.animationListArray.[this.circularIndexUtil.getIndex()].add(rectangleFilledAnimation))
            ignore (this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation))
        else
            let mutable rectangleFilledAnimation : ARectangleFilledAnimation = (box (this.aRetangleFilledAnimationCacheList.removeAt((this.aRetangleFilledAnimationCacheList.size() - 1))) :?> ARectangleFilledAnimation)
            rectangleFilledAnimation.x <- x
            rectangleFilledAnimation.y <- y
            rectangleFilledAnimation.setWidth((x2 - x))
            rectangleFilledAnimation.setHeight((y2 - y))
            ignore (this.animationListArray.[this.circularIndexUtil.getIndex()].add(rectangleFilledAnimation))
            ignore (this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation))
    
    override this.paintXY(graphics: Graphics, x: int, y: int) : unit =
        let mutable animationList : BasicArrayList = this.animationList
        let mutable size : int = animationList.size()
        let mutable index : int = 0
        while index < size do
            ((box (animationList.get(index)) :?> Animation)).paintXY(graphics, x, y)
            index <- index + 1
    
    override this.paintThreedXYZ(graphics: Graphics, x: int, y: int, z: int) : unit =
        let mutable animationList : BasicArrayList = this.animationList
        let mutable size : int = animationList.size()
        let mutable animation : Animation = null
        let mutable index : int = 0
        while index < size do
            animation <- (box (animationList.get(index)) :?> Animation)
            animation.paintThreedXYZ(graphics, x, y, z)
            index <- index + 1


