# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.game.layer.GDGameLayer

# Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
mutable struct GDTextInputFocus <: JObject
    GDTextInputFocus() = new()
end

const GDTextInputFocus_KEY_NONEValue = Ref{Int32}(Int32(0))
const GDTextInputFocus_KEY_NONESet = Ref(false)
function staticGet_KEY_NONE(::Type{GDTextInputFocus})
    if !GDTextInputFocus_KEY_NONESet[]
        GDTextInputFocus_KEY_NONESet[] = true
        GDTextInputFocus_KEY_NONEValue[] = (0 % Int32)
    end
    GDTextInputFocus_KEY_NONEValue[]
end
function staticSet_KEY_NONE(::Type{GDTextInputFocus}, value)
    initializeJavaClass(GDTextInputFocus)
    GDTextInputFocus_KEY_NONESet[] = true
    GDTextInputFocus_KEY_NONEValue[] = value
end
const GDTextInputFocus_KEY_BACKSPACEValue = Ref{Int32}(Int32(0))
const GDTextInputFocus_KEY_BACKSPACESet = Ref(false)
function staticGet_KEY_BACKSPACE(::Type{GDTextInputFocus})
    if !GDTextInputFocus_KEY_BACKSPACESet[]
        GDTextInputFocus_KEY_BACKSPACESet[] = true
        GDTextInputFocus_KEY_BACKSPACEValue[] = (1 % Int32)
    end
    GDTextInputFocus_KEY_BACKSPACEValue[]
end
function staticSet_KEY_BACKSPACE(::Type{GDTextInputFocus}, value)
    initializeJavaClass(GDTextInputFocus)
    GDTextInputFocus_KEY_BACKSPACESet[] = true
    GDTextInputFocus_KEY_BACKSPACEValue[] = value
end
const GDTextInputFocus_KEY_DELETEValue = Ref{Int32}(Int32(0))
const GDTextInputFocus_KEY_DELETESet = Ref(false)
function staticGet_KEY_DELETE(::Type{GDTextInputFocus})
    if !GDTextInputFocus_KEY_DELETESet[]
        GDTextInputFocus_KEY_DELETESet[] = true
        GDTextInputFocus_KEY_DELETEValue[] = (2 % Int32)
    end
    GDTextInputFocus_KEY_DELETEValue[]
end
function staticSet_KEY_DELETE(::Type{GDTextInputFocus}, value)
    initializeJavaClass(GDTextInputFocus)
    GDTextInputFocus_KEY_DELETESet[] = true
    GDTextInputFocus_KEY_DELETEValue[] = value
end
const GDTextInputFocus_KEY_LEFTValue = Ref{Int32}(Int32(0))
const GDTextInputFocus_KEY_LEFTSet = Ref(false)
function staticGet_KEY_LEFT(::Type{GDTextInputFocus})
    if !GDTextInputFocus_KEY_LEFTSet[]
        GDTextInputFocus_KEY_LEFTSet[] = true
        GDTextInputFocus_KEY_LEFTValue[] = (3 % Int32)
    end
    GDTextInputFocus_KEY_LEFTValue[]
end
function staticSet_KEY_LEFT(::Type{GDTextInputFocus}, value)
    initializeJavaClass(GDTextInputFocus)
    GDTextInputFocus_KEY_LEFTSet[] = true
    GDTextInputFocus_KEY_LEFTValue[] = value
end
const GDTextInputFocus_KEY_RIGHTValue = Ref{Int32}(Int32(0))
const GDTextInputFocus_KEY_RIGHTSet = Ref(false)
function staticGet_KEY_RIGHT(::Type{GDTextInputFocus})
    if !GDTextInputFocus_KEY_RIGHTSet[]
        GDTextInputFocus_KEY_RIGHTSet[] = true
        GDTextInputFocus_KEY_RIGHTValue[] = (4 % Int32)
    end
    GDTextInputFocus_KEY_RIGHTValue[]
end
function staticSet_KEY_RIGHT(::Type{GDTextInputFocus}, value)
    initializeJavaClass(GDTextInputFocus)
    GDTextInputFocus_KEY_RIGHTSet[] = true
    GDTextInputFocus_KEY_RIGHTValue[] = value
