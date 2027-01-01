# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import java.util.LinkedHashMap
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.GDGameLayer

# Shared state of the objective, inventory and pause panels in a scene. 
mutable struct GDQuestUI <: JObject
    items_pGDQuestUI::Any
    enabled::Bool
    GDQuestUI() = new(nothing, false)
end


function initFieldsGDQuestUI(this::GDQuestUI)
    this.items_pGDQuestUI = AllBinary.newLinkedHashMap()
    
    nothing
end

function initGDQuestUI(this::GDQuestUI)
    initFieldsGDQuestUI(this)
end

function newGDQuestUI()
    this = GDQuestUI()
    initGDQuestUI(this)
    this
end


function panel(this::GDQuestUI, type_, title, inventory, w, h)
        w = jAs(Int32, w)
        h = jAs(Int32, h)
        this.enabled = true
        return AllBinary.newPanel(this, type_, title, inventory, w, h)
end


function reset(this::GDQuestUI)
        AllBinary.clear(this.items_pGDQuestUI)
        this.enabled = false
        nothing
end


function quantity(this::GDQuestUI, data::jOverloadType(:GDInstruction), inventory, id, count)
        count = jAs(Int32, count)
        if !AllBinary.containsKey(this.items_pGDQuestUI, id)
            AllBinary.put(this.items_pGDQuestUI, id, AllBinary.newItem(id, false))
        end
        local total::Int32 = Base.max((0 % Int32), count)
        let jO = AllBinary.get(this.items_pGDQuestUI, id); jO.count = total; end
        AllBinary.set(data.variables, data.scene, jstr(jstr(jstr(jstr("Inventories.") * jstr(inventory)) * jstr(".")) * jstr(id)) * jstr(".Count"), total)
        nothing
end


function process(this::GDQuestUI, data::jOverloadType(:GDInstruction), instruction)
        if ("InventoryUI::DefineItem" == instruction)
            AllBinary.put(this.items_pGDQuestUI, AllBinary.text(data, AllBinary.p(data, (1 % Int32))), AllBinary.newItem(AllBinary.text(data, AllBinary.p(data, (2 % Int32))), ("Consumable" == AllBinary.text(data, AllBinary.p(data, (5 % Int32))))))
            return true
        end
        if ("Inventories::SetItemCount" == instruction)
            AllBinary.quantity(this, data, AllBinary.text(data, AllBinary.p(data, (3 % Int32))), AllBinary.text(data, AllBinary.p(data, (4 % Int32))), jNarrow(Int32, AllBinary.n(data, (2 % Int32))))
            return true
        end
        if ("InventoryUI::AddItems" == instruction) || ("Inventories::RemoveItem" == instruction)
            local id = AllBinary.text(data, AllBinary.p(data, (2 % Int32)))
            local current::Int32 = (AllBinary.containsKey(this.items_pGDQuestUI, id) ? AllBinary.get(this.items_pGDQuestUI, id).count : (0 % Int32))
            AllBinary.quantity(this, data, AllBinary.text(data, AllBinary.p(data, (1 % Int32))), id, current + ((jEndsWith(instruction, "RemoveItem") ? -(1 % Int32) : jNarrow(Int32, AllBinary.n(data, (3 % Int32))))))
            return true
        end
        if ("Inventories::SetIsItemEquipped" == instruction)
            local item = AllBinary.get(this.items_pGDQuestUI, AllBinary.text(data, AllBinary.p(data, (2 % Int32))))
            if item === nothing
                return false
            end
            item.equipped = jEqualsIgnoreCase("yes", AllBinary.p(data, (3 % Int32)))
            return true
        end
        AllBinary.collect(data, AllBinary.p(data, (0 % Int32)), data.selection)
        local accepted::Bool = false
        local operation = jSubstring(instruction, jAdd(jLastIndexOf(instruction, "::"), (2 % Int32)))
        for layer in jIterable(data.selection)
            if layer.questPanel != staticGet_EMPTY(Panel)
                accepted = jCompound((|), accepted, AllBinary.process(layer.questPanel, data, layer, operation))
            end
        end
        return accepted
