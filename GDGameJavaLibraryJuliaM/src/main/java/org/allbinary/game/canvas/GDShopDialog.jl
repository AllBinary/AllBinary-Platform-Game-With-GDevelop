# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import java.util.HashMap
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.GDWorldImage
# java-import org.json.me.JSONObject

# An in-memory inventory and dialog for game tokens, with no payment or network API. 
mutable struct GDShopDialog <: JObject
    items_pGDShopDialog::Any
    groups_pGDShopDialog::Any
    byId_pGDShopDialog::Any
    equipped_pGDShopDialog::Any
    balances_pGDShopDialog::Any
    icons_pGDShopDialog::Any
    bounds_pGDShopDialog::Any
    title_pGDShopDialog::Any
    counter_pGDShopDialog::Bool
    autoEquip_pGDShopDialog::Bool
    page_pGDShopDialog::Int32
    offset_pGDShopDialog::Int32
    amount_pGDShopDialog::Int32
    last_pGDShopDialog::Int64
    closed_pGDShopDialog::Int64
    bought_pGDShopDialog::Any
    failure_pGDShopDialog::Any
    GDShopDialog() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, false, false, Int32(0), Int32(0), Int32(0), Int64(0), Int64(0), nothing, nothing)
end

const GDShopDialog_EMPTYValue = Ref{Any}(nothing)
const GDShopDialog_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDShopDialog})
    initializeJavaClass(GDShopDialog)
    if !GDShopDialog_EMPTYSet[]
        GDShopDialog_EMPTYSet[] = true
        GDShopDialog_EMPTYValue[] = AllBinary.newGDShopDialog("", false, false, jNewArray(Int32, (0 % Int32), Int32(0)))
    end
    GDShopDialog_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDShopDialog}, value)
    initializeJavaClass(GDShopDialog)
    GDShopDialog_EMPTYSet[] = true
    GDShopDialog_EMPTYValue[] = value
end
const GDShopDialog_javaInit = JClassInit()
function initializeJavaClass(::Type{GDShopDialog})
    GDShopDialog_javaInit.state[] == 2 && return nothing
    jInitialize!(GDShopDialog_javaInit, GDShopDialog) do
        GDShopDialog_EMPTYValue[] = nothing
        GDShopDialog_EMPTYSet[] = true
        GDShopDialog_EMPTYValue[] = AllBinary.newGDShopDialog("", false, false, jNewArray(Int32, (0 % Int32), Int32(0)))
    end
    nothing
end


function initFieldsGDShopDialog(this::GDShopDialog)
    this.items_pGDShopDialog = AllBinary.newArrayList()
    this.groups_pGDShopDialog = AllBinary.newArrayList()
    this.byId_pGDShopDialog = AllBinary.newHashMap()
    this.equipped_pGDShopDialog = AllBinary.newHashMap()
    this.balances_pGDShopDialog = AllBinary.newHashMap()
    this.icons_pGDShopDialog = AllBinary.newHashMap()
    
    
    
    
    
    
    
    this.last_pGDShopDialog = jNarrow(Int64, -(1 % Int32))
    this.closed_pGDShopDialog = jNarrow(Int64, -(1 % Int32))
    this.bought_pGDShopDialog = ""
    this.failure_pGDShopDialog = ""
    nothing
end


function initGDShopDialog(this::GDShopDialog, title, counter, autoEquip, bounds)
        initFieldsGDShopDialog(this)
        this.title_pGDShopDialog = title
        this.counter_pGDShopDialog = counter
        this.autoEquip_pGDShopDialog = autoEquip
        this.bounds_pGDShopDialog = bounds
        nothing
end

function newGDShopDialog(title, counter, autoEquip, bounds)
    initializeJavaClass(GDShopDialog)
    this = GDShopDialog()
    initGDShopDialog(this, title, counter, autoEquip, bounds)
    this
end


function icon(this::GDShopDialog, key, texture)
        AllBinary.put(this.icons_pGDShopDialog, key, texture)
        nothing
end


function money(this::GDShopDialog, currency)
        return jAs(Int32, AllBinary.getOrDefault(this.balances_pGDShopDialog, currency, (0 % Int32)))
end


function amount(this::GDShopDialog)
        return this.amount_pGDShopDialog
end


function count(this::GDShopDialog)
        return AllBinary.size(this.items_pGDShopDialog)
end


function level(this::GDShopDialog, id)
        return jAs(Int32, (AllBinary.containsKey(this.byId_pGDShopDialog, id) ? AllBinary.get(this.byId_pGDShopDialog, id).level : (0 % Int32)))