end
const GDTextInputFocus_KEY_HOMEValue = Ref{Int32}(Int32(0))
const GDTextInputFocus_KEY_HOMESet = Ref(false)
function staticGet_KEY_HOME(::Type{GDTextInputFocus})
    if !GDTextInputFocus_KEY_HOMESet[]
        GDTextInputFocus_KEY_HOMESet[] = true
        GDTextInputFocus_KEY_HOMEValue[] = (5 % Int32)
    end
    GDTextInputFocus_KEY_HOMEValue[]
end
function staticSet_KEY_HOME(::Type{GDTextInputFocus}, value)
    initializeJavaClass(GDTextInputFocus)
    GDTextInputFocus_KEY_HOMESet[] = true
    GDTextInputFocus_KEY_HOMEValue[] = value
end
const GDTextInputFocus_KEY_ENDValue = Ref{Int32}(Int32(0))
const GDTextInputFocus_KEY_ENDSet = Ref(false)
function staticGet_KEY_END(::Type{GDTextInputFocus})
    if !GDTextInputFocus_KEY_ENDSet[]
        GDTextInputFocus_KEY_ENDSet[] = true
        GDTextInputFocus_KEY_ENDValue[] = (6 % Int32)
    end
    GDTextInputFocus_KEY_ENDValue[]
end
function staticSet_KEY_END(::Type{GDTextInputFocus}, value)
    initializeJavaClass(GDTextInputFocus)
    GDTextInputFocus_KEY_ENDSet[] = true
    GDTextInputFocus_KEY_ENDValue[] = value
end
const GDTextInputFocus_KEY_ENTERValue = Ref{Int32}(Int32(0))
const GDTextInputFocus_KEY_ENTERSet = Ref(false)
function staticGet_KEY_ENTER(::Type{GDTextInputFocus})
    if !GDTextInputFocus_KEY_ENTERSet[]
        GDTextInputFocus_KEY_ENTERSet[] = true
        GDTextInputFocus_KEY_ENTERValue[] = (7 % Int32)
    end
    GDTextInputFocus_KEY_ENTERValue[]
end
function staticSet_KEY_ENTER(::Type{GDTextInputFocus}, value)
    initializeJavaClass(GDTextInputFocus)
    GDTextInputFocus_KEY_ENTERSet[] = true
    GDTextInputFocus_KEY_ENTERValue[] = value
end
const GDTextInputFocus_KEY_ESCAPEValue = Ref{Int32}(Int32(0))
const GDTextInputFocus_KEY_ESCAPESet = Ref(false)
function staticGet_KEY_ESCAPE(::Type{GDTextInputFocus})
    if !GDTextInputFocus_KEY_ESCAPESet[]
        GDTextInputFocus_KEY_ESCAPESet[] = true
        GDTextInputFocus_KEY_ESCAPEValue[] = (8 % Int32)
    end
    GDTextInputFocus_KEY_ESCAPEValue[]
end
function staticSet_KEY_ESCAPE(::Type{GDTextInputFocus}, value)
    initializeJavaClass(GDTextInputFocus)
    GDTextInputFocus_KEY_ESCAPESet[] = true
    GDTextInputFocus_KEY_ESCAPEValue[] = value
end
const GDTextInputFocus_serviceValue = Ref{Any}(nothing)
const GDTextInputFocus_serviceSet = Ref(false)
function staticGet_service(::Type{GDTextInputFocus})
    initializeJavaClass(GDTextInputFocus)
    if !GDTextInputFocus_serviceSet[]
        GDTextInputFocus_serviceSet[] = true
        GDTextInputFocus_serviceValue[] = AllBinary.newGDTextInputFocus()
    end
    GDTextInputFocus_serviceValue[]
end
function staticSet_service(::Type{GDTextInputFocus}, value)
    initializeJavaClass(GDTextInputFocus)
    GDTextInputFocus_serviceSet[] = true
    GDTextInputFocus_serviceValue[] = value