end

mutable struct Task <: JObject
    title::Any
    target::Int32
    reward::Int32
    progress::Int32
    claimed::Bool
    Task() = new(nothing, Int32(0), Int32(0), Int32(0), false)
end


function initFieldsTask(this::Task)
        
        
        
        
        
    nothing
end
    

function initTask(this::Task, title, target, reward)
        target = jAs(Int32, target)
        initFieldsTask(this)
            this.title = title
            this.target = Base.max((1 % Int32), target)
            this.reward = reward
        nothing
end

function newTask(title, target, reward)
    initializeJavaClass(Task)
    this = Task()
    initTask(this, title, target, reward)
    this
end

mutable struct Item <: JObject
    name::Any
    consumable::Bool
    count::Int32
    equipped::Bool
    Item() = new(nothing, false, Int32(0), false)
end


function initFieldsItem(this::Item)
        
        
        
        
    nothing
end
    

function initItem(this::Item, name, consumable)
        initFieldsItem(this)
            this.name = name
            this.consumable = consumable
        nothing
end

function newItem(name, consumable)
    initializeJavaClass(Item)
    this = Item()
    initItem(this, name, consumable)
    this
end

mutable struct Panel <: JObject
    ui_pPanel::Any
    type__pPanel::Any
    title_pPanel::Any
    inventory_pPanel::Any
    width_pPanel::Int32
    height_pPanel::Int32
    tasks_pPanel::Any
    opened_pPanel::Bool
    interactive_pPanel::Bool
    closed_pPanel::Int64
    used_pPanel::Int64
    claimed_pPanel::Int64
    sampled_pPanel::Int64
    banner_pPanel::Any
    until_pPanel::Int64
    previousScale_pPanel::Float64
    markerX_pPanel::Int32
    markerY_pPanel::Int32
    pointing_pPanel::Bool
    Panel() = new(nothing, nothing, nothing, nothing, Int32(0), Int32(0), nothing, false, false, Int64(0), Int64(0), Int64(0), Int64(0), nothing, Int64(0), 0.0, Int32(0), Int32(0), false)
end

    const Panel_EMPTYValue = Ref{Any}(nothing)
const Panel_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{Panel})
    initializeJavaClass(Panel)
    if !Panel_EMPTYSet[]
        Panel_EMPTYSet[] = true
        Panel_EMPTYValue[] = AllBinary.newPanel(AllBinary.newGDQuestUI(), "", "", "", (0 % Int32), (0 % Int32))
    end
    Panel_EMPTYValue[]
end
function staticSet_EMPTY(::Type{Panel}, value)
    initializeJavaClass(Panel)
    Panel_EMPTYSet[] = true
    Panel_EMPTYValue[] = value
end
const Panel_javaInit = JClassInit()
function initializeJavaClass(::Type{Panel})
    Panel_javaInit.state[] == 2 && return nothing
    jInitialize!(Panel_javaInit, Panel) do
        Panel_EMPTYValue[] = nothing
        Panel_EMPTYSet[] = true
        Panel_EMPTYValue[] = AllBinary.newPanel(AllBinary.newGDQuestUI(), "", "", "", (0 % Int32), (0 % Int32))
    end
    nothing
end


function initFieldsPanel(this::Panel)
        
        
        
        
        
        
        this.tasks_pPanel = AllBinary.newLinkedHashMap()
        
        this.interactive_pPanel = true
        this.closed_pPanel = jNarrow(Int64, -(1 % Int32))
        this.used_pPanel = jNarrow(Int64, -(1 % Int32))
        this.claimed_pPanel = jNarrow(Int64, -(1 % Int32))
        this.sampled_pPanel = jNarrow(Int64, -(1 % Int32))
        this.banner_pPanel = ""
        
        this.previousScale_pPanel = 1.0
        
        
        
    nothing