end


function image(this::GDShopDialog, id)
        return (AllBinary.containsKey(this.byId_pGDShopDialog, id) ? AllBinary.get(this.byId_pGDShopDialog, id).icon : "")
end


function equipped(this::GDShopDialog, group)
        return AllBinary.getOrDefault(this.equipped_pGDShopDialog, group, "")
end


function failure(this::GDShopDialog)
        return this.failure_pGDShopDialog
end


function bought(this::GDShopDialog)
        return this.bought_pGDShopDialog
end


function closed(this::GDShopDialog, frame)
        frame = jAs(Int64, frame)
        return this.closed_pGDShopDialog == frame
end


function known(this::GDShopDialog, id)
        return AllBinary.containsKey(this.byId_pGDShopDialog, id)
end


function item(this::GDShopDialog, id)
        return AllBinary.get(this.byId_pGDShopDialog, id)
end


function money(this::GDShopDialog, currency, total)
        total = jAs(Int32, total)
        AllBinary.put(this.balances_pGDShopDialog, currency, Base.max((0 % Int32), total))
        nothing
end


function amount(this::GDShopDialog, total)
        total = jAs(Int32, total)
        this.amount_pGDShopDialog = Base.max((0 % Int32), total)
        nothing
end


function reset(this::GDShopDialog, layer::jOverloadType(:GDGameLayer))
        AllBinary.clear(this.items_pGDShopDialog)
        AllBinary.clear(this.groups_pGDShopDialog)
        AllBinary.clear(this.byId_pGDShopDialog)
        AllBinary.clear(this.equipped_pGDShopDialog)
        AllBinary.clear(this.balances_pGDShopDialog)
        this.amount_pGDShopDialog = (0 % Int32)
        this.closed_pGDShopDialog = jNarrow(Int64, -(1 % Int32))
        this.last_pGDShopDialog = jNarrow(Int64, -(1 % Int32))
        this.bought_pGDShopDialog = ""
        this.failure_pGDShopDialog = ""
        AllBinary.setVisible(layer, this.counter_pGDShopDialog)
        nothing
end


function add(this::GDShopDialog, id, title, description, price, icon, category)
        price = jAs(Int32, price)
        if Base.isempty(id) || AllBinary.containsKey(this.byId_pGDShopDialog, id)
            return
        end
        local item = AllBinary.newItem(id, title, description, price, icon, category)
        AllBinary.add(this.items_pGDShopDialog, item)
        AllBinary.put(this.byId_pGDShopDialog, id, item)
        if !AllBinary.contains(this.groups_pGDShopDialog, category)
            AllBinary.add(this.groups_pGDShopDialog, category)
        end
        nothing
end


function equip(this::GDShopDialog, item::jOverloadType(:Item))
        if item.equip && item.level > (0 % Int32)
            AllBinary.put(this.equipped_pGDShopDialog, item.category, item.id)
        end
        nothing
end


function save(this::GDShopDialog)
        local data = AllBinary.newJSONObject()
        for item in jIterable(this.items_pGDShopDialog)
            if item.level <= (0 % Int32)
                continue
            end
            local state = AllBinary.newJSONObject()
            AllBinary.put(state, "level", item.level)
            AllBinary.put(state, "equipped", AllBinary.equals(item.id, AllBinary.equipped(this, item.category)))
            AllBinary.put(data, item.id, state)
        end
        return AllBinary.toString(data)
end


function load(this::GDShopDialog, saved)
        if Base.isempty(saved)
            return
        end
        local data = AllBinary.newJSONObject(saved)
        for item in jIterable(this.items_pGDShopDialog)
            if !AllBinary.has(data, item.id)
                continue
            end
            local fields = AllBinary.getJSONObject(data, item.id)
            item.level = Base.max((0 % Int32), AllBinary.getInt(fields, "level"))
            if AllBinary.getBoolean(fields, "equipped")
                AllBinary.equip(this, item)
            end
        end
        nothing
end


function open(this::GDShopDialog, layer::jOverloadType(:GDGameLayer), frame)
        frame = jAs(Int64, frame)
        this.page_pGDShopDialog = (0 % Int32)
        this.offset_pGDShopDialog = (0 % Int32)
        this.bought_pGDShopDialog = ""
        this.failure_pGDShopDialog = ""
        this.last_pGDShopDialog = frame
        this.closed_pGDShopDialog = jNarrow(Int64, -(1 % Int32))
        AllBinary.setVisible(layer, true)
        nothing
