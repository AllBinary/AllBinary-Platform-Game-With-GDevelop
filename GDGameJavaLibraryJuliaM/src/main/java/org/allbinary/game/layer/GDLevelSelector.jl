# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image

# Grid and map buttons use the authored tile order, including snake layouts. 
mutable struct GDLevelSelector <: JObject
    positions_pGDLevelSelector::Any
    total_pGDLevelSelector::Int32
    slots_pGDLevelSelector::Int32
    atlas_pGDLevelSelector::Any
    showStars_pGDLevelSelector::Bool
    stars_pGDLevelSelector::Any
    unlocked::Int32
    chosen::Int32
    page::Int32
    GDLevelSelector() = new(nothing, Int32(0), Int32(0), nothing, false, nothing, Int32(0), Int32(0), Int32(0))
end

const GDLevelSelector_NONEValue = Ref{Any}(nothing)
const GDLevelSelector_NONESet = Ref(false)
function staticGet_NONE(::Type{GDLevelSelector})
    initializeJavaClass(GDLevelSelector)
    if !GDLevelSelector_NONESet[]
        GDLevelSelector_NONESet[] = true
        GDLevelSelector_NONEValue[] = AllBinary.newGDLevelSelector()
    end
    GDLevelSelector_NONEValue[]
end
function staticSet_NONE(::Type{GDLevelSelector}, value)
    initializeJavaClass(GDLevelSelector)
    GDLevelSelector_NONESet[] = true
    GDLevelSelector_NONEValue[] = value
end
const GDLevelSelector_javaInit = JClassInit()
function initializeJavaClass(::Type{GDLevelSelector})
    GDLevelSelector_javaInit.state[] == 2 && return nothing
    jInitialize!(GDLevelSelector_javaInit, GDLevelSelector) do
        GDLevelSelector_NONEValue[] = nothing
        GDLevelSelector_NONESet[] = true
        GDLevelSelector_NONEValue[] = AllBinary.newGDLevelSelector()
    end
    nothing
end


function initFieldsGDLevelSelector(this::GDLevelSelector)
    
    
    
    
    
    this.stars_pGDLevelSelector = jNewArray(Any, (0 % Int32), nothing)
    
    
    
    nothing
end


function initGDLevelSelector(this::GDLevelSelector)
        initFieldsGDLevelSelector(this)
        this.positions_pGDLevelSelector = jNewArray(Int32, (0 % Int32), Int32(0))
        this.total_pGDLevelSelector = (0 % Int32)
        this.slots_pGDLevelSelector = (0 % Int32)
        this.atlas_pGDLevelSelector = jNewArray(Any, (0 % Int32), nothing)
        this.showStars_pGDLevelSelector = false
        nothing
end

function newGDLevelSelector()
    initializeJavaClass(GDLevelSelector)
    this = GDLevelSelector()
    initGDLevelSelector(this)
    this
end


function initGDLevelSelector(this::GDLevelSelector, resource, count, available, showStars, positions)
        initFieldsGDLevelSelector(this)
        this.positions_pGDLevelSelector = positions
        this.total_pGDLevelSelector = count
        this.unlocked = available
        this.slots_pGDLevelSelector = jDivide(jArrayLength(positions), (2 % Int32)) - (3 % Int32)
        this.showStars_pGDLevelSelector = showStars
        this.atlas_pGDLevelSelector = Any[AllBinary.load(GDWorldImage, resource)]
        nothing
end

function newGDLevelSelector(resource, count, available, showStars, positions)
    initializeJavaClass(GDLevelSelector)
    this = GDLevelSelector()
    initGDLevelSelector(this, resource, count, available, showStars, positions)
    this
end


function setStars(this::GDLevelSelector, values)
        this.stars_pGDLevelSelector = values
        nothing
end


function goToLevel(this::GDLevelSelector, level)
        level = jAs(Int32, level)
        if this.slots_pGDLevelSelector > (0 % Int32)
            this.page = jDivide(Base.max((0 % Int32), jSub(Base.min(level, this.total_pGDLevelSelector), (1 % Int32))), this.slots_pGDLevelSelector)
        end
        nothing
end


