namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDCurvePath =
    [<DefaultValue(false)>] val mutable paths : HashMap
    [<DefaultValue(false)>] val mutable motions : WeakHashMap
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDCurvePath.jclinitDone then
            GDCurvePath.jclinitDone <- true
            GDCurvePath.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDCurvePath()
    member this.jfields_GDCurvePath() : unit =
        this.paths <- (new HashMap())
        this.motions <- (new WeakHashMap())
        ()
    
    member this.create(name: string, svg: string) : unit =
        let mutable track : Track = (new Track())
        track.parse(svg)
        ignore (this.paths.put(name, track))
        ()
    
    member this.endpoint(name: string, horizontal: bool) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if not (this.paths.containsKey(name)) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            let mutable track : Track = (box (this.paths.get(name)) :?> Track)
            jret <- (if horizontal then track.x else track.y)
            jflow <- 1
        jret
    
    member this.scale(name: string, x: float, y: float) : unit =
        let mutable result : Track = (new Track())
        let jarr6 = JR.toArray(((box (this.paths.get(name)) :?> Track)).points)
        let mutable ji6 = 0
        while ji6 < jarr6.Length do
            let mutable point : float[] = (box (jarr6.[ji6]) :?> float[])
            ji6 <- ji6 + 1
            result.add((x * point.[0]), (y * point.[1]))
        ignore (this.paths.put(name, result))
        ()
    
    member this.assign(owner: GDGameLayer, name: string, repeat: bool) : unit =
        ignore (this.motions.put(owner, (new GDCurvePath_Motion((box (this.paths.get(name)) :?> Track), owner, repeat))))
        ()
    
    member this.position(owner: GDGameLayer, offset: float) : unit =
        if this.motions.containsKey(owner) then
            ((box (this.motions.get(owner)) :?> GDCurvePath_Motion)).offset <- offset
    
    member this.accelerate(owner: GDGameLayer, target: float, amount: float) : unit =
        let mutable jflow = 0
        if not (this.motions.containsKey(owner)) then
            jflow <- 1
        if jflow = 0 then
            let mutable motion : GDCurvePath_Motion = (box (this.motions.get(owner)) :?> GDCurvePath_Motion)
            motion.target <- target
            motion.acceleration <- JMath.abs(amount)
    
    member this.speed(owner: GDGameLayer) : float =
        (if this.motions.containsKey(owner) then ((box (this.motions.get(owner)) :?> GDCurvePath_Motion)).speed else 0.0)
    
    member this.angle(owner: GDGameLayer) : float =
        (if this.motions.containsKey(owner) then ((box (this.motions.get(owner)) :?> GDCurvePath_Motion)).angle else 0.0)
    
    member this.step(layer: GDGameLayer, delta: int64) : unit =
        let mutable jflow = 0
        if not (this.motions.containsKey(layer)) then
            jflow <- 1
        if jflow = 0 then
            let mutable motion : GDCurvePath_Motion = (box (this.motions.get(layer)) :?> GDCurvePath_Motion)
            let mutable change : float = (motion.acceleration * (float (delta))) / 1000.0
            motion.speed <- motion.speed + JMath.max(-(change), JMath.min(change, (motion.target - motion.speed)))
            let mutable track : Track = motion.track
            motion.offset <- motion.offset + ((motion.speed * (float (delta))) / 1000.0)
            if motion.repeat then
                motion.offset <- motion.offset - (JMath.floor((motion.offset / track.length)) * track.length)
            else
                motion.offset <- JMath.max(0.0, JMath.min(track.length, motion.offset))
            let mutable high : int = track.points.size() - 1
            let mutable low : int = 0
            while (high - low) > 1 do
                let mutable middle : int = (high + low) / 2
                if ((box (track.points.get(middle)) :?> float[])).[2] < motion.offset then
                    low <- middle
                else
                    high <- middle
            let mutable a : float[] = (box (track.points.get(low)) :?> float[])
            let mutable b : float[] = (box (track.points.get(high)) :?> float[])
            let mutable t : float = (motion.offset - a.[2]) / JMath.max(0.000001, (b.[2] - a.[2]))
            motion.angle <- JMath.toDegrees(JMath.atan2((b.[1] - a.[1]), (b.[0] - a.[0]))) + (float (((if motion.speed < (0.0) then 180 else 0))))
            if motion.angle < (0.0) then
                motion.angle <- motion.angle + 360.0
            layer.gdObject.setX(int (JMath.round(((motion.x + a.[0]) + ((b.[0] - a.[0]) * t)))))
            layer.gdObject.setY(int (JMath.round(((motion.y + a.[1]) + ((b.[1] - a.[1]) * t)))))
            layer.updatePosition()
        ()


