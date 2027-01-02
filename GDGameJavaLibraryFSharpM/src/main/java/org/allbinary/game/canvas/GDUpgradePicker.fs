namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDUpgradePicker =
    [<DefaultValue(false)>] val mutable cards : ArrayList
    [<DefaultValue(false)>] val mutable originalTitle : string
    [<DefaultValue(false)>] val mutable originalSubtitle : string
    [<DefaultValue(false)>] val mutable originalRerollText : string
    [<DefaultValue(false)>] val mutable originalCount : int
    [<DefaultValue(false)>] val mutable spacing : int
    [<DefaultValue(false)>] val mutable pause : bool
    [<DefaultValue(false)>] val mutable darken : bool
    [<DefaultValue(false)>] val mutable escape : bool
    [<DefaultValue(false)>] val mutable lastFrame : int64
    [<DefaultValue(false)>] val mutable pickedFrame : int64
    [<DefaultValue(false)>] val mutable rerollFrame : int64
    [<DefaultValue(false)>] val mutable picked_jfield : string
    [<DefaultValue(false)>] val mutable focused : int
    [<DefaultValue(false)>] val mutable bounds : int[]
    [<DefaultValue(false)>] val mutable opened : bool
    [<DefaultValue(false)>] val mutable previousScale : float
    [<DefaultValue(false)>] val mutable title : string
    [<DefaultValue(false)>] val mutable subtitle : string
    [<DefaultValue(false)>] val mutable rerollText : string
    [<DefaultValue(false)>] val mutable rerolls : int
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDUpgradePicker
    static member EMPTY with get() : GDUpgradePicker = (GDUpgradePicker.jclinit(); GDUpgradePicker.jcell_EMPTY) and set (jvalue: GDUpgradePicker) = (GDUpgradePicker.jclinit(); GDUpgradePicker.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDUpgradePicker.jclinitDone then GDUpgradePicker.jclinitRun()
    static member private jclinitRun() : unit =
        GDUpgradePicker.jclinitDone <- true
        try GDUpgradePicker.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDUpgradePicker.jcell_EMPTY <- (new GDUpgradePicker("", "", "", 0, 0, false, false, false))
        ()
    member this.jfields_GDUpgradePicker() : unit =
        this.cards <- (new ArrayList())
        this.lastFrame <- int64 (-1)
        this.pickedFrame <- int64 (-1)
        this.rerollFrame <- int64 (-1)
        this.picked_jfield <- ""
        this.bounds <- (Array.zeroCreate<int> (0))
        this.previousScale <- 1.0
        ()
    
    new (title: string, subtitle: string, rerollText: string, rerolls: int, spacing: int, pause: bool, darken: bool, escape: bool) as this =
        GDUpgradePicker.jclinit()
        {  }
        then
            this.jfields_GDUpgradePicker()
            this.jctor1(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
    member this.jctor1(title: string, subtitle: string, rerollText: string, rerolls: int, spacing: int, pause: bool, darken: bool, escape: bool) : unit =
        this.originalTitle <- title
        this.originalSubtitle <- subtitle
        this.originalRerollText <- rerollText
        this.originalCount <- JMath.max(0, rerolls)
        this.spacing <- JMath.max(0, spacing)
        this.pause <- pause
        this.darken <- darken
        this.escape <- escape
        this.reset()
        ()
    
    member this.reset() : unit =
        this.clear()
        this.title <- this.originalTitle
        this.subtitle <- this.originalSubtitle
        this.rerollText <- this.originalRerollText
        this.rerolls <- this.originalCount
        this.opened <- false
        this.lastFrame <- int64 (-1)
        this.pickedFrame <- int64 (-1)
        this.rerollFrame <- int64 (-1)
        this.picked_jfield <- ""
    
    member this.clear() : unit =
        ignore (this.cards.clear())
        this.focused <- 0
        this.bounds <- (Array.zeroCreate<int> (0))
    
    member this.add(id_: string, title: string, description: string, icon: string, rarity: string, badge: string, stat: string) : unit =
        ignore (this.cards.add((new GDUpgradePicker_Card(id_, title, description, icon, rarity, badge, stat))))
        ()
    
    member this.count() : int =
        this.cards.size()
    
    member this.isOpen() : bool =
        this.opened
    
    member this.rerolled(frame: int64) : bool =
        this.rerollFrame = frame
    
    member this.wasPicked(frame: int64) : bool =
        this.pickedFrame = frame
    
    member this.picked(frame: int64, id_: string) : bool =
        this.wasPicked(frame) && JString.equals(this.picked_jfield, id_)
    
    member this.open_(state: GDInstructionState) : unit =
        if (not (this.opened)) && this.pause then
            this.previousScale <- state.timeScale
            state.timeScale <- 0.0
        this.opened <- true
        this.lastFrame <- state.frameIndex()
        this.focused <- 0
    
    member this.close(state: GDInstructionState) : unit =
        if this.opened && this.pause then
            state.timeScale <- this.previousScale
        this.opened <- false
    
    member this.layout(width: int, height: int) : unit =
        let mutable jflow = 0
        let mutable count : int = this.cards.size()
        let mutable length : int = 2 + (4 * (count + 1))
        if ((this.bounds.Length = length) && (this.bounds.[0] = width)) && (this.bounds.[1] = height) then
            jflow <- 1
        if jflow = 0 then
            this.bounds <- (Array.zeroCreate<int> (length))
            this.bounds.[0] <- width
            this.bounds.[1] <- height
            let mutable gap : int = JMath.min(this.spacing, (JR.idiv(width, (3 * (count + 1)))))
            let mutable cardWidth : int = JR.idiv((width - ((count + 1) * gap)), JMath.max(1, count))
            let mutable i : int = 0
            while i < count do
                let mutable start : int = 2 + (4 * i)
                this.bounds.[start] <- gap + (i * (cardWidth + gap))
                this.bounds.[start + 1] <- height / 5
                this.bounds.[start + 2] <- cardWidth
                this.bounds.[start + 3] <- (height * 3) / 5
                i <- i + 1
            this.bounds.[length - 4] <- width / 3
            this.bounds.[length - 3] <- (height * 5) / 6
            this.bounds.[length - 2] <- width / 3
            this.bounds.[length - 1] <- height / 8
    
    member this.input(state: GDInstructionState, layer: GDGameLayer) : unit =
        let mutable jflow = 0
        let mutable frame : int64 = state.frameIndex()
        if (((not (this.opened)) || (this.lastFrame = frame)) || this.cards.isEmpty()) || (not (layer.isVisible())) then
            jflow <- 1
        if jflow = 0 then
            this.lastFrame <- frame
            this.layout(layer.gdObject.width, layer.gdObject.height)
            let mutable hit : int = state.titleHit(layer, this.bounds)
            let mutable count : int = this.cards.size()
            if this.escape && state.justPressed("Escape") then
                this.close(state)
                jflow <- 1
            if jflow = 0 then
                let mutable selection : int = hit
                if selection < 0 then
                    let mutable i : int = 0
                    while jflow = 0 && (i < JMath.min(4, count)) do
                        if state.justPressed((JR.nn("Num") + JR.str((i + 1)))) then
                            selection <- i
                            jflow <- 100002
                        if jflow = 200002 then jflow <- 0
                        if jflow = 0 then i <- i + 1
                    if jflow = 100002 then jflow <- 0
                if jflow = 0 then
                    if (this.rerolls > 0) && ((hit = count) || ((selection < 0) && state.justPressed("r"))) then
                        this.rerolls <- this.rerolls - 1
                        this.rerollFrame <- frame
                        jflow <- 1
                    if jflow = 0 then
                        if selection < 0 then
                            if state.justPressed("Right") || state.justPressed("d") then
                                this.focused <- JR.irem((this.focused + 1), count)
                            elif state.justPressed("Left") || state.justPressed("a") then
                                this.focused <- JR.irem(((this.focused + count) - 1), count)
                            if state.justPressed("Space") || state.justPressed("Return") then
                                selection <- this.focused
                        if (selection >= 0) && (selection < count) then
                            this.picked_jfield <- ((box (this.cards.get(selection)) :?> GDUpgradePicker_Card)).id
                            this.pickedFrame <- frame
                            this.close(state)
    
    static member description(graphics: Graphics, text: string, center: int, y: int, width: int) : unit =
        let mutable font : Font = graphics.getFont()
        let mutable start : int = 0
        let mutable row : int = 0
        while (row < 3) && (start < JString.length(text)) do
            let mutable end_ : int = JString.length(text)
            while (end_ > (start + 1)) && (font.stringWidth(JString.substring(text, start, end_)) > width) do
                end_ <- end_ - 1
            if end_ < JString.length(text) then
                let mutable space : int = JString.lastIndexOf(text, int (' '), end_)
                if space > start then
                    end_ <- space
            GDSettingsDialog.center(graphics, JString.substring(text, start, end_), center, (y + (row * font.getHeight())))
            start <- end_
            while (start < JString.length(text)) && ((int (JString.charAt(text, start))) = int (' ')) do
                start <- start + 1
            row <- row + 1
    
    member this.paint(graphics: Graphics, x: int, y: int, width: int, height: int) : unit =
        let mutable jflow = 0
        if ((not (this.opened)) || (width <= 0)) || (height <= 0) then
            jflow <- 1
        if jflow = 0 then
            this.layout(width, height)
            let mutable font : Font = graphics.getFont()
            let mutable color : int = graphics.getColor()
            try
                if this.darken then
                    GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30)
                graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.max(12, (height / 16))))
                GDSettingsDialog.center(graphics, this.title, (x + (width / 2)), (y + (height / 15)))
                let mutable regular : Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, JMath.max(10, (height / 30)))
                graphics.setFont(regular)
                GDSettingsDialog.center(graphics, this.subtitle, (x + (width / 2)), (y + (height / 7)))
                let mutable i : int = 0
                while i < this.cards.size() do
                    let mutable card : GDUpgradePicker_Card = (box (this.cards.get(i)) :?> GDUpgradePicker_Card)
                    let mutable offset : int = 2 + (4 * i)
                    let mutable left : int = x + this.bounds.[offset]
                    let mutable top : int = y + this.bounds.[offset + 1]
                    let mutable w : int = this.bounds.[offset + 2]
                    let mutable h : int = this.bounds.[offset + 3]
                    let mutable center : int = left + (w / 2)
                    GDSettingsDialog.box(graphics, left, top, w, h, (if i = this.focused then 0xffffff else card.color()))
                    GDSettingsDialog.box(graphics, (left + 4), (top + 4), (w - 8), (h - 8), (if i = this.focused then 0x394575 else 0x283253))
                    GDSettingsDialog.text(graphics, (JR.nn(JR.str((i + 1)) + JR.nn("  ")) + JR.nn(card.rarity)), (left + 14), (top + (h / 10)), card.color())
                    GDSettingsDialog.center(graphics, card.badge, center, (top + (h / 4)))
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.max(11, JMath.min((w / 10), (h / 13)))))
                    GDSettingsDialog.center(graphics, card.title, center, (top + ((h * 2) / 5)))
                    graphics.setFont(regular)
                    GDUpgradePicker.description(graphics, card.description, center, (top + ((h * 11) / 20)), (w - 26))
                    GDSettingsDialog.center(graphics, card.stat, center, (top + ((h * 7) / 8)))
                    i <- i + 1
                let mutable button : int = this.bounds.Length - 4
                GDSettingsDialog.box(graphics, (x + this.bounds.[button]), (y + this.bounds.[button + 1]), this.bounds.[button + 2], this.bounds.[button + 3], (if this.rerolls > 0 then 0x395d90 else 0x3e4353))
                GDSettingsDialog.center(graphics, (JR.nn(JR.nn(JR.nn(this.rerollText) + JR.nn(" (")) + JR.str(this.rerolls)) + JR.nn(")")), (x + (width / 2)), ((y + this.bounds.[button + 1]) + (this.bounds.[button + 3] / 2)))
            finally
                graphics.setFont(font)
                graphics.setColor(color)


