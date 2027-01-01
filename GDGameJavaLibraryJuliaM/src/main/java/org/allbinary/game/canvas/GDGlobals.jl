#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.HashMap
# java-import java.util.HashSet
# java-import javax.microedition.media.Control
# java-import javax.microedition.media.control.RateControl
# java-import org.allbinary.game.layout.GDNode
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import javax.microedition.media.Player
# java-import org.allbinary.media.audio.CompositeSound
# java-import org.allbinary.media.audio.NoPlayer
# java-import org.allbinary.media.audio.Sound
# java-import org.allbinary.media.audio.PlayerComposite
# java-import org.allbinary.game.identification.GroupFactory
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.ArrayUtil

mutable struct GDGlobals <: JObject
    extensionNodes_pGDGlobals::Any
    implicitStructureStrings::Any
    selectedLeaderboardIndex::Int32
    highScoresTitle::Any
    highScoresNameArray::Any
    highScoresLongArray::Any
    masterVolume_pGDGlobals::Float64
    listenerX_pGDGlobals::Float64
    listenerY_pGDGlobals::Float64
    listenerZ_pGDGlobals::Float64
    pendingSoundPositions_pGDGlobals::Any
    songShare_pGDGlobals::Int32
    soundShare_pGDGlobals::Int32
    songVolumes_pGDGlobals::Any
    soundChannels::Any
    musicChannels::Any
    loadedSounds_pGDGlobals::Any
    extensionSounds_pGDGlobals::Any
    extraChannels_pGDGlobals::Any
    nullUtil::Any
    arrayUtil::Any
    groupFactory::Any
    commonStrings::Any
    GDGlobals() = new(nothing, nothing, Int32(0), nothing, nothing, nothing, 0.0, 0.0, 0.0, 0.0, nothing, Int32(0), Int32(0), nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDGlobals(this::GDGlobals)
    this.extensionNodes_pGDGlobals = AllBinary.newHashMap()
    this.implicitStructureStrings = AllBinary.newHashMap()
    
    this.highScoresTitle = ""
    this.highScoresNameArray = jNewArray(Any, (0 % Int32), nothing)
    this.highScoresLongArray = jNewArray(Int64, (0 % Int32), Int64(0))
    this.masterVolume_pGDGlobals = 100.0
    
    
    
    this.pendingSoundPositions_pGDGlobals = AllBinary.newHashMap()
    this.songShare_pGDGlobals = (100 % Int32)
    this.soundShare_pGDGlobals = (100 % Int32)
    this.songVolumes_pGDGlobals = AllBinary.newHashMap()
    this.soundChannels = AllBinary.newHashMap()
    this.musicChannels = AllBinary.newHashMap()
    this.loadedSounds_pGDGlobals = AllBinary.newHashSet()
    this.extensionSounds_pGDGlobals = AllBinary.newHashMap()
    this.extraChannels_pGDGlobals = AllBinary.newHashMap()
    this.nullUtil = AllBinary.getInstance(NullUtil)
    this.arrayUtil = AllBinary.getInstance(ArrayUtil)
    this.groupFactory = AllBinary.getInstance(GroupFactory)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    nothing
end

function initGDGlobals(this::GDGlobals)
    initFieldsGDGlobals(this)
end

function newGDGlobals()
    this = GDGlobals()
    initGDGlobals(this)
    this
end


function registerExtensionNode(this::GDGlobals, name, node::jOverloadType(:GDNode))
        if node !== nothing
            AllBinary.put(this.extensionNodes_pGDGlobals, name, node)
        end
        nothing
end


function extensionNode(this::GDGlobals, name, registry)
        if AllBinary.containsKey(this.extensionNodes_pGDGlobals, name)
            return AllBinary.get(this.extensionNodes_pGDGlobals, name)
        end
        return (AllBinary.get(AllBinary.getField(getClass(registry), name), registry))
end


function positionSound(this::GDGlobals, index, x, y, z)
        index = jAs(Int32, index)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        z = jAs(Float64, z)
        local sound = AllBinary.get(this.soundChannels, index)
        if sound === nothing
            AllBinary.put(this.pendingSoundPositions_pGDGlobals, index, Float64[x, y, z])
            return
        end
        sound.spatial = true
        sound.x = x
        sound.y = y
        sound.z = z
        AllBinary.setVolume(sound, sound.volume)
        nothing
end


function moveListener(this::GDGlobals, x, y, z)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        z = jAs(Float64, z)
        if this.listenerX_pGDGlobals == x && this.listenerY_pGDGlobals == y && this.listenerZ_pGDGlobals == z
            return
        end
        this.listenerX_pGDGlobals = x
        this.listenerY_pGDGlobals = y
        this.listenerZ_pGDGlobals = z
        for sound in jIterable(AllBinary.values(this.soundChannels))
            if sound.spatial
                AllBinary.setVolume(sound, sound.volume)
            end
        end
        nothing
end


function masterVolume(this::GDGlobals)
        return this.masterVolume_pGDGlobals
end


function setPlaybackVolume(this::GDGlobals, player::jOverloadType(:PlayerComposite), requested)
        requested = jAs(Int32, requested)
        local share::Int32 = (AllBinary.containsKey(this.songVolumes_pGDGlobals, player) ? this.songShare_pGDGlobals : this.soundShare_pGDGlobals)
        local level::Int32 = jNarrow(Int32, jMath_round(jDivide(jDivide(Float64(requested) * this.masterVolume_pGDGlobals, 100.0) * Float64(share), 100.0)))
        AllBinary.setVolume(player, level, level)
        nothing
end


function setSongVolume(this::GDGlobals, player::jOverloadType(:PlayerComposite), requested)
        requested = jAs(Int32, requested)
        AllBinary.put(this.songVolumes_pGDGlobals, player, requested)
        AllBinary.setPlaybackVolume(this, player, requested)
        nothing
end


function songLevel(this::GDGlobals, requested)
        requested = jAs(Int32, requested)
        return jDivide(requested * this.songShare_pGDGlobals, (100 % Int32))
end


function setVolumeShares(this::GDGlobals, songShare, soundShare)
        if this.songShare_pGDGlobals == songShare && this.soundShare_pGDGlobals == soundShare
            return
        end
        this.songShare_pGDGlobals = songShare
        this.soundShare_pGDGlobals = soundShare
        for player in jIterable(AllBinary.keySet(this.songVolumes_pGDGlobals))
            AllBinary.setPlaybackVolume(this, player, AllBinary.get(this.songVolumes_pGDGlobals, player))
        end
        for channel in jIterable(AllBinary.values(this.soundChannels))
            AllBinary.setVolume(channel, channel.volume)
        end
        for channel in jIterable(AllBinary.values(this.musicChannels))
            AllBinary.setVolume(channel, channel.volume)
        end
        nothing
end


function setMasterVolume(this::GDGlobals, value)
        value = jAs(Float64, value)
        this.masterVolume_pGDGlobals = Base.max((0 % Int32), Base.min((100 % Int32), value))
        for channel in jIterable(AllBinary.values(this.soundChannels))
            AllBinary.setVolume(channel, channel.volume)
        end
        for channel in jIterable(AllBinary.values(this.musicChannels))
            AllBinary.setVolume(channel, channel.volume)
        end
        nothing
end


function playExtensionSound(this::GDGlobals, name)
        AllBinary.playExtensionSound(this, name, (100 % Int32))
        nothing
end


function playExtensionSound(this::GDGlobals, name, volume)
        volume = jAs(Int32, volume)
        if !jEndsWith(name, ".wav") || jContains(name, "/") || jContains(name, "\\") || jContains(name, "..")
            throw(jNewException("IllegalArgumentException", "Expected a packaged WAV resource"))
        end
        if !AllBinary.containsKey(this.extensionSounds_pGDGlobals, name)
            AllBinary.put(this.extensionSounds_pGDGlobals, name, AllBinary.newGDExtensionSound(name))
        end
        local player = AllBinary.prepareAudio(this, AllBinary.get(this.extensionSounds_pGDGlobals, name))
        AllBinary.setPlaybackVolume(this, player, volume)
        AllBinary.start(player)
        nothing
end


function prepareAudio(this::GDGlobals, sound::jOverloadType(:Sound))
        AllBinary.add(this.loadedSounds_pGDGlobals, sound)
        if AllBinary.getPlayerP(sound) == staticGet_NO_PLAYER(NoPlayer)
            AllBinary.init(sound)
        end
        return (AllBinary.getPlayerP(sound))
end


function includeLoadedAudio(this::GDGlobals, sounds::jOverloadType(:BasicArrayList))
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(sounds)
            AllBinary.add(this.loadedSounds_pGDGlobals, (AllBinary.get(sounds, i)))
                i += Int32(1)
            end
        end
        nothing
end


function unloadAllAudio(this::GDGlobals, channels)
        for sound in jIterable(AllBinary.newHashSet(this.loadedSounds_pGDGlobals))
            AllBinary.unloadAudio(this, sound)
        end
        AllBinary.clear(this.musicChannels)
        AllBinary.clear(this.pendingSoundPositions_pGDGlobals)
        AllBinary.clear(this.soundChannels)
        AllBinary.clear(this.extraChannels_pGDGlobals)
        for list in jIterable(channels)
            if list !== nothing
                AllBinary.clear(list)
            end
        end
        nothing
end


function removeChannels(::Type{GDGlobals}, channels::jOverloadType(:HashMap), player::jOverloadType(:Player))
        local matching = AllBinary.newHashSet()
        for index in jIterable(AllBinary.keySet(channels))
            if AllBinary.get(channels, index).player == player
                AllBinary.add(matching, index)
            end
        end
        for index in jIterable(matching)
            AllBinary.remove(channels, index)
        end
        nothing
end


function unloadAudio(this::GDGlobals, sound::jOverloadType(:Sound))
        AllBinary.remove(this.loadedSounds_pGDGlobals, sound)
        if AllBinary.getPlayerP(sound) == staticGet_NO_PLAYER(NoPlayer)
            return
        end
        local player = AllBinary.getPlayerP(sound)
        AllBinary.removeChannels(GDGlobals, this.soundChannels, player)
        AllBinary.removeChannels(GDGlobals, this.musicChannels, player)
        AllBinary.remove(this.songVolumes_pGDGlobals, player)
        AllBinary.stop(player)
        AllBinary.deallocate(player)
        AllBinary.close(player)
        AllBinary.setPlayerP(sound, staticGet_NO_PLAYER(NoPlayer))
        nothing
end


function musicPaused(this::GDGlobals, index)
        index = jAs(Int32, index)
        local music = AllBinary.get(this.musicChannels, index)
        return music !== nothing && music.paused
end


function musicPlaying(this::GDGlobals, index)
        index = jAs(Int32, index)
        local music = AllBinary.get(this.musicChannels, index)
        return music !== nothing && !music.paused && AllBinary.getState(music.player) == staticGet_STARTED(Player)
end


function soundPaused(this::GDGlobals, index)
        index = jAs(Int32, index)
        local channel = AllBinary.get(this.soundChannels, index)
        return channel !== nothing && channel.paused
end


function soundStopped(this::GDGlobals, index)
        index = jAs(Int32, index)
        local channel = AllBinary.get(this.soundChannels, index)
        if channel === nothing
            return true
        end
        if channel.paused
            return false
        end
        local state::Int32 = AllBinary.getState(channel.player)
        return state == staticGet_PREFETCHED(Player) || state == staticGet_CLOSED(Player)
end


function channelIndex(this::GDGlobals, expression::jOverloadType(:GDNode), argument)
        local objects = Any["", argument]
        AllBinary.processExtensionParams(expression, objects, jNewArray(Int32, (2 % Int32), Int32(0)), jNewArray(Int64, (2 % Int32), Int64(0)), jNewArray(Float32, (2 % Int32), 0.0f0))
        return jAs(Int32, AllBinary.intValue(((AllBinary.getReturnValue(expression)))))
end


function channelList(this::GDGlobals, channels, index)
        index = jAs(Int32, index)
        if index >= (0 % Int32) && index < jArrayLength(channels)
            return channels[index + 1]
        end
        if index < (0 % Int32)
            throw(jNewException("IllegalArgumentException", jstr("Negative channel ") * jstr(index)))
        end
        if !AllBinary.containsKey(this.extraChannels_pGDGlobals, index)
            AllBinary.put(this.extraChannels_pGDGlobals, index, AllBinary.newBasicArrayListD())
        end
        return AllBinary.get(this.extraChannels_pGDGlobals, index)
end


function stopSoundChannel(this::GDGlobals, index)
        index = jAs(Int32, index)
        local channel = AllBinary.remove(this.soundChannels, index)
        if channel !== nothing
            AllBinary.stop(channel.player)
        end
        nothing
end


function stopMusicChannel(this::GDGlobals, index)
        index = jAs(Int32, index)
        local channel = AllBinary.remove(this.musicChannels, index)
        if channel !== nothing
            AllBinary.stop(channel.player)
        end
        nothing
end


function pitch(::Type{GDGlobals}, channel::jOverloadType(:Channel))
        if channel === nothing
            return 1.0
        end
        local control = AllBinary.getControl(channel.player, "RateControl")
        if Base.isa(control, RateControl)
            return jAs(Float64, jDivide(AllBinary.getRate(((control))), 100000.0))
        end
        return 1.0
end


function applyPitch(::Type{GDGlobals}, player::jOverloadType(:PlayerComposite), pitch)
        pitch = jAs(Float64, pitch)
        local control = AllBinary.getControl(player, "RateControl")
        if Base.isa(control, RateControl)
            AllBinary.setRate(((control)), jNarrow(Int32, jMath_round(jMul(Base.max(0.5, Base.min((4 % Int32), pitch)), (100000 % Int32)))))
        end
        nothing
end


function trackSound(this::GDGlobals, index, player::jOverloadType(:PlayerComposite), volume)
        index = jAs(Int32, index)
        volume = jAs(Int32, volume)
        AllBinary.put(this.soundChannels, index, jNewInner(jEnclosing(this, GDGlobals), AllBinary.newChannel, player, volume))
        local pending = jArrayLocal(Float64, AllBinary.remove(this.pendingSoundPositions_pGDGlobals, index))
        if pending !== nothing
            AllBinary.positionSound(this, index, pending[(0 % Int32) + 1], pending[(1 % Int32) + 1], pending[(2 % Int32) + 1])
        end
        nothing
end


function trackMusic(this::GDGlobals, index, player::jOverloadType(:PlayerComposite), volume)
        index = jAs(Int32, index)
        volume = jAs(Int32, volume)
        AllBinary.put(this.songVolumes_pGDGlobals, player, volume)
        AllBinary.put(this.musicChannels, index, jNewInner(jEnclosing(this, GDGlobals), AllBinary.newChannel, player, volume))
        nothing
end

# Sound and music channels have separate identifiers and persist across scenes.
mutable struct Channel <: JObject
    player::Any
    volume::Int32
    volumeFraction::Float64
    paused::Bool
    spatial::Bool
    x::Float64
    y::Float64
    z::Float64
    jOuter::Any
    Channel() = new(nothing, Int32(0), 0.0, false, false, 0.0, 0.0, 0.0, jCurrentOuter())
end


function initFieldsChannel(this::Channel)
        
        
        
        
        
        
        
        
    nothing
end
    

function setVolume(this::Channel, volume)
        volume = jAs(Int32, volume)
            this.volume = volume
            if !this.spatial
                AllBinary.setPlaybackVolume(jEnclosing(this, GDGlobals), this.player, volume)
                return
            end
            local dx::Float64 = jSub(this.x, jEnclosing(this, GDGlobals).listenerX_pGDGlobals)
            local dy::Float64 = jSub(this.y, jEnclosing(this, GDGlobals).listenerY_pGDGlobals)
            local dz::Float64 = jSub(this.z, jEnclosing(this, GDGlobals).listenerZ_pGDGlobals)
            local distance::Float64 = jMath_sqrt(dx * dx + dy * dy + dz * dz)
            local horizontal::Float64 = jMath_hypot(dx, dz)
            local pan::Float64 = (horizontal == 0.0 ? 0.0 : jDivide(dx, horizontal))
            local level::Float64 = jDivide(jMul(jMul(volume, jEnclosing(this, GDGlobals).masterVolume_pGDGlobals), jEnclosing(this, GDGlobals).soundShare_pGDGlobals), (jMul((10000 % Int32), Base.max((1 % Int32), distance))))
            local angle::Float64 = jDivide((pan + 1.0) * staticGet_PI(Math), 4.0)
            AllBinary.setVolume(this.player, jNarrow(Int32, jMath_round(level * jMath_cos(angle))), jNarrow(Int32, jMath_round(level * jMath_sin(angle))))
        nothing
end
    

function initChannel(this::Channel, player::jOverloadType(:PlayerComposite), volume)
        initFieldsChannel(this)
            this.player = player
            this.volume = volume
        nothing
end

function newChannel(player::jOverloadType(:PlayerComposite), volume)
    initializeJavaClass(Channel)
    this = Channel()
    initChannel(this, player, volume)
    this
end

