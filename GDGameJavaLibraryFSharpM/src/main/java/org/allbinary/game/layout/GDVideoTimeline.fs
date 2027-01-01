namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDVideoTimeline =
    [<DefaultValue(false)>] val mutable frames : int
    [<DefaultValue(false)>] val mutable stripSize : int
    [<DefaultValue(false)>] val mutable rate : float
    [<DefaultValue(false)>] val mutable time_jfield : float
    [<DefaultValue(false)>] val mutable playing_jfield : bool
    [<DefaultValue(false)>] val mutable loop_jfield : bool
    [<DefaultValue(false)>] val mutable muted_jfield : bool
    [<DefaultValue(false)>] val mutable toggleHeld : bool
    [<DefaultValue(false)>] val mutable playingAtToggle : bool
    [<DefaultValue(false)>] val mutable volume_jfield : float
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDVideoTimeline
    static member EMPTY with get() : GDVideoTimeline = (GDVideoTimeline.jclinit(); GDVideoTimeline.jcell_EMPTY) and set (jvalue: GDVideoTimeline) = (GDVideoTimeline.jclinit(); GDVideoTimeline.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDVideoTimeline.jclinitDone then GDVideoTimeline.jclinitRun()
    static member private jclinitRun() : unit =
        GDVideoTimeline.jclinitDone <- true
        try GDVideoTimeline.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDVideoTimeline.jcell_EMPTY <- (new GDVideoTimeline(0, 1, 1.0, false, 0.0))
        ()
    
    new (frames: int, stripSize: int, rate: float, loop: bool, volume: float) as this =
        GDVideoTimeline.jclinit()
        {  }
        then
            this.jctor1(frames, stripSize, rate, loop, volume)
    member this.jctor1(frames: int, stripSize: int, rate: float, loop: bool, volume: float) : unit =
        if ((frames < 0) || (stripSize < 1)) || (not ((rate > float (0.0)))) then
            raise ((new JIllegalArgumentException("Invalid video dimensions")))
        this.frames <- frames
        this.stripSize <- stripSize
        this.rate <- rate
        this.loop_jfield <- loop
        this.volume_jfield <- JMath.max(0.0, JMath.min(100.0, volume))
        ()
    
    member this.toggleRequested(down: bool) : bool =
        let mutable edge : bool = (down && (not (this.toggleHeld))) && (this.frames > 0)
        if edge then
            this.playingAtToggle <- this.playing_jfield
        this.toggleHeld <- down && (this.frames > 0)
        edge
    
    member this.play() : unit =
        let mutable jflow = 0
        if this.frames = 0 then
            jflow <- 1
        if jflow = 0 then
            if this.time_jfield >= this.duration() then
                this.time_jfield <- 0.0
            this.playing_jfield <- true
    
    member this.pause() : unit =
        this.playing_jfield <- false
    
    member this.playing() : bool =
        this.playing_jfield
    
    member this.wasPlaying() : bool =
        this.playingAtToggle
    
    member this.looping() : bool =
        this.loop_jfield
    
    member this.muted() : bool =
        this.muted_jfield
    
    member this.loop(enabled: bool) : unit =
        if this.frames > 0 then
            this.loop_jfield <- enabled
    
    member this.mute(enabled: bool) : unit =
        if this.frames > 0 then
            this.muted_jfield <- enabled
    
    member this.volume(value: float) : unit =
        if this.frames > 0 then
            this.volume_jfield <- JMath.max(0.0, JMath.min(100.0, value))
    
    member this.volume() : float =
        this.volume_jfield
    
    member this.duration() : float =
        float (float (this.frames)) / this.rate
    
    member this.time() : float =
        this.time_jfield
    
    member this.seek(seconds: float) : unit =
        if (this.frames > 0) && (not (Double.isNaN_jstatic(seconds))) then
            this.time_jfield <- JMath.max(0.0, JMath.min(this.duration(), seconds))
    
    member this.advance(milliseconds: int64) : unit =
        let mutable jflow = 0
        if (not (this.playing_jfield)) || (milliseconds <= int64 (0L)) then
            jflow <- 1
        if jflow = 0 then
            this.time_jfield <- this.time_jfield + (float (float (milliseconds)) * 0.001)
            if this.time_jfield >= this.duration() then
                if this.loop_jfield then
                    this.time_jfield <- this.time_jfield % this.duration()
                else
                    this.time_jfield <- this.duration()
                    this.playing_jfield <- false
    
    member this.frame() : int =
        JMath.max(0, JMath.min((this.frames - 1), JR.d2i(float ((this.time_jfield * this.rate)))))
    
    member this.strip() : int =
        JR.idiv(this.frame(), this.stripSize)
    
    member this.offset() : int =
        JR.irem(this.frame(), this.stripSize)