[<AllowNullLiteral>]
type GDUpgradePicker_Card =
    [<DefaultValue(false)>] val mutable id : string
    [<DefaultValue(false)>] val mutable title : string
    [<DefaultValue(false)>] val mutable description : string
    [<DefaultValue(false)>] val mutable icon : string
    [<DefaultValue(false)>] val mutable rarity : string
    [<DefaultValue(false)>] val mutable badge : string
    [<DefaultValue(false)>] val mutable stat : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDUpgradePicker_Card.jclinitDone then
            GDUpgradePicker_Card.jclinitDone <- true
            GDUpgradePicker_Card.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (id_: string, title: string, description: string, icon: string, rarity: string, badge: string, stat: string) as this =
        {  }
        then
            this.jctor1(id_, title, description, icon, rarity, badge, stat)
    member this.jctor1(id_: string, title: string, description: string, icon: string, rarity: string, badge: string, stat: string) : unit =
        this.id <- id_
        this.title <- title
        this.description <- description
        this.icon <- icon
        this.rarity <- rarity
        this.badge <- badge
        this.stat <- stat
        ()
    
    member this.color() : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if JString.equalsIgnoreCase("Legendary", this.rarity) then
            jret <- 0xffbd42
            jflow <- 1
        if jflow = 0 then
            if JString.equalsIgnoreCase("Epic", this.rarity) then
                jret <- 0xc48aff
                jflow <- 1
            if jflow = 0 then
                if JString.equalsIgnoreCase("Rare", this.rarity) then
                    jret <- 0x61c9ff
                    jflow <- 1
                if jflow = 0 then
                    jret <- 0x7be3b2
                    jflow <- 1
        jret


