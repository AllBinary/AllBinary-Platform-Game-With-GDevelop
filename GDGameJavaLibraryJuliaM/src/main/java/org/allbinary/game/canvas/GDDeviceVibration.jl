# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
mutable struct GDDeviceVibration <: JObject
    pattern_pGDDeviceVibration::Any
    index_pGDDeviceVibration::Int32
    remaining_pGDDeviceVibration::Int32
    pulseCount_pGDDeviceVibration::Int32
    lastPulse_pGDDeviceVibration::Int32
    GDDeviceVibration() = new(nothing, Int32(0), Int32(0), Int32(0), Int32(0))
end

const GDDeviceVibration_outputValue = Ref{Any}(nothing)
const GDDeviceVibration_outputSet = Ref(false)
function staticGet_output(::Type{GDDeviceVibration})
    initializeJavaClass(GDDeviceVibration)
    if !GDDeviceVibration_outputSet[]
        GDDeviceVibration_outputSet[] = true
        GDDeviceVibration_outputValue[] = AllBinary.newOutput()
    end
    GDDeviceVibration_outputValue[]
end
function staticSet_output(::Type{GDDeviceVibration}, value)
    initializeJavaClass(GDDeviceVibration)
    GDDeviceVibration_outputSet[] = true
    GDDeviceVibration_outputValue[] = value
end
const GDDeviceVibration_platformInstalledValue = Ref{Bool}(false)
const GDDeviceVibration_platformInstalledSet = Ref(false)
function staticGet_platformInstalled(::Type{GDDeviceVibration})
    initializeJavaClass(GDDeviceVibration)
    if !GDDeviceVibration_platformInstalledSet[]
        GDDeviceVibration_platformInstalledSet[] = true
        GDDeviceVibration_platformInstalledValue[] = false
    end
    GDDeviceVibration_platformInstalledValue[]
end
function staticSet_platformInstalled(::Type{GDDeviceVibration}, value)
    initializeJavaClass(GDDeviceVibration)
    GDDeviceVibration_platformInstalledSet[] = true
    GDDeviceVibration_platformInstalledValue[] = value
end
const GDDeviceVibration_EMPTYValue = Ref{Any}(nothing)
const GDDeviceVibration_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDDeviceVibration})
    initializeJavaClass(GDDeviceVibration)
    if !GDDeviceVibration_EMPTYSet[]
        GDDeviceVibration_EMPTYSet[] = true
        GDDeviceVibration_EMPTYValue[] = jNewArray(Int32, (0 % Int32), Int32(0))
    end
    GDDeviceVibration_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDDeviceVibration}, value)
    initializeJavaClass(GDDeviceVibration)
    GDDeviceVibration_EMPTYSet[] = true
    GDDeviceVibration_EMPTYValue[] = value
end
const GDDeviceVibration_javaInit = JClassInit()
function initializeJavaClass(::Type{GDDeviceVibration})
    GDDeviceVibration_javaInit.state[] == 2 && return nothing
    jInitialize!(GDDeviceVibration_javaInit, GDDeviceVibration) do
        GDDeviceVibration_outputValue[] = nothing
        GDDeviceVibration_outputSet[] = true
        GDDeviceVibration_platformInstalledValue[] = false
        GDDeviceVibration_platformInstalledSet[] = true
        GDDeviceVibration_EMPTYValue[] = nothing
        GDDeviceVibration_EMPTYSet[] = true
        GDDeviceVibration_outputValue[] = AllBinary.newOutput()
        GDDeviceVibration_EMPTYValue[] = jNewArray(Int32, (0 % Int32), Int32(0))
    end
    nothing
end


function initFieldsGDDeviceVibration(this::GDDeviceVibration)
    this.pattern_pGDDeviceVibration = staticGet_EMPTY(GDDeviceVibration)
    
    
    
    
    nothing
end

function initGDDeviceVibration(this::GDDeviceVibration)
    initFieldsGDDeviceVibration(this)
end

function newGDDeviceVibration()
    initializeJavaClass(GDDeviceVibration)
    this = GDDeviceVibration()
    initGDDeviceVibration(this)
    this
end


function installPlatform(::Type{GDDeviceVibration}, output::jOverloadType(:Output))
        initializeJavaClass(GDDeviceVibration)
        staticSet_output(GDDeviceVibration, output)
        staticSet_platformInstalled(GDDeviceVibration, true)
        nothing
