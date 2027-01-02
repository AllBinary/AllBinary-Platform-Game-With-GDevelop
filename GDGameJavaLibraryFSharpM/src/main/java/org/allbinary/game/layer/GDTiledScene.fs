namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDTiledScene =
    [<DefaultValue(false)>] val mutable maps : HashMap
    [<DefaultValue(false)>] val mutable atlas : int[]
    [<DefaultValue(false)>] val mutable frame : int[]
    [<DefaultValue(false)>] val mutable stride : int
    [<DefaultValue(false)>] val mutable width : int
    [<DefaultValue(false)>] val mutable height : int
    [<DefaultValue(false)>] val mutable fps : float
    [<DefaultValue(false)>] val mutable elapsed : float
    [<DefaultValue(false)>] val mutable lastIndex : int
    [<DefaultValue(false)>] val mutable lastMode : string
    [<DefaultValue(false)>] val mutable lastFile : string
    [<DefaultValue(false)>] val mutable lastFrame : int
    [<DefaultValue(false)>] val mutable tick : int
    [<DefaultValue(false)>] val mutable file : string
    [<DefaultValue(false)>] val mutable mode : string
    [<DefaultValue(false)>] val mutable index : int
    [<DefaultValue(false)>] val mutable speed : float
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDTiledScene
    static member EMPTY with get() : GDTiledScene = (GDTiledScene.jclinit(); GDTiledScene.jcell_EMPTY) and set (jvalue: GDTiledScene) = (GDTiledScene.jclinit(); GDTiledScene.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDTiledScene.jclinitDone then GDTiledScene.jclinitRun()
    static member private jclinitRun() : unit =
        GDTiledScene.jclinitDone <- true
        try GDTiledScene.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDTiledScene.jcell_EMPTY <- (new GDTiledScene())
        ()
    member this.jfields_GDTiledScene() : unit =
        this.maps <- (new HashMap())
        this.atlas <- (Array.zeroCreate<int> (0))
        this.frame <- (Array.zeroCreate<int> (0))
        this.lastIndex <- -1
        this.lastMode <- ""
        this.lastFile <- ""
        this.lastFrame <- -1
        this.file <- ""
        this.mode <- ""
        ()
    
    new () as this =
        GDTiledScene.jclinit()
        {  }
        then
            this.jfields_GDTiledScene()
    
    new (file: string, mode: string, index: int, fps: float, speed: float) as this =
        GDTiledScene.jclinit()
        {  }
        then
            this.jfields_GDTiledScene()
            this.jctor2(file, mode, index, fps, speed)
    member this.jctor2(file: string, mode: string, index: int, fps: float, speed: float) : unit =
        this.file <- file
        this.mode <- mode
        this.index <- index
        this.fps <- fps
        this.speed <- speed
        ()
    
    member this.add(file: string, texture: string, w: int, h: int, tileSize: int, animated: bool, layers: string[]) : unit =
        if this.atlas.Length = 0 then
            let mutable source : Image = GDWorldImage.load(texture)
            this.stride <- source.getWidth()
            this.atlas <- (Array.zeroCreate<int> (this.stride * source.getHeight()))
            source.getRGB(this.atlas, 0, this.stride, 0, 0, this.stride, source.getHeight())
            this.width <- w
            this.height <- h
            this.frame <- (Array.zeroCreate<int> (w * h))
        if (this.width <> w) || (this.height <> h) then
            raise ((new JIllegalArgumentException((JR.nn("Inconsistent map size ") + JR.nn(file)))))
        ignore (this.maps.put(file, (new GDTiledScene_MapData(tileSize, animated, layers))))
        ()
    
    member this.update(image: GDWorldImage, milliseconds: int64) : unit =
        let mutable jflow = 0
        let mutable map : GDTiledScene_MapData = (box (this.maps.get(this.file)) :?> GDTiledScene_MapData)
        if (JR.same(map, null)) then
            raise ((new JIllegalArgumentException((JR.nn("Unknown Tiled map ") + JR.nn(this.file)))))
        if (map.animated && (this.speed > (0.0))) && (this.fps > (0.0)) then
            this.elapsed <- this.elapsed + ((((float (milliseconds)) * 0.001) * this.fps) * this.speed)
            let mutable frames : int = JR.d2i(float (this.elapsed))
            this.tick <- this.tick + frames
            this.elapsed <- this.elapsed - float (frames)
        if (((this.tick = this.lastFrame) && (this.index = this.lastIndex)) && JString.equals(this.mode, this.lastMode)) && JString.equals(this.file, this.lastFile) then
            jflow <- 1
        if jflow = 0 then
            ignore (Arrays.fill(this.frame, 0))
            let mutable i : int = 0
            while jflow = 0 && (i < map.layers.Length) do
                let mutable layer : int[] = map.layers.[i]
                if (if JString.equals("index", this.mode) then i <> this.index else JString.equals("visible", this.mode) && (layer.[0] = 0)) then
                    jflow <- 200003
                if jflow = 0 then
                    let mutable size : int = map.tileSize
                    let mutable offset : int = 1
                    while jflow = 0 && (offset < layer.Length) do
                        let mutable x : int = layer.[(let jt = offset in offset <- offset + 1; jt)]
                        let mutable y : int = layer.[(let jt = offset in offset <- offset + 1; jt)]
                        let mutable flags : int = layer.[(let jt = offset in offset <- offset + 1; jt)]
                        let mutable count : int = layer.[(let jt = offset in offset <- offset + 1; jt)]
                        let mutable sample : int = offset + (JMath.floorMod(this.tick, count) * 2)
                        let mutable u : int = layer.[sample]
                        let mutable v : int = layer.[sample + 1]
                        offset <- offset + (count * 2)
                        let mutable dy : int = 0
                        while jflow = 0 && (dy < size) do
                            if ((y + dy) < 0) || ((y + dy) >= this.height) then
                                jflow <- 200005
                            if jflow = 0 then
                                let mutable iy : int = (if (flags &&& 2) = 0 then dy else (size - 1) - dy)
                                let mutable dx : int = 0
                                while jflow = 0 && (dx < size) do
                                    if ((x + dx) < 0) || ((x + dx) >= this.width) then
                                        jflow <- 200006
                                    if jflow = 0 then
                                        let mutable ix : int = (if (flags &&& 4) = 0 then dx else (size - 1) - dx)
                                        let mutable pixel : int = (if (flags &&& 1) = 0 then this.atlas.[(((v + iy) * this.stride) + u) + ix] else this.atlas.[(((v + ix) * this.stride) + u) + iy])
                                        if (int (uint32 (pixel) >>> 24)) <> 0 then
                                            this.frame.[(((y + dy) * this.width) + x) + dx] <- pixel
                                    if jflow = 200006 then jflow <- 0
                                    if jflow = 0 then dx <- dx + 1
                                if jflow = 100006 then jflow <- 0
                            if jflow = 200005 then jflow <- 0
                            if jflow = 0 then dy <- dy + 1
                        if jflow = 100005 then jflow <- 0
                        if jflow = 200004 then jflow <- 0
                    if jflow = 100004 then jflow <- 0
                if jflow = 200003 then jflow <- 0
                if jflow = 0 then i <- i + 1
            if jflow = 100003 then jflow <- 0
            if jflow = 0 then
                this.lastFrame <- this.tick
                this.lastIndex <- this.index
                this.lastMode <- this.mode
                this.lastFile <- this.file
                image.setFrame(this.frame)
        ()


[<AllowNullLiteral>]
type GDTiledScene_MapData =
    [<DefaultValue(false)>] val mutable layers : int[][]
    [<DefaultValue(false)>] val mutable animated : bool
    [<DefaultValue(false)>] val mutable tileSize : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDTiledScene_MapData.jclinitDone then
            GDTiledScene_MapData.jclinitDone <- true
            GDTiledScene_MapData.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (tileSize: int, animated: bool, layers: string[]) as this =
        {  }
        then
            this.jctor1(tileSize, animated, layers)
    member this.jctor1(tileSize: int, animated: bool, layers: string[]) : unit =
        this.tileSize <- tileSize
        this.animated <- animated
        this.layers <- (Array.zeroCreate<int[]> (layers.Length))
        let mutable i : int = 0
        while i < layers.Length do
            let mutable tokens : string[] = JString.split(layers.[i], ",")
            this.layers.[i] <- (Array.zeroCreate<int> (tokens.Length))
            let mutable k : int = 0
            while k < tokens.Length do
                this.layers.[i].[k] <- Integer.parseInt(tokens.[k])
                k <- k + 1
            i <- i + 1
        ()