[<AllowNullLiteral>]
type Track =
    [<DefaultValue(false)>] val mutable points : ArrayList
    [<DefaultValue(false)>] val mutable length : float
    [<DefaultValue(false)>] val mutable x : float
    [<DefaultValue(false)>] val mutable y : float
    [<DefaultValue(false)>] val mutable cx : float
    [<DefaultValue(false)>] val mutable cy : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Track.jclinitDone then
            Track.jclinitDone <- true
            Track.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_Track()
    member this.jfields_Track() : unit =
        this.points <- (new ArrayList())
        ()
    
    member this.add(x: float, y: float) : unit =
        if not (this.points.isEmpty()) then
            this.length <- this.length + JMath.hypot((x - this.x), (y - this.y))
        this.x <- x
        this.y <- y
        ignore (this.points.add(([| x; y; this.length |] : float[])))
        ()
    
    member this.cubic(a: float, b: float, c: float, d: float, e: float, f: float) : unit =
        let mutable startX : float = this.x
        let mutable startY : float = this.y
        let mutable i : int = 1
        while i <= 48 do
            let mutable t : float = (float (i)) / 48.0
            let mutable u : float = (1.0) - t
            this.add(((((((u * u) * u) * startX) + (((((3.0) * u) * u) * t) * a)) + (((((3.0) * u) * t) * t) * c)) + (((t * t) * t) * e)), ((((((u * u) * u) * startY) + (((((3.0) * u) * u) * t) * b)) + (((((3.0) * u) * t) * t) * d)) + (((t * t) * t) * f)))
            i <- i + 1
        this.cx <- c
        this.cy <- d
    
    member this.parse(svg: string) : unit =
        let mutable jflow = 0
        let mutable index : int = 0
        let mutable mode : char = 'M'
        let mutable values : float[] = (Array.zeroCreate<float> (6))
        let mutable count : int = 0
        while jflow = 0 && (index < JString.length(svg)) do
            let mutable first : char = JString.charAt(svg, index)
            if Character.isWhitespace(first) || ((int (first)) = int (',')) then
                index <- index + 1
                jflow <- 200002
            if jflow = 0 then
                if Character.isLetter(first) then
                    mode <- first
                    index <- index + 1
                    if ((int (mode)) = int ('z')) || ((int (mode)) = int ('Z')) then
                        this.add(((box (this.points.get(0)) :?> float[])).[0], ((box (this.points.get(0)) :?> float[])).[1])
                    jflow <- 200002
                if jflow = 0 then
                    let mutable start : int = index
                    if ((int (first)) = int ('-')) || ((int (first)) = int ('+')) then
                        index <- index + 1
                    while (index < JString.length(svg)) && Character.isDigit(JString.charAt(svg, index)) do
                        index <- index + 1
                    if (index < JString.length(svg)) && ((int (JString.charAt(svg, index))) = int ('.')) then
                        index <- index + 1
                        while (index < JString.length(svg)) && Character.isDigit(JString.charAt(svg, index)) do
                            index <- index + 1
                    let mutable base_ : float = (if Character.isLowerCase(mode) then ((if (count % 2) = 0 then this.x else this.y)) else 0.0)
                    values.[(let jt = count in count <- count + 1; jt)] <- base_ + Double.parseDouble(JString.substring(svg, start, index))
                    let jsw5 = Character.toUpperCase(mode)
                    let mutable jfall5 = false
                    if jflow = 0 && (jfall5 || jsw5 = 'M' || jsw5 = 'L') then
                        if count = 2 then
                            this.add(values.[0], values.[1])
                            count <- 0
                        jflow <- 100005
                        jfall5 <- true
                    if jflow = 0 && (jfall5 || jsw5 = 'C') then
                        if count = 6 then
                            this.cubic(values.[0], values.[1], values.[2], values.[3], values.[4], values.[5])
                            count <- 0
                        jflow <- 100005
                        jfall5 <- true
                    if jflow = 0 && (jfall5 || jsw5 = 'S') then
                        if count = 4 then
                            this.cubic((((2.0) * this.x) - this.cx), (((2.0) * this.y) - this.cy), values.[0], values.[1], values.[2], values.[3])
                            count <- 0
                        jflow <- 100005
                        jfall5 <- true
                    if jflow = 0 && (jfall5 || not (false || jsw5 = 'M' || jsw5 = 'L' || jsw5 = 'C' || jsw5 = 'S')) then
                        raise ((new JIllegalArgumentException((JR.nn("Unsupported SVG command ") + JR.str(mode)))))
                        jfall5 <- true
                    if jflow = 100005 then jflow <- 0
            if jflow = 200002 then jflow <- 0
        if jflow = 100002 then jflow <- 0
        if jflow = 0 then
            if (count <> 0) || (this.length = (0.0)) then
                raise ((new JIllegalArgumentException("Incomplete SVG path")))


[<AllowNullLiteral>]
type GDCurvePath_Motion =
    [<DefaultValue(false)>] val mutable track : Track
    [<DefaultValue(false)>] val mutable x : float
    [<DefaultValue(false)>] val mutable y : float
    [<DefaultValue(false)>] val mutable repeat : bool
    [<DefaultValue(false)>] val mutable speed : float
    [<DefaultValue(false)>] val mutable target : float
    [<DefaultValue(false)>] val mutable acceleration : float
    [<DefaultValue(false)>] val mutable offset : float
    [<DefaultValue(false)>] val mutable angle : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDCurvePath_Motion.jclinitDone then
            GDCurvePath_Motion.jclinitDone <- true
            GDCurvePath_Motion.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (track: Track, layer: GDGameLayer, repeat: bool) as this =
        {  }
        then
            this.jctor1(track, layer, repeat)
    member this.jctor1(track: Track, layer: GDGameLayer, repeat: bool) : unit =
        this.track <- track
        this.x <- (float (layer.getXP())) - ((box (track.points.get(0)) :?> float[])).[0]
        this.y <- (float (layer.getYP())) - ((box (track.points.get(0)) :?> float[])).[1]
        this.repeat <- repeat
        ()


