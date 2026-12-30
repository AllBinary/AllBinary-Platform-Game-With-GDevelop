# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

class GDGlobals
    attr_accessor :extensionNodes, :implicitStructureStrings, :selectedLeaderboardIndex, :highScoresTitle, :highScoresNameArray, :highScoresLongArray, :masterVolume, :listenerX, :listenerY, :listenerZ, :pendingSoundPositions, :songShare, :soundShare, :songVolumes, :soundChannels, :musicChannels, :loadedSounds, :extensionSounds, :extraChannels, :nullUtil, :arrayUtil, :groupFactory, :commonStrings
    # Sound and music channels have separate identifiers and persist across scenes.
    class Channel
        attr_accessor :player, :volume, :volumeFraction, :paused, :spatial, :x, :y, :z

        def jfields_org_allbinary_game_canvas_GDGlobals_Channel
            @player = nil unless instance_variable_defined?(:@player)
            @volume = 0 unless instance_variable_defined?(:@volume)
            @volumeFraction = 0.0 unless instance_variable_defined?(:@volumeFraction)
            @paused = false unless instance_variable_defined?(:@paused)
            @spatial = false unless instance_variable_defined?(:@spatial)
            @x = 0.0 unless instance_variable_defined?(:@x)
            @y = 0.0 unless instance_variable_defined?(:@y)
            @z = 0.0 unless instance_variable_defined?(:@z)
        end
        

        def setVolume(volume)
            @volume = volume
            if !(@spatial)
                @java_enclosing_instance.setPlaybackVolume(@player, volume)
                return
            end
            dx = @x - @java_enclosing_instance.listenerX
            dy = @y - @java_enclosing_instance.listenerY
            dz = @z - @java_enclosing_instance.listenerZ
            distance = Math.sqrt(dx * dx + dy * dy + dz * dz)
            horizontal = Math.hypot(dx, dz)
            pan = (horizontal == 0.0 ? 0 : dx / horizontal)
            level = volume * @java_enclosing_instance.masterVolume * @java_enclosing_instance.soundShare / (10000.0 * (1).java_max(distance))
            angle = ((pan + 1.0) * Math::PI).java_div(4)
            @player.setVolume((((((level * Math.cos(angle)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((level * Math.sin(angle)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        end
        

        def initialize(player, volume)
            jfields_org_allbinary_game_canvas_GDGlobals_Channel
            @player = player
            @volume = volume
        end
    end

    def jfields_org_allbinary_game_canvas_GDGlobals
        @extensionNodes = ::Java::Util::HashMap.new()
        @implicitStructureStrings = ::Java::Util::HashMap.new()
        @selectedLeaderboardIndex = 0 unless instance_variable_defined?(:@selectedLeaderboardIndex)
        @highScoresTitle = ""
        @highScoresNameArray = Array.new(0, nil)
        @highScoresLongArray = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }
        @masterVolume = 100.0
        @listenerX = 0.0 unless instance_variable_defined?(:@listenerX)
        @listenerY = 0.0 unless instance_variable_defined?(:@listenerY)
        @listenerZ = 0.0 unless instance_variable_defined?(:@listenerZ)
        @pendingSoundPositions = ::Java::Util::HashMap.new()
        @songShare = 100
        @soundShare = 100
        @songVolumes = ::Java::Util::HashMap.new()
        @soundChannels = ::Java::Util::HashMap.new()
        @musicChannels = ::Java::Util::HashMap.new()
        @loadedSounds = ::Java::Util::HashSet.new()
        @extensionSounds = ::Java::Util::HashMap.new()
        @extraChannels = ::Java::Util::HashMap.new()
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @groupFactory = ::Org::Allbinary::Game::Identification::GroupFactory.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDGlobals
    end
    

    def registerExtensionNode(name, node)
        if node != nil
            @extensionNodes.put(name, node)
        end
    end
    

    # throws Exception
    def extensionNode(name, registry)
        if @extensionNodes.containsKey(name)
            return @extensionNodes.get(name)
        end
        return registry.class.getField(name).get(registry)
    end
    

    def positionSound(index, x, y, z)
        x = x.to_f
        y = y.to_f
        z = z.to_f
        sound = @soundChannels.get(index)
        if sound == nil
            @pendingSoundPositions.put(index, [x, y, z])
            return
        end
        sound.spatial = true
        sound.x = x
        sound.y = y
        sound.z = z
        sound.setVolume(sound.volume)
    end
    

    def moveListener(x, y, z)
        x = x.to_f
        y = y.to_f
        z = z.to_f
        if @listenerX == x && @listenerY == y && @listenerZ == z
            return
        end
        @listenerX = x
        @listenerY = y
        @listenerZ = z
        (@soundChannels.values()).java_for_each do |sound|
            if sound.spatial
                sound.setVolume(sound.volume)
            end
        end
    end
    

    def masterVolume()
        return @masterVolume
    end
    

    def setPlaybackVolume(player, requested)
        share = (@songVolumes.containsKey(player) ? @songShare : @soundShare)
        level = ((((((requested).to_f * @masterVolume / 100.0 * (share).to_f / 100.0).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        player.setVolume(level, level)
    end
    

    def setSongVolume(player, requested)
        @songVolumes.put(player, requested)
        self.setPlaybackVolume(player, requested)
    end
    

    def songLevel(requested)
        return (((((requested * @songShare) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(100)
    end
    

    def setVolumeShares(songShare, soundShare)
        if @songShare == songShare && @soundShare == soundShare
            return
        end
        @songShare = songShare
        @soundShare = soundShare
        (@songVolumes.keySet()).java_for_each do |player|
            self.setPlaybackVolume(player, @songVolumes.get(player))
        end
        (@soundChannels.values()).java_for_each do |channel|
            channel.setVolume(channel.volume)
        end
        (@musicChannels.values()).java_for_each do |channel|
            channel.setVolume(channel.volume)
        end
    end
    

    def setMasterVolume(value)
        value = value.to_f
        @masterVolume = (0).java_max((100).java_min(value))
        (@soundChannels.values()).java_for_each do |channel|
            channel.setVolume(channel.volume)
        end
        (@musicChannels.values()).java_for_each do |channel|
            channel.setVolume(channel.volume)
        end
    end
    

    # throws Exception
    def playExtensionSound_j1(name)
        self.playExtensionSound(name, 100)
    end
    

    # throws Exception
    def playExtensionSound_j2(name, volume)
        if !(name.end_with?(".wav")) || name.include?("/") || name.include?("\\") || name.include?("..")
            raise ::Java::Lang::IllegalArgumentException.new("Expected a packaged WAV resource")
        end
        if !(@extensionSounds.containsKey(name))
            @extensionSounds.put(name, GDExtensionSound.new(name))
        end
        player = self.prepareAudio(@extensionSounds.get(name))
        self.setPlaybackVolume(player, volume)
        player.start()
    end

    def playExtensionSound(*java_overload_args)
        return playExtensionSound_j1(*java_overload_args) if java_overload_args.length == 1
        return playExtensionSound_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method playExtensionSound takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def prepareAudio(sound)
        @loadedSounds.add(sound)
        if sound.getPlayerP() == ::Org::Allbinary::Media::Audio::NoPlayer::NO_PLAYER
            sound.init()
        end
        return sound.getPlayerP()
    end
    

    # throws Exception
    def includeLoadedAudio(sounds)
        i = 0
        while i < sounds.size()
            @loadedSounds.add(sounds.get(i))
            i += 1
        end
    end
    

    # throws Exception
    def unloadAllAudio(channels)
        (::Java::Util::HashSet.new(@loadedSounds)).java_for_each do |sound|
            self.unloadAudio(sound)
        end
        @musicChannels.clear()
        @pendingSoundPositions.clear()
        @soundChannels.clear()
        @extraChannels.clear()
        jfaN72074 = channels
        jfiN72074 = 0
        while jfiN72074 < jfaN72074.length
            list = jfaN72074[jfiN72074]
            jfiN72074 += 1
            if list != nil
                list.clear()
            end
        end
    end
    

    def self.removeChannels(channels, player)
        matching = ::Java::Util::HashSet.new()
        (channels.keySet()).java_for_each do |index|
            if channels.get(index).player == player
                matching.add(index)
            end
        end
        (matching).java_for_each do |index|
            channels.remove(index)
        end
    end
    

    # throws Exception
    def unloadAudio(sound)
        @loadedSounds.remove(sound)
        if sound.getPlayerP() == ::Org::Allbinary::Media::Audio::NoPlayer::NO_PLAYER
            return
        end
        player = sound.getPlayerP()
        GDGlobals.removeChannels(@soundChannels, player)
        GDGlobals.removeChannels(@musicChannels, player)
        @songVolumes.remove(player)
        player.stop()
        player.deallocate()
        player.close()
        sound.setPlayerP(::Org::Allbinary::Media::Audio::NoPlayer::NO_PLAYER)
    end
    

    def musicPaused(index)
        music = @musicChannels.get(index)
        return music != nil && music.paused
    end
    

    def musicPlaying(index)
        music = @musicChannels.get(index)
        return music != nil && !(music.paused) && music.player.getState() == ::Javax::Microedition::Media::Player::STARTED
    end
    

    def soundPaused(index)
        channel = @soundChannels.get(index)
        return channel != nil && channel.paused
    end
    

    def soundStopped(index)
        channel = @soundChannels.get(index)
        if channel == nil
            return true
        end
        if channel.paused
            return false
        end
        state = channel.player.getState()
        return state == ::Javax::Microedition::Media::Player::PREFETCHED || state == ::Javax::Microedition::Media::Player::CLOSED
    end
    

    def channelIndex(expression, argument)
        objects = ["", argument]
        expression.processExtensionParams(objects, (Array.new(2, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(2, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(2, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
        return (expression.getReturnValue()).to_i
    end
    

    def channelList(channels, index)
        if index >= 0 && index < channels.length
            return channels[index]
        end
        if index < 0
            raise ::Java::Lang::IllegalArgumentException.new("Negative channel " + (index).to_s)
        end
        if !(@extraChannels.containsKey(index))
            @extraChannels.put(index, ::Org::Allbinary::Util::BasicArrayListD.new())
        end
        return @extraChannels.get(index)
    end
    

    # throws Exception
    def stopSoundChannel(index)
        channel = @soundChannels.remove(index)
        if channel != nil
            channel.player.stop()
        end
    end
    

    # throws Exception
    def stopMusicChannel(index)
        channel = @musicChannels.remove(index)
        if channel != nil
            channel.player.stop()
        end
    end
    

    def self.pitch(channel)
        if channel == nil
            return 1.0
        end
        control = channel.player.getControl("RateControl")
        if control.is_a?(::Javax::Microedition::Media::ControlPackage::RateControl)
            return (control).getRate() / 100000.0
        end
        return 1.0
    end
    

    def self.applyPitch(player, pitch)
        pitch = pitch.to_f
        control = player.getControl("RateControl")
        if control.is_a?(::Javax::Microedition::Media::ControlPackage::RateControl)
            (control).setRate(((((((0.5).java_max((4).java_min(pitch)) * 100000.0).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        end
    end
    

    def trackSound(index, player, volume)
        @soundChannels.put(index, Channel.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize, player, volume) })
        pending = @pendingSoundPositions.remove(index)
        if !(pending).equal?(nil)
            self.positionSound(index, pending[0], pending[1], pending[2])
        end
    end
    

    def trackMusic(index, player, volume)
        @songVolumes.put(player, volume)
        @musicChannels.put(index, Channel.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize, player, volume) })
    end
end

module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Java; module Util; autoload :HashSet, "java/util/HashSet" unless const_defined?(:HashSet, false); end; end
module ::Javax; module Microedition; module Media; autoload :Control, "javax/microedition/media/Control" unless const_defined?(:Control, false); end; end; end
module ::Javax; module Microedition; module Media; module ControlPackage; autoload :RateControl, "javax/microedition/media/control/RateControl" unless const_defined?(:RateControl, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Javax; module Microedition; module Media; autoload :Player, "javax/microedition/media/Player" unless const_defined?(:Player, false); end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :CompositeSound, "org/allbinary/media/audio/CompositeSound" unless const_defined?(:CompositeSound, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :NoPlayer, "org/allbinary/media/audio/NoPlayer" unless const_defined?(:NoPlayer, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :PlayerComposite, "org/allbinary/media/audio/PlayerComposite" unless const_defined?(:PlayerComposite, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :GroupFactory, "org/allbinary/game/identification/GroupFactory" unless const_defined?(:GroupFactory, false); end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
autoload :GDExtensionSound, "org/allbinary/game/canvas/GDExtensionSound" unless const_defined?(:GDExtensionSound, false)

end; end; end; end