end


function spendTokens(this::GDShopDialog, item::jOverloadType(:Item))
        if item.locked
            this.failure_pGDShopDialog = "Locked"
            return
        end
        if AllBinary.maxed(item)
            if item.equip
                AllBinary.equip(this, item)
            else
                this.failure_pGDShopDialog = "MaxLevel"
            end
            return
        end
        local funds::Int32 = AllBinary.money(this, item.currency)
        local price::Int32 = AllBinary.price(item)
        if funds < price
            this.failure_pGDShopDialog = "NotEnoughMoney"
            return
        end
        AllBinary.money(this, item.currency, funds - price)
        item.level += true
        if this.autoEquip_pGDShopDialog
            AllBinary.equip(this, item)
        end
        this.bought_pGDShopDialog = item.id
        nothing
end


function current(this::GDShopDialog, item::jOverloadType(:Item))
        return AllBinary.isEmpty(this.groups_pGDShopDialog) || AllBinary.equals(AllBinary.get(this.groups_pGDShopDialog, this.page_pGDShopDialog), item.category)
end


function columns(this::GDShopDialog)
        return jAs(Int32, Base.max((1 % Int32), this.bounds_pGDShopDialog[(2 % Int32) + 1]))
end


function rowHeight(this::GDShopDialog)
        return jAs(Int32, (AllBinary.columns(this) > (1 % Int32) ? Base.min(this.bounds_pGDShopDialog[(8 % Int32) + 1], jDivide((this.bounds_pGDShopDialog[(20 % Int32) + 1] - this.bounds_pGDShopDialog[(3 % Int32) + 1]), (2 % Int32))) : this.bounds_pGDShopDialog[(8 % Int32) + 1]))
end


function capacity(this::GDShopDialog)
        return jAs(Int32, jMul(AllBinary.columns(this), Base.max((1 % Int32), jDivide((this.bounds_pGDShopDialog[(20 % Int32) + 1] + this.bounds_pGDShopDialog[(3 % Int32) + 1]), (AllBinary.rowHeight(this) + this.bounds_pGDShopDialog[(3 % Int32) + 1])))))
end


function left(this::GDShopDialog, index)
        index = jAs(Int32, index)
        return this.bounds_pGDShopDialog[(5 % Int32) + 1] + index % AllBinary.columns(this) * (this.bounds_pGDShopDialog[(7 % Int32) + 1] + this.bounds_pGDShopDialog[(4 % Int32) + 1])
end


function top(this::GDShopDialog, index)
        index = jAs(Int32, index)
        return this.bounds_pGDShopDialog[(6 % Int32) + 1] + jDivide(index, AllBinary.columns(this)) * (AllBinary.rowHeight(this) + this.bounds_pGDShopDialog[(3 % Int32) + 1])
end


function visibleCount(this::GDShopDialog)
        local size::Int32 = (0 % Int32)
        for item in jIterable(this.items_pGDShopDialog)
            if AllBinary.current(this, item)
                size += Int32(1)
            end
        end
        return size
end