end
    

function initPanel(this::Panel, ui::jOverloadType(:GDQuestUI), type_, title, inventory, width, height)
        initFieldsPanel(this)
            this.ui_pPanel = ui
            this.type__pPanel = type_
            this.title_pPanel = title
            this.inventory_pPanel = inventory
            this.width_pPanel = width
            this.height_pPanel = height
        nothing
end

function newPanel(ui::jOverloadType(:GDQuestUI), type_, title, inventory, width, height)
    initializeJavaClass(Panel)
    this = Panel()
    initPanel(this, ui, type_, title, inventory, width, height)
    this
end
    

function show(this::Panel, state::jOverloadType(:GDInstructionState), open)
            if this.opened_pPanel == open
                return
            end
            if ("PauseDialog" == this.type__pPanel)
                if open
                    this.previousScale_pPanel = state.timeScale
                end
                state.timeScale = (open ? 0.0 : this.previousScale_pPanel)
            end
            this.opened_pPanel = open
            if !open
                this.closed_pPanel = AllBinary.frameIndex(state)
            end
        nothing
end
    

function input(this::Panel, data::jOverloadType(:GDInstruction), layer::jOverloadType(:GDGameLayer))
            local state = data.state
            local frame::Int64 = AllBinary.frameIndex(state)
            if frame == this.sampled_pPanel
                return
            end
            this.sampled_pPanel = frame
            if this.opened_pPanel && AllBinary.justPressed(state, "Escape") && !("PauseDialog" == this.type__pPanel)
                AllBinary.show(this, state, false)
            end
            if !this.opened_pPanel && !("InventoryBar" == this.type__pPanel)
                return
            end
            if ("MissionsDialog" == this.type__pPanel)
                local row::Int32 = (0 % Int32)
                for task in jIterable(AllBinary.values(this.tasks_pPanel))
                    if !task.claimed && task.progress >= task.target && AllBinary.titleHit(state, layer, Int32[this.width_pPanel, this.height_pPanel, (12 % Int32), (54 % Int32) + row * (44 % Int32), this.width_pPanel - (24 % Int32), (40 % Int32)]) == (0 % Int32)
                        this.claimed_pPanel = frame
                        task.claimed = true
                        AllBinary.set(data.variables, layer.gdObject, "ClaimedAmount", task.reward)
                    end
                    row += Int32(1)
                end
            elseif ("PauseDialog" == this.type__pPanel)
                if AllBinary.titleHit(state, layer, Int32[this.width_pPanel, this.height_pPanel, (0 % Int32), (50 % Int32), this.width_pPanel, this.height_pPanel - (50 % Int32)]) == (0 % Int32)
                    AllBinary.show(this, state, false)
                end
            elseif this.interactive_pPanel
                local slot::Int32 = (0 % Int32)
                for key in jIterable(AllBinary.keySet(this.ui_pPanel.items_pGDQuestUI))
                    local item = AllBinary.get(this.ui_pPanel.items_pGDQuestUI, key)
                    if item.count < (1 % Int32)
                        continue
                    end
                    local bar::Bool = ("InventoryBar" == this.type__pPanel)
                    local x::Int32 = (bar ? slot * (84 % Int32) : (12 % Int32))
                    local y::Int32 = (bar ? (8 % Int32) : (54 % Int32) + slot * (44 % Int32))
                    local w::Int32 = (bar ? (80 % Int32) : this.width_pPanel - (24 % Int32))
                    if item.consumable && (AllBinary.justPressed(state, jstr("Num") * jstr((slot + (1 % Int32)))) || AllBinary.titleHit(state, layer, Int32[this.width_pPanel, this.height_pPanel, x, y, w, (bar ? (88 % Int32) : (40 % Int32))]) == (0 % Int32))
                        AllBinary.quantity(this.ui_pPanel, data, this.inventory_pPanel, key, jSub(item.count, (1 % Int32)))
                        this.used_pPanel = frame
                        break
                    end
                    slot += Int32(1)
                end
            end
        nothing
