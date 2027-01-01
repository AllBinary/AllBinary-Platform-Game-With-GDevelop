namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDParticleEmitter =
    [<DefaultValue(false)>] val mutable particles : Particle[]
    [<DefaultValue(false)>] val mutable random : Random
    [<DefaultValue(false)>] val mutable count : int
    [<DefaultValue(false)>] val mutable remaining : int
    [<DefaultValue(false)>] val mutable credit : float
    [<DefaultValue(false)>] val mutable flow : float
    [<DefaultValue(false)>] val mutable autoDestroy : bool
    [<DefaultValue(false)>] val mutable radius : float
    [<DefaultValue(false)>] val mutable angle : float
    [<DefaultValue(false)>] val mutable arc : float
    [<DefaultValue(false)>] val mutable force : float
    [<DefaultValue(false)>] val mutable forceRange : float
    [<DefaultValue(false)>] val mutable lifetime : float
    [<DefaultValue(false)>] val mutable lifeRange : float
    [<DefaultValue(false)>] val mutable gravityX : float
    [<DefaultValue(false)>] val mutable gravityY : float
    [<DefaultValue(false)>] val mutable start : int[]
    [<DefaultValue(false)>] val mutable end_ : int[]
    [<DefaultValue(false)>] val mutable additive : bool
    [<DefaultValue(false)>] val mutable line : bool
    [<DefaultValue(false)>] val mutable width : float
    [<DefaultValue(false)>] val mutable height : float
    [<DefaultValue(false)>] val mutable initialSize : float
    [<DefaultValue(false)>] val mutable sizeChange : float
    [<DefaultValue(false)>] val mutable texture : int[]
    [<DefaultValue(false)>] val mutable textureWidth : int
    [<DefaultValue(false)>] val mutable textureHeight : int
    [<DefaultValue(false)>] val mutable pixels : int[]
    [<DefaultValue(false)>] val mutable disk : bool
    [<DefaultValue(false)>] val mutable minSpin : float
    [<DefaultValue(false)>] val mutable spinRange : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDParticleEmitter.jclinitDone then
            GDParticleEmitter.jclinitDone <- true
            GDParticleEmitter.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDParticleEmitter() : unit =
        this.random <- (new Random())
        this.texture <- ([| -1 |] : int[])
        this.textureWidth <- 1
        this.textureHeight <- 1
        this.pixels <- (Array.zeroCreate<int> (0))
        ()
    
    new (capacity: int, tank: int, flow: float, autoDestroy: bool, radius: float, fromAngle: float, toAngle: float, minForce: float, maxForce: float, minLife: float, maxLife: float, gravityX: float, gravityY: float, start: int[], end_: int[], additive: bool, line: bool, width: float, height: float, initialSize: float, finalSize: float, resource: string) as this =
        {  }
        then
            this.jfields_GDParticleEmitter()
            this.jctor1(capacity, tank, flow, autoDestroy, radius, fromAngle, toAngle, minForce, maxForce, minLife, maxLife, gravityX, gravityY, start, end_, additive, line, width, height, initialSize, finalSize, resource)
    member this.jctor1(capacity: int, tank: int, flow: float, autoDestroy: bool, radius: float, fromAngle: float, toAngle: float, minForce: float, maxForce: float, minLife: float, maxLife: float, gravityX: float, gravityY: float, start: int[], end_: int[], additive: bool, line: bool, width: float, height: float, initialSize: float, finalSize: float, resource: string) : unit =
        this.particles <- (Array.zeroCreate<Particle> (JMath.max(1, capacity)))
        this.flow <- flow
        this.autoDestroy <- autoDestroy
        this.radius <- radius
        this.angle <- fromAngle
        this.arc <- toAngle - fromAngle
        this.force <- minForce
        this.forceRange <- maxForce - minForce
        this.lifetime <- minLife
        this.lifeRange <- maxLife - minLife
        this.gravityX <- gravityX
        this.gravityY <- gravityY
        this.start <- start
        this.end_ <- end_
        this.additive <- additive
        this.line <- line
        this.width <- width
        this.height <- height
        this.initialSize <- initialSize * 0.01
        this.sizeChange <- (finalSize - initialSize) * 0.01
        if (not (line)) && (not (JString.isEmpty(resource))) then
            let mutable image : Image = GDWorldImage.load(resource)
            this.textureWidth <- image.getWidth()
            this.textureHeight <- image.getHeight()
            this.texture <- (Array.zeroCreate<int> (this.textureWidth * this.textureHeight))
            image.getRGB(this.texture, 0, this.textureWidth, 0, 0, this.textureWidth, this.textureHeight)
        this.remaining <- tank
        ()
    
    member this.configureRendering(disk: bool, minSpin: float, maxSpin: float) : unit =
        this.disk <- disk
        this.minSpin <- JMath.toRadians(minSpin)
        this.spinRange <- JMath.toRadians((maxSpin - minSpin))
    
    member this.size() : int =
        this.count
    
    member this.emit() : unit =
        if (JR.same(this.particles.[this.count], null)) then
            this.particles.[this.count] <- (new Particle())
        let mutable particle : Particle = this.particles.[(let jt = this.count in this.count <- this.count + 1; jt)]
        let mutable direction : float = JMath.toRadians((this.angle + (this.arc * this.random.nextDouble())))
        let mutable speed : float = this.force + (this.forceRange * this.random.nextDouble())
        let mutable distance : float = this.radius * JMath.sqrt(this.random.nextDouble())
        let mutable bearing : float = (this.random.nextDouble() * float (2.0)) * JMath.PI
        particle.x <- distance * JMath.cos(bearing)
        particle.y <- distance * JMath.sin(bearing)
        particle.vx <- speed * JMath.cos(direction)
        particle.vy <- speed * JMath.sin(direction)
        particle.age <- 0.0
        particle.spin <- this.minSpin + (this.spinRange * this.random.nextDouble())
        particle.bearing <- direction
        particle.life <- JMath.max(0.001, (this.lifetime + (this.lifeRange * this.random.nextDouble())))
        if this.remaining > 0 then
            this.remaining <- this.remaining - 1
    
    member this.step(elapsed: int64) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable seconds : float = float (float (elapsed)) * 0.001
        let mutable i : int = this.count - 1
        while jflow = 0 && (i >= 0) do
            let mutable particle : Particle = this.particles.[i]
            particle.age <- particle.age + seconds
            if particle.age >= particle.life then
                this.particles.[i] <- this.particles.[(this.count <- this.count - 1; this.count)]
                this.particles.[this.count] <- particle
                jflow <- 200001
            if jflow = 0 then
                particle.x <- particle.x + ((particle.vx + ((this.gravityX * seconds) * 0.5)) * seconds)
                particle.y <- particle.y + ((particle.vy + ((this.gravityY * seconds) * 0.5)) * seconds)
                particle.vx <- particle.vx + (this.gravityX * seconds)
                particle.vy <- particle.vy + (this.gravityY * seconds)
            if jflow = 200001 then jflow <- 0
            if jflow = 0 then i <- i - 1
        if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            this.credit <- this.credit + ((if this.flow < float (0.0) then this.particles.Length else this.flow * seconds))
            let mutable requested : int = JR.d2i(float (this.credit))
            this.credit <- this.credit - float (requested)
            let mutable i : int = 0
            while ((i < requested) && (this.remaining <> 0)) && (this.count < this.particles.Length) do
                this.emit()
                i <- i + 1
            jret <- (this.autoDestroy && (this.remaining = 0)) && (this.count = 0)
            jflow <- 1
        jret
    
    member this.channel(index: int, t: float) : int =
        JMath.max(0, JMath.min(255, JR.d2i(float ((float (float (this.start.[index])) + (float (float ((this.end_.[index] - this.start.[index]))) * t))))))
    
    member this.blend(index: int, alpha: int, red: int, green: int, blue: int) : unit =
        let mutable jflow = 0
        if alpha = 0 then
            jflow <- 1
        if jflow = 0 then
            let mutable previous : int = this.pixels.[index]
            let mutable weight : int = (if this.additive then 255 else 255 - alpha)
            let mutable a : int = JMath.min(255, (alpha + (((int (uint32 (previous) >>> 24)) * weight) / 255)))
            let mutable r : int = JMath.min(255, (((red * alpha) + (((int (uint32 (previous) >>> 16)) &&& 255) * weight)) / 255))
            let mutable g : int = JMath.min(255, (((green * alpha) + (((int (uint32 (previous) >>> 8)) &&& 255) * weight)) / 255))
            let mutable b : int = JMath.min(255, (((blue * alpha) + ((previous &&& 255) * weight)) / 255))
            this.pixels.[index] <- (((a <<< 24) ||| (r <<< 16)) ||| (g <<< 8)) ||| b
    
    member this.paint(graphics: Graphics, x: int, y: int) : unit =
        let mutable jflow = 0
        if this.count = 0 then
            jflow <- 1
        if jflow = 0 then
            let mutable left : int = Integer.MAX_VALUE
            let mutable top : int = Integer.MAX_VALUE
            let mutable right : int = Integer.MIN_VALUE
            let mutable bottom : int = Integer.MIN_VALUE
            let mutable pad : int = 2 + JR.d2i(float (JMath.ceil(((this.width + this.height) * JMath.max(this.initialSize, (this.initialSize + this.sizeChange))))))
            let mutable i : int = 0
            while i < this.count do
                let mutable p : Particle = this.particles.[i]
                left <- JMath.min(left, (JR.d2i(float (p.x)) - pad))
                right <- JMath.max(right, (JR.d2i(float (p.x)) + pad))
                top <- JMath.min(top, (JR.d2i(float (p.y)) - pad))
                bottom <- JMath.max(bottom, (JR.d2i(float (p.y)) + pad))
                i <- i + 1
            left <- JMath.max(left, (graphics.getClipX() - x))
            top <- JMath.max(top, (graphics.getClipY() - y))
            right <- JMath.min(right, ((graphics.getClipX() + graphics.getClipWidth()) - x))
            bottom <- JMath.min(bottom, ((graphics.getClipY() + graphics.getClipHeight()) - y))
            let mutable stride : int = right - left
            let mutable rows : int = bottom - top
            if (stride <= 0) || (rows <= 0) then
                jflow <- 1
            if jflow = 0 then
                let mutable length : int = stride * rows
                if this.pixels.Length < length then
                    this.pixels <- (Array.zeroCreate<int> (length + (length / 4)))
                ignore (Arrays.fill(this.pixels, 0, length, 0))
                let mutable i : int = 0
                while jflow = 0 && (i < this.count) do
                    let mutable p : Particle = this.particles.[i]
                    let mutable t : float = p.age / p.life
                    let mutable alpha : int = this.channel(3, t)
                    let mutable red : int = this.channel(0, t)
                    let mutable green : int = this.channel(1, t)
                    let mutable blue : int = this.channel(2, t)
                    let mutable scale : float = this.initialSize + (t * this.sizeChange)
                    let mutable w : int = JMath.max(1, int (JMath.round((this.width * scale))))
                    let mutable h : int = JMath.max(1, int (JMath.round((this.height * scale))))
                    let mutable cx : int = int (JMath.round(p.x)) - left
                    let mutable cy : int = int (JMath.round(p.y)) - top
                    if this.disk then
                        let mutable dy : int = JMath.max(-(w), -(cy))
                        while dy <= float (float (JMath.min(w, ((rows - 1) - cy)))) do
                            let mutable extent : int = JR.d2i(float (JMath.sqrt(((float (w) * float (float (w))) - (dy * dy)))))
                            let mutable dx : int = JMath.max(-(extent), -(cx))
                            while dx <= float (float (JMath.min(extent, ((stride - 1) - cx)))) do
                                this.blend(((((float (float (cy)) + dy) * float (float (stride))) + float (float (cx))) + dx), alpha, red, green, blue)
                                dx <- dx + 1
                            dy <- dy + 1
                    elif this.line then
                        let mutable direction : float = (if (p.spin = float (0.0)) && ((p.vx <> float (0.0)) || (p.vy <> float (0.0))) then JMath.atan2(p.vy, p.vx) else p.bearing + (p.age * p.spin))
                        let mutable cos : float = JMath.cos(direction)
                        let mutable sin : float = JMath.sin(direction)
                        let mutable j : int = (-(w)) / 2
                        while j < (w - (w / 2)) do
                            let mutable k : int = (-(h)) / 2
                            while k < (h - (h / 2)) do
                                let mutable px : int = cx + int (JMath.round(((cos * float (float (j))) - (sin * float (float (k))))))
                                let mutable py : int = cy + int (JMath.round(((sin * float (float (j))) + (cos * float (float (k))))))
                                if (((px >= 0) && (py >= 0)) && (px < stride)) && (py < rows) then
                                    this.blend(((py * stride) + px), alpha, red, green, blue)
                                k <- k + 1
                            j <- j + 1
                    elif p.spin <> float (0.0) then
                        let mutable cos : float = JMath.cos((p.age * p.spin))
                        let mutable sin : float = JMath.sin((p.age * p.spin))
                        let mutable radius : int = JR.d2i(float (JMath.ceil(float (JMath.hypot(float (w), float (h)) / 2))))
                        let mutable py : int = JMath.max(0, (cy - radius))
                        while jflow = 0 && (py < JMath.min(rows, (cy + radius))) do
                            let mutable px : int = JMath.max(0, (cx - radius))
                            while jflow = 0 && (px < JMath.min(stride, (cx + radius))) do
                                let mutable dx : float = float (float (px - cx)) + 0.5
                                let mutable dy : float = float (float (py - cy)) + 0.5
                                let mutable sx : int = JR.d2i(float (JMath.floor(((0.5 + (((dx * cos) + (dy * sin)) / float (float (w)))) * float (float (this.textureWidth))))))
                                let mutable sy : int = JR.d2i(float (JMath.floor(((0.5 + (((dy * cos) - (dx * sin)) / float (float (h)))) * float (float (this.textureHeight))))))
                                if (((sx < 0) || (sy < 0)) || (sx >= this.textureWidth)) || (sy >= this.textureHeight) then
                                    jflow <- 200008
                                if jflow = 0 then
                                    let mutable sample : int = this.texture.[(sy * this.textureWidth) + sx]
                                    this.blend(((py * stride) + px), ((alpha * (int (uint32 (sample) >>> 24))) / 255), ((red * ((int (uint32 (sample) >>> 16)) &&& 255)) / 255), ((green * ((int (uint32 (sample) >>> 8)) &&& 255)) / 255), ((blue * (sample &&& 255)) / 255))
                                if jflow = 200008 then jflow <- 0
                                if jflow = 0 then px <- px + 1
                            if jflow = 100008 then jflow <- 0
                            if jflow = 200007 then jflow <- 0
                            if jflow = 0 then py <- py + 1
                        if jflow = 100007 then jflow <- 0
                    else
                        let mutable ox : int = cx - (w / 2)
                        let mutable oy : int = cy - (h / 2)
                        let mutable py : int = JMath.max(0, oy)
                        while py < JMath.min(rows, (oy + h)) do
                            let mutable sy : int = JR.idiv(((py - oy) * this.textureHeight), h)
                            let mutable px : int = JMath.max(0, ox)
                            while px < JMath.min(stride, (ox + w)) do
                                let mutable sample : int = this.texture.[(sy * this.textureWidth) + (JR.idiv(((px - ox) * this.textureWidth), w))]
                                this.blend(((py * stride) + px), ((alpha * (int (uint32 (sample) >>> 24))) / 255), ((red * ((int (uint32 (sample) >>> 16)) &&& 255)) / 255), ((green * ((int (uint32 (sample) >>> 8)) &&& 255)) / 255), ((blue * (sample &&& 255)) / 255))
                                px <- px + 1
                            py <- py + 1
                    if jflow = 200004 then jflow <- 0
                    if jflow = 0 then i <- i + 1
                if jflow = 100004 then jflow <- 0
                if jflow = 0 then
                    let mutable i : int = 0
                    while i < length do
                        let mutable pixel : int = this.pixels.[i]
                        let mutable alpha : int = int (uint32 (pixel) >>> 24)
                        if (alpha > 0) && (alpha < 255) then
                            this.pixels.[i] <- (((alpha <<< 24) ||| ((JR.idiv((((int (uint32 (pixel) >>> 16)) &&& 255) * 255), alpha)) <<< 16)) ||| ((JR.idiv((((int (uint32 (pixel) >>> 8)) &&& 255) * 255), alpha)) <<< 8)) ||| (JR.idiv(((pixel &&& 255) * 255), alpha))
                        i <- i + 1
                    graphics.drawRGB(this.pixels, 0, stride, (x + left), (y + top), stride, rows, true)
        ()


[<AllowNullLiteral>]
type Particle =
    [<DefaultValue(false)>] val mutable x : float
    [<DefaultValue(false)>] val mutable y : float
    [<DefaultValue(false)>] val mutable vx : float
    [<DefaultValue(false)>] val mutable vy : float
    [<DefaultValue(false)>] val mutable age : float
    [<DefaultValue(false)>] val mutable life : float
    [<DefaultValue(false)>] val mutable spin : float
    [<DefaultValue(false)>] val mutable bearing : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Particle.jclinitDone then
            Particle.jclinitDone <- true
            Particle.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }


