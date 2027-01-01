/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException

class GDGlobals is JObject {
  javaClassName { "org.allbinary.game.canvas.GDGlobals" }

  extensionNodes { _extensionNodes }
  extensionNodes=(value) { _extensionNodes = value }
  implicitStructureStrings { _implicitStructureStrings }
  implicitStructureStrings=(value) { _implicitStructureStrings = value }
  selectedLeaderboardIndex { _selectedLeaderboardIndex }
  selectedLeaderboardIndex=(value) { _selectedLeaderboardIndex = value }
  highScoresTitle { _highScoresTitle }
  highScoresTitle=(value) { _highScoresTitle = value }
  highScoresNameArray { _highScoresNameArray }
  highScoresNameArray=(value) { _highScoresNameArray = value }
  highScoresLongArray { _highScoresLongArray }
  highScoresLongArray=(value) { _highScoresLongArray = value }
  masterVolume { _masterVolume }
  masterVolume=(value) { _masterVolume = value }
  listenerX { _listenerX }
  listenerX=(value) { _listenerX = value }
  listenerY { _listenerY }
  listenerY=(value) { _listenerY = value }
  listenerZ { _listenerZ }
  listenerZ=(value) { _listenerZ = value }
  pendingSoundPositions { _pendingSoundPositions }
  pendingSoundPositions=(value) { _pendingSoundPositions = value }
  songShare { _songShare }
  songShare=(value) { _songShare = value }
  soundShare { _soundShare }
  soundShare=(value) { _soundShare = value }
  songVolumes { _songVolumes }
  songVolumes=(value) { _songVolumes = value }
  soundChannels { _soundChannels }
  soundChannels=(value) { _soundChannels = value }
  musicChannels { _musicChannels }
  musicChannels=(value) { _musicChannels = value }
  loadedSounds { _loadedSounds }
  loadedSounds=(value) { _loadedSounds = value }
  extensionSounds { _extensionSounds }
  extensionSounds=(value) { _extensionSounds = value }
  extraChannels { _extraChannels }
  extraChannels=(value) { _extraChannels = value }
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  groupFactory { _groupFactory }
  groupFactory=(value) { _groupFactory = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }

  initZeroes_GDGlobals() {
    _extensionNodes = null
    _implicitStructureStrings = null
    _selectedLeaderboardIndex = 0
    _highScoresTitle = null
    _highScoresNameArray = null
    _highScoresLongArray = null
    _masterVolume = 0.0
    _listenerX = 0.0
    _listenerY = 0.0
    _listenerZ = 0.0
    _pendingSoundPositions = null
    _songShare = 0
    _soundShare = 0
    _songVolumes = null
    _soundChannels = null
    _musicChannels = null
    _loadedSounds = null
    _extensionSounds = null
    _extraChannels = null
    _nullUtil = null
    _arrayUtil = null
    _groupFactory = null
    _commonStrings = null
  }
  initFields_GDGlobals() {
        _extensionNodes = HashMap.new()
        _implicitStructureStrings = HashMap.new()
        
        _highScoresTitle = ""
        _highScoresNameArray = List.filled(0, null)
        _highScoresLongArray = List.filled(0, 0)
        _masterVolume = 100
        
        
        
        _pendingSoundPositions = HashMap.new()
        _songShare = 100
        _soundShare = 100
        _songVolumes = HashMap.new()
        _soundChannels = HashMap.new()
        _musicChannels = HashMap.new()
        _loadedSounds = HashSet.new()
        _extensionSounds = HashMap.new()
        _extraChannels = HashMap.new()
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _groupFactory = GroupFactory.getInstance()
        _commonStrings = CommonStrings.getInstance()
  }

  construct new() {
    initZeroes_GDGlobals()
    super()
    initFields_GDGlobals()
  }
    

    registerExtensionNode(name, node) {
        if ((node != null)) {
            _extensionNodes.put(name, node)
        }
    }
    

    extensionNode(name, registry) {
        if (_extensionNodes.containsKey(name)) {
            return _extensionNodes.get(name)
        }
        return JR.className(registry).getField(name).get(registry)
    }
    

    positionSound(index, x, y, z) {
        var sound = _soundChannels.get(index)
        if ((sound == null)) {
            _pendingSoundPositions.put(index, [x, y, z])
            return
        }
        sound.spatial = true
        sound.x = x
        sound.y = y
        sound.z = z
        sound.setVolume(sound.volume)
    }
    

