namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDViewControl =
    [<DefaultValue(false)>] val mutable width : int
    [<DefaultValue(false)>] val mutable size : int
    [<DefaultValue(false)>] val mutable color : int
    [<DefaultValue(false)>] val mutable trackHeight : int
    [<DefaultValue(false)>] val mutable low : float
    [<DefaultValue(false)>] val mutable high : float
    [<DefaultValue(false)>] val mutable spacing : float
    [<DefaultValue(false)>] val mutable value_jfield : float
    [<DefaultValue(false)>] val mutable checkbox_jfield : bool
    [<DefaultValue(false)>] val mutable checked__jfield : bool
    [<DefaultValue(false)>] val mutable readOnly : bool
    [<DefaultValue(false)>] val mutable topAligned : bool
    [<DefaultValue(false)>] val mutable border : bool
    [<DefaultValue(false)>] val mutable left : int
    [<DefaultValue(false)>] val mutable top : int
    [<DefaultValue(false)>] val mutable right : int
    [<DefaultValue(false)>] val mutable bottom : int
    [<DefaultValue(false)>] val mutable outline : int
    [<DefaultValue(false)>] val mutable thickness : int
    [<DefaultValue(false)>] val mutable drawBorder : bool
    [<DefaultValue(false)>] val mutable pixels : int[]
    [<DefaultValue(false)>] val mutable lineColor : int
    [<DefaultValue(false)>] val mutable filledWidth : int
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDViewControl
    static member EMPTY with get() : GDViewControl = (GDViewControl.jclinit(); GDViewControl.jcell_EMPTY) and set (jvalue: GDViewControl) = (GDViewControl.jclinit(); GDViewControl.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDViewControl.jclinitDone then GDViewControl.jclinitRun()
    static member private jclinitRun() : unit =
        GDViewControl.jclinitDone <- true
        try GDViewControl.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDViewControl.jcell_EMPTY <- (new GDViewControl())
        ()
    new () as this =
        GDViewControl.jclinit()
        {  }
        then
            this.jfields_GDViewControl()
    member this.jfields_GDViewControl() : unit =
        this.thickness <- 1
        this.pixels <- (Array.zeroCreate<int> (0))
        this.filledWidth <- -1
        ()
    
    member this.meter(width: int, height: int, maximum: float, value: float) : unit =
        if ((((width < 1) || (height < 1)) || (width > 4096)) || (height > 4096)) || ((width * height) > 4194304) then
            raise ((new JIllegalArgumentException("Invalid continuous bar dimensions")))
        this.slider(width, height, 1, 0x1877d3, 0.0, maximum, 0.0, value)
        this.readOnly <- true
        this.topAligned <- true
    
    member this.maximum() : float =
        this.high
    
    member this.isMeter() : bool =
        this.topAligned
    
    member this.parseColor(tint: string) : int =
        GDRichText.rgb(JString.replace(tint, " ", ""))
    
    member this.slider(length: int, height: int, thumb: int, tint: int, minimum: float, maximum: float, interval: float, initial: float) : unit =
        this.width <- JMath.max(1, length)
        this.trackHeight <- JMath.max(1, height)
        this.size <- JMath.max(1, thumb)
        this.color <- tint
        this.low <- minimum
        this.high <- maximum
        this.spacing <- interval
        this.setValue(initial)
        ()
    
    member this.checkbox(side: int, tint: int, initial: bool) : unit =
        this.checkbox_jfield <- true
        this.color <- tint
        this.size <- side
        this.checked__jfield <- initial
    
    member this.setChecked(value: bool) : unit =
        this.checked__jfield <- value
    
    member this.setReadOnly(readOnly: bool) : unit =
        this.readOnly <- readOnly
    
    member this.checked_() : bool =
        this.checked__jfield
    
    member this.setValue(next: float) : unit =
        this.value_jfield <- JMath.min(this.high, JMath.max(this.low, next))
    
    member this.setMaximum(maximum: float) : unit =
        this.high <- JMath.max(this.low, maximum)
        this.setValue(this.value_jfield)
        ()
    
    member this.value() : float =
        this.value_jfield
    
    member this.contains(x: int, y: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if this.readOnly then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            if this.checkbox_jfield then
                jret <- (((x >= 0) && (y >= 0)) && (x < this.size)) && (y < this.size)
                jflow <- 1
            if jflow = 0 then
                jret <- (((not (this.border)) && (x >= ((-(this.size)) / 2))) && (x <= (this.width + (this.size / 2)))) && (JMath.abs(y) <= this.size)
                jflow <- 1
        jret
    
    member this.input(x: int, press: bool) : unit =
        let mutable jflow = 0
        if this.readOnly then
            jflow <- 1
        if jflow = 0 then
            if this.checkbox_jfield then
                if press then
                    this.checked__jfield <- not (this.checked__jfield)
                jflow <- 1
            if jflow = 0 then
                let mutable offset : float = (float (float (x)) * (this.high - this.low)) / float (float (this.width))
                if this.spacing > float (0.0) then
                    let mutable ticks : int64 = JMath.round((offset / this.spacing))
                    let mutable inverse : float = 1.0 / this.spacing
                    this.setValue((this.low + ((if inverse = float (JMath.rint(inverse)) then float (float (ticks)) / inverse else float (float (ticks)) * this.spacing))))
                else
                    this.setValue((this.low + offset))
    
    member this.rectangle(x1: int, y1: int, x2: int, y2: int, tint: int) : unit =
        this.border <- true
        this.drawBorder <- true
        this.left <- x1
        this.top <- y1
        this.right <- x2
        this.bottom <- y2
        this.color <- tint
    
    member this.beginFrame() : unit =
        this.drawBorder <- false
    
    member this.paintMeter(graphics: Graphics, x: int, y: int) : unit =
        let mutable filled : int = (if this.high > this.low then int (JMath.round(((float (float (this.width)) * (this.value_jfield - this.low)) / (this.high - this.low)))) else 0)
        let mutable length : int = this.width * this.trackHeight
        if ((length <> this.pixels.Length) || (filled <> this.filledWidth)) || (this.lineColor <> this.color) then
            if this.pixels.Length <> length then
                this.pixels <- (Array.zeroCreate<int> (length))
            this.lineColor <- this.color
            this.filledWidth <- filled
            let mutable paint : int = 0xff000000 ||| this.color
            let mutable column : int = 0
            while column < this.width do
                this.pixels.[column] <- (if column < filled then paint else 0x609ba9b8)
                column <- column + 1
            let mutable offset : int = this.width
            while offset < length do
                JSystem.arraycopy(this.pixels, 0, this.pixels, offset, this.width)
                offset <- offset + this.width
        graphics.drawRGB(this.pixels, 0, this.width, x, (if this.topAligned then y else y - (this.trackHeight / 2)), this.width, this.trackHeight, true)
        ()
    
    member this.edge(graphics: Graphics, x: int, y: int, width: int, height: int) : unit =
        let mutable jflow = 0
        let mutable left : int = JMath.max(x, graphics.getClipX())
        let mutable top : int = JMath.max(y, graphics.getClipY())
        let mutable right : int = JMath.min((x + width), (graphics.getClipX() + graphics.getClipWidth()))
        let mutable bottom : int = JMath.min((y + height), (graphics.getClipY() + graphics.getClipHeight()))
        if (left >= right) || (top >= bottom) then
            jflow <- 1
        if jflow = 0 then
            let mutable length : int = (right - left) * (bottom - top)
            if (length > this.pixels.Length) || (this.lineColor <> this.color) then
                this.pixels <- (Array.zeroCreate<int> (length))
                this.lineColor <- this.color
                ignore (Arrays.fill(this.pixels, (0xff000000 ||| this.color)))
            graphics.drawRGB(this.pixels, 0, (right - left), left, top, (right - left), (bottom - top), true)
        ()
    
    member this.paint(graphics: Graphics, x: int, y: int) : unit =
        let mutable jflow = 0
        if this.border then
            if this.drawBorder then
                let mutable width : int = this.right - this.left
                let mutable height : int = this.bottom - this.top
                this.edge(graphics, (x + this.left), (y + this.top), width, this.thickness)
                this.edge(graphics, (x + this.left), ((y + this.bottom) - this.thickness), width, this.thickness)
                this.edge(graphics, (x + this.left), (y + this.top), this.thickness, height)
                this.edge(graphics, ((x + this.right) - this.thickness), (y + this.top), this.thickness, height)
            jflow <- 1
        if jflow = 0 then
            if (this.readOnly && (not (this.checkbox_jfield))) && (this.topAligned || (this.trackHeight >= this.size)) then
                this.paintMeter(graphics, x, y)
                jflow <- 1
            if jflow = 0 then
                let mutable radius : int = this.size / 2
                let mutable width : int = (if this.checkbox_jfield then this.size else this.width + this.size)
                if (width <= 0) || (this.size <= 0) then
                    jflow <- 1
                if jflow = 0 then
                    if this.pixels.Length <> (width * this.size) then
                        this.pixels <- (Array.zeroCreate<int> (width * this.size))
                    let mutable thumb : int = radius + ((if this.high > this.low then int (JMath.round(((float (float (this.width)) * (this.value_jfield - this.low)) / (this.high - this.low)))) else 0))
                    let mutable ink : int = 0xff000000 ||| this.color
                    let mutable row : int = 0
                    while row < this.size do
                        let mutable column : int = 0
                        while column < width do
                            let mutable pixel : int = 0
                            if this.checkbox_jfield then
                                let mutable edge : bool = (((row < 2) || (column < 2)) || (row >= (this.size - 2))) || (column >= (this.size - 2))
                                let mutable tick : bool = ((JMath.abs(((row + JMath.abs((column - (this.size / 3)))) - ((this.size * 2) / 3))) <= 1) && (column >= (this.size / 6))) && (column < ((this.size * 5) / 6))
                                pixel <- (if edge || (this.checked__jfield && (not (tick))) then ink else 0xffffffff)
                            else
                                let mutable dx : int = column - thumb
                                let mutable dy : int = row - radius
                                if ((dx * dx) + (dy * dy)) <= (radius * radius) then
                                    pixel <- ink
                                elif (((column >= radius) && (column < (width - radius))) && (row >= (radius - (this.trackHeight / 2)))) && (row < ((radius - (this.trackHeight / 2)) + this.trackHeight)) then
                                    pixel <- (if column < thumb then ink else 0xff9ba9b8)
                            this.pixels.[(row * width) + column] <- pixel
                            column <- column + 1
                        row <- row + 1
                    graphics.drawRGB(this.pixels, 0, width, (if this.checkbox_jfield then x else x - radius), (if this.checkbox_jfield then y else y - radius), width, this.size, true)
        ()


