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
    [<DefaultValue(false)>] val mutable composite : int[]
    [<DefaultValue(false)>] val mutable fill : int
    [<DefaultValue(false)>] val mutable outline : int
    [<DefaultValue(false)>] val mutable clearBetweenFrames : bool
    [<DefaultValue(false)>] val mutable strokes : ArrayList
    [<DefaultValue(false)>] val mutable strokeIndex : int
    [<DefaultValue(false)>] val mutable nextStroke : int
    [<DefaultValue(false)>] val mutable absolute : bool
    [<DefaultValue(false)>] val mutable filled : bool
    [<DefaultValue(false)>] val mutable fillOpacity : int
    [<DefaultValue(false)>] val mutable outlineSize : int
    [<DefaultValue(false)>] val mutable outlineOpacity : int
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
        this.composite <- (Array.zeroCreate<int> (0))
        this.fill <- 0xffffff
        this.clearBetweenFrames <- true
        this.strokes <- (new ArrayList())
        this.filled <- true
        this.fillOpacity <- 255
        this.outlineSize <- 1
        this.outlineOpacity <- 255
        ()
    
    static member over(foreground: int, background: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable front : int = int (uint32 (foreground) >>> 24)
        let mutable back : int = ((int (uint32 (background) >>> 24)) * (255 - front)) / 255
        if back = 0 then
            jret <- foreground
            jflow <- 1
        if jflow = 0 then
            let mutable alpha : int = front + back
            let mutable result : int = alpha <<< 24
            let mutable shift : int = 0
            while shift <= 16 do
                let mutable channel : int = JR.idiv(((((foreground >>> shift) &&& 255) * front) + (((background >>> shift) &&& 255) * back)), alpha)
                result <- result ||| (channel <<< shift)
                shift <- shift + 8
            jret <- result
            jflow <- 1
        jret
    
    member this.paintStrokes(graphics: Graphics, list_: BasicArrayList, start: int, x: int, y: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable end_ : int = start
        let mutable left : int = Integer.MAX_VALUE
        let mutable top : int = Integer.MAX_VALUE
        let mutable right : int = Integer.MIN_VALUE
        let mutable bottom : int = Integer.MIN_VALUE
        while jflow = 0 && ((end_ < list_.size()) && ((box (list_.get(end_)) :? Stroke))) do
            let mutable stroke : Stroke = (box (list_.get(end_)) :?> Stroke)
            if (((stroke.rectangle || (stroke.outlineAlpha < 255)) || ((stroke.opacity = 255) && this.clearBetweenFrames)) || (stroke.thickness > 0)) || (stroke.fill < 0) then
                jflow <- 100008
            if jflow = 0 then
                let mutable radius : int = (if stroke.circle then stroke.size else (stroke.size + 1) / 2)
                let mutable bx : int = (if stroke.circle then stroke.x1 else stroke.x2)
                let mutable by : int = (if stroke.circle then stroke.y1 else stroke.y2)
                left <- JMath.min(left, ((x + JMath.min(stroke.x1, bx)) - radius))
                right <- JMath.max(right, (((x + JMath.max(stroke.x1, bx)) + radius) + 1))
                top <- JMath.min(top, ((y + JMath.min(stroke.y1, by)) - radius))
                bottom <- JMath.max(bottom, (((y + JMath.max(stroke.y1, by)) + radius) + 1))
                end_ <- end_ + 1
            if jflow = 200008 then jflow <- 0
        if jflow = 100008 then jflow <- 0
        if jflow = 0 then
            if end_ <= (start + 1) then
                jret <- start
                jflow <- 1
            if jflow = 0 then
                left <- JMath.max(left, graphics.getClipX())
                top <- JMath.max(top, graphics.getClipY())
                right <- JMath.min(right, (graphics.getClipX() + graphics.getClipWidth()))
                bottom <- JMath.min(bottom, (graphics.getClipY() + graphics.getClipHeight()))
                let mutable width : int = right - left
                let mutable height : int = bottom - top
                if (width <= 0) || (height <= 0) then
                    jret <- end_
                    jflow <- 1
                if jflow = 0 then
                    if this.composite.Length < (width * height) then
                        this.composite <- (Array.zeroCreate<int> (width * height))
                    ignore (Arrays.fill(this.composite, 0, (width * height), 0))
                    let mutable i : int = start
                    while i < end_ do
                        let mutable stroke : Stroke = (box (list_.get(i)) :?> Stroke)
                        stroke.raster(this.composite, left, top, width, height, x, y)
                        i <- i + 1
                    graphics.drawRGB(this.composite, 0, width, left, top, width, height, true)
                    jret <- end_
                    jflow <- 1
        jret
    
    abstract drawBand : x: int[] * upper: int[] * lower: int[] -> unit
    default this.drawBand(x: int[], upper: int[], lower: int[]) : unit =
        let mutable jflow = 0
        if ((x.Length < 2) || (x.Length <> upper.Length)) || (x.Length <> lower.Length) then
            jflow <- 1
        if jflow = 0 then
            ignore (this.animationListArray.[this.circularIndexUtil.getIndex()].add((new Band(x, upper, lower, this))))
        ()
    
    abstract clearShapes : unit -> unit
    default this.clearShapes() : unit =
        this.animationListArray.[this.circularIndexUtil.getIndex()].clear()
        this.strokeIndex <- this.nextStroke
    
    abstract rectangle : x: int * y: int * x2: int * y2: int -> unit
    default this.rectangle(x: int, y: int, x2: int, y2: int) : unit =
        this.draw(false, x, y, x2, y2, 1)
        this.strokes.get((this.strokeIndex - 2)).rectangle <- true
    
    abstract color : changeFill: bool * value: int -> unit
    default this.color(changeFill: bool, value: int) : unit =
        if changeFill then
            this.fill <- value
        else
            this.outline <- value
    
    abstract draw : circle: bool * x: int * y: int * endX: int * endY: int * size: int -> unit
    default this.draw(circle: bool, x: int, y: int, endX: int, endY: int, size: int) : unit =
        while this.strokes.size() <= this.strokeIndex do
            ignore (this.strokes.add((new Stroke())))
        let mutable stroke : Stroke = (box (this.strokes.get(this.strokeIndex)) :?> Stroke)
        this.strokeIndex <- this.strokeIndex + 2
        stroke.circle <- circle
        stroke.rectangle <- false
        stroke.outlineAlpha <- this.outlineOpacity
        stroke.x1 <- x
        stroke.y1 <- y
        stroke.x2 <- endX
        stroke.y2 <- endY
        stroke.size <- JMath.max(1, size)
        stroke.fill <- (if this.filled then this.fill else -1)
        stroke.opacity <- this.fillOpacity
        stroke.outline <- this.outline
        stroke.thickness <- this.outlineSize
        ignore (this.animationListArray.[this.circularIndexUtil.getIndex()].add(stroke))
        ()
    
    override this.nextFrame() : unit =
        let mutable jflow = 0
        if not (this.clearBetweenFrames) then
            this.animationList <- this.animationListArray.[this.circularIndexUtil.getIndex()]
            jflow <- 1
        if jflow = 0 then
            this.nextStroke <- this.nextStroke ^^^ 1
            this.strokeIndex <- this.nextStroke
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
        let mutable jflow = 0
        let mutable animationList : BasicArrayList = this.animationList
        let mutable size : int = animationList.size()
        let mutable index : int = 0
        while jflow = 0 && (index < size) do
            if (box (animationList.get(index)) :? Stroke) then
                let mutable end_ : int = this.paintStrokes(graphics, animationList, index, x, y)
                if end_ > index then
                    index <- end_ - 1
                    jflow <- 200015
            if jflow = 0 then
                ((box (animationList.get(index)) :?> Animation)).paintXY(graphics, x, y)
            if jflow = 200015 then jflow <- 0
            if jflow = 0 then index <- index + 1
        if jflow = 100015 then jflow <- 0
    
    override this.paintThreedXYZ(graphics: Graphics, x: int, y: int, z: int) : unit =
        let mutable animationList : BasicArrayList = this.animationList
        let mutable size : int = animationList.size()
        let mutable animation : Animation = null
        let mutable index : int = 0
        while index < size do
            animation <- (box (animationList.get(index)) :?> Animation)
            animation.paintThreedXYZ(graphics, x, y, z)
            index <- index + 1


[<AllowNullLiteral>]
type Stroke =
    inherit Animation
    [<DefaultValue(false)>] val mutable x1 : int
    [<DefaultValue(false)>] val mutable y1 : int
    [<DefaultValue(false)>] val mutable x2 : int
    [<DefaultValue(false)>] val mutable y2 : int
    [<DefaultValue(false)>] val mutable size : int
    [<DefaultValue(false)>] val mutable fill : int
    [<DefaultValue(false)>] val mutable outline : int
    [<DefaultValue(false)>] val mutable thickness : int
    [<DefaultValue(false)>] val mutable opacity : int
    [<DefaultValue(false)>] val mutable circle : bool
    [<DefaultValue(false)>] val mutable rectangle : bool
    [<DefaultValue(false)>] val mutable outlineAlpha : int
    [<DefaultValue(false)>] val mutable pixels : int[]
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Stroke.jclinitDone then
            Stroke.jclinitDone <- true
            Stroke.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        { inherit Animation() }
        then
            this.jfields_Stroke()
    member this.jfields_Stroke() : unit =
        this.pixels <- (Array.zeroCreate<int> (0))
        ()
    
    member this.paintWithOutline(graphics: Graphics, ax: int, ay: int, bx: int, by: int) : unit =
        let mutable jflow = 0
        let mutable sizeRadius : float = (if this.rectangle then 0 else ((if this.circle then this.size else float (float (this.size)) * 0.5)))
        let mutable extent : int = JR.d2i(float (JMath.ceil(sizeRadius))) + this.thickness
        let mutable minX : int = JMath.min(ax, bx)
        let mutable minY : int = JMath.min(ay, by)
        let mutable maxX : int = JMath.max(ax, bx)
        let mutable maxY : int = JMath.max(ay, by)
        let mutable left : int = JMath.max(graphics.getClipX(), (minX - extent))
        let mutable top : int = JMath.max(graphics.getClipY(), (minY - extent))
        let mutable right : int = JMath.min((graphics.getClipX() + graphics.getClipWidth()), ((maxX + extent) + 1))
        let mutable bottom : int = JMath.min((graphics.getClipY() + graphics.getClipHeight()), ((maxY + extent) + 1))
        let mutable width : int = right - left
        let mutable height : int = bottom - top
        if (width <= 0) || (height <= 0) then
            jflow <- 1
        if jflow = 0 then
            if this.pixels.Length < (width * height) then
                this.pixels <- (Array.zeroCreate<int> (width * height))
            let mutable inside : int = (if this.fill < 0 then 0 else (this.opacity <<< 24) ||| (this.fill &&& 0xffffff))
            let mutable outside : int = (if this.outline < 0 then 0 else (this.outlineAlpha <<< 24) ||| (this.outline &&& 0xffffff))
            let mutable dx : float = float (bx - ax)
            let mutable dy : float = float (by - ay)
            let mutable length : float = (dx * dx) + (dy * dy)
            let mutable edge : float = sizeRadius + float (float (this.thickness))
            let mutable index : int = 0
            let mutable row : int = top
            while row < bottom do
                let mutable col : int = left
                while col < right do
                    if this.rectangle then
                        let mutable distance : int = JMath.max(JMath.max((minX - col), ((col - maxX) + 1)), JMath.max((minY - row), ((row - maxY) + 1)))
                        this.pixels.[(let jt = index in index <- index + 1; jt)] <- (if distance <= 0 then inside else (if distance <= this.thickness then outside else 0))
                    else
                        let mutable s : float = (if length = float (0.0) then float (0) else JMath.min(1.0, JMath.max(0.0, (((float (float ((col - ax))) * dx) + (float (float ((row - ay))) * dy)) / length))))
                        let mutable x : float = float (float (col - ax)) - (s * dx)
                        let mutable y : float = float (float (row - ay)) - (s * dy)
                        let mutable square : float = (x * x) + (y * y)
                        this.pixels.[(let jt = index in index <- index + 1; jt)] <- (if square <= (sizeRadius * sizeRadius) then inside else (if square <= (edge * edge) then outside else 0))
                    col <- col + 1
                row <- row + 1
            graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true)
        ()
    
    member this.paintFill(graphics: Graphics, ax: int, ay: int, bx: int, by: int) : unit =
        let mutable jflow = 0
        if (this.opacity = 0) || (this.fill < 0) then
            jflow <- 1
        if jflow = 0 then
            let mutable radius : int = (if this.circle then this.size else (this.size + 1) / 2)
            let mutable left : int = JMath.max(graphics.getClipX(), (JMath.min(ax, bx) - radius))
            let mutable top : int = JMath.max(graphics.getClipY(), (JMath.min(ay, by) - radius))
            let mutable right : int = JMath.min((graphics.getClipX() + graphics.getClipWidth()), ((JMath.max(ax, bx) + radius) + 1))
            let mutable bottom : int = JMath.min((graphics.getClipY() + graphics.getClipHeight()), ((JMath.max(ay, by) + radius) + 1))
            let mutable width : int = right - left
            let mutable height : int = bottom - top
            if (width <= 0) || (height <= 0) then
                jflow <- 1
            if jflow = 0 then
                if this.pixels.Length < (width * height) then
                    this.pixels <- (Array.zeroCreate<int> (width * height))
                ignore (Arrays.fill(this.pixels, 0, (width * height), 0))
                this.raster(this.pixels, left, top, width, height, (ax - this.x1), (ay - this.y1))
                graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true)
        ()
    
    member this.raster(buffer: int[], minX: int, minY: int, width: int, height: int, originX: int, originY: int) : unit =
        let mutable jflow = 0
        if (this.opacity = 0) || (this.fill < 0) then
            jflow <- 1
        if jflow = 0 then
            let mutable ax : int = originX + this.x1
            let mutable ay : int = originY + this.y1
            let mutable bx : int = (if this.circle then ax else originX + this.x2)
            let mutable by : int = (if this.circle then ay else originY + this.y2)
            let mutable radius : int = (if this.circle then this.size else (this.size + 1) / 2)
            let mutable left : int = JMath.max(minX, (JMath.min(ax, bx) - radius))
            let mutable top : int = JMath.max(minY, (JMath.min(ay, by) - radius))
            let mutable right : int = JMath.min((minX + width), ((JMath.max(ax, bx) + radius) + 1))
            let mutable bottom : int = JMath.min((minY + height), ((JMath.max(ay, by) + radius) + 1))
            let mutable color : int = (this.opacity <<< 24) ||| (this.fill &&& 0xffffff)
            let mutable dx : float = float (bx - ax)
            let mutable dy : float = float (by - ay)
            let mutable length : float = (dx * dx) + (dy * dy)
            let mutable extent : float = (if this.circle then this.size else float (float (this.size)) * 0.5)
            let mutable row : int = top
            while row < bottom do
                let mutable index : int = (((row - minY) * width) + left) - minX
                let mutable col : int = left
                while col < right do
                    let mutable t : float = (if length = float (0.0) then float (0) else JMath.max(0.0, JMath.min(1.0, (((float (float ((col - ax))) * dx) + (float (float ((row - ay))) * dy)) / length))))
                    let mutable x : float = float (float (col - ax)) - (t * dx)
                    let mutable y : float = float (float (row - ay)) - (t * dy)
                    if ((x * x) + (y * y)) <= (extent * extent) then
                        buffer.[index] <- GDPrimitiveDrawing.over(color, buffer.[index])
                    index <- index + 1
                    col <- col + 1
                row <- row + 1
    
    override this.paintXY(graphics: Graphics, x: int, y: int) : unit =
        let mutable jflow = 0
        let mutable ax : int = x + this.x1
        let mutable ay : int = y + this.y1
        if this.rectangle || (this.outlineAlpha < 255) then
            this.paintWithOutline(graphics, ax, ay, (if this.circle then ax else x + this.x2), (if this.circle then ay else y + this.y2))
            jflow <- 1
        if jflow = 0 then
            if this.opacity < 255 then
                this.paintFill(graphics, ax, ay, (if this.circle then ax else x + this.x2), (if this.circle then ay else y + this.y2))
            if this.circle then
                if (this.fill >= 0) && (this.opacity = 255) then
                    graphics.setColor((0xff000000 ||| this.fill))
                    graphics.fillArc((ax - this.size), (ay - this.size), (2 * this.size), (2 * this.size), 0, 360)
                if this.outline >= 0 then
                    graphics.setColor((0xff000000 ||| this.outline))
                    let mutable i : int = 0
                    while i < this.thickness do
                        let mutable radius : int = this.size + i
                        graphics.drawArc((ax - radius), (ay - radius), (2 * radius), (2 * radius), 0, 360)
                        i <- i + 1
                jflow <- 1
            if jflow = 0 then
                let mutable bx : int = x + this.x2
                let mutable by : int = y + this.y2
                let mutable horizontal : bool = JMath.abs((bx - ax)) >= JMath.abs((by - ay))
                let mutable first : int = -((this.size / 2))
                let mutable index : int = -(this.thickness)
                while jflow = 0 && (index < (this.size + this.thickness)) do
                    if ((index >= 0) && (index < this.size)) && (this.opacity < 255) then
                        jflow <- 200006
                    if jflow = 0 then
                        let mutable color : int = (if (index < 0) || (index >= this.size) then this.outline else this.fill)
                        if color < 0 then
                            jflow <- 200006
                        if jflow = 0 then
                            graphics.setColor((0xff000000 ||| color))
                            let mutable dx : int = (if horizontal then 0 else first + index)
                            let mutable dy : int = (if horizontal then first + index else 0)
                            graphics.drawLine((ax + dx), (ay + dy), (bx + dx), (by + dy))
                    if jflow = 200006 then jflow <- 0
                    if jflow = 0 then index <- index + 1
                if jflow = 100006 then jflow <- 0


