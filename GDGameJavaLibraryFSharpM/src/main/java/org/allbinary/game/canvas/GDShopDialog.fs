namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDShopDialog =
    [<DefaultValue(false)>] val mutable items : ArrayList
    [<DefaultValue(false)>] val mutable groups : ArrayList
    [<DefaultValue(false)>] val mutable byId : HashMap
    [<DefaultValue(false)>] val mutable equipped_jfield : HashMap
    [<DefaultValue(false)>] val mutable balances : HashMap
    [<DefaultValue(false)>] val mutable icons : HashMap
    [<DefaultValue(false)>] val mutable bounds : int[]
    [<DefaultValue(false)>] val mutable title : string
    [<DefaultValue(false)>] val mutable counter : bool
    [<DefaultValue(false)>] val mutable autoEquip : bool
    [<DefaultValue(false)>] val mutable page : int
    [<DefaultValue(false)>] val mutable offset : int
    [<DefaultValue(false)>] val mutable amount_jfield : int
    [<DefaultValue(false)>] val mutable last : int64
    [<DefaultValue(false)>] val mutable closed_jfield : int64
    [<DefaultValue(false)>] val mutable bought_jfield : string
    [<DefaultValue(false)>] val mutable failure_jfield : string
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDShopDialog
    static member EMPTY with get() : GDShopDialog = (GDShopDialog.jclinit(); GDShopDialog.jcell_EMPTY) and set (jvalue: GDShopDialog) = (GDShopDialog.jclinit(); GDShopDialog.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDShopDialog.jclinitDone then GDShopDialog.jclinitRun()
    static member private jclinitRun() : unit =
        GDShopDialog.jclinitDone <- true
        try GDShopDialog.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDShopDialog.jcell_EMPTY <- (new GDShopDialog("", false, false, (Array.zeroCreate<int> (0))))
        ()
    member this.jfields_GDShopDialog() : unit =
        this.items <- (new ArrayList())
        this.groups <- (new ArrayList())
        this.byId <- (new HashMap())
        this.equipped_jfield <- (new HashMap())
        this.balances <- (new HashMap())
        this.icons <- (new HashMap())
        this.last <- int64 (-1)
        this.closed_jfield <- int64 (-1)
        this.bought_jfield <- ""
        this.failure_jfield <- ""
        ()
    
    new (title: string, counter: bool, autoEquip: bool, bounds: int[]) as this =
        GDShopDialog.jclinit()
        {  }
        then
            this.jfields_GDShopDialog()
            this.jctor1(title, counter, autoEquip, bounds)
    member this.jctor1(title: string, counter: bool, autoEquip: bool, bounds: int[]) : unit =
        this.title <- title
        this.counter <- counter
        this.autoEquip <- autoEquip
        this.bounds <- bounds
        ()
    
    member this.icon(key: string, texture: GDWorldImage[]) : unit =
        ignore (this.icons.put(key, texture))
        ()
    
    member this.money(currency: string) : int =
        ((box (this.balances.getOrDefault(currency, Integer.valueOf(0))) :?> Integer)).intValue()
    
    member this.amount() : int =
        this.amount_jfield
    
    member this.count() : int =
        this.items.size()
    
    member this.level(id_: string) : int =
        (if this.byId.containsKey(id_) then ((box (this.byId.get(id_)) :?> GDShopDialog_Item)).level else 0)
    
    member this.image(id_: string) : string =
        (if this.byId.containsKey(id_) then ((box (this.byId.get(id_)) :?> GDShopDialog_Item)).icon else "")
    
    member this.equipped(group: string) : string =
        (box (this.equipped_jfield.getOrDefault(group, "")) :?> string)
    
    member this.failure() : string =
        this.failure_jfield
    
    member this.bought() : string =
        this.bought_jfield
    
    member this.closed(frame: int64) : bool =
        this.closed_jfield = frame
    
    member this.known(id_: string) : bool =
        this.byId.containsKey(id_)
    
    member this.item(id_: string) : GDShopDialog_Item =
        (box (this.byId.get(id_)) :?> GDShopDialog_Item)
    
    member this.money(currency: string, total: int) : unit =
        ignore (this.balances.put(currency, Integer.valueOf(JMath.max(0, total))))
        ()
    
    member this.amount(total: int) : unit =
        this.amount_jfield <- JMath.max(0, total)
    
    member this.reset(layer: GDGameLayer) : unit =
        ignore (this.items.clear())
        ignore (this.groups.clear())
        ignore (this.byId.clear())
        ignore (this.equipped_jfield.clear())
        ignore (this.balances.clear())
        this.amount_jfield <- 0
        this.closed_jfield <- int64 (-1)
        this.last <- int64 (-1)
        this.bought_jfield <- ""
        this.failure_jfield <- ""
        layer.setVisible(this.counter)
        ()
    
    member this.add(id_: string, title: string, description: string, price: int, icon: string, category: string) : unit =
        let mutable jflow = 0
        if JString.isEmpty(id_) || this.byId.containsKey(id_) then
            jflow <- 1
        if jflow = 0 then
            let mutable item : GDShopDialog_Item = (new GDShopDialog_Item(id_, title, description, price, icon, category))
            ignore (this.items.add(item))
            ignore (this.byId.put(id_, item))
            if not (this.groups.contains(category)) then
                ignore (this.groups.add(category))
    
    member this.equip(item: GDShopDialog_Item) : unit =
        if item.equip && (item.level > 0) then
            ignore (this.equipped_jfield.put(item.category, item.id))
    
    member this.save() : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        let mutable data : JSONObject = (new JSONObject())
        let jarr1 = JR.toArray(this.items)
        let mutable ji1 = 0
        while jflow = 0 && (ji1 < jarr1.Length) do
            let mutable item : GDShopDialog_Item = (box (jarr1.[ji1]) :?> GDShopDialog_Item)
            ji1 <- ji1 + 1
            if item.level <= 0 then
                jflow <- 200001
            if jflow = 0 then
                let mutable state : JSONObject = (new JSONObject())
                ignore (state.put("level", item.level))
                ignore (state.put("equipped", JString.equals(item.id, this.equipped(item.category))))
                ignore (data.put(item.id, state))
            if jflow = 200001 then jflow <- 0
        if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            jret <- data.ToString()
            jflow <- 1
        jret
    
    member this.load(saved: string) : unit =
        let mutable jflow = 0
        if JString.isEmpty(saved) then
            jflow <- 1
        if jflow = 0 then
            let mutable data : JSONObject = (new JSONObject(saved))
            let jarr2 = JR.toArray(this.items)
            let mutable ji2 = 0
            while jflow = 0 && (ji2 < jarr2.Length) do
                let mutable item : GDShopDialog_Item = (box (jarr2.[ji2]) :?> GDShopDialog_Item)
                ji2 <- ji2 + 1
                if not (data.has(item.id)) then
                    jflow <- 200002
                if jflow = 0 then
                    let mutable fields : JSONObject = data.getJSONObject(item.id)
                    item.level <- JMath.max(0, fields.getInt("level"))
                    if fields.getBoolean("equipped") then
                        this.equip(item)
                if jflow = 200002 then jflow <- 0
            if jflow = 100002 then jflow <- 0
    
    member this.open_(layer: GDGameLayer, frame: int64) : unit =
        this.page <- 0
        this.offset <- 0
        this.bought_jfield <- ""
        this.failure_jfield <- ""
        this.last <- frame
        this.closed_jfield <- int64 (-1)
        layer.setVisible(true)
        ()
    
    member this.spendTokens(item: GDShopDialog_Item) : unit =
        let mutable jflow = 0
        if item.locked then
            this.failure_jfield <- "Locked"
            jflow <- 1
        if jflow = 0 then
            if item.maxed() then
                if item.equip then
                    this.equip(item)
                else
                    this.failure_jfield <- "MaxLevel"
                jflow <- 1
            if jflow = 0 then
                let mutable funds : int = this.money(item.currency)
                let mutable price : int = item.price()
                if funds < price then
                    this.failure_jfield <- "NotEnoughMoney"
                    jflow <- 1
                if jflow = 0 then
                    this.money(item.currency, (funds - price))
                    item.level <- item.level + 1
                    if this.autoEquip then
                        this.equip(item)
                    this.bought_jfield <- item.id
    
    member this.current(item: GDShopDialog_Item) : bool =
        this.groups.isEmpty() || JString.equals(((box (this.groups.get(this.page)) :?> string)), item.category)
    
    member this.columns() : int =
        JMath.max(1, this.bounds.[2])
    
    member this.rowHeight() : int =
        (if this.columns() > 1 then JMath.min(this.bounds.[8], ((this.bounds.[20] - this.bounds.[3]) / 2)) else this.bounds.[8])
    
    member this.capacity() : int =
        this.columns() * JMath.max(1, (JR.idiv((this.bounds.[20] + this.bounds.[3]), (this.rowHeight() + this.bounds.[3]))))
    
    member this.left(index: int) : int =
        this.bounds.[5] + ((JR.irem(index, this.columns())) * (this.bounds.[7] + this.bounds.[4]))
    
    member this.top(index: int) : int =
        this.bounds.[6] + ((JR.idiv(index, this.columns())) * (this.rowHeight() + this.bounds.[3]))
    
    member this.visibleCount() : int =
        let mutable size : int = 0
        let jarr3 = JR.toArray(this.items)
        let mutable ji3 = 0
        while ji3 < jarr3.Length do
            let mutable item : GDShopDialog_Item = (box (jarr3.[ji3]) :?> GDShopDialog_Item)
            ji3 <- ji3 + 1
            if this.current(item) then
                size <- size + 1
        size
    
    member this.input(state: GDInstructionState, layer: GDGameLayer) : unit =
        let mutable jflow = 0
        if this.counter || (this.last = state.frameIndex()) then
            jflow <- 1
        if jflow = 0 then
            this.last <- state.frameIndex()
            this.bought_jfield <- ""
            this.failure_jfield <- ""
            if not (layer.isVisible()) then
                jflow <- 1
            if jflow = 0 then
                let mutable x : int = state.dialogCoordinate(layer, true)
                let mutable y : int = state.dialogCoordinate(layer, false)
                if state.justPressed("Escape") || ((((x >= this.bounds.[13]) && (x < (this.bounds.[13] + this.bounds.[15]))) && (y >= this.bounds.[14])) && (y < (this.bounds.[14] + this.bounds.[16]))) then
                    this.closed_jfield <- this.last
                    layer.setVisible(false)
                    jflow <- 1
                if jflow = 0 then
                    if (((this.groups.size() > 1) && (x >= this.bounds.[9])) && (y >= this.bounds.[10])) && (y < (this.bounds.[10] + this.bounds.[12])) then
                        let mutable tab : int = JR.idiv((x - this.bounds.[9]), (this.bounds.[11] + this.bounds.[4]))
                        if tab < this.groups.size() then
                            this.page <- tab
                            this.offset <- 0
                        jflow <- 1
                    if jflow = 0 then
                        let mutable size : int = this.visibleCount()
                        if size > this.capacity() then
                            let mutable edge : bool = ((x >= (this.bounds.[0] - 66)) && (x < this.bounds.[0])) && (y >= this.bounds.[6])
                            if state.justPressed("Up") || (edge && (y < (this.bounds.[1] / 2))) then
                                this.offset <- JMath.max(0, (this.offset - this.columns()))
                                jflow <- 1
                            if jflow = 0 then
                                if state.justPressed("Down") || edge then
                                    if (this.offset + this.capacity()) < size then
                                        this.offset <- this.offset + this.columns()
                                    jflow <- 1
                        if jflow = 0 then
                            if (x < 0) || (y < 0) then
                                jflow <- 1
                            if jflow = 0 then
                                let mutable available : int = 0
                                let jarr4 = JR.toArray(this.items)
                                let mutable ji4 = 0
                                while jflow = 0 && (ji4 < jarr4.Length) do
                                    let mutable item : GDShopDialog_Item = (box (jarr4.[ji4]) :?> GDShopDialog_Item)
                                    ji4 <- ji4 + 1
                                    if not (this.current(item)) then
                                        jflow <- 200004
                                    if jflow = 0 then
                                        let mutable index : int = ((let jt = available in available <- available + 1; jt)) - this.offset
                                        if index < 0 then
                                            jflow <- 200004
                                        if jflow = 0 then
                                            if index >= this.capacity() then
                                                jflow <- 100004
                                            if jflow = 0 then
                                                let mutable left : int = this.left(index)
                                                let mutable top : int = this.top(index)
                                                if (((x >= left) && (x < (left + this.bounds.[7]))) && (y >= top)) && (y < (top + this.rowHeight())) then
                                                    this.spendTokens(item)
                                                    jflow <- 1
                                    if jflow = 200004 then jflow <- 0
                                if jflow = 100004 then jflow <- 0
    
    member this.glyph(g: Graphics, key: string, x: int, y: int, size: int) : unit =
        if this.icons.containsKey(key) then
            ((box (this.icons.get(key)) :?> GDWorldImage[])).[0].draw(g, x, y, 0, size, size)
    
    member this.paintRow(g: Graphics, item: GDShopDialog_Item, left: int, top: int) : unit =
        let mutable w : int = this.bounds.[7]
        let mutable h : int = this.rowHeight()
        GDSettingsDialog.box(g, left, top, w, h, (if item.locked then 0x503b54 else 0x283f5e))
        let mutable state : string = (if item.locked then item.lockReason else (if item.maxed() then ((if JString.equals(item.id, this.equipped(item.category)) then "Equipped" else (if item.equip then "Equip" else "Owned"))) else JR.nn(JR.str(item.price()) + JR.nn(" ")) + JR.nn(item.currency)))
        if this.columns() = 1 then
            this.glyph(g, item.icon, (left + 14), (top + ((h - 54) / 2)), 54)
            GDSettingsDialog.text(g, (JR.nn(item.title) + JR.nn(((if item.max > 1 then JR.nn(JR.nn(JR.nn("   ") + JR.str(item.level)) + JR.nn("/")) + JR.str(item.max) else "")))), (left + 86), (top + (h / 3)), 0xffffff)
            GDSettingsDialog.text(g, item.description, (left + 86), (top + ((2 * h) / 3)), 0x99c4ef)
            GDSettingsDialog.box(g, ((left + w) - 177), (top + 16), 158, (h - 32), (if item.locked then 0x7e4863 else 0x1b7260))
            GDSettingsDialog.center(g, state, ((left + w) - 98), (top + (h / 2)))
        else
            let mutable center : int = left + (w / 2)
            this.glyph(g, item.icon, (center - 40), (top + 22), 80)
            GDSettingsDialog.center(g, item.title, center, (top + 122))
            GDSettingsDialog.box(g, (left + 8), ((top + h) - 63), (w - 16), 50, 0x1b7260)
            GDSettingsDialog.center(g, state, center, ((top + h) - 38))
    
    static member paintNotice(g: Graphics, x: int, y: int, message: string) : unit =
        GDShopDialog.jclinit()
        let mutable font : Font = g.getFont()
        let mutable color : int = g.getColor()
        try
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 26))
            let mutable w : int = g.getFont().stringWidth(message) + 22
            GDSettingsDialog.box(g, (x - (w / 2)), (y - 20), w, 40, 0x18354e)
            GDSettingsDialog.center(g, message, x, y)
        finally
            g.setFont(font)
            g.setColor(color)
    
    member this.paint(g: Graphics, x: int, y: int) : unit =
        let mutable jflow = 0
        let mutable original : Font = g.getFont()
        let mutable color : int = g.getColor()
        let mutable width : int = this.bounds.[0]
        let mutable height : int = this.bounds.[1]
        try
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            if this.counter then
                GDSettingsDialog.box(g, (x + 5), (y + 5), (width - 10), (height - 10), 0x162944)
                this.glyph(g, this.title, (x + 13), (y + 7), 32)
                GDSettingsDialog.text(g, Integer.toString_jstatic(this.amount_jfield), (x + 51), (y + (height / 2)), 0xffffff)
                jflow <- 1
            if jflow = 0 then
                GDSettingsDialog.box(g, (x + 15), (y + 15), (width - 30), (height - 30), 0x18263a)
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30))
                GDSettingsDialog.text(g, this.title, (x + this.bounds.[5]), (y + 64), 0xffffff)
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
                GDSettingsDialog.text(g, (JR.nn(JR.nn(JR.nn("Coins ") + JR.str(this.money("Coins"))) + JR.nn("     Gems ")) + JR.str(this.money("Gems"))), (x + (width / 2)), (y + 64), 0xfadb77)
                GDSettingsDialog.box(g, (x + this.bounds.[13]), (y + this.bounds.[14]), this.bounds.[15], this.bounds.[16], 0x9b4564)
                GDSettingsDialog.center(g, "X", ((x + this.bounds.[13]) + (this.bounds.[15] / 2)), ((y + this.bounds.[14]) + (this.bounds.[16] / 2)))
                if this.groups.size() > 1 then
                    let mutable i : int = 0
                    while i < this.groups.size() do
                        let mutable tab : int = (x + this.bounds.[9]) + (i * (this.bounds.[11] + this.bounds.[4]))
                        GDSettingsDialog.box(g, tab, (y + this.bounds.[10]), this.bounds.[11], this.bounds.[12], (if this.page = i then 0x3574aa else 0x324763))
                        GDSettingsDialog.center(g, (box (this.groups.get(i)) :?> string), (tab + (this.bounds.[11] / 2)), ((y + this.bounds.[10]) + (this.bounds.[12] / 2)))
                        i <- i + 1
                let mutable available : int = 0
                let jarr6 = JR.toArray(this.items)
                let mutable ji6 = 0
                while jflow = 0 && (ji6 < jarr6.Length) do
                    let mutable item : GDShopDialog_Item = (box (jarr6.[ji6]) :?> GDShopDialog_Item)
                    ji6 <- ji6 + 1
                    if not (this.current(item)) then
                        jflow <- 200006
                    if jflow = 0 then
                        let mutable index : int = ((let jt = available in available <- available + 1; jt)) - this.offset
                        if index < 0 then
                            jflow <- 200006
                        if jflow = 0 then
                            if index >= this.capacity() then
                                jflow <- 100006
                            if jflow = 0 then
                                this.paintRow(g, item, (x + this.left(index)), (y + this.top(index)))
                    if jflow = 200006 then jflow <- 0
                if jflow = 100006 then jflow <- 0
                if jflow = 0 then
                    let mutable count : int = this.visibleCount()
                    if count > this.capacity() then
                        let mutable edge : int = (x + width) - 61
                        GDSettingsDialog.box(g, edge, (y + this.bounds.[6]), 39, 50, 0x316eaf)
                        GDSettingsDialog.center(g, "^", (edge + 20), ((y + this.bounds.[6]) + 25))
                        GDSettingsDialog.box(g, edge, ((y + height) - 89), 39, 50, 0x316eaf)
                        GDSettingsDialog.center(g, "v", (edge + 20), ((y + height) - 64))
                        GDSettingsDialog.text(g, (JR.nn(JR.nn(JR.nn(JR.str((this.offset + 1)) + JR.nn(" - ")) + JR.str(JMath.min(count, (this.offset + this.capacity())))) + JR.nn(" / ")) + JR.str(count)), (x + this.bounds.[5]), (y + 139), 0xb5deff)
        finally
            g.setFont(original)
            g.setColor(color)


