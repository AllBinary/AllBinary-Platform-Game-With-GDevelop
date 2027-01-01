namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDMutableGrid =
    [<DefaultValue(false)>] val mutable columns : int
    [<DefaultValue(false)>] val mutable rows : int
    [<DefaultValue(false)>] val mutable size : int
    [<DefaultValue(false)>] val mutable stride : int
    [<DefaultValue(false)>] val mutable ids : int[]
    [<DefaultValue(false)>] val mutable source : int[]
    [<DefaultValue(false)>] val mutable picture : int[]
    [<DefaultValue(false)>] val mutable solid : bool[]
    [<DefaultValue(false)>] val mutable bounds : int[]
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDMutableGrid
    static member EMPTY with get() : GDMutableGrid = (GDMutableGrid.jclinit(); GDMutableGrid.jcell_EMPTY) and set (jvalue: GDMutableGrid) = (GDMutableGrid.jclinit(); GDMutableGrid.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDMutableGrid.jclinitDone then GDMutableGrid.jclinitRun()
    static member private jclinitRun() : unit =
        GDMutableGrid.jclinitDone <- true
        try GDMutableGrid.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDMutableGrid.jcell_EMPTY <- (new GDMutableGrid())
        ()
    member this.jfields_GDMutableGrid() : unit =
        this.ids <- (Array.zeroCreate<int> (0))
        this.source <- (Array.zeroCreate<int> (0))
        this.picture <- (Array.zeroCreate<int> (0))
        this.solid <- (Array.zeroCreate<bool> (0))
        this.bounds <- (Array.zeroCreate<int> (0))
        ()
    
    new () as this =
        GDMutableGrid.jclinit()
        {  }
        then
            this.jfields_GDMutableGrid()
    
    new (map: GDGameLayer, resource: string, columns: int, rows: int, size: int, cells: string, collision: string) as this =
        GDMutableGrid.jclinit()
        {  }
        then
            this.jfields_GDMutableGrid()
            this.jctor2(map, resource, columns, rows, size, cells, collision)
    member this.jctor2(map: GDGameLayer, resource: string, columns: int, rows: int, size: int, cells: string, collision: string) : unit =
        this.columns <- columns
        this.rows <- rows
        this.size <- size
        let mutable image : Image = GDWorldImage.load(resource)
        this.stride <- image.getWidth()
        this.source <- (Array.zeroCreate<int> (this.stride * image.getHeight()))
        image.getRGB(this.source, 0, this.stride, 0, 0, this.stride, image.getHeight())
        this.solid <- (Array.zeroCreate<bool> ((JR.idiv(this.stride, size)) * (JR.idiv(image.getHeight(), size))))
        let jarr1 = JR.toArray(JString.split(collision, ","))
        let mutable ji1 = 0
        while ji1 < jarr1.Length do
            let mutable token : string = (box (jarr1.[ji1]) :?> string)
            ji1 <- ji1 + 1
            if not (JString.isEmpty(JString.trim(token))) then
                this.solid.[Integer.parseInt(JString.trim(token))] <- true
        this.picture <- (Array.zeroCreate<int> (((columns * rows) * size) * size))
        let mutable tokens : string[] = JString.split(cells, ",")
        if tokens.Length <> (columns * rows) then
            raise ((new JIllegalArgumentException("Bad grid length")))
        this.ids <- (Array.zeroCreate<int> (tokens.Length))
        let mutable i : int = 0
        while i < this.ids.Length do
            this.ids.[i] <- Integer.parseInt(tokens.[i])
            this.copyCell(i)
            i <- i + 1
        this.rebuild(map)
        ()
    
    member this.copyCell(at: int) : unit =
        let mutable id_ : int = this.ids.[at]
        let mutable across : int = JR.idiv(this.stride, this.size)
        let mutable from : int = (((JR.idiv(id_, across)) * this.stride) + (JR.irem(id_, across))) * this.size
        let mutable width : int = this.columns * this.size
        let mutable to_ : int = (((JR.idiv(at, this.columns)) * width) + (JR.irem(at, this.columns))) * this.size
        let mutable y : int = 0
        while y < this.size do
            if id_ < 0 then
                ignore (Arrays.fill(this.picture, (to_ + (y * width)), ((to_ + (y * width)) + this.size), 0))
            else
                JSystem.arraycopy(this.source, (from + (y * this.stride)), this.picture, (to_ + (y * width)), this.size)
            y <- y + 1
    
    member this.rebuild(map: GDGameLayer) : unit =
        let mutable jflow = 0
        map.worldImage.[0].setFrame(this.picture)
        let mutable rectangles : int[] = (Array.zeroCreate<int> (this.ids.Length * 4))
        let mutable used : int = 0
        let mutable i : int = 0
        while jflow = 0 && (i < this.ids.Length) do
            let mutable id_ : int = this.ids.[i]
            if (id_ < 0) || (not (this.solid.[id_])) then
                jflow <- 200004
            if jflow = 0 then
                let mutable x : int = JR.irem(i, this.columns)
                let mutable y : int = JR.idiv(i, this.columns)
                let mutable left : int = JR.idiv((x * map.gdObject.width_jfield), this.columns)
                let mutable top : int = JR.idiv((y * map.gdObject.height_jfield), this.rows)
                rectangles.[(let jt = used in used <- used + 1; jt)] <- left
                rectangles.[(let jt = used in used <- used + 1; jt)] <- top
                rectangles.[(let jt = used in used <- used + 1; jt)] <- (JR.idiv(((x + 1) * map.gdObject.width_jfield), this.columns)) - left
                rectangles.[(let jt = used in used <- used + 1; jt)] <- (JR.idiv(((y + 1) * map.gdObject.height_jfield), this.rows)) - top
            if jflow = 200004 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100004 then jflow <- 0
        if jflow = 0 then
            this.bounds <- Arrays.copyOf(rectangles, used)
            map.tileSurfaces <- Arrays.copyOf(this.bounds, this.bounds.Length)
            let mutable r : int = 0
            while r < used do
                map.tileSurfaces.[r + 2] <- map.tileSurfaces.[r + 2] + map.tileSurfaces.[r]
                map.tileSurfaces.[r + 3] <- map.tileSurfaces.[r + 3] + map.tileSurfaces.[r + 1]
                r <- r + 4
    
    member this.at(map: GDGameLayer, cursor: GDGameLayer) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable x : int = cursor.gdObject.CenterX() - map.gdObject.X()
        let mutable y : int = cursor.gdObject.CenterY() - map.gdObject.Y()
        if (((x < 0) || (y < 0)) || (x >= map.gdObject.width_jfield)) || (y >= map.gdObject.height_jfield) then
            jret <- -1
            jflow <- 1
        if jflow = 0 then
            jret <- ((JR.idiv((y * this.rows), map.gdObject.height_jfield)) * this.columns) + (JR.idiv((x * this.columns), map.gdObject.width_jfield))
            jflow <- 1
        jret
    
    member this.id(cell: int) : int =
        (if (cell < 0) || (cell >= this.ids.Length) then -1 else this.ids.[cell])
    
    member this.set(map: GDGameLayer, cell: int, value: int) : unit =
        let mutable jflow = 0
        if ((((cell < 0) || (cell >= this.ids.Length)) || (value < (-1))) || (value >= this.solid.Length)) || (this.ids.[cell] = value) then
            jflow <- 1
        if jflow = 0 then
            this.ids.[cell] <- value
            this.copyCell(cell)
            this.rebuild(map)
        ()
    
    member this.snap(map: GDGameLayer, cursor: GDGameLayer, cell: int) : unit =
        let mutable jflow = 0
        if cell < 0 then
            jflow <- 1
        if jflow = 0 then
            let mutable x : int = map.gdObject.X() + (JR.idiv((((2 * (JR.irem(cell, this.columns))) + 1) * map.gdObject.width_jfield), (2 * this.columns)))
            let mutable y : int = map.gdObject.Y() + (JR.idiv((((2 * (JR.idiv(cell, this.columns))) + 1) * map.gdObject.height_jfield), (2 * this.rows)))
            cursor.setPosition((x - (cursor.gdObject.width_jfield / 2)), (y - (cursor.gdObject.height_jfield / 2)), cursor.getZP())
            cursor.updateGDObject(0L)
        ()