function input(this::GDShopDialog, state::jOverloadType(:GDInstructionState), layer::jOverloadType(:GDGameLayer))
        if this.counter_pGDShopDialog || this.last_pGDShopDialog == AllBinary.frameIndex(state)
            return
        end
        this.last_pGDShopDialog = AllBinary.frameIndex(state)
        this.bought_pGDShopDialog = ""
        this.failure_pGDShopDialog = ""
        if !AllBinary.isVisible(layer)
            return
        end
        local x::Int32 = AllBinary.dialogCoordinate(state, layer, true)
        local y::Int32 = AllBinary.dialogCoordinate(state, layer, false)
        if AllBinary.justPressed(state, "Escape") || (x >= this.bounds_pGDShopDialog[(13 % Int32) + 1] && x < this.bounds_pGDShopDialog[(13 % Int32) + 1] + this.bounds_pGDShopDialog[(15 % Int32) + 1] && y >= this.bounds_pGDShopDialog[(14 % Int32) + 1] && y < this.bounds_pGDShopDialog[(14 % Int32) + 1] + this.bounds_pGDShopDialog[(16 % Int32) + 1])
            this.closed_pGDShopDialog = this.last_pGDShopDialog
            AllBinary.setVisible(layer, false)
            return
        end
        if AllBinary.size(this.groups_pGDShopDialog) > (1 % Int32) && x >= this.bounds_pGDShopDialog[(9 % Int32) + 1] && y >= this.bounds_pGDShopDialog[(10 % Int32) + 1] && y < this.bounds_pGDShopDialog[(10 % Int32) + 1] + this.bounds_pGDShopDialog[(12 % Int32) + 1]
            local tab::Int32 = jDivide((x - this.bounds_pGDShopDialog[(9 % Int32) + 1]), (this.bounds_pGDShopDialog[(11 % Int32) + 1] + this.bounds_pGDShopDialog[(4 % Int32) + 1]))
            if tab < AllBinary.size(this.groups_pGDShopDialog)
                this.page_pGDShopDialog = tab
                this.offset_pGDShopDialog = (0 % Int32)
            end
            return
        end
        local size::Int32 = AllBinary.visibleCount(this)
        if size > AllBinary.capacity(this)
            local edge::Bool = x >= this.bounds_pGDShopDialog[(0 % Int32) + 1] - (66 % Int32) && x < this.bounds_pGDShopDialog[(0 % Int32) + 1] && y >= this.bounds_pGDShopDialog[(6 % Int32) + 1]
            if AllBinary.justPressed(state, "Up") || (edge && y < jDivide(this.bounds_pGDShopDialog[(1 % Int32) + 1], (2 % Int32)))
                this.offset_pGDShopDialog = Base.max((0 % Int32), this.offset_pGDShopDialog - AllBinary.columns(this))
                return
            end
            if AllBinary.justPressed(state, "Down") || edge
                if this.offset_pGDShopDialog + AllBinary.capacity(this) < size
                    this.offset_pGDShopDialog += AllBinary.columns(this)
                end
                return
            end
        end
        if x < (0 % Int32) || y < (0 % Int32)
            return
        end
        local available::Int32 = (0 % Int32)
        for item in jIterable(this.items_pGDShopDialog)
            if !AllBinary.current(this, item)
                continue
            end
            local index::Int32 = (let old = available; available += Int32(1); old end) - this.offset_pGDShopDialog
            if index < (0 % Int32)
                continue
            end
            if index >= AllBinary.capacity(this)
                break
            end
            local left::Int32 = AllBinary.left(this, index)
            local top::Int32 = AllBinary.top(this, index)
            if x >= left && x < left + this.bounds_pGDShopDialog[(7 % Int32) + 1] && y >= top && y < top + AllBinary.rowHeight(this)
                AllBinary.spendTokens(this, item)
                return
            end
        end
        nothing
end


function glyph(this::GDShopDialog, g::jOverloadType(:Graphics), key, x, y, size)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        size = jAs(Int32, size)
        if AllBinary.containsKey(this.icons_pGDShopDialog, key)
            AllBinary.draw(AllBinary.get(this.icons_pGDShopDialog, key)[(0 % Int32) + 1], g, x, y, (0 % Int32), size, size)
        end
        nothing
end


function paintRow(this::GDShopDialog, g::jOverloadType(:Graphics), item::jOverloadType(:Item), left, top)
        left = jAs(Int32, left)
        top = jAs(Int32, top)
        local w::Int32 = this.bounds_pGDShopDialog[(7 % Int32) + 1]
        local h::Int32 = AllBinary.rowHeight(this)
        AllBinary.box(GDSettingsDialog, g, left, top, w, h, (item.locked ? (0x503b54 % Int32) : (0x283f5e % Int32)))
        local state = (item.locked ? item.lockReason : (AllBinary.maxed(item) ? ((AllBinary.equals(item.id, AllBinary.equipped(this, item.category)) ? "Equipped" : (item.equip ? "Equip" : "Owned"))) : jstr(jstr(AllBinary.price(item)) * jstr(" ")) * jstr(item.currency)))
        if AllBinary.columns(this) == (1 % Int32)
            AllBinary.glyph(this, g, item.icon, left + (14 % Int32), top + jDivide((h - (54 % Int32)), (2 % Int32)), (54 % Int32))
            AllBinary.text(GDSettingsDialog, g, jAdd(item.title, ((item.max > (1 % Int32) ? jstr(jstr(jstr("   ") * jstr(item.level)) * jstr("/")) * jstr(item.max) : ""))), left + (86 % Int32), top + jDivide(h, (3 % Int32)), (0xffffff % Int32))
            AllBinary.text(GDSettingsDialog, g, item.description, left + (86 % Int32), top + jDivide((2 % Int32) * h, (3 % Int32)), (0x99c4ef % Int32))
            AllBinary.box(GDSettingsDialog, g, left + w - (177 % Int32), top + (16 % Int32), (158 % Int32), h - (32 % Int32), (item.locked ? (0x7e4863 % Int32) : (0x1b7260 % Int32)))
            AllBinary.center(GDSettingsDialog, g, state, left + w - (98 % Int32), top + jDivide(h, (2 % Int32)))
        else
            local center::Int32 = left + jDivide(w, (2 % Int32))
            AllBinary.glyph(this, g, item.icon, center - (40 % Int32), top + (22 % Int32), (80 % Int32))
            AllBinary.center(GDSettingsDialog, g, item.title, center, top + (122 % Int32))
            AllBinary.box(GDSettingsDialog, g, left + (8 % Int32), top + h - (63 % Int32), w - (16 % Int32), (50 % Int32), (0x1b7260 % Int32))
            AllBinary.center(GDSettingsDialog, g, state, center, top + h - (38 % Int32))
        end
        nothing
