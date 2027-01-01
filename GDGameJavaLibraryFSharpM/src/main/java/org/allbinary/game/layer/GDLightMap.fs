namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDLightMap =
    [<DefaultValue(false)>] val mutable lights : ArrayList
    [<DefaultValue(false)>] val mutable obstacles_jfield : ArrayList
    [<DefaultValue(false)>] val mutable pixels : int[]
    [<DefaultValue(false)>] val mutable colors : int[]
    [<DefaultValue(false)>] val mutable width_jfield : int
    [<DefaultValue(false)>] val mutable height_jfield : int
    [<DefaultValue(false)>] val mutable ambient : int
    [<DefaultValue(false)>] val mutable ready : bool
    [<DefaultValue(false)>] static val mutable private jcell_NONE : GDLightMap
    static member NONE with get() : GDLightMap = (GDLightMap.jclinit(); GDLightMap.jcell_NONE) and set (jvalue: GDLightMap) = (GDLightMap.jclinit(); GDLightMap.jcell_NONE <- jvalue)
    static member RAYS : int = 1024
    [<DefaultValue(false)>] static val mutable private jcell_ANGLE : float
    static member ANGLE with get() : float = (GDLightMap.jclinit(); GDLightMap.jcell_ANGLE) and set (jvalue: float) = (GDLightMap.jclinit(); GDLightMap.jcell_ANGLE <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDLightMap.jclinitDone then GDLightMap.jclinitRun()
    static member private jclinitRun() : unit =
        GDLightMap.jclinitDone <- true
        try GDLightMap.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDLightMap.jcell_NONE <- (new GDLightMap())
        GDLightMap.jcell_ANGLE <- (float (2.0) * JMath.PI) / float (float (GDLightMap.RAYS))
        ()
    new () as this =
        GDLightMap.jclinit()
        {  }
        then
            this.jfields_GDLightMap()
    member this.jfields_GDLightMap() : unit =
        this.lights <- (new ArrayList())
        this.obstacles_jfield <- (new ArrayList())
        this.pixels <- (Array.zeroCreate<int> (0))
        this.colors <- (Array.zeroCreate<int> (0))
        ()
    
    member this.reset() : unit =
        this.ready <- false
        ignore (this.lights.clear())
        ignore (this.obstacles_jfield.clear())
        this.width_jfield <- 0
    
    member this.initialized() : bool =
        this.width_jfield > 0
    
    member this.begin_(width: int, height: int, red: int, green: int, blue: int) : unit =
        this.width_jfield <- width
        this.height_jfield <- height
        this.ambient <- ((red <<< 16) ||| (green <<< 8)) ||| blue
        this.pixels <- (Array.zeroCreate<int> (width * height))
        this.colors <- (Array.zeroCreate<int> (width * height))
    
    member this.addLight(layers: BasicArrayList, radius: int, red: int, green: int, blue: int, texture: string) : unit =
        let mutable i : int = 0
        while i < layers.size() do
            let mutable layer : GDGameLayer = (box (layers.get(i)) :?> GDGameLayer)
            if this.lights.isEmpty() then
                layer.lightMap <- this
            ignore (this.lights.add((new Light(layer, radius, red, green, blue, texture))))
            i <- i + 1
    
    member this.addObstacle(layers: BasicArrayList, width: float, height: float, points: float[]) : unit =
        let mutable i : int = 0
        while i < layers.size() do
            ignore (this.obstacles_jfield.add((new Obstacle((box (layers.get(i)) :?> GDGameLayer), width, height, points))))
            i <- i + 1
    
    member this.finish() : unit =
        this.ready <- true
    
    member this.paint(graphics: Graphics) : unit =
        let mutable jflow = 0
        if ((not (this.ready)) || (this.width_jfield = 0)) || (not (GDCameraProjection.getInstance().readFrame(graphics, this.pixels, this.width_jfield, this.height_jfield))) then
            jflow <- 1
        if jflow = 0 then
            ignore (Arrays.fill(this.colors, this.ambient))
            let jarr3 = JR.toArray(this.obstacles_jfield)
            let mutable ji3 = 0
            while ji3 < jarr3.Length do
                let mutable obstacle : Obstacle = (box (jarr3.[ji3]) :?> Obstacle)
                ji3 <- ji3 + 1
                obstacle.update()
            let jarr4 = JR.toArray(this.lights)
            let mutable ji4 = 0
            while jflow = 0 && (ji4 < jarr4.Length) do
                let mutable light : Light = (box (jarr4.[ji4]) :?> Light)
                ji4 <- ji4 + 1
                if (not (light.layer.isVisible())) || (not (light.layer.sceneLayerVisible)) then
                    jflow <- 200004
                if jflow = 0 then
                    let mutable radius : int = light.radius
                    ignore (Arrays.fill(light.reach, (radius * radius)))
                    let jarr5 = JR.toArray(this.obstacles_jfield)
                    let mutable ji5 = 0
                    while ji5 < jarr5.Length do
                        let mutable obstacle : Obstacle = (box (jarr5.[ji5]) :?> Obstacle)
                        ji5 <- ji5 + 1
                        if obstacle.layer.isVisible() && obstacle.layer.sceneLayerVisible then
                            light.shadow(obstacle.world)
                    let mutable cx : int = light.layer.getXP()
                    let mutable cy : int = light.layer.getYP()
                    let mutable angle : int = (if light.textured then light.layer.gdObject.Angle() else int16 (0))
                    let mutable cos : float = JMath.cos(JMath.toRadians(float (angle)))
                    let mutable sin : float = JMath.sin(JMath.toRadians(float (angle)))
                    let mutable right : int = JMath.min((cx + radius), this.width_jfield)
                    let mutable bottom : int = JMath.min((cy + radius), this.height_jfield)
                    let mutable left : int = JMath.max(0, (cx - radius))
                    let mutable y : int = JMath.max(0, (cy - radius))
                    while jflow = 0 && (y < bottom) do
                        let mutable dy : int = y - cy
                        let mutable index : int = (y * this.width_jfield) + left
                        let mutable sample : int = (((((dy + radius) * radius) * 2) + left) - cx) + radius
                        let mutable x : int = left
                        while jflow = 0 && (x < right) do
                            let mutable dx : int = x - cx
                            let mutable rgb : int = 0
                            if angle = 0 then
                                rgb <- light.tint_jfield.[sample]
                            else
                                let mutable u : int = radius + int (JMath.round(((float (float (dx)) * cos) + (float (float (dy)) * sin))))
                                let mutable v : int = radius + int (JMath.round(((float (float (dy)) * cos) - (float (float (dx)) * sin))))
                                if (((u < 0) || (v < 0)) || (u >= (radius * 2))) || (v >= (radius * 2)) then
                                    jflow <- 200007
                                if jflow = 0 then
                                    rgb <- light.tint_jfield.[((v * radius) * 2) + u]
                            if jflow = 0 then
                                if (rgb = 0) || (float (float ((dx * dx) + (dy * dy))) > light.reach.[int (light.ray.[sample])]) then
                                    jflow <- 200007
                                if jflow = 0 then
                                    let mutable old : int = this.colors.[index]
                                    this.colors.[index] <- ((JMath.min(255, ((old >>> 16) + (rgb >>> 16))) <<< 16) ||| (JMath.min(255, (((old >>> 8) &&& 255) + ((rgb >>> 8) &&& 255))) <<< 8)) ||| JMath.min(255, ((old &&& 255) + (rgb &&& 255)))
                            if jflow = 200007 then jflow <- 0
                            if jflow = 0 then x <- x + 1
                            if jflow = 0 then index <- index + 1
                            if jflow = 0 then sample <- sample + 1
                        if jflow = 100007 then jflow <- 0
                        if jflow = 200006 then jflow <- 0
                        if jflow = 0 then y <- y + 1
                    if jflow = 100006 then jflow <- 0
                if jflow = 200004 then jflow <- 0
            if jflow = 100004 then jflow <- 0
            if jflow = 0 then
                let mutable index : int = 0
                while index < this.pixels.Length do
                    let mutable pixel : int = this.pixels.[index]
                    let mutable color : int = this.colors.[index]
                    this.pixels.[index] <- ((0xff000000 ||| (((((pixel >>> 16) &&& 255) * (color >>> 16)) / 255) <<< 16)) ||| (((((pixel >>> 8) &&& 255) * ((color >>> 8) &&& 255)) / 255) <<< 8)) ||| (((pixel &&& 255) * (color &&& 255)) / 255)
                    index <- index + 1
                graphics.drawRGB(this.pixels, 0, this.width_jfield, 0, 0, this.width_jfield, this.height_jfield, false)
        ()


[<AllowNullLiteral>]
type Light =
    [<DefaultValue(false)>] val mutable layer : GDGameLayer
    [<DefaultValue(false)>] val mutable textured : bool
    [<DefaultValue(false)>] val mutable radius : int
    [<DefaultValue(false)>] val mutable tint_jfield : int[]
    [<DefaultValue(false)>] val mutable ray : int16[]
    [<DefaultValue(false)>] val mutable reach : float[]
    [<DefaultValue(false)>] val mutable dx : float[]
    [<DefaultValue(false)>] val mutable dy : float[]
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Light.jclinitDone then
            Light.jclinitDone <- true
            Light.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_Light() : unit =
        this.reach <- (Array.zeroCreate<float> (GDLightMap.RAYS))
        this.dx <- (Array.zeroCreate<float> (GDLightMap.RAYS))
        this.dy <- (Array.zeroCreate<float> (GDLightMap.RAYS))
        ()
    
    new (layer: GDGameLayer, radius: int, red: int, green: int, blue: int, texture: string) as this =
        {  }
        then
            this.jfields_Light()
            this.jctor1(layer, radius, red, green, blue, texture)
    member this.jctor1(layer: GDGameLayer, radius: int, red: int, green: int, blue: int, texture: string) : unit =
        let mutable jflow = 0
        this.layer <- layer
        this.textured <- not (JString.isEmpty(texture))
        this.radius <- radius
        let mutable side : int = radius * 2
        this.tint_jfield <- (Array.zeroCreate<int> (side * side))
        this.ray <- (Array.zeroCreate<int16> (side * side))
        let mutable width : int = 1
        let mutable height : int = 1
        let mutable source : int[] = ([| -1 |] : int[])
        if not (JString.isEmpty(texture)) then
            let mutable image : Image = GDWorldImage.load(texture)
            width <- image.getWidth()
            height <- image.getHeight()
            source <- (Array.zeroCreate<int> (width * height))
            image.getRGB(source, 0, width, 0, 0, width, height)
        let mutable i : int = 0
        while i < GDLightMap.RAYS do
            this.dx.[i] <- JMath.cos((float (float (i)) * GDLightMap.ANGLE))
            this.dy.[i] <- JMath.sin((float (float (i)) * GDLightMap.ANGLE))
            i <- i + 1
        let mutable y : int = 0
        while jflow = 0 && (y < side) do
            let mutable x : int = 0
            while jflow = 0 && (x < side) do
                let mutable index : int = (y * side) + x
                let mutable distance : float = JMath.hypot(float (x - radius), float (y - radius))
                if distance >= float (float (radius)) then
                    jflow <- 200011
                if jflow = 0 then
                    let mutable angle : float = JMath.atan2(float (y - radius), float (x - radius))
                    this.ray.[index] <- int16 ((int (JMath.round((angle / GDLightMap.ANGLE))) &&& (GDLightMap.RAYS - 1)))
                    let mutable pixel : int = source.[((JR.idiv((y * height), side)) * width) + (JR.idiv((x * width), side))]
                    let mutable strength : float = (((float (1.0) - (distance / float (float (radius)))) * float (float ((int (uint32 (pixel) >>> 24))))) * float (float ((pixel &&& 255)))) / 65025.0
                    this.tint_jfield.[index] <- ((JR.d2i(float ((float (float (red)) * strength))) <<< 16) ||| (JR.d2i(float ((float (float (green)) * strength))) <<< 8)) ||| JR.d2i(float ((float (float (blue)) * strength)))
                if jflow = 200011 then jflow <- 0
                if jflow = 0 then x <- x + 1
            if jflow = 100011 then jflow <- 0
            if jflow = 200010 then jflow <- 0
            if jflow = 0 then y <- y + 1
        if jflow = 100010 then jflow <- 0
        ()
    
    member this.shadow(points: float[]) : unit =
        let mutable jflow = 0
        let mutable x : int = this.layer.getXP()
        let mutable y : int = this.layer.getYP()
        let mutable i : int = 0
        while jflow = 0 && (i < points.Length) do
            let mutable j : int = JR.irem((i + 2), points.Length)
            let mutable ax : float = points.[i] - float (float (x))
            let mutable ay : float = points.[i + 1] - float (float (y))
            let mutable ex : float = points.[j] - points.[i]
            let mutable ey : float = points.[j + 1] - points.[i + 1]
            let mutable cross : float = (ax * ey) - (ay * ex)
            let mutable rayIndex : int = 0
            while jflow = 0 && (rayIndex < GDLightMap.RAYS) do
                let mutable determinant : float = (this.dx.[rayIndex] * ey) - (this.dy.[rayIndex] * ex)
                if JMath.abs(determinant) < 0.000001 then
                    jflow <- 200013
                if jflow = 0 then
                    let mutable distance : float = cross / determinant
                    if (distance < float (0.0)) || ((distance * distance) >= this.reach.[rayIndex]) then
                        jflow <- 200013
                    if jflow = 0 then
                        let mutable position : float = ((ax * this.dy.[rayIndex]) - (ay * this.dx.[rayIndex])) / determinant
                        if (position >= float (0.0)) && (position <= float (1.0)) then
                            this.reach.[rayIndex] <- distance * distance
                if jflow = 200013 then jflow <- 0
                if jflow = 0 then rayIndex <- rayIndex + 1
            if jflow = 100013 then jflow <- 0
            if jflow = 200012 then jflow <- 0
            if jflow = 0 then i <- i + 2
        if jflow = 100012 then jflow <- 0


[<AllowNullLiteral>]
type Obstacle =
    [<DefaultValue(false)>] val mutable layer : GDGameLayer
    [<DefaultValue(false)>] val mutable vertices : float[]
    [<DefaultValue(false)>] val mutable world : float[]
    [<DefaultValue(false)>] val mutable width_jfield : float
    [<DefaultValue(false)>] val mutable height_jfield : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Obstacle.jclinitDone then
            Obstacle.jclinitDone <- true
            Obstacle.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (layer: GDGameLayer, width: float, height: float, vertices: float[]) as this =
        {  }
        then
            this.jctor1(layer, width, height, vertices)
    member this.jctor1(layer: GDGameLayer, width: float, height: float, vertices: float[]) : unit =
        this.layer <- layer
        this.width_jfield <- JR.d2i(float (width))
        this.height_jfield <- JR.d2i(float (height))
        this.vertices <- vertices
        this.world <- (Array.zeroCreate<float> (vertices.Length))
        ()
    
    member this.update() : unit =
        let mutable angle : float = JMath.toRadians(float (this.layer.gdObject.Angle()))
        let mutable cos : float = JMath.cos(angle)
        let mutable sin : float = JMath.sin(angle)
        let mutable w : int = this.layer.gdObject.width_jfield
        let mutable h : int = this.layer.gdObject.height_jfield
        let mutable i : int = 0
        while i < this.vertices.Length do
            let mutable x : float = ((this.vertices.[i] / float (float (this.width_jfield))) - 0.5) * float (float (w))
            let mutable y : float = ((this.vertices.[i + 1] / float (float (this.height_jfield))) - 0.5) * float (float (h))
            this.world.[i] <- ((float (float (this.layer.getXP())) + (float (float (w)) * 0.5)) + (cos * x)) - (sin * y)
            this.world.[i + 1] <- ((float (float (this.layer.getYP())) + (float (float (h)) * 0.5)) + (sin * x)) + (cos * y)
            i <- i + 2


