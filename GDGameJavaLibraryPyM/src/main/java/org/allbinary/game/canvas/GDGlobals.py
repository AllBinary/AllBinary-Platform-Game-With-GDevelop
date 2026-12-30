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
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.Number import Number
from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


class GDGlobals:
    # Sound and music channels have separate identifiers and persist across scenes.
    class Channel:

        def _init_fields(self) -> None:
            if "player" not in vars(self): self.player: PlayerComposite = None
            if "volume" not in vars(self): self.volume: int = 0
            if "volumeFraction" not in vars(self): self.volumeFraction: float = 0.0
            if "paused" not in vars(self): self.paused: bool = False
            if "spatial" not in vars(self): self.spatial: bool = False
            if "x" not in vars(self): self.x: float = 0.0
            if "y" not in vars(self): self.y: float = 0.0
            if "z" not in vars(self): self.z: float = 0.0
        

        def setVolume(self, volume: int) -> None:
            self.volume = volume
            if not (self.spatial):
                self._java_outer.setPlaybackVolume(self.player, volume)
                return
            dx: float = self.x - self._java_outer.listenerX
            dy: float = self.y - self._java_outer.listenerY
            dz: float = self.z - self._java_outer.listenerZ
            distance: float = math.sqrt(dx * dx + dy * dy + dz * dz)
            horizontal: float = math.hypot(dx, dz)
            pan: float = (0 if horizontal == 0.0 else (dx / horizontal if horizontal else java_fdiv(dx, horizontal)))
            level: float = java_fdiv(float(volume) * self._java_outer.masterVolume_field * float(self._java_outer.soundShare), (10000.0 * java_fmax(1, distance)))
            angle: float = java_divide((pan + 1.0) * math.pi, 4)
            self.player.setVolume((_jw if (_jw := java_round(level * math.cos(angle))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_round(level * math.sin(angle))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        

        def __init__(self, player: PlayerComposite, volume: int) -> None:
            from org.allbinary.media.audio.PlayerComposite import PlayerComposite
            __class__._init_fields(self)
            self.player = player
            self.volume = volume

    def _init_fields(self) -> None:
        from java.util.HashMap import HashMap
        from java.util.HashSet import HashSet
        from org.allbinary.game.layout.GDNode import GDNode
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.media.audio.Sound import Sound
        from org.allbinary.media.audio.PlayerComposite import PlayerComposite
        from org.allbinary.game.identification.GroupFactory import GroupFactory
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.extensionNodes: HashMap[str, GDNode] = HashMap()
        self.implicitStructureStrings: HashMap[str, str] = HashMap()
        if "selectedLeaderboardIndex" not in vars(self): self.selectedLeaderboardIndex: int = 0
        self.highScoresTitle: str = ""
        self.highScoresNameArray: list[str] = [None] * (0)
        self.highScoresLongArray: list[int] = [0] * (0)
        self.masterVolume_field: float = 100.0
        if "listenerX" not in vars(self): self.listenerX: float = 0.0
        if "listenerY" not in vars(self): self.listenerY: float = 0.0
        if "listenerZ" not in vars(self): self.listenerZ: float = 0.0
        self.pendingSoundPositions: HashMap[int, list[float]] = HashMap()
        self.songShare: int = 100
        self.soundShare: int = 100
        self.songVolumes: HashMap[PlayerComposite, int] = HashMap()
        self.soundChannels: HashMap[int, Channel] = HashMap()
        self.musicChannels: HashMap[int, Channel] = HashMap()
        self.loadedSounds: HashSet[Sound] = HashSet()
        self.extensionSounds: HashMap[str, Sound] = HashMap()
        self.extraChannels: HashMap[int, BasicArrayList] = HashMap()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.groupFactory: GroupFactory = GroupFactory.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def registerExtensionNode(self, name: str, node: GDNode) -> None:
        from org.allbinary.game.layout.GDNode import GDNode
        if node is not None:
            self.extensionNodes.put(name, node)
    

    # throws Exception
    def extensionNode(self, name: str, registry: object) -> GDNode:
        from org.allbinary.game.layout.GDNode import GDNode
        if self.extensionNodes.containsKey(name):
            return self.extensionNodes.get(name)
        return type(registry).getField(name).get(registry)
    

    def positionSound(self, index: int, x: float, y: float, z: float) -> None:
        sound: Channel = self.soundChannels.get(index)
        if sound is None:
            self.pendingSoundPositions.put(index, [x, y, z])
            return
        sound.spatial = True
        sound.x = x
        sound.y = y
        sound.z = z
        sound.setVolume(sound.volume)
    

    def moveListener(self, x: float, y: float, z: float) -> None:
        if self.listenerX == x and self.listenerY == y and self.listenerZ == z:
            return
        self.listenerX = x
        self.listenerY = y
        self.listenerZ = z
        for sound in self.soundChannels.values():
            if sound.spatial:
                sound.setVolume(sound.volume)
    

    def masterVolume(self) -> float:
        return self.masterVolume_field
    

    def setPlaybackVolume(self, player: PlayerComposite, requested: int) -> None:
        from org.allbinary.media.audio.PlayerComposite import PlayerComposite
        share: int = (self.songShare if self.songVolumes.containsKey(player) else self.soundShare)
        level: int = (_jw if (_jw := java_round(float(requested) * self.masterVolume_field / 100.0 * float(share) / 100.0)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        player.setVolume(level, level)
    

    def setSongVolume(self, player: PlayerComposite, requested: int) -> None:
        from org.allbinary.media.audio.PlayerComposite import PlayerComposite
        self.songVolumes.put(player, requested)
        self.setPlaybackVolume(player, requested)
    

    def songLevel(self, requested: int) -> int:
        return java_idiv((_jw if (_jw := requested * self.songShare) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 100)
    

    def setVolumeShares(self, songShare: int, soundShare: int) -> None:
        from org.allbinary.media.audio.PlayerComposite import PlayerComposite
        if self.songShare == songShare and self.soundShare == soundShare:
            return
        self.songShare = songShare
        self.soundShare = soundShare
        for player in self.songVolumes.keySet():
            self.setPlaybackVolume(player, self.songVolumes.get(player))
        for channel in self.soundChannels.values():
            channel.setVolume(channel.volume)
        for channel in self.musicChannels.values():
            channel.setVolume(channel.volume)
    

    def setMasterVolume(self, value: float) -> None:
        self.masterVolume_field = java_fmax(0, java_fmin(100, value))
        for channel in self.soundChannels.values():
            channel.setVolume(channel.volume)
        for channel in self.musicChannels.values():
            channel.setVolume(channel.volume)
    

    # throws Exception
    def playExtensionSound_j1(self, name: str) -> None:
        self.playExtensionSound(name, 100)
    

    # throws Exception
    def playExtensionSound_j2(self, name: str, volume: int) -> None:
        from org.allbinary.game.canvas.GDExtensionSound import GDExtensionSound
        from org.allbinary.media.audio.PlayerComposite import PlayerComposite
        if not (name.endswith(".wav")) or ("/" in name) or ("\\" in name) or (".." in name):
            raise ValueError("Expected a packaged WAV resource")
        if not (self.extensionSounds.containsKey(name)):
            self.extensionSounds.put(name, GDExtensionSound(name))
        player: PlayerComposite = self.prepareAudio(self.extensionSounds.get(name))
        self.setPlaybackVolume(player, volume)
        player.start()

    def playExtensionSound(self, *args):
        implementation = __class__.__dict__.get("playExtensionSound_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().playExtensionSound(*args)
    

    # throws Exception
    def prepareAudio(self, sound: Sound) -> PlayerComposite:
        from org.allbinary.media.audio.NoPlayer import NoPlayer
        from org.allbinary.media.audio.Sound import Sound
        from org.allbinary.media.audio.PlayerComposite import PlayerComposite
        self.loadedSounds.add(sound)
        if sound.getPlayerP() is NoPlayer.NO_PLAYER:
            sound.init()
        return sound.getPlayerP()
    

    # throws Exception
    def includeLoadedAudio(self, sounds: BasicArrayList) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.media.audio.Sound import Sound
        i = 0
        while i < sounds.size():
            self.loadedSounds.add(sounds.get(i))
            i += 1
    

    # throws Exception
    def unloadAllAudio(self, channels: list[BasicArrayList]) -> None:
        from java.util.HashSet import HashSet
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.media.audio.Sound import Sound
        for sound in HashSet(self.loadedSounds):
            self.unloadAudio(sound)
        self.musicChannels.clear()
        self.pendingSoundPositions.clear()
        self.soundChannels.clear()
        self.extraChannels.clear()
        for list_ in channels:
            if list_ is not None:
                list_.clear()
    

    @staticmethod
    def removeChannels(channels: HashMap[int, Channel], player: Player) -> None:
        from java.util.HashMap import HashMap
        from java.util.HashSet import HashSet
        from javax.microedition.media.Player import Player
        matching: HashSet[int] = HashSet()
        for index in channels.keySet():
            if channels.get(index).player is player:
                matching.add(index)
        for index in matching:
            channels.remove(index)
    

    # throws Exception
    def unloadAudio(self, sound: Sound) -> None:
        from javax.microedition.media.Player import Player
        from org.allbinary.media.audio.NoPlayer import NoPlayer
        from org.allbinary.media.audio.Sound import Sound
        self.loadedSounds.remove(sound)
        if sound.getPlayerP() is NoPlayer.NO_PLAYER:
            return
        player: Player = sound.getPlayerP()
        GDGlobals.removeChannels(self.soundChannels, player)
        GDGlobals.removeChannels(self.musicChannels, player)
        self.songVolumes.remove(player)
        player.stop()
        player.deallocate()
        player.close()
        sound.setPlayerP(NoPlayer.NO_PLAYER)
    

    def musicPaused(self, index: int) -> bool:
        music: Channel = self.musicChannels.get(index)
        return music is not None and music.paused
    

    def musicPlaying(self, index: int) -> bool:
        from javax.microedition.media.Player import Player
        music: Channel = self.musicChannels.get(index)
        return music is not None and not (music.paused) and music.player.getState() == Player.STARTED
    

    def soundPaused(self, index: int) -> bool:
        channel: Channel = self.soundChannels.get(index)
        return channel is not None and channel.paused
    

    def soundStopped(self, index: int) -> bool:
        from javax.microedition.media.Player import Player
        channel: Channel = self.soundChannels.get(index)
        if channel is None:
            return True
        if channel.paused:
            return False
        state: int = channel.player.getState()
        return state == Player.PREFETCHED or state == Player.CLOSED
    

    def channelIndex(self, expression: GDNode, argument: str) -> int:
        from org.allbinary.game.layout.GDNode import GDNode
        objects: list[object] = ["", argument]
        expression.processExtensionParams(objects, [0] * (2), [0] * (2), [0.0] * (2))
        return int((expression.getReturnValue()))
    

    def channelList(self, channels: list[BasicArrayList], index: int) -> BasicArrayList:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        if index >= 0 and index < len(channels):
            return channels[index]
        if index < 0:
            raise ValueError("Negative channel " + str(index))
        if not (self.extraChannels.containsKey(index)):
            self.extraChannels.put(index, BasicArrayListD())
        return self.extraChannels.get(index)
    

    # throws Exception
    def stopSoundChannel(self, index: int) -> None:
        channel: Channel = self.soundChannels.remove(index)
        if channel is not None:
            channel.player.stop()
    

    # throws Exception
    def stopMusicChannel(self, index: int) -> None:
        channel: Channel = self.musicChannels.remove(index)
        if channel is not None:
            channel.player.stop()
    

    @staticmethod
    def pitch(channel: Channel) -> float:
        from javax.microedition.media.Control import Control
        from javax.microedition.media.control.RateControl import RateControl
        if channel is None:
            return 1.0
        control: Control = channel.player.getControl("RateControl")
        if isinstance(control, RateControl):
            return java_fdiv((control).getRate(), 100000.0)
        return 1.0
    

    @staticmethod
    def applyPitch(player: PlayerComposite, pitch: float) -> None:
        from javax.microedition.media.Control import Control
        from javax.microedition.media.control.RateControl import RateControl
        from org.allbinary.media.audio.PlayerComposite import PlayerComposite
        control: Control = player.getControl("RateControl")
        if isinstance(control, RateControl):
            (control).setRate((_jw if (_jw := java_round(java_fmax(0.5, java_fmin(4, pitch)) * 100000.0)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def trackSound(self, index: int, player: PlayerComposite, volume: int) -> None:
        from org.allbinary.media.audio.PlayerComposite import PlayerComposite
        self.soundChannels.put(index, java_new_inner(self, GDGlobals.Channel, player, volume))
        pending: list[float] = self.pendingSoundPositions.remove(index)
        if pending is not None:
            self.positionSound(index, pending[0], pending[1], pending[2])
    

    def trackMusic(self, index: int, player: PlayerComposite, volume: int) -> None:
        from org.allbinary.media.audio.PlayerComposite import PlayerComposite
        self.songVolumes.put(player, volume)
        self.musicChannels.put(index, java_new_inner(self, GDGlobals.Channel, player, volume))
# from java.util.HashMap import HashMap
# from java.util.HashSet import HashSet
# from javax.microedition.media.Control import Control
# from javax.microedition.media.control.RateControl import RateControl
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from javax.microedition.media.Player import Player
# from org.allbinary.media.audio.CompositeSound import CompositeSound
# from org.allbinary.media.audio.NoPlayer import NoPlayer
# from org.allbinary.media.audio.Sound import Sound
# from org.allbinary.media.audio.PlayerComposite import PlayerComposite
# from org.allbinary.game.identification.GroupFactory import GroupFactory
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.util.ArrayUtil import ArrayUtil


