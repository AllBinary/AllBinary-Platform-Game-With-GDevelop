/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.HashMap
import _root_.java.util.HashSet
import _root_.javax.microedition.media.Control
import _root_.javax.microedition.media.control.RateControl
import _root_.org.allbinary.game.layout.GDNode
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.javax.microedition.media.Player
import _root_.org.allbinary.media.audio.CompositeSound
import _root_.org.allbinary.media.audio.NoPlayer
import _root_.org.allbinary.media.audio.Sound
import _root_.org.allbinary.media.audio.PlayerComposite
import _root_.org.allbinary.game.identification.GroupFactory
import _root_.org.allbinary.logic.NullUtil
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.util.ArrayUtil

/**  *  * @author User  */
class GDGlobals {
    import _root_.org.allbinary.game.canvas.GDGlobals.{*}

    private val extensionNodes : HashMap[String, GDNode] = new HashMap[String, GDNode]()

    val implicitStructureStrings : HashMap[String, String] = new HashMap[String, String]()

    var selectedLeaderboardIndex : Int = scala.compiletime.uninitialized

    var highScoresTitle : String = ""

    var highScoresNameArray : Array[String] = new Array[String](0)

    var highScoresLongArray : Array[Long] = new Array[Long](0)

    private var masterVolume_GDGlobals : Double = 100

    private var listenerX : Double = scala.compiletime.uninitialized

    private var listenerY : Double = scala.compiletime.uninitialized

    private var listenerZ : Double = scala.compiletime.uninitialized

    // SceneJustBegins may position a channel before the first frame starts its sound.
    private val pendingSoundPositions : HashMap[Integer, Array[Double]] = new HashMap[Integer, Array[Double]]()

    //Percent that the player of the game chose for the songs and for everything else
    private var songShare : Int = 100

    private var soundShare : Int = 100

    //The volume that the game asked for with each song
    private val songVolumes : HashMap[PlayerComposite, Integer] = new HashMap[PlayerComposite, Integer]()

    val soundChannels : HashMap[Integer, Channel] = new HashMap[Integer, Channel]()

    val musicChannels : HashMap[Integer, Channel] = new HashMap[Integer, Channel]()

    private val loadedSounds : HashSet[Sound] = new HashSet[Sound]()

    private val extensionSounds : HashMap[String, Sound] = new HashMap[String, Sound]()

    private val extraChannels : HashMap[Integer, BasicArrayList] = new HashMap[Integer, BasicArrayList]()

    val nullUtil : NullUtil = NullUtil.getInstance()

    val arrayUtil : ArrayUtil = ArrayUtil.getInstance()

    val groupFactory : GroupFactory = GroupFactory.getInstance()

    val commonStrings : CommonStrings = CommonStrings.getInstance()

    def registerExtensionNode(name : String, node : GDNode) : Unit = {
        if (node != null) {
            this.extensionNodes.put(name, node)
        }
    }

    def extensionNode(name : String, registry : Object) : GDNode = {
        if (this.extensionNodes.containsKey(name)) {
            return this.extensionNodes.get(name)
        }
        // Older generated projects expose the functions as public fields.
        return registry.getClass().getField(name).get(registry).asInstanceOf[GDNode]
    }

    // Sound and music channels have separate identifiers and persist across scenes.
    final class Channel(param_player : PlayerComposite, param_volume : Int) {

        var player : PlayerComposite = scala.compiletime.uninitialized

        var volume : Int = scala.compiletime.uninitialized

        var volumeFraction : Double = scala.compiletime.uninitialized

        var paused : Boolean = scala.compiletime.uninitialized

        var spatial : Boolean = scala.compiletime.uninitialized

        var x : Double = scala.compiletime.uninitialized

        var y : Double = scala.compiletime.uninitialized

        var z : Double = scala.compiletime.uninitialized

        //Constructor
        {
            val player : PlayerComposite = param_player
            val volume : Int = param_volume
            this.player = player
            this.volume = volume
        }

        def setVolume(volume : Int) : Unit = {
            this.volume = volume
            if (!this.spatial) {
                GDGlobals.this.setPlaybackVolume(this.player, volume)
                return
            }
            val dx : Double = this.x - GDGlobals.this.listenerX
            val dy : Double = this.y - GDGlobals.this.listenerY
            val dz : Double = this.z - GDGlobals.this.listenerZ
            val distance : Double = Math.sqrt(((dx * dx) + (dy * dy)) + (dz * dz))
            val horizontal : Double = Math.hypot(dx, dz)
            val pan : Double = (if (horizontal == 0) 0 else dx / horizontal)
            val level : Double = ((volume * GDGlobals.this.masterVolume_GDGlobals) * GDGlobals.this.soundShare) / (10000 * Math.max(1, distance))
            val angle : Double = ((pan + 1) * Math.PI) / 4
            this.player.setVolume(Math.round(level * Math.cos(angle)).toInt, Math.round(level * Math.sin(angle)).toInt)
        }

    }

