namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDSettingsDialog =
    [<DefaultValue(false)>] val mutable pause : bool
    [<DefaultValue(false)>] val mutable freeze : bool
    [<DefaultValue(false)>] val mutable save : bool
    [<DefaultValue(false)>] val mutable closeOnEscape : bool
    [<DefaultValue(false)>] val mutable title : string
    [<DefaultValue(false)>] val mutable storage : string
    [<DefaultValue(false)>] val mutable resetLabel : string
    [<DefaultValue(false)>] val mutable bounds : int[]
    [<DefaultValue(false)>] val mutable buttons : string[]
    [<DefaultValue(false)>] val mutable rows : ArrayList
    [<DefaultValue(false)>] val mutable categories : ArrayList
    [<DefaultValue(false)>] val mutable page_jfield : int
    [<DefaultValue(false)>] val mutable selection : int
    [<DefaultValue(false)>] val mutable first : int
    [<DefaultValue(false)>] val mutable previousScale : float
    [<DefaultValue(false)>] val mutable lastInput : int64
    [<DefaultValue(false)>] val mutable changed_jfield : int64
    [<DefaultValue(false)>] val mutable moved_jfield : int64
    [<DefaultValue(false)>] val mutable closed : int64
    [<DefaultValue(false)>] val mutable clicked_jfield : string
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDSettingsDialog
    static member EMPTY with get() : GDSettingsDialog = (GDSettingsDialog.jclinit(); GDSettingsDialog.jcell_EMPTY) and set (jvalue: GDSettingsDialog) = (GDSettingsDialog.jclinit(); GDSettingsDialog.jcell_EMPTY <- jvalue)
    static member SLIDER : int = 0
    static member TOGGLE : int = 1
    static member CHOICE : int = 2
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSettingsDialog.jclinitDone then GDSettingsDialog.jclinitRun()
    static member private jclinitRun() : unit =
        GDSettingsDialog.jclinitDone <- true
        try GDSettingsDialog.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDSettingsDialog.jcell_EMPTY <- (new GDSettingsDialog(false, false, false, false, "", "", "", (Array.zeroCreate<int> (0)), (Array.zeroCreate<string> (0))))
        ()
    member this.jfields_GDSettingsDialog() : unit =
        this.rows <- (new ArrayList())
        this.categories <- (new ArrayList())
        this.previousScale <- 1.0
        this.lastInput <- int64 (-1)
        this.changed_jfield <- int64 (-1)
        this.moved_jfield <- int64 (-1)
        this.closed <- int64 (-1)
        this.clicked_jfield <- ""
        ()
    
    new (pause: bool, freeze: bool, save: bool, closeOnEscape: bool, title: string, storage: string, resetLabel: string, bounds: int[], buttons: string[]) as this =
        GDSettingsDialog.jclinit()
        {  }
        then
            this.jfields_GDSettingsDialog()
            this.jctor1(pause, freeze, save, closeOnEscape, title, storage, resetLabel, bounds, buttons)
    member this.jctor1(pause: bool, freeze: bool, save: bool, closeOnEscape: bool, title: string, storage: string, resetLabel: string, bounds: int[], buttons: string[]) : unit =
        this.pause <- pause
        this.freeze <- freeze
        this.save <- save
        this.closeOnEscape <- closeOnEscape
        this.title <- title
        this.storage <- storage
        this.resetLabel <- resetLabel
        this.bounds <- bounds
        this.buttons <- buttons
        ()
    
    member this.add(state: GDInstructionState, item: GDSettingsDialog_Item, caption: string, category: string) : unit =
        let mutable jflow = 0
        let jarr1 = JR.toArray(this.rows)
        let mutable ji1 = 0
        while jflow = 0 && (ji1 < jarr1.Length) do
            let mutable row : Row = (box (jarr1.[ji1]) :?> Row)
            ji1 <- ji1 + 1
            if JString.equals(row.item.id, item.id) then
                jflow <- 1
            if jflow = 200001 then jflow <- 0
        if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            let mutable shared : GDSettingsDialog_Item = state.dialogs.register(state, this, item)
            ignore (this.rows.add((new Row(shared, caption, category))))
            if not (this.categories.contains(category)) then
                ignore (this.categories.add(category))
    
    member this.slider(state: GDInstructionState, id_: string, label: string, low: float, high: float, initial: float, step: float, suffix: string, group: string) : unit =
        this.add(state, (new GDSettingsDialog_Item(GDSettingsDialog.SLIDER, id_, low, high, step, initial, (Array.zeroCreate<string> (0)), suffix)), label, group)
        ()
    
    member this.toggle(state: GDInstructionState, id_: string, label: string, on: bool, group: string) : unit =
        this.add(state, (new GDSettingsDialog_Item(GDSettingsDialog.TOGGLE, id_, 0.0, 1.0, 1.0, float ((if on then 1 else 0)), (Array.zeroCreate<string> (0)), "")), label, group)
        ()
    
    member this.choice(state: GDInstructionState, id_: string, label: string, values: string, initial: int, group: string) : unit =
        let mutable options : string[] = JString.split(values, ",")
        this.add(state, (new GDSettingsDialog_Item(GDSettingsDialog.CHOICE, id_, 0.0, float (options.Length - 1), 1.0, float (initial), options, "")), label, group)
        ()
    
    member this.describe(id_: string, text: string) : unit =
        let jarr2 = JR.toArray(this.rows)
        let mutable ji2 = 0
        while ji2 < jarr2.Length do
            let mutable row : Row = (box (jarr2.[ji2]) :?> Row)
            ji2 <- ji2 + 1
            if JString.equals(row.item.id, id_) then
                row.description <- text
    
    member this.reset(layer: GDGameLayer) : unit =
        ignore (this.rows.clear())
        ignore (this.categories.clear())
        this.lastInput <- int64 (-1)
        this.closed <- int64 (-1)
        this.moved_jfield <- int64 (-1)
        this.changed_jfield <- int64 (-1)
        this.clicked_jfield <- ""
        layer.setVisible(false)
        ()
    
    member this.open_(state: GDInstructionState, layer: GDGameLayer) : unit =
        if (not (layer.isVisible())) && this.freeze then
            this.previousScale <- state.timeScale
            state.timeScale <- 0.0
        if not (this.pause) then
            state.dialogs.active <- this.storage
        this.page_jfield <- 0
        this.selection <- 0
        this.first <- 0
        this.lastInput <- state.frameIndex()
        this.closed <- int64 (-1)
        this.clicked_jfield <- ""
        layer.setVisible(true)
        ()
    
    member this.close(state: GDInstructionState, layer: GDGameLayer) : unit =
        if this.freeze then
            state.timeScale <- this.previousScale
        this.closed <- state.frameIndex()
        layer.setVisible(false)
        ()
    
    member this.page() : int =
        this.page_jfield
    
    member this.rowCount() : int =
        this.rows.size()
    
    member this.wasClosed(frame: int64) : bool =
        this.closed = frame
    
    member this.moved(frame: int64) : bool =
        this.moved_jfield = frame
    
    member this.changed(frame: int64) : bool =
        this.changed_jfield = frame
    
    member this.clicked(name: string) : bool =
        (not (JString.isEmpty(name))) && JString.equalsIgnoreCase(this.clicked_jfield, name)
    
    member this.count() : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if this.pause then
            jret <- this.buttons.Length
            jflow <- 1
        if jflow = 0 then
            if this.categories.isEmpty() then
                jret <- 0
                jflow <- 1
            if jflow = 0 then
                let mutable count : int = 0
                let mutable category : string = (box (this.categories.get(this.page_jfield)) :?> string)
                let jarr3 = JR.toArray(this.rows)
                let mutable ji3 = 0
                while ji3 < jarr3.Length do
                    let mutable row : Row = (box (jarr3.[ji3]) :?> Row)
                    ji3 <- ji3 + 1
                    if JString.equals(row.category, category) then
                        count <- count + 1
                jret <- count
                jflow <- 1
        jret
    
    member this.row(index: int) : Row =
        let mutable jflow = 0
        let mutable jret : Row = Unchecked.defaultof<Row>
        let mutable category : string = (box (this.categories.get(this.page_jfield)) :?> string)
        let mutable current : int = 0
        let jarr4 = JR.toArray(this.rows)
        let mutable ji4 = 0
        while jflow = 0 && (ji4 < jarr4.Length) do
            let mutable row : Row = (box (jarr4.[ji4]) :?> Row)
            ji4 <- ji4 + 1
            if JString.equals(row.category, category) && (((let jt = current in current <- current + 1; jt)) = index) then
                jret <- row
                jflow <- 1
            if jflow = 200004 then jflow <- 0
        if jflow = 100004 then jflow <- 0
        if jflow = 0 then
            raise ((new JIndexOutOfBoundsException((JR.nn("Settings row ") + JR.str(index)))))
        jret
    
    member this.capacity() : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if this.pause then
            jret <- this.buttons.Length
            jflow <- 1
        if jflow = 0 then
            jret <- JMath.max(1, (JR.idiv((this.bounds.[22] + this.bounds.[2]), (this.bounds.[6] + this.bounds.[2]))))
            jflow <- 1
        jret
    
    member this.top(index: int) : int =
        this.bounds.[4] + ((index - this.first) * (this.bounds.[6] + this.bounds.[2]))
    
    static member contains(bounds: int[], offset: int, x: int, y: int) : bool =
        (((x >= bounds.[offset]) && (y >= bounds.[offset + 1])) && (x < (bounds.[offset] + bounds.[offset + 2]))) && (y < (bounds.[offset + 1] + bounds.[offset + 3]))
    
    member this.adjust(state: GDInstructionState, item: GDSettingsDialog_Item, desired: float) : unit =
        let mutable previous : float = item.value
        item.assign(desired)
        if previous <> item.value then
            this.changed_jfield <- state.frameIndex()
            ignore (state.dialogs.write(state, this, item))
    
    member this.select_(state: GDInstructionState, index: int) : unit =
        if this.selection <> index then
            this.moved_jfield <- state.frameIndex()
        this.selection <- index
        this.first <- JMath.max(0, JMath.min(this.first, index))
        if index >= (this.first + this.capacity()) then
            this.first <- (index - this.capacity()) + 1
    
    member this.input(state: GDInstructionState, layer: GDGameLayer) : unit =
        let mutable jflow = 0
        let mutable frame : int64 = state.frameIndex()
        if this.lastInput = frame then
            jflow <- 1
        if jflow = 0 then
            this.lastInput <- frame
            this.clicked_jfield <- ""
            if not (layer.isVisible()) then
                jflow <- 1
            if jflow = 0 then
                let mutable px : int = state.dialogCoordinate(layer, true)
                let mutable py : int = state.dialogCoordinate(layer, false)
                if (this.closeOnEscape && state.justPressed("Escape")) || ((not (this.pause)) && GDSettingsDialog.contains(this.bounds, 11, px, py)) then
                    this.close(state, layer)
                    jflow <- 1
                if jflow = 0 then
                    if not (this.pause) then
                        if GDSettingsDialog.contains(this.bounds, 15, px, py) then
                            let jarr5 = JR.toArray(this.rows)
                            let mutable ji5 = 0
                            while ji5 < jarr5.Length do
                                let mutable row : Row = (box (jarr5.[ji5]) :?> Row)
                                ji5 <- ji5 + 1
                                this.adjust(state, row.item, row.item.initial)
                            jflow <- 1
                        if jflow = 0 then
                            if (((this.categories.size() > 1) && (py >= this.bounds.[8])) && (py < (this.bounds.[8] + this.bounds.[10]))) && (px >= this.bounds.[7]) then
                                let mutable requested : int = JR.idiv((px - this.bounds.[7]), (this.bounds.[9] + this.bounds.[2]))
                                if (requested < this.categories.size()) && (requested <> this.page_jfield) then
                                    this.page_jfield <- requested
                                    this.first <- 0
                                    this.selection <- 0
                                    this.moved_jfield <- frame
                                jflow <- 1
                    if jflow = 0 then
                        let mutable count : int = this.count()
                        if count = 0 then
                            jflow <- 1
                        if jflow = 0 then
                            if state.justPressed("Up") || state.justPressed("w") then
                                this.select_(state, (JR.irem(((this.selection + count) - 1), count)))
                            if state.justPressed("Down") || state.justPressed("s") then
                                this.select_(state, (JR.irem((this.selection + 1), count)))
                            let mutable left : int = this.bounds.[3]
                            let mutable width : int = this.bounds.[5]
                            let mutable hit : bool = false
                            if (px >= left) && (px < (left + width)) then
                                let mutable i : int = this.first
                                while jflow = 0 && (i < JMath.min(count, (this.first + this.capacity()))) do
                                    if (py >= this.top(i)) && (py < (this.top(i) + this.bounds.[6])) then
                                        this.select_(state, i)
                                        hit <- true
                                        jflow <- 100006
                                    if jflow = 200006 then jflow <- 0
                                    if jflow = 0 then i <- i + 1
                                if jflow = 100006 then jflow <- 0
                            if jflow = 0 then
                                let mutable confirm : bool = state.justPressed("Return") || state.justPressed("Space")
                                if this.pause then
                                    if hit || confirm then
                                        this.clicked_jfield <- this.buttons.[this.selection]
                                        this.close(state, layer)
                                    jflow <- 1
                                if jflow = 0 then
                                    let mutable previous : bool = state.justPressed("Left") || state.justPressed("a")
                                    let mutable next : bool = state.justPressed("Right") || state.justPressed("d")
                                    if (((not (hit)) && (not (previous))) && (not (next))) && (not (confirm)) then
                                        jflow <- 1
                                    if jflow = 0 then
                                        let mutable item : GDSettingsDialog_Item = this.row(this.selection).item
                                        if item.kind = GDSettingsDialog.TOGGLE then
                                            this.adjust(state, item, float ((if item.value >= 0.5 then 0 else 1)))
                                        elif item.kind = GDSettingsDialog.CHOICE then
                                            let mutable step : int = (if previous || (hit && (px < (left + ((width * 3) / 5)))) then -1 else 1)
                                            let mutable size : int = item.choices.Length
                                            if size > 0 then
                                                this.adjust(state, item, float (JR.irem(((JR.d2i(float (item.value)) + size) + step), size)))
                                        elif hit then
                                            let mutable sliderLeft : int = left + (width / 2)
                                            let mutable fraction : float = (float ((px - sliderLeft))) / float (JMath.max(1, ((width / 2) - 100)))
                                            this.adjust(state, item, (item.low + ((item.high - item.low) * JMath.max(0.0, JMath.min(1.0, fraction)))))
                                        elif not (confirm) then
                                            this.adjust(state, item, (item.value + ((if previous then -(item.step) else item.step))))
    
    static member box(g: Graphics, left: int, top: int, w: int, h: int, color: int) : unit =
        GDSettingsDialog.jclinit()
        let mutable jflow = 0
        if (w <= 0) || (h <= 0) then
            jflow <- 1
        if jflow = 0 then
            g.setColor((0xff000000 ||| color))
            if (w < 12) || (h < 12) then
                g.fillRect(left, top, w, h)
                jflow <- 1
            if jflow = 0 then
                g.fillRect(left, (top + 4), w, (h - 8))
                g.fillRect((left + 1), (top + 2), (w - 2), 2)
                g.fillRect((left + 1), ((top + h) - 4), (w - 2), 2)
                g.fillRect((left + 2), (top + 1), (w - 4), 1)
                g.fillRect((left + 2), ((top + h) - 2), (w - 4), 1)
                g.fillRect((left + 4), top, (w - 8), 1)
                g.fillRect((left + 4), ((top + h) - 1), (w - 8), 1)
        ()
    
    static member text(g: Graphics, label: string, left: int, middle: int, color: int) : unit =
        GDSettingsDialog.jclinit()
        g.setColor((0xff000000 ||| color))
        g.drawString(label, left, (middle - (g.getFont().getHeight() / 2)), (Graphics.TOP ||| Graphics.LEFT))
        ()
    
    static member center(g: Graphics, label: string, x: int, middle: int) : unit =
        GDSettingsDialog.jclinit()
        GDSettingsDialog.text(g, label, (x - (g.getFont().stringWidth(label) / 2)), middle, 0xffffff)
        ()
    
    member this.paint(graphics: Graphics, x: int, y: int) : unit =
        let mutable original : Font = graphics.getFont()
        let mutable color : int = graphics.getColor()
        let mutable width : int = this.bounds.[0]
        let mutable height : int = this.bounds.[1]
        let mutable accent : int = (if this.pause then 0x9959ba else 0x316eaf)
        try
            GDSettingsDialog.box(graphics, (x + 16), (y + 16), (width - 32), (height - 32), 0x172640)
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30))
            GDSettingsDialog.center(graphics, this.title, (x + (width / 2)), (y + 58))
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            if not (this.pause) then
                GDSettingsDialog.box(graphics, (x + this.bounds.[11]), (y + this.bounds.[12]), this.bounds.[13], this.bounds.[14], 0x953a64)
                GDSettingsDialog.center(graphics, "X", ((x + this.bounds.[11]) + (this.bounds.[13] / 2)), ((y + this.bounds.[12]) + (this.bounds.[14] / 2)))
                if this.categories.size() > 1 then
                    let mutable i : int = 0
                    while i < this.categories.size() do
                        let mutable left : int = (x + this.bounds.[7]) + (i * (this.bounds.[9] + this.bounds.[2]))
                        GDSettingsDialog.box(graphics, left, (y + this.bounds.[8]), this.bounds.[9], this.bounds.[10], (if i = this.page_jfield then accent else 0x324763))
                        GDSettingsDialog.center(graphics, (box (this.categories.get(i)) :?> string), (left + (this.bounds.[9] / 2)), ((y + this.bounds.[8]) + (this.bounds.[10] / 2)))
                        i <- i + 1
                GDSettingsDialog.box(graphics, (x + this.bounds.[15]), (y + this.bounds.[16]), this.bounds.[17], this.bounds.[18], 0x804666)
                GDSettingsDialog.center(graphics, this.resetLabel, ((x + this.bounds.[15]) + (this.bounds.[17] / 2)), ((y + this.bounds.[16]) + (this.bounds.[18] / 2)))
                if ((this.count() > 0) && (not (JString.isEmpty(this.row(this.selection).description)))) && (width > 700) then
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 18))
                    GDSettingsDialog.text(graphics, this.row(this.selection).description, (((x + this.bounds.[15]) + this.bounds.[17]) + 14), ((y + this.bounds.[16]) + (this.bounds.[18] / 2)), 0xbbcde4)
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            let mutable left : int = x + this.bounds.[3]
            let mutable w : int = this.bounds.[5]
            let mutable h : int = this.bounds.[6]
            let mutable i : int = this.first
            while i < JMath.min(this.count(), (this.first + this.capacity())) do
                let mutable top : int = y + this.top(i)
                let mutable middle : int = top + (h / 2)
                GDSettingsDialog.box(graphics, left, top, w, h, (if i = this.selection then accent else 0x2a415e))
                if this.pause then
                    GDSettingsDialog.center(graphics, this.buttons.[i], (left + (w / 2)), middle)
                else
                    let mutable row : Row = this.row(i)
                    let mutable item : GDSettingsDialog_Item = row.item
                    GDSettingsDialog.text(graphics, row.caption, (left + 16), middle, 0xffffff)
                    if item.kind = GDSettingsDialog.SLIDER then
                        let mutable track : int = left + (w / 2)
                        let mutable range : int = (w / 2) - 100
                        let mutable fill : int = int (JMath.round((((float (range)) * (item.value - item.low)) / JMath.max(0.000001, (item.high - item.low)))))
                        GDSettingsDialog.box(graphics, track, (middle - 4), range, 8, 0x101c2b)
                        if fill > 0 then
                            GDSettingsDialog.box(graphics, track, (middle - 4), fill, 8, 0x88d9ed)
                        graphics.setColor(0xffffffff)
                        graphics.fillArc(((track + fill) - 8), (middle - 8), 16, 16, 0, 360)
                        GDSettingsDialog.center(graphics, item.label(), ((left + w) - 51), middle)
                    elif item.kind = GDSettingsDialog.TOGGLE then
                        GDSettingsDialog.box(graphics, ((left + w) - 108), (top + 14), 90, (h - 28), (if item.value >= 0.5 then 0x267958 else 0x536079))
                        GDSettingsDialog.center(graphics, item.label(), ((left + w) - 63), middle)
                    else
                        GDSettingsDialog.center(graphics, (JR.nn(JR.nn("<  ") + JR.nn(item.label())) + JR.nn("  >")), (left + ((3 * w) / 4)), middle)
                i <- i + 1
        finally
            graphics.setFont(original)
            graphics.setColor(color)


