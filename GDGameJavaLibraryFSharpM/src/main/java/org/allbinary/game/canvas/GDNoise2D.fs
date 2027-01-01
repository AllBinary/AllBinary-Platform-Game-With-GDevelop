namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDNoise2D =
    [<DefaultValue(false)>] val mutable permutation : int[]
    [<DefaultValue(false)>] val mutable seed_jfield : int
    [<DefaultValue(false)>] static val mutable private jcell_SKEW : float
    static member SKEW with get() : float = (GDNoise2D.jclinit(); GDNoise2D.jcell_SKEW) and set (jvalue: float) = (GDNoise2D.jclinit(); GDNoise2D.jcell_SKEW <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_UNSKEW : float
    static member UNSKEW with get() : float = (GDNoise2D.jclinit(); GDNoise2D.jcell_UNSKEW) and set (jvalue: float) = (GDNoise2D.jclinit(); GDNoise2D.jcell_UNSKEW <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_X : int[]
    static member X with get() : int[] = (GDNoise2D.jclinit(); GDNoise2D.jcell_X) and set (jvalue: int[]) = (GDNoise2D.jclinit(); GDNoise2D.jcell_X <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_Y : int[]
    static member Y with get() : int[] = (GDNoise2D.jclinit(); GDNoise2D.jcell_Y) and set (jvalue: int[]) = (GDNoise2D.jclinit(); GDNoise2D.jcell_Y <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDNoise2D.jclinitDone then GDNoise2D.jclinitRun()
    static member private jclinitRun() : unit =
        GDNoise2D.jclinitDone <- true
        try GDNoise2D.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDNoise2D.jcell_SKEW <- (JMath.sqrt(float (3)) - float (1.0)) / float (2.0)
        GDNoise2D.jcell_UNSKEW <- (float (3.0) - JMath.sqrt(float (3))) / float (6.0)
        GDNoise2D.jcell_X <- ([| 1; -1; 1; -1; 1; -1; 1; -1; 0; 0; 0; 0 |] : int[])
        GDNoise2D.jcell_Y <- ([| 1; 1; -1; -1; 0; 0; 0; 0; 1; -1; 1; -1 |] : int[])
        ()
    member this.jfields_GDNoise2D() : unit =
        this.permutation <- (Array.zeroCreate<int> (256))
        ()
    
    new () as this =
        GDNoise2D.jclinit()
        {  }
        then
            this.jfields_GDNoise2D()
            this.jctor1()
    member this.jctor1() : unit =
        this.setSeed(0)
        ()
    
    member this.seed() : int =
        this.seed_jfield
    
    member this.setSeed(seed: int) : unit =
        this.seed_jfield <- seed
        let mutable random : Random = (new Random(int64 (seed)))
        let mutable i : int = 0
        while i < this.permutation.Length do
            let mutable j : int = random.nextInt((i + 1))
            this.permutation.[i] <- this.permutation.[j]
            this.permutation.[j] <- i
            i <- i + 1
    
    member this.contribution(i: int, j: int, x: float, y: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable weight : float = (0.5 - (x * x)) - (y * y)
        if weight <= float (0.0) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            let mutable gradient : int = JR.irem(this.permutation.[(i + this.permutation.[j &&& 255]) &&& 255], GDNoise2D.X.Length)
            let mutable square : float = weight * weight
            jret <- (square * square) * ((x * float (float (GDNoise2D.X.[gradient]))) + (y * float (float (GDNoise2D.Y.[gradient]))))
            jflow <- 1
        jret
    
    member this.value(x: float, y: float) : float =
        let mutable skew : float = (x + y) * GDNoise2D.SKEW
        let mutable i : int = JR.d2i(float (JMath.floor((x + skew))))
        let mutable j : int = JR.d2i(float (JMath.floor((y + skew))))
        let mutable unskew : float = float (float ((i + j))) * GDNoise2D.UNSKEW
        let mutable a : float = (x - float (float (i))) + unskew
        let mutable b : float = (y - float (float (j))) + unskew
        let mutable stepX : int = (if a > b then 1 else 0)
        let mutable stepY : int = 1 - stepX
        let mutable far : float = (float (2.0) * GDNoise2D.UNSKEW) - float (1.0)
        let mutable total : float = (this.contribution(i, j, a, b) + this.contribution((i + stepX), (j + stepY), ((a - float (float (stepX))) + GDNoise2D.UNSKEW), ((b - float (float (stepY))) + GDNoise2D.UNSKEW))) + this.contribution((i + 1), (j + 1), (a + far), (b + far))
        JMath.max(-1.0, JMath.min(1.0, (float (70.0) * total)))