    def positionSound(index : Int, x : Double, y : Double, z : Double) : Unit = {
        val sound : Channel = this.soundChannels.get(Integer.valueOf(index))
        if (sound == null) {
            this.pendingSoundPositions.put(Integer.valueOf(index), Array[Double](x, y, z))
            return
        }
        sound.spatial = true
        sound.x = x
        sound.y = y
        sound.z = z
        sound.setVolume(sound.volume)
    }

    def moveListener(x : Double, y : Double, z : Double) : Unit = {
        if (((this.listenerX == x) && (this.listenerY == y)) && (this.listenerZ == z)) {
            return
        }
        this.listenerX = x
        this.listenerY = y
        this.listenerZ = z

        {
            val iterator_N73651 = this.soundChannels.values().iterator()
            while (iterator_N73651.hasNext()) {
                val sound : Channel = iterator_N73651.next().asInstanceOf[Channel]
                if (sound.spatial) {
                    sound.setVolume(sound.volume)
                }
            }
        }
    }

    def masterVolume() : Double = {
        return this.masterVolume_GDGlobals
    }

    def setPlaybackVolume(player : PlayerComposite, requested : Int) : Unit = {
        val share : Int = (if (this.songVolumes.containsKey(player)) this.songShare else this.soundShare)
        val level : Int = Math.round((((requested * this.masterVolume_GDGlobals) / 100) * share) / 100).toInt
        player.setVolume(level, level)
    }

    def setSongVolume(player : PlayerComposite, requested : Int) : Unit = {
        this.songVolumes.put(player, Integer.valueOf(requested))
        this.setPlaybackVolume(player, requested)
    }

    // Some platforms play a song with the volume it was started with.
    def songLevel(requested : Int) : Int = {
        return (requested * this.songShare) / 100
    }

    def setVolumeShares(songShare : Int, soundShare : Int) : Unit = {
        if ((this.songShare == songShare) && (this.soundShare == soundShare)) {
            return
        }
        this.songShare = songShare
        this.soundShare = soundShare

        {
            val iterator_N74728 = this.songVolumes.keySet().iterator()
            while (iterator_N74728.hasNext()) {
                val player : PlayerComposite = iterator_N74728.next().asInstanceOf[PlayerComposite]
                this.setPlaybackVolume(player, this.songVolumes.get(player))
            }
        }

        {
            val iterator_N74844 = this.soundChannels.values().iterator()
            while (iterator_N74844.hasNext()) {
                val channel : Channel = iterator_N74844.next().asInstanceOf[Channel]
                channel.setVolume(channel.volume)
            }
        }

        {
            val iterator_N74943 = this.musicChannels.values().iterator()
            while (iterator_N74943.hasNext()) {
                val channel : Channel = iterator_N74943.next().asInstanceOf[Channel]
                channel.setVolume(channel.volume)
            }
        }
    }

    def setMasterVolume(value : Double) : Unit = {
        this.masterVolume_GDGlobals = Math.max(0, Math.min(100, value))

        {
            val iterator_N75184 = this.soundChannels.values().iterator()
            while (iterator_N75184.hasNext()) {
                val channel : Channel = iterator_N75184.next().asInstanceOf[Channel]
                channel.setVolume(channel.volume)
            }
        }

        {
            val iterator_N75283 = this.musicChannels.values().iterator()
            while (iterator_N75283.hasNext()) {
                val channel : Channel = iterator_N75283.next().asInstanceOf[Channel]
                channel.setVolume(channel.volume)
            }
        }
    }

    def playExtensionSound(name : String) : Unit = {
        this.playExtensionSound(name, 100)
    }

    def playExtensionSound(name : String, volume : Int) : Unit = {
        if (((!name.endsWith(".wav") || name.contains("/")) || name.contains("\\")) || name.contains("..")) {
            throw new IllegalArgumentException("Expected a packaged WAV resource")
        }
        if (!this.extensionSounds.containsKey(name)) {
            this.extensionSounds.put(name, new GDExtensionSound(name))
        }
        val player : PlayerComposite = this.prepareAudio(this.extensionSounds.get(name))
        this.setPlaybackVolume(player, volume)
        player.start()
    }

    def prepareAudio(sound : Sound) : PlayerComposite = {
        this.loadedSounds.add(sound)
        if (sound.getPlayerP() eq NoPlayer.NO_PLAYER) {
            sound.init()
        }
        return sound.getPlayerP().asInstanceOf[PlayerComposite]
    }

    final def includeLoadedAudio(sounds : BasicArrayList) : Unit = {

        {
            var i : Int = 0
            while (i < sounds.size()) {
                this.loadedSounds.add(sounds.get(i).asInstanceOf[Sound])
                i += 1
            }
        }
    }

    def unloadAllAudio(channels : Array[BasicArrayList]) : Unit = {

        {
            val iterator_N76708 = (new HashSet[Sound](this.loadedSounds)).iterator()
            while (iterator_N76708.hasNext()) {
                val sound : Sound = iterator_N76708.next().asInstanceOf[Sound]
                this.unloadAudio(sound)
            }
        }
        this.musicChannels.clear()
        this.pendingSoundPositions.clear()
        this.soundChannels.clear()
        this.extraChannels.clear()

        {
            val array_N76904 = channels
            var index_N76904 : Int = 0
            while (index_N76904 < array_N76904.length) {
                val list : BasicArrayList = array_N76904(index_N76904)
                index_N76904 += 1
                if (list != null) {
                    list.clear()
                }
            }
        }
    }

