namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDAbilityBar =
    [<DefaultValue(false)>] val mutable slots : ArrayList
    [<DefaultValue(false)>] val mutable icons : ArrayList
    [<DefaultValue(false)>] val mutable startX : int
    [<DefaultValue(false)>] val mutable startY : int
    [<DefaultValue(false)>] val mutable stepX : int
    [<DefaultValue(false)>] val mutable stepY : int
    [<DefaultValue(false)>] val mutable size : int
    [<DefaultValue(false)>] val mutable width : int
    [<DefaultValue(false)>] val mutable height : int
    [<DefaultValue(false)>] val mutable stride : int
    [<DefaultValue(false)>] val mutable pixels : int[]
    [<DefaultValue(false)>] val mutable useKeys : bool
    [<DefaultValue(false)>] val mutable time : int64
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDAbilityBar
    static member EMPTY with get() : GDAbilityBar = (GDAbilityBar.jclinit(); GDAbilityBar.jcell_EMPTY) and set (jvalue: GDAbilityBar) = (GDAbilityBar.jclinit(); GDAbilityBar.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDAbilityBar.jclinitDone then GDAbilityBar.jclinitRun()
    static member private jclinitRun() : unit =
        GDAbilityBar.jclinitDone <- true
        try GDAbilityBar.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDAbilityBar.jcell_EMPTY <- (new GDAbilityBar())
        ()
    member this.jfields_GDAbilityBar() : unit =
        this.slots <- (new ArrayList())
        this.icons <- (new ArrayList())
        this.pixels <- (Array.zeroCreate<int> (0))
        ()
    
    new () as this =
        GDAbilityBar.jclinit()
        {  }
        then
            this.jfields_GDAbilityBar()
    
    new (atlas: string, names: string, width: int, height: int, x: int, y: int, size: int, spacing: int, vertical: bool, keys: bool) as this =
        GDAbilityBar.jclinit()
        {  }
        then
            this.jfields_GDAbilityBar()
            this.jctor2(atlas, names, width, height, x, y, size, spacing, vertical, keys)
    member this.jctor2(atlas: string, names: string, width: int, height: int, x: int, y: int, size: int, spacing: int, vertical: bool, keys: bool) : unit =
        this.width <- width
        this.height <- height
        this.startX <- x
        this.startY <- y
        this.size <- size
        this.stepX <- (if vertical then 0 else size + spacing)
        this.stepY <- (if vertical then size + spacing else 0)
        this.useKeys <- keys
        let jarr1 = JString.split(names, ",")
        let mutable ji1 = 0
        while ji1 < jarr1.Length do
            let mutable icon : string = jarr1.[ji1]
            ji1 <- ji1 + 1
            ignore (this.icons.add(icon))
        let mutable image : Image = GDWorldImage.load(atlas)
        this.stride <- image.getWidth()
        this.pixels <- (Array.zeroCreate<int> (this.stride * image.getHeight()))
        image.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, image.getHeight())
        ()
    
    member this.slot(id_: string) : GDAbilityBar_Slot =
        let mutable jflow = 0
        let mutable jret : GDAbilityBar_Slot = Unchecked.defaultof<GDAbilityBar_Slot>
        let jarr2 = JR.toArray(this.slots)
        let mutable ji2 = 0
        while jflow = 0 && (ji2 < jarr2.Length) do
            let mutable slot : GDAbilityBar_Slot = (box (jarr2.[ji2]) :?> GDAbilityBar_Slot)
            ji2 <- ji2 + 1
            if JString.equals(slot.id, id_) then
                jret <- slot
                jflow <- 1
            if jflow = 200002 then jflow <- 0
        if jflow = 100002 then jflow <- 0
        if jflow = 0 then
            raise ((new JIllegalArgumentException((JR.nn("Unknown ability ") + JR.nn(id_)))))
        jret
    
    member this.add(id_: string, name: string, icon: string, key: string, seconds: float, maximum: int) : unit =
        let mutable jflow = 0
        if (JR.same(this, GDAbilityBar.EMPTY)) then
            raise ((new JIllegalStateException("Uninitialized ability bar")))
        let mutable found : bool = false
        let jarr3 = JR.toArray(this.slots)
        let mutable ji3 = 0
        while jflow = 0 && (ji3 < jarr3.Length) do
            let mutable existing : GDAbilityBar_Slot = (box (jarr3.[ji3]) :?> GDAbilityBar_Slot)
            ji3 <- ji3 + 1
            if JString.equals(existing.id, id_) then
                found <- true
                jflow <- 100003
            if jflow = 200003 then jflow <- 0
        if jflow = 100003 then jflow <- 0
        if jflow = 0 then
            let mutable slot : GDAbilityBar_Slot = (if found then this.slot(id_) else (new GDAbilityBar_Slot()))
            slot.id <- id_
            slot.name <- name
            slot.key <- key
            slot.icon <- this.icons.indexOf(icon)
            if slot.icon < 0 then
                raise ((new JIllegalArgumentException((JR.nn("Missing ability icon ") + JR.nn(icon)))))
            slot.interval <- JMath.max(0L, JMath.round((seconds * (1000.0))))
            slot.maximum <- JMath.max(0, maximum)
            slot.reset()
            if not (found) then
                ignore (this.slots.add(slot))
    
    member this.reset() : unit =
        let jarr4 = JR.toArray(this.slots)
        let mutable ji4 = 0
        while ji4 < jarr4.Length do
            let mutable item : GDAbilityBar_Slot = (box (jarr4.[ji4]) :?> GDAbilityBar_Slot)
            ji4 <- ji4 + 1
            item.reset()
    
    member this.lock(id_: string, locked: bool) : unit =
        this.slot(id_).locked <- locked
    
    member this.highlight(id_: string, active: bool) : unit =
        this.slot(id_).highlighted <- active
    
    member this.triggered(id_: string) : bool =
        this.slot(id_).triggered
    
    member this.locked(id_: string) : bool =
        this.slot(id_).locked
    
    member this.charges(id_: string) : int =
        this.slot(id_).charges
    
    member this.count() : int =
        this.slots.size()
    
    member this.key(index: int) : string =
        ((box (this.slots.get(index)) :?> GDAbilityBar_Slot)).key
    
    member this.keys() : bool =
        this.useKeys
    
    member this.remaining(id_: string) : int64 =
        JMath.max(0L, (this.slot(id_).deadline - this.time))
    
    member this.begin_(now: int64) : unit =
        this.time <- now
        let jarr5 = JR.toArray(this.slots)
        let mutable ji5 = 0
        while ji5 < jarr5.Length do
            let mutable item : GDAbilityBar_Slot = (box (jarr5.[ji5]) :?> GDAbilityBar_Slot)
            ji5 <- ji5 + 1
            item.advance(now)
    
    member this.input(index: int, held: bool, pressed: bool) : unit =
        let mutable slot : GDAbilityBar_Slot = (box (this.slots.get(index)) :?> GDAbilityBar_Slot)
        if pressed || (held && (not (slot.held))) then
            slot.trigger(this.time)
        slot.held <- held
    
    member this.at(x: int, y: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable index : int = 0
        while jflow = 0 && (index < this.slots.size()) do
            let mutable dx : int = (x - this.startX) - (index * this.stepX)
            let mutable dy : int = (y - this.startY) - (index * this.stepY)
            if (((dx >= 0) && (dx < this.size)) && (dy >= 0)) && (dy < this.size) then
                jret <- index
                jflow <- 1
            if jflow = 200006 then jflow <- 0
            if jflow = 0 then index <- index + 1
        if jflow = 100006 then jflow <- 0
        if jflow = 0 then
            jret <- -1
            jflow <- 1
        jret
    
    member this.click(x1: int, y1: int, x2: int, y2: int) : unit =
        let mutable index : int = this.at(x1, y1)
        if (index >= 0) && (index = this.at(x2, y2)) then
            ((box (this.slots.get(index)) :?> GDAbilityBar_Slot)).trigger(this.time)
    
    member this.draw(graphics: Graphics, index: int, x: int, y: int, rows: int) : unit =
        let mutable start : int = this.size - rows
        if rows > 0 then
            let mutable offset : int = (((this.height + ((index / 4) * this.size)) + start) * this.stride) + ((index % 4) * this.size)
            graphics.drawRGB(this.pixels, offset, this.stride, x, (y + start), this.size, rows, true)
    
    member this.label(graphics: Graphics, value: string, kind: int, x: int, y: int) : unit =
        let mutable jflow = 0
        let mutable first : int = this.height + (this.size * ((this.icons.size() + 6) / 4))
        let mutable i : int = 0
        while jflow = 0 && (i < JString.length(value)) do
            let mutable glyph : int = JString.indexOf("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", int (Character.toUpperCase(JString.charAt(value, i))))
            if glyph < 0 then
                jflow <- 200007
            if jflow = 0 then
                let mutable offset : int = ((first + ((kind + (glyph / 10)) * 30)) * this.stride) + ((glyph % 10) * 28)
                graphics.drawRGB(this.pixels, offset, this.stride, (x + (i * 16)), y, 28, 30, true)
            if jflow = 200007 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100007 then jflow <- 0
    
    member this.paint(graphics: Graphics, x: int, y: int) : unit =
        graphics.drawRGB(this.pixels, 0, this.stride, x, y, this.width, this.height, true)
        let mutable index : int = 0
        while index < this.slots.size() do
            let mutable slot : GDAbilityBar_Slot = (box (this.slots.get(index)) :?> GDAbilityBar_Slot)
            let mutable left : int = (x + this.startX) + (index * this.stepX)
            let mutable top : int = (y + this.startY) + (index * this.stepY)
            this.draw(graphics, slot.icon, left, top, this.size)
            if slot.highlighted then
                this.draw(graphics, (this.icons.size() + 1), left, top, this.size)
            if slot.locked then
                this.draw(graphics, this.icons.size(), left, top, this.size)
            let mutable remaining : int64 = JMath.max(0L, (slot.deadline - this.time))
            if (remaining > (0L)) && (slot.interval > (0L)) then
                this.draw(graphics, (this.icons.size() + 2), left, top, int (JMath.min(int64 (this.size), (JR.idiv((remaining * (int64 (this.size))), slot.interval)))))
                this.label(graphics, Long.toString_jstatic((JR.idiv((remaining + (999L)), (1000L)))), 5, ((left + (this.size / 2)) - 14), ((top + (this.size / 2)) - 12))
            if this.useKeys then
                this.label(graphics, slot.key, 0, left, (top - 3))
            if slot.maximum > 0 then
                this.label(graphics, Integer.toString_jstatic(slot.charges), 4, ((left + this.size) - 29), ((top + this.size) - 31))
            index <- index + 1


[<AllowNullLiteral>]
type GDAbilityBar_Slot =
    [<DefaultValue(false)>] val mutable id : string
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable key : string
    [<DefaultValue(false)>] val mutable icon : int
    [<DefaultValue(false)>] val mutable interval : int64
    [<DefaultValue(false)>] val mutable deadline : int64
    [<DefaultValue(false)>] val mutable maximum : int
    [<DefaultValue(false)>] val mutable charges : int
    [<DefaultValue(false)>] val mutable locked : bool
    [<DefaultValue(false)>] val mutable highlighted : bool
    [<DefaultValue(false)>] val mutable triggered : bool
    [<DefaultValue(false)>] val mutable held : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDAbilityBar_Slot.jclinitDone then
            GDAbilityBar_Slot.jclinitDone <- true
            GDAbilityBar_Slot.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDAbilityBar_Slot()
    member this.jfields_GDAbilityBar_Slot() : unit =
        this.id <- ""
        this.name <- ""
        this.key <- ""
        ()
    
    member this.reset() : unit =
        this.deadline <- 0L
        this.charges <- this.maximum
    
    member this.advance(now: int64) : unit =
        let mutable jflow = 0
        this.triggered <- false
        if (this.deadline = (0L)) || (this.deadline > now) then
            jflow <- 1
        if jflow = 0 then
            if (this.maximum > 0) && (this.charges < this.maximum) then
                this.charges <- this.charges + 1
            this.deadline <- (if this.charges < this.maximum then now + this.interval else 0L)
    
    member this.trigger(now: int64) : unit =
        let mutable jflow = 0
        if (this.locked || this.triggered) || ((if this.maximum = 0 then this.deadline > now else this.charges = 0)) then
            jflow <- 1
        if jflow = 0 then
            if this.maximum > 0 then
                this.charges <- this.charges - 1
            if (this.interval > (0L)) && (this.deadline = (0L)) then
                this.deadline <- now + this.interval
            this.triggered <- true