end


function paintNotice(::Type{GDShopDialog}, g::jOverloadType(:Graphics), x, y, message)
        initializeJavaClass(GDShopDialog)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local font = AllBinary.getFont(g)
        local color::Int32 = AllBinary.getColor(g)
        try
            AllBinary.setFont(g, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), (26 % Int32)))
            local w::Int32 = jAdd(AllBinary.stringWidth(AllBinary.getFont(g), message), (22 % Int32))
            AllBinary.box(GDSettingsDialog, g, x - jDivide(w, (2 % Int32)), y - (20 % Int32), w, (40 % Int32), (0x18354e % Int32))
            AllBinary.center(GDSettingsDialog, g, message, x, y)
        finally
            AllBinary.setFont(g, font)
            AllBinary.setColor(g, color)
        end
        nothing
end


function paint(this::GDShopDialog, g::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local original = AllBinary.getFont(g)
        local color::Int32 = AllBinary.getColor(g)
        local width::Int32 = this.bounds_pGDShopDialog[(0 % Int32) + 1]
        local height::Int32 = this.bounds_pGDShopDialog[(1 % Int32) + 1]
        try
            AllBinary.setFont(g, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), (22 % Int32)))
            if this.counter_pGDShopDialog
                AllBinary.box(GDSettingsDialog, g, x + (5 % Int32), y + (5 % Int32), width - (10 % Int32), height - (10 % Int32), (0x162944 % Int32))
                AllBinary.glyph(this, g, this.title_pGDShopDialog, x + (13 % Int32), y + (7 % Int32), (32 % Int32))
                AllBinary.text(GDSettingsDialog, g, jstr(this.amount_pGDShopDialog), x + (51 % Int32), y + jDivide(height, (2 % Int32)), (0xffffff % Int32))
                return
            end
            AllBinary.box(GDSettingsDialog, g, x + (15 % Int32), y + (15 % Int32), width - (30 % Int32), height - (30 % Int32), (0x18263a % Int32))
            AllBinary.setFont(g, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), (30 % Int32)))
            AllBinary.text(GDSettingsDialog, g, this.title_pGDShopDialog, x + this.bounds_pGDShopDialog[(5 % Int32) + 1], y + (64 % Int32), (0xffffff % Int32))
            AllBinary.setFont(g, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), (22 % Int32)))
            AllBinary.text(GDSettingsDialog, g, jstr(jstr(jstr("Coins ") * jstr(AllBinary.money(this, "Coins"))) * jstr("     Gems ")) * jstr(AllBinary.money(this, "Gems")), x + jDivide(width, (2 % Int32)), y + (64 % Int32), (0xfadb77 % Int32))
            AllBinary.box(GDSettingsDialog, g, x + this.bounds_pGDShopDialog[(13 % Int32) + 1], y + this.bounds_pGDShopDialog[(14 % Int32) + 1], this.bounds_pGDShopDialog[(15 % Int32) + 1], this.bounds_pGDShopDialog[(16 % Int32) + 1], (0x9b4564 % Int32))
            AllBinary.center(GDSettingsDialog, g, "X", x + this.bounds_pGDShopDialog[(13 % Int32) + 1] + jDivide(this.bounds_pGDShopDialog[(15 % Int32) + 1], (2 % Int32)), y + this.bounds_pGDShopDialog[(14 % Int32) + 1] + jDivide(this.bounds_pGDShopDialog[(16 % Int32) + 1], (2 % Int32)))
            if AllBinary.size(this.groups_pGDShopDialog) > (1 % Int32)
                let
                    local i::Int32 = (0 % Int32)
                    while i < AllBinary.size(this.groups_pGDShopDialog)
                    local tab::Int32 = x + this.bounds_pGDShopDialog[(9 % Int32) + 1] + i * (this.bounds_pGDShopDialog[(11 % Int32) + 1] + this.bounds_pGDShopDialog[(4 % Int32) + 1])
                    AllBinary.box(GDSettingsDialog, g, tab, y + this.bounds_pGDShopDialog[(10 % Int32) + 1], this.bounds_pGDShopDialog[(11 % Int32) + 1], this.bounds_pGDShopDialog[(12 % Int32) + 1], (this.page_pGDShopDialog == i ? (0x3574aa % Int32) : (0x324763 % Int32)))
                    AllBinary.center(GDSettingsDialog, g, AllBinary.get(this.groups_pGDShopDialog, i), tab + jDivide(this.bounds_pGDShopDialog[(11 % Int32) + 1], (2 % Int32)), y + this.bounds_pGDShopDialog[(10 % Int32) + 1] + jDivide(this.bounds_pGDShopDialog[(12 % Int32) + 1], (2 % Int32)))
                        i += Int32(1)
                    end
                end
            end
            local available::Int32 = (0 % Int32)
            for item in jIterable(this.items_pGDShopDialog)
                if !AllBinary.current(this, item)
                    continue
                end
                local index::Int32 = (let old = available; available += Int32(1); old end) - this.offset_pGDShopDialog
                if index < (0 % Int32)
                    continue
                end
                if index >= AllBinary.capacity(this)
                    break
                end
                AllBinary.paintRow(this, g, item, x + AllBinary.left(this, index), y + AllBinary.top(this, index))
            end
            local count::Int32 = AllBinary.visibleCount(this)
            if count > AllBinary.capacity(this)
                local edge::Int32 = x + width - (61 % Int32)
                AllBinary.box(GDSettingsDialog, g, edge, y + this.bounds_pGDShopDialog[(6 % Int32) + 1], (39 % Int32), (50 % Int32), (0x316eaf % Int32))
                AllBinary.center(GDSettingsDialog, g, "^", edge + (20 % Int32), y + this.bounds_pGDShopDialog[(6 % Int32) + 1] + (25 % Int32))
                AllBinary.box(GDSettingsDialog, g, edge, y + height - (89 % Int32), (39 % Int32), (50 % Int32), (0x316eaf % Int32))
                AllBinary.center(GDSettingsDialog, g, "v", edge + (20 % Int32), y + height - (64 % Int32))
                AllBinary.text(GDSettingsDialog, g, jstr(jstr(jstr(jstr((this.offset_pGDShopDialog + (1 % Int32))) * jstr(" - ")) * jstr(Base.min(count, this.offset_pGDShopDialog + AllBinary.capacity(this)))) * jstr(" / ")) * jstr(count), x + this.bounds_pGDShopDialog[(5 % Int32) + 1], y + (139 % Int32), (0xb5deff % Int32))
            end
        finally
            AllBinary.setFont(g, original)
            AllBinary.setColor(g, color)
        end
        nothing