end
const GDTextInputFocus_javaInit = JClassInit()
function initializeJavaClass(::Type{GDTextInputFocus})
    GDTextInputFocus_javaInit.state[] == 2 && return nothing
    jInitialize!(GDTextInputFocus_javaInit, GDTextInputFocus) do
        GDTextInputFocus_KEY_NONEValue[] = (0 % Int32)
        GDTextInputFocus_KEY_NONESet[] = true
        GDTextInputFocus_KEY_BACKSPACEValue[] = (1 % Int32)
        GDTextInputFocus_KEY_BACKSPACESet[] = true
        GDTextInputFocus_KEY_DELETEValue[] = (2 % Int32)
        GDTextInputFocus_KEY_DELETESet[] = true
        GDTextInputFocus_KEY_LEFTValue[] = (3 % Int32)
        GDTextInputFocus_KEY_LEFTSet[] = true
        GDTextInputFocus_KEY_RIGHTValue[] = (4 % Int32)
        GDTextInputFocus_KEY_RIGHTSet[] = true
        GDTextInputFocus_KEY_HOMEValue[] = (5 % Int32)
        GDTextInputFocus_KEY_HOMESet[] = true
        GDTextInputFocus_KEY_ENDValue[] = (6 % Int32)
        GDTextInputFocus_KEY_ENDSet[] = true
        GDTextInputFocus_KEY_ENTERValue[] = (7 % Int32)
        GDTextInputFocus_KEY_ENTERSet[] = true
        GDTextInputFocus_KEY_ESCAPEValue[] = (8 % Int32)
        GDTextInputFocus_KEY_ESCAPESet[] = true
        GDTextInputFocus_serviceValue[] = nothing
        GDTextInputFocus_serviceSet[] = true
        GDTextInputFocus_KEY_NONEValue[] = (0 % Int32)
        GDTextInputFocus_KEY_BACKSPACEValue[] = (1 % Int32)
        GDTextInputFocus_KEY_DELETEValue[] = (2 % Int32)
        GDTextInputFocus_KEY_LEFTValue[] = (3 % Int32)
        GDTextInputFocus_KEY_RIGHTValue[] = (4 % Int32)
        GDTextInputFocus_KEY_HOMEValue[] = (5 % Int32)
        GDTextInputFocus_KEY_ENDValue[] = (6 % Int32)
        GDTextInputFocus_KEY_ENTERValue[] = (7 % Int32)
        GDTextInputFocus_KEY_ESCAPEValue[] = (8 % Int32)
        GDTextInputFocus_serviceValue[] = AllBinary.newGDTextInputFocus()
    end
    nothing
end


function initFieldsGDTextInputFocus(this::GDTextInputFocus)
    nothing
end

function initGDTextInputFocus(this::GDTextInputFocus)
    initFieldsGDTextInputFocus(this)
end

function newGDTextInputFocus()
    initializeJavaClass(GDTextInputFocus)
    this = GDTextInputFocus()
    initGDTextInputFocus(this)
    this
end


function install(::Type{GDTextInputFocus}, service::jOverloadType(:GDTextInputFocus))
        initializeJavaClass(GDTextInputFocus)
        staticSet_service(GDTextInputFocus, service)
        nothing
end


function getInstance(::Type{GDTextInputFocus})
        initializeJavaClass(GDTextInputFocus)
        return staticGet_service(GDTextInputFocus)
end


function focus(this::GDTextInputFocus, layer::jOverloadType(:GDGameLayer))
        AllBinary.setFocus(AllBinary.getAnimationBehavior(AllBinary.getDimensionalBehavior(layer)), true)
        nothing
end


function click(this::GDTextInputFocus, layer::jOverloadType(:GDGameLayer), inside)
        AllBinary.setFocus(AllBinary.getAnimationBehavior(AllBinary.getDimensionalBehavior(layer)), inside)
        nothing
end


function submissions(this::GDTextInputFocus, layer::jOverloadType(:GDGameLayer))
        return (0 % Int32)
end


function press(this::GDTextInputFocus, layer::jOverloadType(:GDGameLayer), x)
        nothing
        nothing
end


function key(this::GDTextInputFocus, key, character, isShift, isControl)
        return false
end


function copy(this::GDTextInputFocus, isCut)
        return ""
end


function paste(this::GDTextInputFocus, text)
        return false
end

