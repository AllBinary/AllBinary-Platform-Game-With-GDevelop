# Generated Code Do Not Modify
# package org.allbinary.game.layout

# Playback clock for an imported silent clip with equally sized strips of video frames. 
mutable struct GDVideoTimeline <: JObject
    frames_pGDVideoTimeline::Int32
    stripSize_pGDVideoTimeline::Int32
    rate_pGDVideoTimeline::Float64
    time_pGDVideoTimeline::Float64
    playing_pGDVideoTimeline::Bool
    loop_pGDVideoTimeline::Bool
    muted_pGDVideoTimeline::Bool
    toggleHeld_pGDVideoTimeline::Bool
    playingAtToggle_pGDVideoTimeline::Bool
    volume_pGDVideoTimeline::Float64
    GDVideoTimeline() = new(Int32(0), Int32(0), 0.0, 0.0, false, false, false, false, false, 0.0)
end

const GDVideoTimeline_EMPTYValue = Ref{Any}(nothing)
const GDVideoTimeline_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDVideoTimeline})
    initializeJavaClass(GDVideoTimeline)
    if !GDVideoTimeline_EMPTYSet[]
        GDVideoTimeline_EMPTYSet[] = true
        GDVideoTimeline_EMPTYValue[] = AllBinary.newGDVideoTimeline((0 % Int32), (1 % Int32), (1 % Int32), false, (0 % Int32))
    end
    GDVideoTimeline_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDVideoTimeline}, value)
    initializeJavaClass(GDVideoTimeline)
    GDVideoTimeline_EMPTYSet[] = true
    GDVideoTimeline_EMPTYValue[] = value
end
const GDVideoTimeline_javaInit = JClassInit()
function initializeJavaClass(::Type{GDVideoTimeline})
    GDVideoTimeline_javaInit.state[] == 2 && return nothing
    jInitialize!(GDVideoTimeline_javaInit, GDVideoTimeline) do
        GDVideoTimeline_EMPTYValue[] = nothing
        GDVideoTimeline_EMPTYSet[] = true
        GDVideoTimeline_EMPTYValue[] = AllBinary.newGDVideoTimeline((0 % Int32), (1 % Int32), (1 % Int32), false, (0 % Int32))
    end
    nothing
end


function initFieldsGDVideoTimeline(this::GDVideoTimeline)
    
    
    
    
    
    
    
    
    
    
    nothing
end


function initGDVideoTimeline(this::GDVideoTimeline, frames, stripSize, rate, loop, volume)
        rate = jAs(Float64, rate)
        volume = jAs(Float64, volume)
        initFieldsGDVideoTimeline(this)
        if frames < (0 % Int32) || stripSize < (1 % Int32) || !(rate > 0.0)
            throw(jNewException("IllegalArgumentException", "Invalid video dimensions"))
        end
        this.frames_pGDVideoTimeline = frames
        this.stripSize_pGDVideoTimeline = stripSize
        this.rate_pGDVideoTimeline = rate
        this.loop_pGDVideoTimeline = loop
        this.volume_pGDVideoTimeline = Base.max((0 % Int32), Base.min((100 % Int32), volume))
        nothing
end

function newGDVideoTimeline(frames, stripSize, rate, loop, volume)
    initializeJavaClass(GDVideoTimeline)
    this = GDVideoTimeline()
    initGDVideoTimeline(this, frames, stripSize, rate, loop, volume)
    this
end


function toggleRequested(this::GDVideoTimeline, down)
        local edge::Bool = down && !this.toggleHeld_pGDVideoTimeline && this.frames_pGDVideoTimeline > (0 % Int32)
        if edge
            this.playingAtToggle_pGDVideoTimeline = this.playing_pGDVideoTimeline
        end
        this.toggleHeld_pGDVideoTimeline = down && this.frames_pGDVideoTimeline > (0 % Int32)
        return edge
end


function play(this::GDVideoTimeline)
        if this.frames_pGDVideoTimeline == (0 % Int32)
            return
        end
        if this.time_pGDVideoTimeline >= AllBinary.duration(this)
            this.time_pGDVideoTimeline = 0.0
        end
        this.playing_pGDVideoTimeline = true
        nothing
end


function pause(this::GDVideoTimeline)
        this.playing_pGDVideoTimeline = false
        nothing
end


function playing(this::GDVideoTimeline)
        return this.playing_pGDVideoTimeline
end


function wasPlaying(this::GDVideoTimeline)
        return this.playingAtToggle_pGDVideoTimeline
end


function looping(this::GDVideoTimeline)
        return this.loop_pGDVideoTimeline
end


function muted(this::GDVideoTimeline)
        return this.muted_pGDVideoTimeline
end


function loop(this::GDVideoTimeline, enabled)
        if this.frames_pGDVideoTimeline > (0 % Int32)
            this.loop_pGDVideoTimeline = enabled
        end
        nothing
end


function mute(this::GDVideoTimeline, enabled)
        if this.frames_pGDVideoTimeline > (0 % Int32)
            this.muted_pGDVideoTimeline = enabled
        end
        nothing
end


function volume(this::GDVideoTimeline, value)
        value = jAs(Float64, value)
        if this.frames_pGDVideoTimeline > (0 % Int32)
            this.volume_pGDVideoTimeline = Base.max((0 % Int32), Base.min((100 % Int32), value))
        end
        nothing
end


function volume(this::GDVideoTimeline)
        return this.volume_pGDVideoTimeline
end


function duration(this::GDVideoTimeline)
        return jDivide(Float64(this.frames_pGDVideoTimeline), this.rate_pGDVideoTimeline)
end


function time(this::GDVideoTimeline)
        return this.time_pGDVideoTimeline
end


function seek(this::GDVideoTimeline, seconds)
        seconds = jAs(Float64, seconds)
        if this.frames_pGDVideoTimeline > (0 % Int32) && !AllBinary.isNaN(Double, seconds)
            this.time_pGDVideoTimeline = Base.max((0 % Int32), Base.min(AllBinary.duration(this), seconds))
        end
        nothing
end


function advance(this::GDVideoTimeline, milliseconds)
        milliseconds = jAs(Int64, milliseconds)
        if !this.playing_pGDVideoTimeline || milliseconds <= Int64(0)
            return
        end
        this.time_pGDVideoTimeline += Float64(milliseconds) * 0.001
        if this.time_pGDVideoTimeline >= AllBinary.duration(this)
            if this.loop_pGDVideoTimeline
                this.time_pGDVideoTimeline %= AllBinary.duration(this)
            else
                this.time_pGDVideoTimeline = AllBinary.duration(this)
                this.playing_pGDVideoTimeline = false
            end
        end
        nothing
end


function frame(this::GDVideoTimeline)
        return jAs(Int32, Base.max((0 % Int32), Base.min(this.frames_pGDVideoTimeline - (1 % Int32), (jToInt32((this.time_pGDVideoTimeline * this.rate_pGDVideoTimeline)) % Int32))))
end


function strip(this::GDVideoTimeline)
        return jDivide(AllBinary.frame(this), this.stripSize_pGDVideoTimeline)
end


function offset(this::GDVideoTimeline)
        return AllBinary.frame(this) % this.stripSize_pGDVideoTimeline
end