end

mutable struct Item <: JObject
    id::Any
    title::Any
    description::Any
    icon::Any
    category::Any
    base::Int32
    currency::Any
    lockReason::Any
    multiplier::Float64
    level::Int32
    max::Int32
    equip::Bool
    locked::Bool
    Item() = new(nothing, nothing, nothing, nothing, nothing, Int32(0), nothing, nothing, 0.0, Int32(0), Int32(0), false, false)
end


function initFieldsItem(this::Item)
        
        
        
        
        
        
        this.currency = "Coins"
        this.lockReason = ""
        this.multiplier = 1.0
        
        this.max = (1 % Int32)
        
        
    nothing
end
    

function initItem(this::Item, id, title, description, price, icon, category)
        price = jAs(Int32, price)
        initFieldsItem(this)
            this.id = id
            this.title = title
            this.description = description
            this.base = Base.max((0 % Int32), price)
            this.icon = icon
            this.category = category
        nothing
end

function newItem(id, title, description, price, icon, category)
    initializeJavaClass(Item)
    this = Item()
    initItem(this, id, title, description, price, icon, category)
    this
end
    

function price(this::Item)
            return jNarrow(Int32, Base.min(staticGet_MAX_VALUE(Integer), jMath_round(Float64(this.base) * jMath_pow(this.multiplier, this.level))))
end
    

function maxed(this::Item)
            return this.max > (0 % Int32) && this.level >= this.max
end