    def unloadAudio(sound : Sound) : Unit = {
        this.loadedSounds.remove(sound)
        if (sound.getPlayerP() eq NoPlayer.NO_PLAYER) {
            return
        }
        val player : Player = sound.getPlayerP()
        GDGlobals.removeChannels(this.soundChannels, player)
        GDGlobals.removeChannels(this.musicChannels, player)
        this.songVolumes.remove(player)
        player.stop()
        player.deallocate()
        player.close()
        sound.setPlayerP(NoPlayer.NO_PLAYER)
    }

    def musicPaused(index : Int) : Boolean = {
        val music : Channel = this.musicChannels.get(Integer.valueOf(index))
        return (music != null) && music.paused
    }

    def musicPlaying(index : Int) : Boolean = {
        val music : Channel = this.musicChannels.get(Integer.valueOf(index))
        return ((music != null) && !music.paused) && (music.player.getState() == Player.STARTED)
    }

    def soundPaused(index : Int) : Boolean = {
        val channel : Channel = this.soundChannels.get(Integer.valueOf(index))
        return (channel != null) && channel.paused
    }

    def soundStopped(index : Int) : Boolean = {
        val channel : Channel = this.soundChannels.get(Integer.valueOf(index))
        if (channel == null) {
            return true
        }
        if (channel.paused) {
            return false
        }
        val state : Int = channel.player.getState()
        // An asynchronous start may still be waiting on the audio worker.
        return (state == Player.PREFETCHED) || (state == Player.CLOSED)
    }

    def channelIndex(expression : GDNode, argument : String) : Int = {
        val objects : Array[Object] = Array[Object]("", argument)
        expression.processExtensionParams(objects, new Array[Int](2), new Array[Long](2), new Array[Float](2))
        return (expression.getReturnValue().asInstanceOf[Number]).intValue()
    }

    def channelList(channels : Array[BasicArrayList], index : Int) : BasicArrayList = {
        if ((index >= 0) && (index < channels.length)) {
            return channels(index)
        }
        if (index < 0) {
            throw new IllegalArgumentException("Negative channel " + index)
        }
        if (!this.extraChannels.containsKey(Integer.valueOf(index))) {
            this.extraChannels.put(Integer.valueOf(index), new BasicArrayListD())
        }
        return this.extraChannels.get(Integer.valueOf(index))
    }

    def stopSoundChannel(index : Int) : Unit = {
        val channel : Channel = this.soundChannels.remove(Integer.valueOf(index))
        if (channel != null) {
            channel.player.stop()
        }
    }

    def stopMusicChannel(index : Int) : Unit = {
        val channel : Channel = this.musicChannels.remove(Integer.valueOf(index))
        if (channel != null) {
            channel.player.stop()
        }
    }

    def trackSound(index : Int, player : PlayerComposite, volume : Int) : Unit = {
        this.soundChannels.put(Integer.valueOf(index), new Channel(player, volume))
        val pending : Array[Double] = this.pendingSoundPositions.remove(Integer.valueOf(index))
        if (pending != null) {
            this.positionSound(index, pending(0), pending(1), pending(2))
        }
    }

    def trackMusic(index : Int, player : PlayerComposite, volume : Int) : Unit = {
        this.songVolumes.put(player, Integer.valueOf(volume))
        this.musicChannels.put(Integer.valueOf(index), new Channel(player, volume))
    }

}

object GDGlobals {
    private def removeChannels(channels : HashMap[Integer, ? <: GDGlobals#Channel], player : Player) : Unit = {
        // Remove matching keys from the map itself after iteration.
        val matching : HashSet[Integer] = new HashSet[Integer]()

        {
            val iterator_N77140 = channels.keySet().iterator()
            while (iterator_N77140.hasNext()) {
                val index : Integer = iterator_N77140.next().asInstanceOf[Integer]
                if (channels.get(index).player eq player) {
                    matching.add(index)
                }
            }
        }

        {
            val iterator_N77287 = matching.iterator()
            while (iterator_N77287.hasNext()) {
                val index : Integer = iterator_N77287.next().asInstanceOf[Integer]
                channels.remove(index)
            }
        }
    }

    def pitch(channel : GDGlobals#Channel) : Double = {
        if (channel == null) {
            return 1
        }
        val control : Control = channel.player.getControl("RateControl")
        if (control.isInstanceOf[RateControl]) {
            return (control.asInstanceOf[RateControl]).getRate() / 100000.0
        }
        return 1
    }

    def applyPitch(player : PlayerComposite, pitch : Double) : Unit = {
        val control : Control = player.getControl("RateControl")
        if (control.isInstanceOf[RateControl]) {
            (control.asInstanceOf[RateControl]).setRate(Math.round(Math.max(0.5, Math.min(4, pitch)) * 100000).toInt)
        }
    }

}


