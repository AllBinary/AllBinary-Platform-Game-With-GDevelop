namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDCharacterSelector =
    [<DefaultValue(false)>] val mutable cards : ArrayList
    [<DefaultValue(false)>] val mutable labels : string[]
    [<DefaultValue(false)>] val mutable bounds : int[]
    [<DefaultValue(false)>] val mutable animations : string[][]
    [<DefaultValue(false)>] val mutable focused_jfield : int
    [<DefaultValue(false)>] val mutable selected_jfield : string
    [<DefaultValue(false)>] val mutable lockedChoice_jfield : string
    [<DefaultValue(false)>] val mutable selectedFrame : int64
    [<DefaultValue(false)>] val mutable lockedFrame : int64
    [<DefaultValue(false)>] val mutable inputFrame : int64
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDCharacterSelector
    static member EMPTY with get() : GDCharacterSelector = (GDCharacterSelector.jclinit(); GDCharacterSelector.jcell_EMPTY) and set (jvalue: GDCharacterSelector) = (GDCharacterSelector.jclinit(); GDCharacterSelector.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDCharacterSelector.jclinitDone then GDCharacterSelector.jclinitRun()
    static member private jclinitRun() : unit =
        GDCharacterSelector.jclinitDone <- true
        try GDCharacterSelector.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDCharacterSelector.jcell_EMPTY <- (new GDCharacterSelector((Array.zeroCreate<string> (0)), (Array.zeroCreate<int> (0)), (Array.zeroCreate<string[]> (0))))
        ()
    member this.jfields_GDCharacterSelector() : unit =
        this.cards <- (new ArrayList())
        this.selected_jfield <- ""
        this.lockedChoice_jfield <- ""
        this.selectedFrame <- int64 (-1)
        this.lockedFrame <- int64 (-1)
        this.inputFrame <- int64 (-1)
        ()
    
    new (labels: string[], bounds: int[], animations: string[][]) as this =
        GDCharacterSelector.jclinit()
        {  }
        then
            this.jfields_GDCharacterSelector()
            this.jctor1(labels, bounds, animations)
    member this.jctor1(labels: string[], bounds: int[], animations: string[][]) : unit =
        this.labels <- labels
        this.bounds <- bounds
        this.animations <- animations
        ()
    
    member this.reset() : unit =
        ignore (this.cards.clear())
        this.focused_jfield <- 0
        this.selected_jfield <- ""
        this.lockedChoice_jfield <- ""
        this.selectedFrame <- int64 (-1)
        this.lockedFrame <- int64 (-1)
        this.inputFrame <- int64 (-1)
    
    member this.find(id_: string) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable index : int = 0
        while jflow = 0 && (index < this.cards.size()) do
            if JString.equals(id_, ((box (this.cards.get(index)) :?> GDCharacterSelector_Card)).id) then
                jret <- index
                jflow <- 1
            if jflow = 200001 then jflow <- 0
            if jflow = 0 then index <- index + 1
        if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            jret <- -1
            jflow <- 1
        jret
    
    member this.add(state: GDInstructionState, card: GDCharacterSelector_Card) : unit =
        let mutable jflow = 0
        let jarr2 = this.animations
        let mutable ji2 = 0
        while jflow = 0 && (ji2 < jarr2.Length) do
            let mutable frames : string[] = jarr2.[ji2]
            ji2 <- ji2 + 1
            if (frames.Length > 1) && JString.equals(frames.[0], card.animation) then
                card.images <- (Array.zeroCreate<GDWorldImage> (frames.Length - 1))
                let mutable i : int = 1
                while i < frames.Length do
                    card.images.[i - 1] <- state.worldImage(frames.[i]).[0]
                    i <- i + 1
                jflow <- 100002
            if jflow = 200002 then jflow <- 0
        if jflow = 100002 then jflow <- 0
        if jflow = 0 then
            let mutable index : int = this.find(card.id)
            if index < 0 then
                ignore (this.cards.add(card))
            else
                ignore (this.cards.set(index, card))
    
    member this.confirm(card: GDCharacterSelector_Card, frame: int64) : unit =
        if card.locked then
            this.lockedChoice_jfield <- card.id
            this.lockedFrame <- frame
        else
            this.selected_jfield <- card.id
            this.selectedFrame <- frame
    
    member this.input(state: GDInstructionState, layer: GDGameLayer) : unit =
        let mutable jflow = 0
        let mutable frame : int64 = state.frameIndex()
        if ((this.inputFrame = frame) || this.cards.isEmpty()) || (not (layer.isVisible())) then
            jflow <- 1
        if jflow = 0 then
            this.inputFrame <- frame
            let mutable hit : int = state.titleHit(layer, this.bounds)
            if ((hit = 0) || state.justPressed("Left")) || state.justPressed("a") then
                this.focused_jfield <- JR.irem(((this.focused_jfield + this.cards.size()) - 1), this.cards.size())
            elif ((hit = 1) || state.justPressed("Right")) || state.justPressed("d") then
                this.focused_jfield <- JR.irem((this.focused_jfield + 1), this.cards.size())
            if (((hit = 2) || state.justPressed("Return")) || state.justPressed("Space")) || state.justPressed("NumpadReturn") then
                this.confirm((box (this.cards.get(this.focused_jfield)) :?> GDCharacterSelector_Card), frame)
    
    member this.process_(data: GDInstruction, layer: GDGameLayer, operation: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable frame : int64 = data.state.frameIndex()
        if JString.equals("WasItemSelected", operation) || JString.equals("WasLockedItemChosen", operation) then
            this.input(data.state, layer)
            jret <- (if JString.equals("WasItemSelected", operation) then this.selectedFrame = frame else this.lockedFrame = frame)
            jflow <- 1
        if jflow = 0 then
            let mutable id_ : string = data.text(data.p(1))
            if JString.equals("AddItem", operation) then
                this.add(data.state, (new GDCharacterSelector_Card(id_, data.text(data.p(2)), data.text(data.p(3)), data.text(data.p(4)))))
                jret <- true
                jflow <- 1
            if jflow = 0 then
                let mutable index : int = this.find(id_)
                if index < 0 then
                    jret <- false
                    jflow <- 1
                if jflow = 0 then
                    let mutable card : GDCharacterSelector_Card = (box (this.cards.get(index)) :?> GDCharacterSelector_Card)
                    let jsw4 = operation
                    let mutable jfall4 = false
                    if jflow = 0 && (jfall4 || jsw4 = "SetItemStats") then
                        let mutable i : int = 0
                        while i < card.stats.Length do
                            card.stats.[i] <- JMath.max(0, JMath.min(100, int (JMath.round(data.n((i + 2))))))
                            i <- i + 1
                        jflow <- 100004
                        jfall4 <- true
                    if jflow = 0 && (jfall4 || jsw4 = "LockItem") then
                        card.locked <- JString.equalsIgnoreCase("yes", data.p(2)) || JString.equalsIgnoreCase("true", data.p(2))
                        card.price <- JR.d2i(float (data.n(3)))
                        jflow <- 100004
                        jfall4 <- true
                    if jflow = 0 && (jfall4 || jsw4 = "SelectItem") then
                        this.selected_jfield <- id_
                        this.focused_jfield <- index
                        jflow <- 100004
                        jfall4 <- true
                    if jflow = 0 && (jfall4 || jsw4 = "FocusItem") then
                        this.focused_jfield <- index
                        jflow <- 100004
                        jfall4 <- true
                    if jflow = 0 && (jfall4 || jsw4 = "ChooseItem") then
                        this.confirm(card, frame)
                        jflow <- 100004
                        jfall4 <- true
                    if jflow = 0 && (jfall4 || jsw4 = "IsItemLocked") then
                        jret <- card.locked
                        jflow <- 1
                        jfall4 <- true
                    if jflow = 0 && (jfall4 || not (false || jsw4 = "SetItemStats" || jsw4 = "LockItem" || jsw4 = "SelectItem" || jsw4 = "FocusItem" || jsw4 = "ChooseItem" || jsw4 = "IsItemLocked")) then
                        jret <- false
                        jflow <- 1
                        jfall4 <- true
                    if jflow = 100004 then jflow <- 0
                    if jflow = 0 then
                        jret <- true
                        jflow <- 1
        jret
    
    member this.selected() : string =
        this.selected_jfield
    
    member this.lockedChoice() : string =
        this.lockedChoice_jfield
    
    member this.focused() : string =
        (if this.cards.isEmpty() then "" else ((box (this.cards.get(this.focused_jfield)) :?> GDCharacterSelector_Card)).id)
    
    static member button(g: Graphics, bounds: int[], index: int, x: int, y: int, label: string) : unit =
        let mutable start : int = 2 + (index * 4)
        let mutable left : int = x + bounds.[start]
        let mutable top : int = y + bounds.[start + 1]
        let mutable width : int = bounds.[start + 2]
        let mutable height : int = bounds.[start + 3]
        GDSettingsDialog.box(g, left, top, width, height, 0x3967a0)
        GDSettingsDialog.center(g, label, (left + (width / 2)), (top + (height / 2)))
        ()
    
    member this.paint(g: Graphics, x: int, y: int) : unit =
        let mutable jflow = 0
        if this.cards.isEmpty() then
            jflow <- 1
        if jflow = 0 then
            let mutable original : Font = g.getFont()
            let mutable color : int = g.getColor()
            try
                let mutable center : int = x + (this.bounds.[0] / 2)
                GDSettingsDialog.box(g, x, y, this.bounds.[0], this.bounds.[1], 0x14263e)
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32))
                GDSettingsDialog.center(g, this.labels.[0], center, (y + 66))
                let mutable delta : int = -1
                while jflow = 0 && (delta <= 1) do
                    if JMath.abs(delta) >= this.cards.size() then
                        jflow <- 200006
                    if jflow = 0 then
                        let mutable card : GDCharacterSelector_Card = (box (this.cards.get(JMath.floorMod((this.focused_jfield + delta), this.cards.size()))) :?> GDCharacterSelector_Card)
                        let mutable mid : int = center + (delta * 258)
                        let mutable top : int = (y + 128) + (28 * JMath.abs(delta))
                        let mutable width : int = (if delta = 0 then 268 else 190)
                        let mutable height : int = (if delta = 0 then 362 else 304)
                        GDSettingsDialog.box(g, ((mid - (width / 2)) - 3), (top - 3), (width + 6), (height + 6), (if delta = 0 then 0xe9c064 else 0x344869))
                        GDSettingsDialog.box(g, (mid - (width / 2)), top, width, height, 0x223957)
                        if card.images.Length > 0 then
                            let mutable image : GDWorldImage = card.images.[int ((JR.irem((JR.idiv(JSystem.currentTimeMillis(), (120L))), (int64 (card.images.Length)))))]
                            let mutable size : int = (if delta = 0 then 128 else 92)
                            let mutable imageWidth : int = image.getSource().getWidth()
                            let mutable imageHeight : int = image.getSource().getHeight()
                            let mutable largest : int = JMath.max(1, JMath.max(imageWidth, imageHeight))
                            let mutable w : int = JR.idiv((imageWidth * size), largest)
                            let mutable h : int = JR.idiv((imageHeight * size), largest)
                            image.draw(g, (mid - (w / 2)), ((top + 20) + ((size - h) / 2)), 0, w, h)
                        g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21))
                        GDSettingsDialog.center(g, card.name, mid, ((top + height) - 176))
                        g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15))
                        GDSettingsDialog.center(g, card.description, mid, ((top + height) - 148))
                        let mutable i : int = 0
                        while i < card.stats.Length do
                            let mutable row : int = ((top + height) - 112) + (27 * i)
                            let mutable start : int = (mid - (width / 2)) + 82
                            GDSettingsDialog.center(g, this.labels.[i + 1], ((mid - (width / 2)) + 44), row)
                            GDSettingsDialog.box(g, start, (row - 5), (width - 100), 10, 0x14263e)
                            GDSettingsDialog.box(g, start, (row - 5), (((width - 100) * card.stats.[i]) / 100), 10, 0x50d6bc)
                            i <- i + 1
                        if card.locked || JString.equals(this.selected_jfield, card.id) then
                            GDSettingsDialog.center(g, (if card.locked then JR.nn(JR.nn(this.labels.[6]) + JR.nn(" ")) + JR.str(card.price) else this.labels.[5]), mid, ((top + height) - 24))
                    if jflow = 200006 then jflow <- 0
                    if jflow = 0 then delta <- delta + 1
                if jflow = 100006 then jflow <- 0
                if jflow = 0 then
                    g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 23))
                    GDCharacterSelector.button(g, this.bounds, 0, x, y, "<")
                    GDCharacterSelector.button(g, this.bounds, 1, x, y, ">")
                    GDCharacterSelector.button(g, this.bounds, 2, x, y, (if ((box (this.cards.get(this.focused_jfield)) :?> GDCharacterSelector_Card)).locked then this.labels.[6] else this.labels.[4]))
            finally
                g.setFont(original)
                g.setColor(color)


[<AllowNullLiteral>]
type GDCharacterSelector_Card =
    [<DefaultValue(false)>] val mutable id : string
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable description : string
    [<DefaultValue(false)>] val mutable animation : string
    [<DefaultValue(false)>] val mutable stats : int[]
    [<DefaultValue(false)>] val mutable images : GDWorldImage[]
    [<DefaultValue(false)>] val mutable locked : bool
    [<DefaultValue(false)>] val mutable price : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDCharacterSelector_Card.jclinitDone then
            GDCharacterSelector_Card.jclinitDone <- true
            GDCharacterSelector_Card.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDCharacterSelector_Card() : unit =
        this.stats <- (Array.zeroCreate<int> (3))
        this.images <- (Array.zeroCreate<GDWorldImage> (0))
        ()
    
    new (id_: string, name: string, description: string, animation: string) as this =
        {  }
        then
            this.jfields_GDCharacterSelector_Card()
            this.jctor1(id_, name, description, animation)
    member this.jctor1(id_: string, name: string, description: string, animation: string) : unit =
        this.id <- id_
        this.name <- name
        this.description <- description
        this.animation <- animation
        ()


