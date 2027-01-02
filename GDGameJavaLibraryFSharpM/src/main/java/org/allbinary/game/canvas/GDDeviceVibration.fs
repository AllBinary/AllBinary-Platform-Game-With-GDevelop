namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDDeviceVibration =
    [<DefaultValue(false)>] val mutable pattern : int[]
    [<DefaultValue(false)>] val mutable index : int
    [<DefaultValue(false)>] val mutable remaining : int
    [<DefaultValue(false)>] val mutable pulseCount_jfield : int
    [<DefaultValue(false)>] val mutable lastPulse_jfield : int
    [<DefaultValue(false)>] static val mutable private jcell_output : GDDeviceVibration_Output
    static member output with get() : GDDeviceVibration_Output = (GDDeviceVibration.jclinit(); GDDeviceVibration.jcell_output) and set (jvalue: GDDeviceVibration_Output) = (GDDeviceVibration.jclinit(); GDDeviceVibration.jcell_output <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_platformInstalled : bool
    static member platformInstalled with get() : bool = (GDDeviceVibration.jclinit(); GDDeviceVibration.jcell_platformInstalled) and set (jvalue: bool) = (GDDeviceVibration.jclinit(); GDDeviceVibration.jcell_platformInstalled <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : int[]
    static member EMPTY with get() : int[] = (GDDeviceVibration.jclinit(); GDDeviceVibration.jcell_EMPTY) and set (jvalue: int[]) = (GDDeviceVibration.jclinit(); GDDeviceVibration.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDDeviceVibration.jclinitDone then GDDeviceVibration.jclinitRun()
    static member private jclinitRun() : unit =
        GDDeviceVibration.jclinitDone <- true
        try GDDeviceVibration.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDDeviceVibration.jcell_output <- (new GDDeviceVibration_Output())
        GDDeviceVibration.jcell_EMPTY <- (Array.zeroCreate<int> (0))
        ()
    new () as this =
        GDDeviceVibration.jclinit()
        {  }
        then
            this.jfields_GDDeviceVibration()
    member this.jfields_GDDeviceVibration() : unit =
        this.pattern <- GDDeviceVibration.EMPTY
        ()
    
    static member installPlatform(output: GDDeviceVibration_Output) : unit =
        GDDeviceVibration.jclinit()
        GDDeviceVibration.output <- output
        GDDeviceVibration.platformInstalled <- true
    
    static member installDisplay(output: GDDeviceVibration_Output) : unit =
        GDDeviceVibration.jclinit()
        if not (GDDeviceVibration.platformInstalled) then
            GDDeviceVibration.output <- output
    
    member this.pulseCount() : int =
        this.pulseCount_jfield
    
    member this.lastPulse() : int =
        this.lastPulse_jfield
    
    member this.active() : bool =
        this.index < this.pattern.Length
    
    member this.stop() : unit =
        if this.active() then
            GDDeviceVibration.output.vibrate(0)
        this.pattern <- GDDeviceVibration.EMPTY
        this.index <- 0
        this.remaining <- 0
    
    member this.start(duration: int) : unit =
        this.stop()
        if duration > 0 then
            this.play(([| duration |] : int[]))
    
    member this.startPattern(text: string) : unit =
        let mutable jflow = 0
        let mutable parts : string[] = JString.split(text, ",", -1)
        let mutable values : int[] = (Array.zeroCreate<int> (parts.Length))
        let mutable i : int = 0
        while jflow = 0 && (i < parts.Length) do
            try
                values.[i] <- JMath.max(0, Integer.parseInt(JString.trim(parts.[i])))
            with jex ->
                match JR.throwable(jex) with
                | :? JNumberFormatException as invalid ->
                    jflow <- 1
                | _ -> reraise ()
            if jflow = 200001 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            this.stop()
            this.play(values)
        ()
    
    member this.play(values: int[]) : unit =
        this.pattern <- values
        this.remaining <- values.[0]
        this.advance(0L, true)
        ()
    
    member this.advance(elapsed: int64) : unit =
        if elapsed > (0L) then
            this.advance(elapsed, false)
    
    member this.advance(elapsed: int64, starting: bool) : unit =
        let mutable jflow = 0
        if not (this.active()) then
            jflow <- 1
        if jflow = 0 then
            let mutable previous : int = this.index
            let mutable delta : int64 = JMath.max(0L, elapsed)
            while this.active() && (delta >= (int64 (this.remaining))) do
                delta <- delta - int64 (this.remaining)
                this.index <- this.index + 1
                if this.active() then
                    this.remaining <- this.pattern.[this.index]
            if not (this.active()) then
                jflow <- 1
            if jflow = 0 then
                this.remaining <- this.remaining - int (delta)
                if ((this.index &&& 1) = 0) && ((previous <> this.index) || starting) then
                    this.pulseCount_jfield <- this.pulseCount_jfield + 1
                    this.lastPulse_jfield <- this.pattern.[this.index]
                    GDDeviceVibration.output.vibrate(this.remaining)


[<AllowNullLiteral>]
type GDDeviceVibration_Output =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDDeviceVibration_Output.jclinitDone then
            GDDeviceVibration_Output.jclinitDone <- true
            GDDeviceVibration_Output.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }
    
    abstract vibrate : milliseconds: int -> unit
    default this.vibrate(milliseconds: int) : unit =
        ()


