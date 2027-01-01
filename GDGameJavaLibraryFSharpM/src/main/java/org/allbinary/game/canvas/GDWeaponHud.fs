namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDWeaponHud =
    [<DefaultValue(false)>] val mutable slots : ArrayList
    [<DefaultValue(false)>] val mutable hotkeys : bool
    [<DefaultValue(false)>] val mutable width_jfield : int
    [<DefaultValue(false)>] val mutable height_jfield : int
    [<DefaultValue(false)>] val mutable bounds : int[]
    [<DefaultValue(false)>] val mutable selected_jfield : int
    [<DefaultValue(false)>] val mutable changedFrame : int64
    [<DefaultValue(false)>] val mutable lastInput : int64
    [<DefaultValue(false)>] val mutable flashUntil : int64
    [<DefaultValue(false)>] val mutable flashColor : int
    [<DefaultValue(false)>] val mutable remaining : float
    [<DefaultValue(false)>] val mutable duration : float
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDWeaponHud
    static member EMPTY with get() : GDWeaponHud = (GDWeaponHud.jclinit(); GDWeaponHud.jcell_EMPTY) and set (jvalue: GDWeaponHud) = (GDWeaponHud.jclinit(); GDWeaponHud.jcell_EMPTY <- jvalue)
    static member PANEL : int = 0x142231
    static member TEXT : int = 0xf3f6ff
    static member ACTIVE : int = 0x52dcff
    static member LOW : int = 0xff9455
    static member DISABLED : int = 0x405063
    static member FLASH_MILLIS : int = 120
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDWeaponHud.jclinitDone then GDWeaponHud.jclinitRun()
    static member private jclinitRun() : unit =
        GDWeaponHud.jclinitDone <- true
        try GDWeaponHud.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDWeaponHud.jcell_EMPTY <- (new GDWeaponHud(0, 0, false))
        ()
    member this.jfields_GDWeaponHud() : unit =
        this.slots <- (new ArrayList())
        this.bounds <- (Array.zeroCreate<int> (2))
        this.changedFrame <- int64 (-1)
        this.lastInput <- int64 (-1)
        ()
    
    new (width: int, height: int, hotkeys: bool) as this =
        GDWeaponHud.jclinit()
        {  }
        then
            this.jfields_GDWeaponHud()
            this.jctor1(width, height, hotkeys)
    member this.jctor1(width: int, height: int, hotkeys: bool) : unit =
        this.width_jfield <- width
        this.height_jfield <- height
        this.hotkeys <- hotkeys
        ()
    
    member this.setSlot(index: int, name: string, magazine: int, capacity: int, reserve: int, locked: bool) : unit =
        let mutable jflow = 0
        if (index < 1) || (index > 64) then
            jflow <- 1
        if jflow = 0 then
            while this.slots.size() < index do
                ignore (this.slots.add((new Slot())))
            let mutable slot : Slot = (box (this.slots.get((index - 1))) :?> Slot)
            slot.name <- name
            slot.locked <- locked
            GDWeaponHud.ammo_jstatic(slot, magazine, capacity, reserve)
            if (this.selected_jfield = 0) && (not (locked)) then
                this.selected_jfield <- index
            this.bounds <- (Array.zeroCreate<int> (2 + (this.slots.size() * 4)))
            let mutable step : int = JR.idiv(this.width_jfield, this.slots.size())
            let mutable i : int = 0
            while i < this.slots.size() do
                let mutable at : int = 2 + (4 * i)
                this.bounds.[at] <- step * i
                this.bounds.[at + 1] <- (this.height_jfield * 2) / 3
                this.bounds.[at + 2] <- step - 2
                this.bounds.[at + 3] <- this.height_jfield / 3
                i <- i + 1
    
    static member ammo_jstatic(slot: Slot, magazine: int, capacity: int, reserve: int) : unit =
        slot.capacity_jfield <- JMath.max(1, capacity)
        slot.magazine <- JMath.min(slot.capacity_jfield, magazine)
        slot.reserve <- reserve
    
    member this.select_(index: int, frame: int64) : unit =
        let mutable jflow = 0
        if (((index < 1) || (index > this.slots.size())) || (this.selected_jfield = index)) || this.slots.get((index - 1)).locked then
            jflow <- 1
        if jflow = 0 then
            this.selected_jfield <- index
            this.changedFrame <- frame
    
    member this.selected() : int =
        this.selected_jfield
    
    member this.changed(state: GDInstructionState, layer: GDGameLayer) : bool =
        let mutable frame : int64 = state.frameIndex()
        if (this.lastInput <> frame) && state.layerVisible(layer.gdObject.gdLayerName) then
            this.lastInput <- frame
            let mutable hit : int = state.titleHit(layer, this.bounds)
            if hit >= 0 then
                this.select_((hit + 1), frame)
            elif this.hotkeys then
                if state.justPressed("q") && (not (this.slots.isEmpty())) then
                    this.select_(((JR.irem(this.selected_jfield, this.slots.size())) + 1), frame)
                let mutable i : int = 1
                while i <= this.slots.size() do
                    if state.justPressed((JR.nn("Num") + JR.str(i))) then
                        this.select_(i, frame)
                    i <- i + 1
        this.changedFrame = frame
    
    member this.ammo(magazine: int, capacity: int, reserve: int) : unit =
        if this.selected_jfield > 0 then
            GDWeaponHud.ammo_jstatic(this.slots.get((this.selected_jfield - 1)), magazine, capacity, reserve)
    
    member this.reload(remaining: float, duration: float) : unit =
        this.remaining <- JMath.max(0.0, remaining)
        this.duration <- JMath.max(0.0, duration)
    
    member this.flash(now: int64, empty: bool) : unit =
        this.flashUntil <- now + int64 (int64 (GDWeaponHud.FLASH_MILLIS))
        this.flashColor <- (if empty then GDWeaponHud.LOW else GDWeaponHud.TEXT)
    
    member this.paint(graphics: Graphics, x: int, y: int, now: int64) : unit =
        let mutable jflow = 0
        if this.selected_jfield = 0 then
            jflow <- 1
        if jflow = 0 then
            let mutable slot : Slot = (box (this.slots.get((this.selected_jfield - 1))) :?> Slot)
            let mutable color : int = graphics.getColor()
            let mutable accent : int = (if now < this.flashUntil then this.flashColor else (if (slot.magazine >= 0) && ((slot.magazine * 4) <= slot.capacity_jfield) then GDWeaponHud.LOW else GDWeaponHud.ACTIVE))
            GDSettingsDialog.box(graphics, x, y, this.width_jfield, this.height_jfield, GDWeaponHud.PANEL)
            let mutable label : string = (if slot.magazine < 0 then "Unlimited" else JR.nn(JR.str(slot.magazine) + JR.nn(" / ")) + JR.str(((if slot.reserve < 0 then "Unlimited" else slot.reserve))))
            GDSettingsDialog.text(graphics, slot.name, (x + 8), (y + (this.height_jfield / 6)), GDWeaponHud.TEXT)
            GDSettingsDialog.text(graphics, label, (x + 8), (y + ((this.height_jfield * 2) / 5)), accent)
            let mutable fill : float = (if (this.remaining > float (0.0)) && (this.duration > float (0.0)) then JMath.max(0.0, (float (1.0) - (this.remaining / this.duration))) else (if slot.magazine < 0 then float (1) else float (slot.magazine) / float (float (slot.capacity_jfield))))
            graphics.setColor((0xff000000 ||| accent))
            graphics.fillRect((x + 8), (y + ((this.height_jfield * 11) / 20)), JR.d2i(float ((float (float ((this.width_jfield - 16))) * fill))), 4)
            let mutable i : int = 0
            while i < this.slots.size() do
                let mutable at : int = 2 + (4 * i)
                let mutable left : int = x + this.bounds.[at]
                let mutable top : int = y + this.bounds.[at + 1]
                let mutable w : int = this.bounds.[at + 2]
                let mutable h : int = this.bounds.[at + 3]
                GDSettingsDialog.box(graphics, left, top, w, h, (if this.selected_jfield = (i + 1) then accent else GDWeaponHud.DISABLED))
                GDSettingsDialog.text(graphics, (if this.slots.get(i).locked then "-" else Integer.toString_jstatic((i + 1))), ((left + (w / 2)) - 4), (top + (h / 2)), (if this.selected_jfield = (i + 1) then GDWeaponHud.PANEL else GDWeaponHud.TEXT))
                i <- i + 1
            graphics.setColor(color)
        ()


[<AllowNullLiteral>]
type Slot =
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable magazine : int
    [<DefaultValue(false)>] val mutable capacity_jfield : int
    [<DefaultValue(false)>] val mutable reserve : int
    [<DefaultValue(false)>] val mutable locked : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Slot.jclinitDone then
            Slot.jclinitDone <- true
            Slot.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_Slot()
    member this.jfields_Slot() : unit =
        this.name <- ""
        ()


