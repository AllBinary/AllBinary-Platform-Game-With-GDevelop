namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDScrollView =
    [<DefaultValue(false)>] val mutable width : int
    [<DefaultValue(false)>] val mutable height : int
    [<DefaultValue(false)>] val mutable track : int
    [<DefaultValue(false)>] val mutable thumb : int
    [<DefaultValue(false)>] val mutable stride : int
    [<DefaultValue(false)>] val mutable limit : int
    [<DefaultValue(false)>] val mutable pixels : int[]
    [<DefaultValue(false)>] val mutable view : int[]
    [<DefaultValue(false)>] val mutable pointer : int
    [<DefaultValue(false)>] val mutable start : int
    [<DefaultValue(false)>] val mutable initial : int
    [<DefaultValue(false)>] val mutable thumbDrag : bool
    [<DefaultValue(false)>] val mutable page : bool
    [<DefaultValue(false)>] val mutable offset : int
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDScrollView
    static member EMPTY with get() : GDScrollView = (GDScrollView.jclinit(); GDScrollView.jcell_EMPTY) and set (jvalue: GDScrollView) = (GDScrollView.jclinit(); GDScrollView.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDScrollView.jclinitDone then GDScrollView.jclinitRun()
    static member private jclinitRun() : unit =
        GDScrollView.jclinitDone <- true
        try GDScrollView.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDScrollView.jcell_EMPTY <- (new GDScrollView())
        ()
    member this.jfields_GDScrollView() : unit =
        this.pixels <- (Array.zeroCreate<int> (0))
        this.view <- (Array.zeroCreate<int> (0))
        this.pointer <- -1
        ()
    
    new () as this =
        GDScrollView.jclinit()
        {  }
        then
            this.jfields_GDScrollView()
    
    new (asset: string, width: int, height: int, track: int, thumb: int) as this =
        GDScrollView.jclinit()
        {  }
        then
            this.jfields_GDScrollView()
            this.jctor2(asset, width, height, track, thumb)
    member this.jctor2(asset: string, width: int, height: int, track: int, thumb: int) : unit =
        let mutable atlas : Image = GDWorldImage.load(asset)
        this.width <- width
        this.height <- height
        this.track <- track
        this.thumb <- thumb
        this.stride <- atlas.getWidth()
        this.limit <- atlas.getHeight() - height
        if ((this.limit < 0) || (this.stride < (width + track))) || (thumb > height) then
            raise ((new JIllegalArgumentException(asset)))
        this.pixels <- (Array.zeroCreate<int> (this.stride * atlas.getHeight()))
        this.view <- (Array.zeroCreate<int> (width * height))
        atlas.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, atlas.getHeight())
        ()
    
    member this.position() : int =
        this.offset
    
    member this.range() : int =
        this.limit
    
    member this.thumbY(position: int) : int =
        (if this.limit = 0 then 0 else JMath.round(((float32 (position) * float32 (float32 ((this.height - this.thumb)))) / float32 (float32 (this.limit)))))
    
    member this.drag(id_: int, x: int, y: int, currentY: int, released: bool) : unit =
        let mutable jflow = 0
        if ((((this.limit = 0) || (x < 0)) || (y < 0)) || (x >= this.width)) || (y >= this.height) then
            jflow <- 1
        if jflow = 0 then
            if this.pointer = (-1) then
                this.pointer <- id_
                this.initial <- this.offset
                this.start <- y
                this.thumbDrag <- (this.track > 0) && (x >= (this.width - this.track))
                let mutable top : int = this.thumbY(this.offset)
                this.page <- this.thumbDrag && ((y < top) || (y >= (top + this.thumb)))
            if this.pointer <> id_ then
                jflow <- 1
            if jflow = 0 then
                if this.page then
                    if released then
                        this.offset <- (if currentY < this.thumbY(this.initial) then 0 else this.limit)
                else
                    let mutable delta : int = currentY - this.start
                    let mutable change : int = (if this.thumbDrag then JMath.round(((float32 (delta) * float32 (float32 (this.limit))) / float32 (float32 (JMath.max(1, (this.height - this.thumb)))))) else -(delta))
                    this.offset <- JMath.max(0, JMath.min(this.limit, (this.initial + change)))
                if released then
                    this.pointer <- -1
    
    member this.end_() : unit =
        this.pointer <- -1
    
    member this.paint(graphics: Graphics, x: int, y: int) : unit =
        let mutable jflow = 0
        let mutable position : int = this.offset
        let mutable top : int = this.thumbY(position)
        let mutable textWidth : int = this.width - this.track
        let mutable row : int = 0
        while jflow = 0 && (row < this.height) do
            let mutable dest : int = row * this.width
            JSystem.arraycopy(this.pixels, ((position + row) * this.stride), this.view, dest, textWidth)
            if this.track = 0 then
                jflow <- 200001
            if jflow = 0 then
                JSystem.arraycopy(this.pixels, ((row * this.stride) + textWidth), this.view, (dest + textWidth), this.track)
                if (row >= top) && (row < (top + this.thumb)) then
                    let mutable start : int = ((row - top) * this.stride) + this.width
                    let mutable col : int = 0
                    while col < this.track do
                        let mutable color : int = this.pixels.[start + col]
                        if (int (uint32 (color) >>> 24)) > 127 then
                            this.view.[(dest + textWidth) + col] <- color
                        col <- col + 1
            if jflow = 200001 then jflow <- 0
            if jflow = 0 then row <- row + 1
        if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            graphics.drawRGB(this.view, 0, this.width, x, y, this.width, this.height, true)
        ()