end
    

function process(this::Panel, data::jOverloadType(:GDInstruction), layer::jOverloadType(:GDGameLayer), op)
            local state = data.state
            AllBinary.input(this, data, layer)
            let selector = op
                if selector == "IsOpen"
                    return this.opened_pPanel
                elseif selector == "WasClosed"
                    return this.closed_pPanel == AllBinary.frameIndex(state)
                elseif selector == "WasItemUsed"
                    return this.used_pPanel == AllBinary.frameIndex(state)
                elseif selector == "WasRewardClaimed"
                    return this.claimed_pPanel == AllBinary.frameIndex(state)
                elseif selector == "Toggle"
                    AllBinary.show(this, state, !this.opened_pPanel)
                    nothing
                elseif selector == "Open"
                    AllBinary.show(this, state, true)
                    nothing
                elseif selector == "Close"
                    AllBinary.show(this, state, false)
                    nothing
                elseif selector == "SetInteractive"
                    this.interactive_pPanel = jEqualsIgnoreCase("yes", AllBinary.p(data, (1 % Int32)))
                    nothing
                elseif selector == "StartMission"
                    this.banner_pPanel = jstr(jstr(AllBinary.text(data, AllBinary.p(data, (1 % Int32)))) * jstr("  -  ")) * jstr(AllBinary.text(data, AllBinary.p(data, (2 % Int32))))
                    this.until_pPanel = jCurrentTimeMillis() + Int64(4000)
                    nothing
                elseif selector == "CompleteMission"
                    this.banner_pPanel = "Mission complete!"
                    this.until_pPanel = jCurrentTimeMillis() + Int64(4000)
                    nothing
                elseif selector == "AddMission" || selector == "AddObjective"
                    local mission::Bool = (op == "AddMission")
                    AllBinary.put(this.tasks_pPanel, AllBinary.text(data, AllBinary.p(data, (1 % Int32))), AllBinary.newTask(AllBinary.text(data, AllBinary.p(data, (2 % Int32))), jNarrow(Int32, AllBinary.n(data, (mission ? (4 % Int32) : (3 % Int32)))), (mission ? jNarrow(Int32, AllBinary.n(data, (5 % Int32))) : (0 % Int32))))
                    nothing
                elseif selector == "AddObjectiveProgress" || selector == "CompleteObjective" || selector == "SetMissionProgress" || selector == "AddMissionProgress"
                    local task = AllBinary.get(this.tasks_pPanel, AllBinary.text(data, AllBinary.p(data, (1 % Int32))))
                    if task === nothing
                        return false
                    end
                    if (op == "CompleteObjective")
                        task.progress = task.target
                    elseif (op == "SetMissionProgress")
                        task.progress = jNarrow(Int32, AllBinary.n(data, (2 % Int32)))
                    else
                        task.progress = jCompound(jAdd, task.progress, jNarrow(Int32, AllBinary.n(data, (2 % Int32))))
                    end
                    nothing
                elseif selector == "PointToObject"
                    local targets = AllBinary.newArrayList()
                    AllBinary.collect(data, AllBinary.p(data, (2 % Int32)), targets)
                    this.pointing_pPanel = !AllBinary.isEmpty(targets)
                    if this.pointing_pPanel
                        this.markerX_pPanel = AllBinary.CenterX(AllBinary.get(targets, (0 % Int32)).gdObject)
                        this.markerY_pPanel = jSub(AllBinary.Y(AllBinary.get(targets, (0 % Int32)).gdObject), (16 % Int32))
                    end
                    nothing
                elseif selector == "ClearTarget"
                    this.pointing_pPanel = false
                    nothing
                else
                    return false
                end
            end
            return true
end
    

