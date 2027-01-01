namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDLevelSelector =
    [<DefaultValue(false)>] val mutable positions : int[]
    [<DefaultValue(false)>] val mutable total : int
    [<DefaultValue(false)>] val mutable slots : int
    [<DefaultValue(false)>] val mutable atlas : Image[]
    [<DefaultValue(false)>] val mutable showStars : bool
    [<DefaultValue(false)>] val mutable stars : obj[]
    [<DefaultValue(false)>] val mutable unlocked : int
    [<DefaultValue(false)>] val mutable chosen : int
    [<DefaultValue(false)>] val mutable page : int
    [<DefaultValue(false)>] static val mutable private jcell_NONE : GDLevelSelector
    static member NONE with get() : GDLevelSelector = (GDLevelSelector.jclinit(); GDLevelSelector.jcell_NONE) and set (jvalue: GDLevelSelector) = (GDLevelSelector.jclinit(); GDLevelSelector.jcell_NONE <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDLevelSelector.jclinitDone then GDLevelSelector.jclinitRun()
    static member private jclinitRun() : unit =
        GDLevelSelector.jclinitDone <- true
        try GDLevelSelector.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDLevelSelector.jcell_NONE <- (new GDLevelSelector())
        ()
    member this.jfields_GDLevelSelector() : unit =
        this.stars <- (Array.zeroCreate<obj> (0))
        ()
    
    new () as this =
        GDLevelSelector.jclinit()
        {  }
        then
            this.jfields_GDLevelSelector()
            this.jctor1()
    member this.jctor1() : unit =
        this.positions <- (Array.zeroCreate<int> (0))
        this.total <- 0
        this.slots <- 0
        this.atlas <- (Array.zeroCreate<Image> (0))
        this.showStars <- false
        ()
    
    new (resource: string, count: int, available: int, showStars: bool, positions: int[]) as this =
        GDLevelSelector.jclinit()
        {  }
        then
            this.jfields_GDLevelSelector()
            this.jctor2(resource, count, available, showStars, positions)
    member this.jctor2(resource: string, count: int, available: int, showStars: bool, positions: int[]) : unit =
        this.positions <- positions
        this.total <- count
        this.unlocked <- available
        this.slots <- (positions.Length / 2) - 3
        this.showStars <- showStars
        this.atlas <- ([| GDWorldImage.load(resource) |] : Image[])
        ()
    
    member this.setStars(values: obj[]) : unit =
        this.stars <- values
    
    member this.goToLevel(level: int) : unit =
        if this.slots > 0 then
            this.page <- JR.idiv(JMath.max(0, (JMath.min(level, this.total) - 1)), this.slots)
    
    member this.click(x: int, y: int) : unit =
        let mutable jflow = 0
        let mutable i : int = 0
        while jflow = 0 && (i < (this.slots + 2)) do
            let mutable dx : int = x - this.positions.[i * 2]
            let mutable dy : int = y - this.positions.[(i * 2) + 1]
            let mutable size : int = (if i < this.slots then 96 else 64)
            if (((dx < 0) || (dy < 0)) || (dx >= size)) || (dy >= size) then
                jflow <- 200001
            if jflow = 0 then
                if i = this.slots then
                    this.page <- JMath.max(0, (this.page - 1))
                elif i > this.slots then
                    if ((this.page + 1) * this.slots) < this.total then
                        this.page <- this.page + 1
                else
                    let mutable level : int = ((this.page * this.slots) + i) + 1
                    if (level <= this.unlocked) && (level <= this.total) then
                        this.chosen <- level
                jflow <- 1
            if jflow = 200001 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100001 then jflow <- 0
    
    member this.region(graphics: Graphics, index: int, width: int, height: int, x: int, y: int) : unit =
        graphics.drawRegion(this.atlas.[0], ((index % 10) * 96), ((index / 10) * 96), width, height, 0, x, y, (Graphics.TOP ||| Graphics.LEFT))
        ()
    
    member this.paint(graphics: Graphics, x: int, y: int) : unit =
        let mutable jflow = 0
        let mutable i : int = 0
        while jflow = 0 && (i < this.slots) do
            let mutable level : int = ((this.page * this.slots) + i) + 1
            if level > this.total then
                jflow <- 100002
            if jflow = 0 then
                let mutable left : int = x + this.positions.[2 * i]
                let mutable top : int = y + this.positions.[(2 * i) + 1]
                this.region(graphics, (if level <= this.unlocked then level else 0), 96, 96, left, top)
                if this.showStars then
                    let mutable score : int = (if (level <= this.stars.Length) && ((box (this.stars.[level - 1]) :? Number)) then ((box (this.stars.[level - 1]) :?> Number)).intValue() else 0)
                    this.region(graphics, ((this.total + 1) + JMath.max(0, JMath.min(3, score))), 91, 35, (left + 2), (top + 98))
            if jflow = 200002 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100002 then jflow <- 0
        if jflow = 0 then
            if this.total > this.slots then
                this.region(graphics, ((this.total + 7) + this.page), 96, 40, (x + this.positions.[this.positions.Length - 2]), (y + this.positions.[this.positions.Length - 1]))
                let mutable i : int = 0
                while i < 2 do
                    let mutable offset : int = 2 * (this.slots + i)
                    this.region(graphics, ((this.total + 5) + i), 64, 64, (x + this.positions.[offset]), (y + this.positions.[offset + 1]))
                    i <- i + 1