function click(this::GDLevelSelector, x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        let
            local i::Int32 = (0 % Int32)
            while i < this.slots_pGDLevelSelector + (2 % Int32)
            local dx::Int32 = x - this.positions_pGDLevelSelector[i * (2 % Int32) + 1]
            local dy::Int32 = y - this.positions_pGDLevelSelector[i * (2 % Int32) + (1 % Int32) + 1]
            local size::Int32 = (i < this.slots_pGDLevelSelector ? (96 % Int32) : (64 % Int32))
            if dx < (0 % Int32) || dy < (0 % Int32) || dx >= size || dy >= size
                @goto jNext1
            end
            if i == this.slots_pGDLevelSelector
                this.page = Base.max((0 % Int32), this.page - (1 % Int32))
            elseif i > this.slots_pGDLevelSelector
                if (this.page + (1 % Int32)) * this.slots_pGDLevelSelector < this.total_pGDLevelSelector
                    this.page += Int32(1)
                end
            else
                local level::Int32 = this.page * this.slots_pGDLevelSelector + i + (1 % Int32)
                if level <= this.unlocked && level <= this.total_pGDLevelSelector
                    this.chosen = level
                end
            end
            return
                @label jNext1
                i += Int32(1)
            end
        end
        nothing
end


function region(this::GDLevelSelector, graphics::jOverloadType(:Graphics), index, width, height, x, y)
        index = jAs(Int32, index)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        AllBinary.drawRegion(graphics, this.atlas_pGDLevelSelector[(0 % Int32) + 1], index % (10 % Int32) * (96 % Int32), jDivide(index, (10 % Int32)) * (96 % Int32), width, height, (0 % Int32), x, y, staticGet_TOP(Graphics) | staticGet_LEFT(Graphics))
        nothing
end


function paint(this::GDLevelSelector, graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        let
            local i::Int32 = (0 % Int32)
            while i < this.slots_pGDLevelSelector
            local level::Int32 = this.page * this.slots_pGDLevelSelector + i + (1 % Int32)
            if level > this.total_pGDLevelSelector
                break
            end
            local left::Int32 = x + this.positions_pGDLevelSelector[(2 % Int32) * i + 1]
            local top::Int32 = y + this.positions_pGDLevelSelector[(2 % Int32) * i + (1 % Int32) + 1]
            AllBinary.region(this, graphics, (level <= this.unlocked ? level : (0 % Int32)), (96 % Int32), (96 % Int32), left, top)
            if this.showStars_pGDLevelSelector
                local score::Int32 = (level <= jArrayLength(this.stars_pGDLevelSelector) && Base.isa(this.stars_pGDLevelSelector[level - (1 % Int32) + 1], Number) ? AllBinary.intValue(((this.stars_pGDLevelSelector[level - (1 % Int32) + 1]))) : (0 % Int32))
                AllBinary.region(this, graphics, jAdd(this.total_pGDLevelSelector + (1 % Int32), Base.max((0 % Int32), Base.min((3 % Int32), score))), (91 % Int32), (35 % Int32), left + (2 % Int32), top + (98 % Int32))
            end
                i += Int32(1)
            end
        end
        if this.total_pGDLevelSelector > this.slots_pGDLevelSelector
            AllBinary.region(this, graphics, this.total_pGDLevelSelector + (7 % Int32) + this.page, (96 % Int32), (40 % Int32), x + this.positions_pGDLevelSelector[jArrayLength(this.positions_pGDLevelSelector) - (2 % Int32) + 1], y + this.positions_pGDLevelSelector[jArrayLength(this.positions_pGDLevelSelector) - (1 % Int32) + 1])
            let
                i = (0 % Int32)
                while i < (2 % Int32)
                local offset::Int32 = (2 % Int32) * (this.slots_pGDLevelSelector + i)
                AllBinary.region(this, graphics, this.total_pGDLevelSelector + (5 % Int32) + i, (64 % Int32), (64 % Int32), x + this.positions_pGDLevelSelector[offset + 1], y + this.positions_pGDLevelSelector[offset + (1 % Int32) + 1])
                    i += Int32(1)
                end
            end
        end
        nothing
end

