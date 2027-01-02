namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDRelativePointer =
    [<DefaultValue(false)>] val mutable active_jfield : bool
    [<DefaultValue(false)>] val mutable contact : bool
    [<DefaultValue(false)>] val mutable releaseWithContact : bool
    [<DefaultValue(false)>] val mutable contactId : int
    [<DefaultValue(false)>] val mutable x : int
    [<DefaultValue(false)>] val mutable y : int
    [<DefaultValue(false)>] val mutable sampled : bool
    [<DefaultValue(false)>] val mutable dx : float
    [<DefaultValue(false)>] val mutable dy : float
    [<DefaultValue(false)>] val mutable touchSpeed : float
    [<DefaultValue(false)>] static val mutable private jcell_DEFAULT_TOUCH_SPEED : float
    static member DEFAULT_TOUCH_SPEED with get() : float = (GDRelativePointer.jclinit(); GDRelativePointer.jcell_DEFAULT_TOUCH_SPEED) and set (jvalue: float) = (GDRelativePointer.jclinit(); GDRelativePointer.jcell_DEFAULT_TOUCH_SPEED <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDRelativePointer.jclinitDone then GDRelativePointer.jclinitRun()
    static member private jclinitRun() : unit =
        GDRelativePointer.jclinitDone <- true
        try GDRelativePointer.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDRelativePointer.jcell_DEFAULT_TOUCH_SPEED <- 2.0
        ()
    new () as this =
        GDRelativePointer.jclinit()
        {  }
        then
            this.jfields_GDRelativePointer()
    member this.jfields_GDRelativePointer() : unit =
        this.touchSpeed <- GDRelativePointer.DEFAULT_TOUCH_SPEED
        ()
    
    member this.active() : bool =
        this.active_jfield
    
    member this.request(mouseX: int, mouseY: int) : unit =
        let mutable jflow = 0
        if this.active_jfield then
            jflow <- 1
        if jflow = 0 then
            this.active_jfield <- true
            this.releaseWithContact <- this.contact
            if not (this.contact) then
                this.x <- mouseX
                this.y <- mouseY
            this.sampled <- true
            this.dx <- 0.0
            this.dy <- 0.0
    
    member this.exit() : unit =
        this.active_jfield <- false
        this.releaseWithContact <- false
        this.dx <- 0.0
        this.dy <- 0.0
    
    member this.reset() : unit =
        this.exit()
        this.contact <- false
        this.sampled <- false
        this.touchSpeed <- GDRelativePointer.DEFAULT_TOUCH_SPEED
    
    member this.pressed(id_: int, point: GPoint) : unit =
        let mutable jflow = 0
        if this.contact && (this.contactId <> id_) then
            jflow <- 1
        if jflow = 0 then
            this.contact <- true
            this.contactId <- id_
            this.x <- point.getX()
            this.y <- point.getY()
            this.sampled <- true
    
    member this.moved(id_: int, point: GPoint, ended: bool) : unit =
        let mutable jflow = 0
        if (not (this.contact)) || (id_ <> this.contactId) then
            jflow <- 1
        if jflow = 0 then
            if this.active_jfield then
                this.dx <- this.dx + ((float ((point.getX() - this.x))) * this.touchSpeed)
                this.dy <- this.dy + ((float ((point.getY() - this.y))) * this.touchSpeed)
            this.x <- point.getX()
            this.y <- point.getY()
            this.sampled <- true
            if ended then
                this.contact <- false
                if this.releaseWithContact then
                    this.exit()
    
    member this.hover(mouseX: int, mouseY: int) : unit =
        let mutable jflow = 0
        if ((not (this.active_jfield)) || this.contact) || this.sampled then
            jflow <- 1
        if jflow = 0 then
            this.dx <- this.dx + (float (mouseX - this.x))
            this.dy <- this.dy + (float (mouseY - this.y))
            this.x <- mouseX
            this.y <- mouseY
            this.sampled <- true
    
    member this.finishFrame() : unit =
        this.sampled <- false
        this.dx <- 0.0
        this.dy <- 0.0