end


function installDisplay(::Type{GDDeviceVibration}, output::jOverloadType(:Output))
        initializeJavaClass(GDDeviceVibration)
        if !staticGet_platformInstalled(GDDeviceVibration)
            staticSet_output(GDDeviceVibration, output)
        end
        nothing
end


function pulseCount(this::GDDeviceVibration)
        return this.pulseCount_pGDDeviceVibration
end


function lastPulse(this::GDDeviceVibration)
        return this.lastPulse_pGDDeviceVibration
end


function active(this::GDDeviceVibration)
        return this.index_pGDDeviceVibration < jArrayLength(this.pattern_pGDDeviceVibration)
end


function stop(this::GDDeviceVibration)
        if AllBinary.active(this)
            AllBinary.vibrate(staticGet_output(GDDeviceVibration), (0 % Int32))
        end
        this.pattern_pGDDeviceVibration = staticGet_EMPTY(GDDeviceVibration)
        this.index_pGDDeviceVibration = (0 % Int32)
        this.remaining_pGDDeviceVibration = (0 % Int32)
        nothing
end


function start(this::GDDeviceVibration, duration)
        duration = jAs(Int32, duration)
        AllBinary.stop(this)
        if duration > (0 % Int32)
            AllBinary.play(this, Int32[duration])
        end
        nothing
end


function startPattern(this::GDDeviceVibration, text)
        local parts = jSplit(text, ",", -(1 % Int32))
        local values = jArrayLocal(Int32, jNewArray(Int32, jArrayLength(parts), Int32(0)))
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(parts)
            try
                values[i + 1] = Base.max((0 % Int32), jParseInteger(Int32, AllBinary.trim(parts[i + 1])))
            catch jError
                local jE = jCaught(jError)
                if jCatches(jE, :NumberFormatException)
                return
                else
                    rethrow()
                end
            end
                i += Int32(1)
            end
        end
        AllBinary.stop(this)
        AllBinary.play(this, values)
        nothing
end


function play(this::GDDeviceVibration, values)
        this.pattern_pGDDeviceVibration = values
        this.remaining_pGDDeviceVibration = values[(0 % Int32) + 1]
        AllBinary.advance(this, (0 % Int32), true)
        nothing
end


function advance(this::GDDeviceVibration, elapsed)
        elapsed = jAs(Int64, elapsed)
        if elapsed > Int64(0)
            AllBinary.advance(this, elapsed, false)
        end
        nothing
end


function advance(this::GDDeviceVibration, elapsed, starting)
        elapsed = jAs(Int64, elapsed)
        if !AllBinary.active(this)
            return
        end
        local previous::Int32 = this.index_pGDDeviceVibration
        local delta::Int64 = Base.max((0 % Int64), elapsed)
        while AllBinary.active(this) && delta >= jNarrow(Int64, this.remaining_pGDDeviceVibration)
            delta -= jNarrow(Int64, this.remaining_pGDDeviceVibration)
            this.index_pGDDeviceVibration += Int32(1)
            if AllBinary.active(this)
                this.remaining_pGDDeviceVibration = this.pattern_pGDDeviceVibration[this.index_pGDDeviceVibration + 1]
            end
        end
        if !AllBinary.active(this)
            return
        end
        this.remaining_pGDDeviceVibration -= jNarrow(Int32, delta)
        if (this.index_pGDDeviceVibration & (1 % Int32)) == (0 % Int32) && (previous != this.index_pGDDeviceVibration || starting)
            this.pulseCount_pGDDeviceVibration += Int32(1)
            this.lastPulse_pGDDeviceVibration = this.pattern_pGDDeviceVibration[this.index_pGDDeviceVibration + 1]
            AllBinary.vibrate(staticGet_output(GDDeviceVibration), this.remaining_pGDDeviceVibration)
        end
        nothing
end

mutable struct Output <: JObject
    Output() = new()
end


function initFieldsOutput(this::Output)
    nothing
end

function initOutput(this::Output)
    initFieldsOutput(this)
end

function newOutput()
    this = Output()
    initOutput(this)
    this
end
    

function vibrate(this::Output, milliseconds)
            nothing
        nothing
end