function paint(this::Panel, graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
            if jEndsWith(this.type__pPanel, "Dialog") && !this.opened_pPanel
                return
            end
            local oldFont = AllBinary.getFont(graphics)
            local oldColor::Int32 = AllBinary.getColor(graphics)
            try
                AllBinary.setFont(graphics, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), (16 % Int32)))
                if (this.type__pPanel == "ObjectiveMarker")
                    if this.pointing_pPanel
                        AllBinary.center(GDSettingsDialog, graphics, "V", this.markerX_pPanel, this.markerY_pPanel)
                    end
                    return
                end
                if (this.type__pPanel == "MissionBanner")
                    if jCurrentTimeMillis() < this.until_pPanel
                        AllBinary.box(GDSettingsDialog, graphics, x, y, this.width_pPanel, (46 % Int32), (0x263e5b % Int32))
                        AllBinary.center(GDSettingsDialog, graphics, this.banner_pPanel, x + jDivide(this.width_pPanel, (2 % Int32)), y + (23 % Int32))
                    end
                    return
                end
                AllBinary.box(GDSettingsDialog, graphics, x, y, this.width_pPanel, this.height_pPanel, (0x162840 % Int32))
                AllBinary.center(GDSettingsDialog, graphics, this.title_pPanel, x + jDivide(this.width_pPanel, (2 % Int32)), y + (18 % Int32))
                if (this.type__pPanel == "PauseDialog")
                    AllBinary.center(GDSettingsDialog, graphics, "Resume", x + jDivide(this.width_pPanel, (2 % Int32)), y + jDivide(this.height_pPanel, (2 % Int32)))
                elseif jStartsWith(this.type__pPanel, "Inventory")
                    local slot::Int32 = (0 % Int32)
                    for item in jIterable(AllBinary.values(this.ui_pPanel.items_pGDQuestUI))
                        if item.count < (1 % Int32)
                            continue
                        end
                        local bar::Bool = (this.type__pPanel == "InventoryBar")
                        local left::Int32 = (bar ? x + slot * (84 % Int32) + (2 % Int32) : x + (12 % Int32))
                        local top::Int32 = (bar ? y + (10 % Int32) : y + (54 % Int32) + slot * (44 % Int32))
                        local w::Int32 = (bar ? (80 % Int32) : this.width_pPanel - (24 % Int32))
                        AllBinary.box(GDSettingsDialog, graphics, left, top, w, (bar ? (86 % Int32) : (40 % Int32)), (item.equipped ? (0x236e72 % Int32) : (0x34516c % Int32)))
                        AllBinary.center(GDSettingsDialog, graphics, item.name, left + jDivide(w, (2 % Int32)), top + ((bar ? (26 % Int32) : (20 % Int32))))
                        if bar
                            AllBinary.center(GDSettingsDialog, graphics, jstr("x") * jstr(item.count), left + jDivide(w, (2 % Int32)), top + (60 % Int32))
                        end
                        slot += Int32(1)
                    end
                else
                    local row::Int32 = (0 % Int32)
                    for task in jIterable(AllBinary.values(this.tasks_pPanel))
                        local progress = jstr(jstr(Base.min(task.progress, task.target)) * jstr(" / ")) * jstr(task.target)
                        local done::Bool = task.progress >= task.target
                        local claim::Bool = !task.claimed && done && task.reward > (0 % Int32)
                        AllBinary.text(GDSettingsDialog, graphics, jstr(jstr(task.title) * jstr("   ")) * jstr(((claim ? jstr("Claim ") * jstr(task.reward) : progress))), x + (15 % Int32), y + ((this.opened_pPanel ? (74 % Int32) + (44 % Int32) * row : (45 % Int32) + (25 % Int32) * row)), (done ? (0x8ce6aa % Int32) : (0xe4edf4 % Int32)))
                        row += Int32(1)
                    end
                end
            finally
                AllBinary.setFont(graphics, oldFont)
                AllBinary.setColor(graphics, oldColor)
            end
        nothing
end