    moveListener(x, y, z) {
        if ((((_listenerX == x) && (_listenerY == y)) && (_listenerZ == z))) {
            return
        }
        _listenerX = x
        _listenerY = y
        _listenerZ = z
        for (sound in JR.iterable(_soundChannels.values())) {
            if (sound.spatial) {
                sound.setVolume(sound.volume)
            }
        }
    }
    

    masterVolume() {
        return _masterVolume
    }
    

    setPlaybackVolume(player, requested) {
        var share = (_songVolumes.containsKey(player) ? _songShare : _soundShare)
        var level = JR.i32(JR.round(((((requested * _masterVolume) / 100) * share) / 100)))
        player.setVolume(level, level)
    }
    

    setSongVolume(player, requested) {
        _songVolumes.put(player, requested)
        this.setPlaybackVolume(player, requested)
    }
    

    songLevel(requested) {
        return JR.idiv(JR.imul(requested, _songShare), 100)
    }
    

    setVolumeShares(songShare, soundShare) {
        if (((_songShare == songShare) && (_soundShare == soundShare))) {
            return
        }
        _songShare = songShare
        _soundShare = soundShare
        for (player in JR.iterable(_songVolumes.keySet())) {
            this.setPlaybackVolume(player, _songVolumes.get(player))
        }
        for (channel in JR.iterable(_soundChannels.values())) {
            channel.setVolume(channel.volume)
        }
        for (channel in JR.iterable(_musicChannels.values())) {
            channel.setVolume(channel.volume)
        }
    }
    

    setMasterVolume(value) {
        _masterVolume = JR.dmax(0, JR.dmin(100, value))
        for (channel in JR.iterable(_soundChannels.values())) {
            channel.setVolume(channel.volume)
        }
        for (channel in JR.iterable(_musicChannels.values())) {
            channel.setVolume(channel.volume)
        }
    }
    

    playExtensionSound(name) {
        this.playExtensionSound(name, 100)
    }
    

    playExtensionSound(name, volume) {
        if ((((!name.endsWith(".wav") || name.contains("/")) || name.contains("\\")) || name.contains(".."))) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Expected a packaged WAV resource"))
        }
        if (!_extensionSounds.containsKey(name)) {
            _extensionSounds.put(name, GDExtensionSound.new(name))
        }
        var player = this.prepareAudio(_extensionSounds.get(name))
        this.setPlaybackVolume(player, volume)
        player.start()
    }
    

    prepareAudio(sound) {
        _loadedSounds.add(sound)
        if ((sound.getPlayerP() == NoPlayer.NO_PLAYER)) {
            sound.init()
        }
        return sound.getPlayerP()
    }
    

    includeLoadedAudio(sounds) {
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < sounds.size()))) break
            _loadedSounds.add(sounds.get(i))
            }
        }
    }
    

    unloadAllAudio(channels) {
        for (sound in JR.iterable(HashSet.new(_loadedSounds))) {
            this.unloadAudio(sound)
        }
        _musicChannels.clear()
        _pendingSoundPositions.clear()
        _soundChannels.clear()
        _extraChannels.clear()
        for (list in JR.iterable(channels)) {
            if ((list != null)) {
                list.clear()
            }
        }
    }
    

    static removeChannels(channels, player) {
        var matching = HashSet.new()
        for (index in JR.iterable(channels.keySet())) {
            if ((channels.get(index).player == player)) {
                matching.add(index)
            }
        }
        for (index in JR.iterable(matching)) {
            channels.remove(index)
        }
    }
    

    unloadAudio(sound) {
        _loadedSounds.remove(sound)
        if ((sound.getPlayerP() == NoPlayer.NO_PLAYER)) {
            return
        }
        var player = sound.getPlayerP()
        GDGlobals.removeChannels(_soundChannels, player)
        GDGlobals.removeChannels(_musicChannels, player)
        _songVolumes.remove(player)
        player.stop()
        player.deallocate()
        player.close()
        sound.setPlayerP(NoPlayer.NO_PLAYER)
    }
    

    musicPaused(index) {
        var music = _musicChannels.get(index)
        return ((music != null) && music.paused)
    }
    

    musicPlaying(index) {
        var music = _musicChannels.get(index)
        return (((music != null) && !music.paused) && (music.player.getState() == Player.STARTED))
    }
    

    soundPaused(index) {
        var channel = _soundChannels.get(index)
        return ((channel != null) && channel.paused)
    }
    

    soundStopped(index) {
        var channel = _soundChannels.get(index)
        if ((channel == null)) {
            return true
        }
        if (channel.paused) {
            return false
        }
        var state = channel.player.getState()
        return ((state == Player.PREFETCHED) || (state == Player.CLOSED))
    }
    

    channelIndex(expression, argument) {
        var objects = ["", argument]
        expression.processExtensionParams(objects, List.filled(2, 0), List.filled(2, 0), List.filled(2, 0.0))
        return JR.intValue((expression.getReturnValue()))
    }
    

    channelList(channels, index) {
        if (((index >= 0) && (index < channels.count))) {
            return channels[index]
        }
        if ((index < 0)) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Negative channel " + JR.str(index)))
        }
        if (!_extraChannels.containsKey(index)) {
            _extraChannels.put(index, BasicArrayListD.new())
        }
        return _extraChannels.get(index)
    }
    

    stopSoundChannel(index) {
        var channel = _soundChannels.remove(index)
        if ((channel != null)) {
            channel.player.stop()
        }
    }
    

    stopMusicChannel(index) {
        var channel = _musicChannels.remove(index)
        if ((channel != null)) {
            channel.player.stop()
        }
    }
    

    static pitch(channel) {
        if ((channel == null)) {
            return 1
        }
        var control = channel.player.getControl("RateControl")
        if ((control is RateControl)) {
            return ((control).getRate() / 100000.0)
        }
        return 1
    }
    

    static applyPitch(player, pitch) {
        var control = player.getControl("RateControl")
        if ((control is RateControl)) {
            (control).setRate(JR.i32(JR.round((JR.dmax(0.5, JR.dmin(4, pitch)) * 100000))))
        }
    }
    

    trackSound(index, player, volume) {
        _soundChannels.put(index, GDGlobals_Channel.new(this, player, volume))
        var pending = _pendingSoundPositions.remove(index)
        if ((pending != null)) {
            this.positionSound(index, pending[0], pending[1], pending[2])
        }
    }
    

    trackMusic(index, player, volume) {
        _songVolumes.put(player, volume)
        _musicChannels.put(index, GDGlobals_Channel.new(this, player, volume))
    }
}

