namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDTitleMenu =
    [<DefaultValue(false)>] val mutable horizontal : bool
    [<DefaultValue(false)>] val mutable keyboard : bool
    [<DefaultValue(false)>] val mutable names : string[]
    [<DefaultValue(false)>] val mutable disabled : bool[]
    [<DefaultValue(false)>] val mutable bounds : int[]
    [<DefaultValue(false)>] val mutable selected_jfield : int
    [<DefaultValue(false)>] val mutable clicked_jfield : string
    [<DefaultValue(false)>] val mutable lastFrame : int64
    [<DefaultValue(false)>] val mutable focused_jfield : bool
    [<DefaultValue(false)>] val mutable initialized : bool
    [<DefaultValue(false)>] val mutable initialVisibility : bool
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDTitleMenu
    static member EMPTY with get() : GDTitleMenu = (GDTitleMenu.jclinit(); GDTitleMenu.jcell_EMPTY) and set (jvalue: GDTitleMenu) = (GDTitleMenu.jclinit(); GDTitleMenu.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDTitleMenu.jclinitDone then GDTitleMenu.jclinitRun()
    static member private jclinitRun() : unit =
        GDTitleMenu.jclinitDone <- true
        try GDTitleMenu.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDTitleMenu.jcell_EMPTY <- (new GDTitleMenu(false, false, (Array.zeroCreate<string> (0)), (Array.zeroCreate<int> (0))))
        ()
    member this.jfields_GDTitleMenu() : unit =
        this.clicked_jfield <- ""
        this.lastFrame <- int64 (-1)
        ()
    
    new (horizontal: bool, keyboard: bool, names: string[], bounds: int[]) as this =
        GDTitleMenu.jclinit()
        {  }
        then
            this.jfields_GDTitleMenu()
            this.jctor1(horizontal, keyboard, names, bounds)
    member this.jctor1(horizontal: bool, keyboard: bool, names: string[], bounds: int[]) : unit =
        this.horizontal <- horizontal
        this.keyboard <- keyboard
        this.names <- names
        this.disabled <- (Array.zeroCreate<bool> (names.Length))
        this.bounds <- bounds
        ()
    
    member this.clicked() : string =
        this.clicked_jfield
    
    member this.move(step: int) : unit =
        let mutable jflow = 0
        let mutable i : int = 0
        while jflow = 0 && (i < this.names.Length) do
            this.selected_jfield <- JR.irem(((this.selected_jfield + step) + this.names.Length), this.names.Length)
            if not (this.disabled.[this.selected_jfield]) then
                jflow <- 100001
            if jflow = 200001 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100001 then jflow <- 0
    
    member this.enable(name: string, enabled: bool) : unit =
        let mutable i : int = 0
        while i < this.names.Length do
            if JString.equals(this.names.[i], name) then
                this.disabled.[i] <- not (enabled)
                if (not (enabled)) && (this.selected_jfield = i) then
                    this.move(1)
            i <- i + 1
    
    member this.show(layer: GDGameLayer, visible: bool) : unit =
        if not (this.initialized) then
            this.initialVisibility <- visible
            this.initialized <- true
        layer.setVisible(visible)
        this.clicked_jfield <- ""
        this.focused_jfield <- false
        this.selected_jfield <- 0
        if (this.disabled.Length > 0) && this.disabled.[0] then
            this.move(1)
    
    member this.reset(layer: GDGameLayer) : unit =
        this.lastFrame <- int64 (-1)
        let mutable i : int = 0
        while i < this.disabled.Length do
            this.disabled.[i] <- false
            i <- i + 1
        this.show(layer, this.initialVisibility)
        ()
    
    member this.input(state: GDInstructionState, layer: GDGameLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if (not (layer.isVisible())) || (this.names.Length = 0) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            if this.lastFrame = state.frameIndex() then
                jret <- not (JString.isEmpty(this.clicked_jfield))
                jflow <- 1
            if jflow = 0 then
                this.lastFrame <- state.frameIndex()
                this.clicked_jfield <- ""
                let mutable hit : int = state.titleHit(layer, this.bounds)
                if (hit >= 0) && (not (this.disabled.[hit])) then
                    this.selected_jfield <- hit
                    this.focused_jfield <- true
                    this.clicked_jfield <- this.names.[hit]
                elif this.keyboard then
                    let mutable next : bool = state.justPressed((if this.horizontal then "Right" else "Down")) || state.justPressed((if this.horizontal then "d" else "s"))
                    let mutable previous : bool = state.justPressed((if this.horizontal then "Left" else "Up")) || state.justPressed((if this.horizontal then "a" else "w"))
                    if next || previous then
                        this.move((if next then 1 else -1))
                        this.focused_jfield <- true
                    if (not (this.disabled.[this.selected_jfield])) && (state.justPressed("Return") || state.justPressed("Space")) then
                        this.clicked_jfield <- this.names.[this.selected_jfield]
                jret <- not (JString.isEmpty(this.clicked_jfield))
                jflow <- 1
        jret
    
    member this.paint(graphics: Graphics, x: int, y: int) : unit =
        let mutable i : int = 0
        while i < this.names.Length do
            let mutable index : int = 2 + (4 * i)
            let mutable left : int = x + this.bounds.[index]
            let mutable top : int = y + this.bounds.[index + 1]
            let mutable width : int = this.bounds.[index + 2]
            let mutable height : int = this.bounds.[index + 3]
            if this.disabled.[i] then
                graphics.setColor(0x393939)
                let mutable row : int = 0
                while row < height do
                    graphics.fillRect(left, (top + row), width, 1)
                    row <- row + 3
            elif this.focused_jfield && (i = this.selected_jfield) then
                graphics.setColor(0xffffff)
                graphics.drawRect((left - 2), (top - 2), (width + 3), (height + 3))
            i <- i + 1