[<AllowNullLiteral>]
type GDShopDialog_Item =
    [<DefaultValue(false)>] val mutable id : string
    [<DefaultValue(false)>] val mutable title : string
    [<DefaultValue(false)>] val mutable description : string
    [<DefaultValue(false)>] val mutable icon : string
    [<DefaultValue(false)>] val mutable category : string
    [<DefaultValue(false)>] val mutable base_ : int
    [<DefaultValue(false)>] val mutable currency : string
    [<DefaultValue(false)>] val mutable lockReason : string
    [<DefaultValue(false)>] val mutable multiplier : float
    [<DefaultValue(false)>] val mutable level : int
    [<DefaultValue(false)>] val mutable max : int
    [<DefaultValue(false)>] val mutable equip : bool
    [<DefaultValue(false)>] val mutable locked : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDShopDialog_Item.jclinitDone then
            GDShopDialog_Item.jclinitDone <- true
            GDShopDialog_Item.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDShopDialog_Item() : unit =
        this.currency <- "Coins"
        this.lockReason <- ""
        this.multiplier <- 1.0
        this.max <- 1
        ()
    
    new (id_: string, title: string, description: string, price: int, icon: string, category: string) as this =
        {  }
        then
            this.jfields_GDShopDialog_Item()
            this.jctor1(id_, title, description, price, icon, category)
    member this.jctor1(id_: string, title: string, description: string, price: int, icon: string, category: string) : unit =
        this.id <- id_
        this.title <- title
        this.description <- description
        this.base_ <- JMath.max(0, price)
        this.icon <- icon
        this.category <- category
        ()
    
    member this.price() : int =
        int (JMath.min(int64 (Integer.MAX_VALUE), JMath.round(((float (this.base_)) * JMath.pow(this.multiplier, float (this.level))))))
    
    member this.maxed() : bool =
        (this.max > 0) && (this.level >= this.max)