import "../../../../java/util/HashMap" for HashMap
import "../../../../java/util/HashSet" for HashSet
import "../../../../javax/microedition/media/control/RateControl" for RateControl
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../javax/microedition/media/Player" for Player
import "../../../../org/allbinary/media/audio/NoPlayer" for NoPlayer
import "../../../../org/allbinary/media/audio/Sound" for Sound
import "../../../../org/allbinary/game/identification/GroupFactory" for GroupFactory
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../java/lang/Math" for Math
import "./GDExtensionSound" for GDExtensionSound

// Sound and music channels have separate identifiers and persist across scenes.
class GDGlobals_Channel is JObject {
  javaClassName { "org.allbinary.game.canvas.GDGlobals_Channel" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  player { _player }
  player=(value) { _player = value }
  volume { _volume }
  volume=(value) { _volume = value }
  volumeFraction { _volumeFraction }
  volumeFraction=(value) { _volumeFraction = value }
  paused { _paused }
  paused=(value) { _paused = value }
  spatial { _spatial }
  spatial=(value) { _spatial = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  z { _z }
  z=(value) { _z = value }

  initZeroes_GDGlobals_Channel() {
    _jouter = null
    _player = null
    _volume = 0
    _volumeFraction = 0.0
    _paused = false
    _spatial = false
    _x = 0.0
    _y = 0.0
    _z = 0.0
  }
  initFields_GDGlobals_Channel() {
            
            
            
            
            
            
            
            
            
  }
        

        setVolume(volume) {
            _volume = volume
            if (!_spatial) {
                _jouter.setPlaybackVolume(_player, volume)
                return
            }
            var dx = (_x - _jouter.listenerX)
            var dy = (_y - _jouter.listenerY)
            var dz = (_z - _jouter.listenerZ)
            var distance = ((((dx * dx) + (dy * dy)) + (dz * dz))).sqrt
            var horizontal = JR.hypot(dx, dz)
            var pan = ((horizontal == 0) ? 0 : (dx / horizontal))
            var level = (((volume * _jouter.masterVolume) * _jouter.soundShare) / ((10000 * JR.dmax(1, distance))))
            var angle = ((((pan + 1)) * Math.PI) / 4)
            _player.setVolume(JR.i32(JR.round((level * (angle).cos))), JR.i32(JR.round((level * (angle).sin))))
        }
        
        construct new(jouter, player, volume) {
    initZeroes_GDGlobals_Channel()
        super()
        initFields_GDGlobals_Channel()
            _jouter = jouter
            _player = player
            _volume = volume
        }
}