[<AllowNullLiteral>]
type Values =
    [<DefaultValue(false)>] val mutable settings : HashMap
    [<DefaultValue(false)>] val mutable active : string
    [<DefaultValue(false)>] val mutable client : AbeClientInformationInterface
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Values.jclinitDone then
            Values.jclinitDone <- true
            Values.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_Values()
    member this.jfields_Values() : unit =
        this.settings <- (new HashMap())
        this.active <- ""
        ()
    
    member this.bind(client: AbeClientInformationInterface) : unit =
        this.client <- client
    
    member this.clear() : unit =
        ignore (this.settings.clear())
        this.active <- ""
    
    member this.register(state: GDInstructionState, dialog: GDSettingsDialog, item: GDSettingsDialog_Item) : GDSettingsDialog_Item =
        let mutable jflow = 0
        let mutable jret : GDSettingsDialog_Item = Unchecked.defaultof<GDSettingsDialog_Item>
        this.active <- dialog.storage
        let mutable key : string = JR.nn(JR.nn(this.active) + JR.nn("/")) + JR.nn(item.id)
        if this.settings.containsKey(key) then
            jret <- (box (this.settings.get(key)) :?> GDSettingsDialog_Item)
            jflow <- 1
        if jflow = 0 then
            if dialog.save && (not (JString.isEmpty(this.active))) then
                let mutable record : JSONObject = state.load(this.active, this.client, true)
                if record.has(item.id) then
                    let mutable entry : obj = record.get(item.id)
                    let mutable number : obj = (if (box (entry) :? JSONObject) then box (((box (entry) :?> JSONObject)).get("value")) else box (entry))
                    item.assign(Double.parseDouble(number.ToString()))
            ignore (this.settings.put(key, item))
            jret <- item
            jflow <- 1
        jret
    
    member this.write(state: GDInstructionState, dialog: GDSettingsDialog, item: GDSettingsDialog_Item) : unit =
        this.active <- dialog.storage
        if dialog.save && (not (JString.isEmpty(this.active))) then
            state.storeValue(this.active, state.load(this.active, this.client, false), item.id, Double.valueOf(item.value), this.client)
    
    member this.number(id_: string) : float =
        let mutable key : string = JR.nn(JR.nn(this.active) + JR.nn("/")) + JR.nn(id_)
        (if this.settings.containsKey(key) then ((box (this.settings.get(key)) :?> GDSettingsDialog_Item)).value else 0.0)
    
    member this.label(id_: string) : string =
        let mutable key : string = JR.nn(JR.nn(this.active) + JR.nn("/")) + JR.nn(id_)
        (if this.settings.containsKey(key) then ((box (this.settings.get(key)) :?> GDSettingsDialog_Item)).label() else "")