[<AllowNullLiteral>]
type Band =
    inherit Animation
    [<DefaultValue(false)>] val mutable x : int[]
    [<DefaultValue(false)>] val mutable upper : int[]
    [<DefaultValue(false)>] val mutable lower : int[]
    [<DefaultValue(false)>] val mutable fill : int
    [<DefaultValue(false)>] val mutable outline : int
    [<DefaultValue(false)>] val mutable thickness : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Band.jclinitDone then
            Band.jclinitDone <- true
            Band.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (x: int[], upper: int[], lower: int[], painter: GDPrimitiveDrawing) as this =
        { inherit Animation() }
        then
            this.jctor1(x, upper, lower, painter)
    member this.jctor1(x: int[], upper: int[], lower: int[], painter: GDPrimitiveDrawing) : unit =
        this.x <- x
        this.upper <- upper
        this.lower <- lower
        this.fill <- (if painter.filled && (painter.fillOpacity > 0) then painter.fill else -1)
        this.outline <- (if painter.outlineOpacity > 0 then painter.outline else -1)
        this.thickness <- painter.outlineSize
        ()
    
    override this.paintXY(graphics: Graphics, left: int, top: int) : unit =
        let mutable jflow = 0
        if this.fill >= 0 then
            graphics.setColor((0xff000000 ||| this.fill))
            let mutable min_ : int = graphics.getClipX() - left
            let mutable max_ : int = min_ + graphics.getClipWidth()
            let mutable i : int = 1
            while i < this.x.Length do
                let mutable start : int = this.x.[i - 1]
                let mutable width : int = this.x.[i] - start
                let mutable end_ : int = JMath.min(max_, this.x.[i])
                let mutable column : int = JMath.max(min_, start)
                while column < end_ do
                    let mutable fraction : float = float (float ((column - start))) / float (width)
                    let mutable a : int = this.upper.[i - 1] + int (JMath.round((fraction * float (float ((this.upper.[i] - this.upper.[i - 1]))))))
                    let mutable b : int = this.lower.[i - 1] + int (JMath.round((fraction * float (float ((this.lower.[i] - this.lower.[i - 1]))))))
                    graphics.drawLine((left + column), (top + a), (left + column), (top + b))
                    column <- column + 1
                i <- i + 1
        if this.outline < 0 then
            jflow <- 1
        if jflow = 0 then
            graphics.setColor((0xff000000 ||| this.outline))
            let mutable offset : int = 0
            while offset < this.thickness do
                let mutable i : int = 1
                while i < this.x.Length do
                    graphics.drawLine((left + this.x.[i - 1]), ((top + this.upper.[i - 1]) - offset), (left + this.x.[i]), ((top + this.upper.[i]) - offset))
                    graphics.drawLine((left + this.x.[i - 1]), ((top + this.lower.[i - 1]) + offset), (left + this.x.[i]), ((top + this.lower.[i]) + offset))
                    i <- i + 1
                let mutable last : int = this.x.Length - 1
                graphics.drawLine(((left + this.x.[last]) + offset), (top + this.upper.[last]), ((left + this.x.[last]) + offset), (top + this.lower.[last]))
                offset <- offset + 1


