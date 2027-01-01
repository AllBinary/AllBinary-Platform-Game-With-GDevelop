namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDQuestUI =
    [<DefaultValue(false)>] val mutable items : LinkedHashMap
    [<DefaultValue(false)>] val mutable enabled : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDQuestUI.jclinitDone then
            GDQuestUI.jclinitDone <- true
            GDQuestUI.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDQuestUI()
    member this.jfields_GDQuestUI() : unit =
        this.items <- (new LinkedHashMap())
        ()
    
    member this.panel(type_: string, title: string, inventory: string, w: int, h: int) : Panel =
        this.enabled <- true
        (new Panel(this, type_, title, inventory, w, h))
    
    member this.reset() : unit =
        this.items.clear()
        this.enabled <- false
    
    member this.quantity(data: GDInstruction, inventory: string, id_: string, count: int) : unit =
        if not (this.items.containsKey(id_)) then
            ignore (this.items.put(id_, (new Item(id_, false))))
        let mutable total : int = JMath.max(0, count)
        this.items.get(id_).count <- total
        data.variables.set(data.scene, (JR.nn(JR.nn(JR.nn(JR.nn("Inventories.") + JR.nn(inventory)) + JR.nn(".")) + JR.nn(id_)) + JR.nn(".Count")), total)
        ()
    
    member this.process_(data: GDInstruction, instruction: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if JString.equals("InventoryUI::DefineItem", instruction) then
            ignore (this.items.put(data.text(data.p(1)), (new Item(data.text(data.p(2)), JString.equals("Consumable", data.text(data.p(5)))))))
            jret <- true
            jflow <- 1
        if jflow = 0 then
            if JString.equals("Inventories::SetItemCount", instruction) then
                this.quantity(data, data.text(data.p(3)), data.text(data.p(4)), JR.d2i(float (data.n(2))))
                jret <- true
                jflow <- 1
            if jflow = 0 then
                if JString.equals("InventoryUI::AddItems", instruction) || JString.equals("Inventories::RemoveItem", instruction) then
                    let mutable id_ : string = data.text(data.p(2))
                    let mutable current : int = (if this.items.containsKey(id_) then this.items.get(id_).count else 0)
                    this.quantity(data, data.text(data.p(1)), id_, (current + ((if JString.endsWith(instruction, "RemoveItem") then -1 else JR.d2i(float (data.n(3)))))))
                    jret <- true
                    jflow <- 1
                if jflow = 0 then
                    if JString.equals("Inventories::SetIsItemEquipped", instruction) then
                        let mutable item : Item = (box (this.items.get(data.text(data.p(2)))) :?> Item)
                        if (JR.same(item, null)) then
                            jret <- false
                            jflow <- 1
                        if jflow = 0 then
                            item.equipped_jfield <- JString.equalsIgnoreCase("yes", data.p(3))
                            jret <- true
                            jflow <- 1
                    if jflow = 0 then
                        data.collect(data.p(0), data.selection)
                        let mutable accepted : bool = false
                        let mutable operation : string = JString.substring(instruction, (JString.lastIndexOf(instruction, "::") + 2))
                        let jarr6 = JR.toArray(data.selection)
                        let mutable ji6 = 0
                        while ji6 < jarr6.Length do
                            let mutable layer : GDGameLayer = (box (jarr6.[ji6]) :?> GDGameLayer)
                            ji6 <- ji6 + 1
                            if not (JR.same(layer.questPanel, Panel.EMPTY)) then
                                accepted <- (let jl = accepted in let jr = layer.questPanel.process_(data, layer, operation) in jl || jr)
                        jret <- accepted
                        jflow <- 1
        jret


[<AllowNullLiteral>]
type Task =
    [<DefaultValue(false)>] val mutable title : string
    [<DefaultValue(false)>] val mutable target_jfield : int
    [<DefaultValue(false)>] val mutable reward : int
    [<DefaultValue(false)>] val mutable progress : int
    [<DefaultValue(false)>] val mutable claimed : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Task.jclinitDone then
            Task.jclinitDone <- true
            Task.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (title: string, target: int, reward: int) as this =
        {  }
        then
            this.jctor1(title, target, reward)
    member this.jctor1(title: string, target: int, reward: int) : unit =
        this.title <- title
        this.target_jfield <- JMath.max(1, target)
        this.reward <- reward
        ()


[<AllowNullLiteral>]
type Item =
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable consumable : bool
    [<DefaultValue(false)>] val mutable count : int
    [<DefaultValue(false)>] val mutable equipped_jfield : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Item.jclinitDone then
            Item.jclinitDone <- true
            Item.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (name: string, consumable: bool) as this =
        {  }
        then
            this.jctor1(name, consumable)
    member this.jctor1(name: string, consumable: bool) : unit =
        this.name <- name
        this.consumable <- consumable
        ()


[<AllowNullLiteral>]
type Panel =
    [<DefaultValue(false)>] val mutable ui : GDQuestUI
    [<DefaultValue(false)>] val mutable type_ : string
    [<DefaultValue(false)>] val mutable title : string
    [<DefaultValue(false)>] val mutable inventory : string
    [<DefaultValue(false)>] val mutable width_jfield : int
    [<DefaultValue(false)>] val mutable height_jfield : int
    [<DefaultValue(false)>] val mutable tasks : LinkedHashMap
    [<DefaultValue(false)>] val mutable opened : bool
    [<DefaultValue(false)>] val mutable interactive : bool
    [<DefaultValue(false)>] val mutable closed_jfield : int64
    [<DefaultValue(false)>] val mutable used : int64
    [<DefaultValue(false)>] val mutable claimed : int64
    [<DefaultValue(false)>] val mutable sampled : int64
    [<DefaultValue(false)>] val mutable banner : string
    [<DefaultValue(false)>] val mutable until : int64
    [<DefaultValue(false)>] val mutable previousScale : float
    [<DefaultValue(false)>] val mutable markerX : int
    [<DefaultValue(false)>] val mutable markerY : int
    [<DefaultValue(false)>] val mutable pointing : bool
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : Panel
    static member EMPTY with get() : Panel = (Panel.jclinit(); Panel.jcell_EMPTY) and set (jvalue: Panel) = (Panel.jclinit(); Panel.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Panel.jclinitDone then Panel.jclinitRun()
    static member private jclinitRun() : unit =
        Panel.jclinitDone <- true
        try Panel.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        Panel.jcell_EMPTY <- (new Panel((new GDQuestUI()), "", "", "", 0, 0))
        ()
    member this.jfields_Panel() : unit =
        this.tasks <- (new LinkedHashMap())
        this.interactive <- true
        this.closed_jfield <- int64 (-1)
        this.used <- int64 (-1)
        this.claimed <- int64 (-1)
        this.sampled <- int64 (-1)
        this.banner <- ""
        this.previousScale <- 1.0
        ()
    
    new (ui: GDQuestUI, type_: string, title: string, inventory: string, width: int, height: int) as this =
        Panel.jclinit()
        {  }
        then
            this.jfields_Panel()
            this.jctor1(ui, type_, title, inventory, width, height)
    member this.jctor1(ui: GDQuestUI, type_: string, title: string, inventory: string, width: int, height: int) : unit =
        this.ui <- ui
        this.type_ <- type_
        this.title <- title
        this.inventory <- inventory
        this.width_jfield <- width
        this.height_jfield <- height
        ()
    
    member this.show(state: GDInstructionState, open_: bool) : unit =
        let mutable jflow = 0
        if this.opened = open_ then
            jflow <- 1
        if jflow = 0 then
            if JString.equals("PauseDialog", this.type_) then
                if open_ then
                    this.previousScale <- state.timeScale
                state.timeScale <- (if open_ then float (0) else this.previousScale)
            this.opened <- open_
            if not (open_) then
                this.closed_jfield <- state.frameIndex()
    
    member this.input(data: GDInstruction, layer: GDGameLayer) : unit =
        let mutable jflow = 0
        let mutable state : GDInstructionState = data.state
        let mutable frame : int64 = state.frameIndex()
        if frame = this.sampled then
            jflow <- 1
        if jflow = 0 then
            this.sampled <- frame
            if (this.opened && state.justPressed("Escape")) && (not (JString.equals("PauseDialog", this.type_))) then
                this.show(state, false)
            if (not (this.opened)) && (not (JString.equals("InventoryBar", this.type_))) then
                jflow <- 1
            if jflow = 0 then
                if JString.equals("MissionsDialog", this.type_) then
                    let mutable row : int = 0
                    let jarr2 = JR.toArray(this.tasks.values())
                    let mutable ji2 = 0
                    while ji2 < jarr2.Length do
                        let mutable task : Task = (box (jarr2.[ji2]) :?> Task)
                        ji2 <- ji2 + 1
                        if ((not (task.claimed)) && (task.progress >= task.target_jfield)) && (state.titleHit(layer, ([| this.width_jfield; this.height_jfield; 12; 54 + (row * 44); this.width_jfield - 24; 40 |] : int[])) = 0) then
                            this.claimed <- frame
                            task.claimed <- true
                            data.variables.set(layer.gdObject, "ClaimedAmount", task.reward)
                        row <- row + 1
                elif JString.equals("PauseDialog", this.type_) then
                    if state.titleHit(layer, ([| this.width_jfield; this.height_jfield; 0; 50; this.width_jfield; this.height_jfield - 50 |] : int[])) = 0 then
                        this.show(state, false)
                elif this.interactive then
                    let mutable slot : int = 0
                    let jarr1 = JR.toArray(this.ui.items.keySet())
                    let mutable ji1 = 0
                    while jflow = 0 && (ji1 < jarr1.Length) do
                        let mutable key : string = (box (jarr1.[ji1]) :?> string)
                        ji1 <- ji1 + 1
                        let mutable item : Item = (box (this.ui.items.get(key)) :?> Item)
                        if item.count < 1 then
                            jflow <- 200001
                        if jflow = 0 then
                            let mutable bar : bool = JString.equals("InventoryBar", this.type_)
                            let mutable x : int = (if bar then slot * 84 else 12)
                            let mutable y : int = (if bar then 8 else 54 + (slot * 44))
                            let mutable w : int = (if bar then 80 else this.width_jfield - 24)
                            if item.consumable && (state.justPressed((JR.nn("Num") + JR.str((slot + 1)))) || (state.titleHit(layer, ([| this.width_jfield; this.height_jfield; x; y; w; (if bar then 88 else 40) |] : int[])) = 0)) then
                                this.ui.quantity(data, this.inventory, key, (item.count - 1))
                                this.used <- frame
                                jflow <- 100001
                            if jflow = 0 then
                                slot <- slot + 1
                        if jflow = 200001 then jflow <- 0
                    if jflow = 100001 then jflow <- 0
    
    member this.process_(data: GDInstruction, layer: GDGameLayer, op: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable state : GDInstructionState = data.state
        this.input(data, layer)
        let jsw3 = op
        let mutable jfall3 = false
        if jflow = 0 && (jfall3 || jsw3 = "IsOpen") then
            jret <- this.opened
            jflow <- 1
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "WasClosed") then
            jret <- this.closed_jfield = state.frameIndex()
            jflow <- 1
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "WasItemUsed") then
            jret <- this.used = state.frameIndex()
            jflow <- 1
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "WasRewardClaimed") then
            jret <- this.claimed = state.frameIndex()
            jflow <- 1
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "Toggle") then
            this.show(state, not (this.opened))
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "Open") then
            this.show(state, true)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "Close") then
            this.show(state, false)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "SetInteractive") then
            this.interactive <- JString.equalsIgnoreCase("yes", data.p(1))
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "StartMission") then
            this.banner <- JR.nn(JR.nn(data.text(data.p(1))) + JR.nn("  -  ")) + JR.nn(data.text(data.p(2)))
            this.until <- JSystem.currentTimeMillis() + int64 (4000L)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "CompleteMission") then
            this.banner <- "Mission complete!"
            this.until <- JSystem.currentTimeMillis() + int64 (4000L)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "AddMission" || jsw3 = "AddObjective") then
            let mutable mission : bool = JString.equals(op, "AddMission")
            ignore (this.tasks.put(data.text(data.p(1)), (new Task(data.text(data.p(2)), JR.d2i(float (data.n((if mission then 4 else 3)))), (if mission then JR.d2i(float (data.n(5))) else 0)))))
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "AddObjectiveProgress" || jsw3 = "CompleteObjective" || jsw3 = "SetMissionProgress" || jsw3 = "AddMissionProgress") then
            let mutable task : Task = (box (this.tasks.get(data.text(data.p(1)))) :?> Task)
            if (JR.same(task, null)) then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                if JString.equals(op, "CompleteObjective") then
                    task.progress <- task.target_jfield
                elif JString.equals(op, "SetMissionProgress") then
                    task.progress <- JR.d2i(float (data.n(2)))
                else
                    task.progress <- task.progress + JR.d2i(float (data.n(2)))
                jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "PointToObject") then
            let mutable targets : ArrayList = (new ArrayList())
            data.collect(data.p(2), targets)
            this.pointing <- not (targets.isEmpty())
            if this.pointing then
                this.markerX <- targets.get(0).gdObject.CenterX()
                this.markerY <- targets.get(0).gdObject.Y() - 16
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "ClearTarget") then
            this.pointing <- false
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || not (false || jsw3 = "IsOpen" || jsw3 = "WasClosed" || jsw3 = "WasItemUsed" || jsw3 = "WasRewardClaimed" || jsw3 = "Toggle" || jsw3 = "Open" || jsw3 = "Close" || jsw3 = "SetInteractive" || jsw3 = "StartMission" || jsw3 = "CompleteMission" || jsw3 = "AddMission" || jsw3 = "AddObjective" || jsw3 = "AddObjectiveProgress" || jsw3 = "CompleteObjective" || jsw3 = "SetMissionProgress" || jsw3 = "AddMissionProgress" || jsw3 = "PointToObject" || jsw3 = "ClearTarget")) then
            jret <- false
            jflow <- 1
            jfall3 <- true
        if jflow = 100003 then jflow <- 0
        if jflow = 0 then
            jret <- true
            jflow <- 1
        jret
    
    member this.paint(graphics: Graphics, x: int, y: int) : unit =
        let mutable jflow = 0
        if JString.endsWith(this.type_, "Dialog") && (not (this.opened)) then
            jflow <- 1
        if jflow = 0 then
            let mutable oldFont : Font = graphics.getFont()
            let mutable oldColor : int = graphics.getColor()
            try
                graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, 16))
                if JString.equals(this.type_, "ObjectiveMarker") then
                    if this.pointing then
                        GDSettingsDialog.center(graphics, "V", this.markerX, this.markerY)
                    jflow <- 1
                if jflow = 0 then
                    if JString.equals(this.type_, "MissionBanner") then
                        if JSystem.currentTimeMillis() < this.until then
                            GDSettingsDialog.box(graphics, x, y, this.width_jfield, 46, 0x263e5b)
                            GDSettingsDialog.center(graphics, this.banner, (x + (this.width_jfield / 2)), (y + 23))
                        jflow <- 1
                    if jflow = 0 then
                        GDSettingsDialog.box(graphics, x, y, this.width_jfield, this.height_jfield, 0x162840)
                        GDSettingsDialog.center(graphics, this.title, (x + (this.width_jfield / 2)), (y + 18))
                        if JString.equals(this.type_, "PauseDialog") then
                            GDSettingsDialog.center(graphics, "Resume", (x + (this.width_jfield / 2)), (y + (this.height_jfield / 2)))
                        elif JString.startsWith(this.type_, "Inventory") then
                            let mutable slot : int = 0
                            let jarr5 = JR.toArray(this.ui.items.values())
                            let mutable ji5 = 0
                            while jflow = 0 && (ji5 < jarr5.Length) do
                                let mutable item : Item = (box (jarr5.[ji5]) :?> Item)
                                ji5 <- ji5 + 1
                                if item.count < 1 then
                                    jflow <- 200005
                                if jflow = 0 then
                                    let mutable bar : bool = JString.equals(this.type_, "InventoryBar")
                                    let mutable left : int = (if bar then (x + (slot * 84)) + 2 else x + 12)
                                    let mutable top : int = (if bar then y + 10 else (y + 54) + (slot * 44))
                                    let mutable w : int = (if bar then 80 else this.width_jfield - 24)
                                    GDSettingsDialog.box(graphics, left, top, w, (if bar then 86 else 40), (if item.equipped_jfield then 0x236e72 else 0x34516c))
                                    GDSettingsDialog.center(graphics, item.name, (left + (w / 2)), (top + ((if bar then 26 else 20))))
                                    if bar then
                                        GDSettingsDialog.center(graphics, (JR.nn("x") + JR.str(item.count)), (left + (w / 2)), (top + 60))
                                    slot <- slot + 1
                                if jflow = 200005 then jflow <- 0
                            if jflow = 100005 then jflow <- 0
                        else
                            let mutable row : int = 0
                            let jarr4 = JR.toArray(this.tasks.values())
                            let mutable ji4 = 0
                            while ji4 < jarr4.Length do
                                let mutable task : Task = (box (jarr4.[ji4]) :?> Task)
                                ji4 <- ji4 + 1
                                let mutable progress : string = JR.nn(JR.str(JMath.min(task.progress, task.target_jfield)) + JR.nn(" / ")) + JR.str(task.target_jfield)
                                let mutable done_ : bool = task.progress >= task.target_jfield
                                let mutable claim : bool = ((not (task.claimed)) && done_) && (task.reward > 0)
                                GDSettingsDialog.text(graphics, (JR.nn(JR.nn(task.title) + JR.nn("   ")) + JR.str(((if claim then JR.nn("Claim ") + JR.str(task.reward) else progress)))), (x + 15), (y + ((if this.opened then 74 + (44 * row) else 45 + (25 * row)))), (if done_ then 0x8ce6aa else 0xe4edf4))
                                row <- row + 1
            finally
                graphics.setFont(oldFont)
                graphics.setColor(oldColor)