[<AllowNullLiteral>]
type GDSettingsDialog_Item =
    [<DefaultValue(false)>] val mutable kind : int
    [<DefaultValue(false)>] val mutable id : string
    [<DefaultValue(false)>] val mutable low : float
    [<DefaultValue(false)>] val mutable high : float
    [<DefaultValue(false)>] val mutable step : float
    [<DefaultValue(false)>] val mutable initial : float
    [<DefaultValue(false)>] val mutable choices : string[]
    [<DefaultValue(false)>] val mutable suffix : string
    [<DefaultValue(false)>] val mutable value : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSettingsDialog_Item.jclinitDone then
            GDSettingsDialog_Item.jclinitDone <- true
            GDSettingsDialog_Item.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (kind: int, id_: string, low: float, high: float, step: float, initial: float, choices: string[], suffix: string) as this =
        {  }
        then
            this.jctor1(kind, id_, low, high, step, initial, choices, suffix)
    member this.jctor1(kind: int, id_: string, low: float, high: float, step: float, initial: float, choices: string[], suffix: string) : unit =
        this.kind <- kind
        this.id <- id_
        this.low <- low
        this.high <- JMath.max(low, high)
        this.step <- (if step > (0.0) then step else 1.0)
        this.initial <- initial
        this.choices <- choices
        this.suffix <- suffix
        this.assign(initial)
        ()
    
    member this.assign(requested: float) : unit =
        let mutable snapped : float = this.low + ((float (JMath.round(((requested - this.low) / this.step)))) * this.step)
        this.value <- JMath.max(this.low, JMath.min(this.high, ((float (JMath.round((snapped * 1000000.0)))) / 1000000.0)))
    
    member this.label() : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if this.kind = GDSettingsDialog.TOGGLE then
            jret <- (if this.value >= 0.5 then "On" else "Off")
            jflow <- 1
        if jflow = 0 then
            if (this.kind = GDSettingsDialog.CHOICE) && (this.choices.Length > 0) then
                jret <- JString.trim(this.choices.[JR.d2i(float (this.value))])
                jflow <- 1
            if jflow = 0 then
                jret <- JR.nn(((if this.value = (float (JR.d2l(float (this.value)))) then Long.toString_jstatic(JR.d2l(float (this.value))) else Double.toString_jstatic(this.value)))) + JR.nn(this.suffix)
                jflow <- 1
        jret


[<AllowNullLiteral>]
type Row =
    [<DefaultValue(false)>] val mutable item : GDSettingsDialog_Item
    [<DefaultValue(false)>] val mutable caption : string
    [<DefaultValue(false)>] val mutable category : string
    [<DefaultValue(false)>] val mutable description : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Row.jclinitDone then
            Row.jclinitDone <- true
            Row.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_Row() : unit =
        this.description <- ""
        ()
    
    new (item: GDSettingsDialog_Item, caption: string, category: string) as this =
        {  }
        then
            this.jfields_Row()
            this.jctor1(item, caption, category)
    member this.jctor1(item: GDSettingsDialog_Item, caption: string, category: string) : unit =
        this.item <- item
        this.caption <- caption
        this.category <- category
        ()


