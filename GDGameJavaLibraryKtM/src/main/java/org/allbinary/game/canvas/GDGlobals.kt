/*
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

/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.util.ArrayUtil
import org.allbinary.util.BasicArrayList
import org.allbinary.util.BasicArrayListD
import org.allbinary.string.CommonStrings
import javax.microedition.media.Control
import org.allbinary.game.layout.GDNode
import org.allbinary.game.identification.GroupFactory
import java.util.HashMap
import java.util.HashSet
import org.allbinary.media.audio.NoPlayer
import org.allbinary.logic.NullUtil
import javax.microedition.media.Player
import org.allbinary.media.audio.PlayerComposite
import javax.microedition.media.control.RateControl
import org.allbinary.media.audio.Sound

open class GDGlobals : java.lang.Object {
    companion object {
        private fun removeChannels(channels: HashMap<Int?, GDGlobals.Channel?>, player: Player) {
            val matching: HashSet<Int?> = HashSet<Int?>()
            for (index in channels.keys) {
                if (channels.get(index)!!.player === player) {
                    matching.add(index)
                }
            }
            for (index_1 in matching) {
                channels.remove(index_1)
            }
        }

        fun pitch(channel: GDGlobals.Channel?): Double {
            if (channel == null) {
                return 1.0
            }
            val control: Control? = channel!!.player.getControl("RateControl")
            if (control is RateControl) {
                return (control as RateControl?)!!.getRate().toDouble() / 100000.0
            }
            return 1.0
        }

        fun applyPitch(player: PlayerComposite, pitch: Double) {
            val control: Control? = player.getControl("RateControl")
            if (control is RateControl) {
                (control as RateControl?)!!.setRate(Math.round(Math.max(0.5, Math.min(4.0, pitch)) * 100000.0).toInt())
            }
        }

    }

    constructor() : super()

    private val extensionNodes: HashMap<String?, GDNode?> = HashMap<String?, GDNode?>()

    open fun registerExtensionNode(name: String, node: GDNode) {
        if (node != null) {
            this.extensionNodes.put(name, node)
        }
    }

    open fun extensionNode(name: String, registry: Any): GDNode? {
        if (this.extensionNodes.containsKey(name)) {
            return this.extensionNodes.get(name)
        }
        return (registry as java.lang.Object).getClass().getField(name)!!.get(registry) as GDNode?
    }

    @JvmField val implicitStructureStrings: HashMap<String?, String?> = HashMap<String?, String?>()

    @JvmField var selectedLeaderboardIndex: Int = 0

    @JvmField var highScoresTitle: String = ""

    @JvmField var highScoresNameArray: Array<String?> = arrayOfNulls<String>(0)

    @JvmField var highScoresLongArray: LongArray = LongArray(0)

    open inner class Channel : java.lang.Object {
        @get:JvmName("player_get") @set:JvmName("player_set") lateinit var player: PlayerComposite

        @JvmField var volume: Int = 0

        @JvmField var volumeFraction: Double = 0.0

        @JvmField var paused: Boolean = false

        @JvmField var spatial: Boolean = false

        @JvmField var x: Double = 0.0

        @JvmField var y: Double = 0.0

        @JvmField var z: Double = 0.0

        open fun setVolume(volume: Int) {
            this.volume = volume
            if (!this.spatial) {
                this@GDGlobals.setPlaybackVolume(this.player, volume)
                return
            }
            val dx: Double = this.x - this@GDGlobals.listenerX
            val dy: Double = this.y - this@GDGlobals.listenerY
            val dz: Double = this.z - this@GDGlobals.listenerZ
            val distance: Double = Math.sqrt(dx * dx + dy * dy + dz * dz)
            val horizontal: Double = Math.hypot(dx, dz)
            val pan: Double = if (horizontal == 0.0) 0.0 else dx / horizontal
            val level: Double = volume.toDouble() * this@GDGlobals.masterVolume * this@GDGlobals.soundShare.toDouble() / (10000.0 * Math.max(1.0, distance))
            val angle: Double = (pan + 1.0) * Math.PI / 4.0
            this.player.setVolume(Math.round(level * Math.cos(angle)).toInt(), Math.round(level * Math.sin(angle)).toInt())
        }

        constructor(player: PlayerComposite, volume: Int) : super() {
            this.player = player
            this.volume = volume
        }

    }

    private var masterVolume: Double = 100.0

    private var listenerX: Double = 0.0

    private var listenerY: Double = 0.0

    private var listenerZ: Double = 0.0

    private val pendingSoundPositions: HashMap<Int?, DoubleArray?> = HashMap<Int?, DoubleArray?>()

    open fun positionSound(index: Int, x: Double, y: Double, z: Double) {
        val sound: GDGlobals.Channel? = this.soundChannels.get(index)
        if (sound == null) {
            this.pendingSoundPositions.put(index, doubleArrayOf(x, y, z))
            return
        }
        sound!!.spatial = true
        sound!!.x = x
        sound!!.y = y
        sound!!.z = z
        sound!!.setVolume(sound!!.volume)
    }

    open fun moveListener(x: Double, y: Double, z: Double) {
        if (this.listenerX == x && this.listenerY == y && this.listenerZ == z) {
            return
        }
        this.listenerX = x
        this.listenerY = y
        this.listenerZ = z
        for (sound in this.soundChannels.values) {
            if (sound!!.spatial) {
                sound!!.setVolume(sound!!.volume)
            }
        }
    }

    open fun masterVolume(): Double {
        return this.masterVolume
    }

    private var songShare: Int = 100

    private var soundShare: Int = 100

    private val songVolumes: HashMap<PlayerComposite?, Int?> = HashMap<PlayerComposite?, Int?>()

    open fun setPlaybackVolume(player: PlayerComposite, requested: Int) {
        val share: Int = if (this.songVolumes.containsKey(player)) this.songShare else this.soundShare
        val level: Int = Math.round(requested.toDouble() * this.masterVolume / 100.0 * share.toDouble() / 100.0).toInt()
        player.setVolume(level, level)
    }

    open fun setSongVolume(player: PlayerComposite, requested: Int) {
        this.songVolumes.put(player, requested)
        this.setPlaybackVolume(player, requested)
    }

    open fun songLevel(requested: Int): Int {
        return requested * this.songShare / 100
    }

    open fun setVolumeShares(songShare: Int, soundShare: Int) {
        if (this.songShare == songShare && this.soundShare == soundShare) {
            return
        }
        this.songShare = songShare
        this.soundShare = soundShare
        for (player in this.songVolumes.keys) {
            this.setPlaybackVolume(player!!, this.songVolumes.get(player)!!)
        }
        for (channel in this.soundChannels.values) {
            channel!!.setVolume(channel!!.volume)
        }
        for (channel_1 in this.musicChannels.values) {
            channel_1!!.setVolume(channel_1!!.volume)
        }
    }

    open fun setMasterVolume(value: Double) {
        this.masterVolume = Math.max(0.0, Math.min(100.0, value))
        for (channel in this.soundChannels.values) {
            channel!!.setVolume(channel!!.volume)
        }
        for (channel_1 in this.musicChannels.values) {
            channel_1!!.setVolume(channel_1!!.volume)
        }
    }

    @JvmField val soundChannels: HashMap<Int?, GDGlobals.Channel?> = HashMap<Int?, GDGlobals.Channel?>()

    @JvmField val musicChannels: HashMap<Int?, GDGlobals.Channel?> = HashMap<Int?, GDGlobals.Channel?>()

    private val loadedSounds: HashSet<Sound?> = HashSet<Sound?>()

    private val extensionSounds: HashMap<String?, Sound?> = HashMap<String?, Sound?>()

    open fun playExtensionSound(name: String) {
        this.playExtensionSound(name, 100)
    }

    open fun playExtensionSound(name: String, volume: Int) {
        if (!name.endsWith(".wav") || name.contains("/") || name.contains("\\") || name.contains("..")) {
            throw IllegalArgumentException("Expected a packaged WAV resource")
        }
        if (!this.extensionSounds.containsKey(name)) {
            this.extensionSounds.put(name, GDExtensionSound(name))
        }
        val player: PlayerComposite = this.prepareAudio(this.extensionSounds.get(name))
        this.setPlaybackVolume(player, volume)
        player.start()
    }

    open fun prepareAudio(sound: Sound?): PlayerComposite {
        this.loadedSounds.add(sound)
        if (sound!!.getPlayerP() === NoPlayer.NO_PLAYER) {
            sound!!.init()
        }
        return sound!!.getPlayerP() as PlayerComposite
    }

    open fun includeLoadedAudio(sounds: BasicArrayList) {
        var i: Int = 0
        while (i < sounds.size()) {
            this.loadedSounds.add(sounds.get(i) as Sound)
            i++
        }
    }

    open fun unloadAllAudio(channels: Array<BasicArrayList?>) {
        for (sound in HashSet<Sound?>(this.loadedSounds)) {
            this.unloadAudio(sound!!)
        }
        this.musicChannels.clear()
        this.pendingSoundPositions.clear()
        this.soundChannels.clear()
        this.extraChannels.clear()
        for (list in channels) {
            if (list != null) {
                list!!.clear()
            }
        }
    }

    open fun unloadAudio(sound: Sound) {
        this.loadedSounds.remove(sound)
        if (sound.getPlayerP() === NoPlayer.NO_PLAYER) {
            return
        }
        val player: Player = sound.getPlayerP()
        GDGlobals.removeChannels(this.soundChannels, player)
        GDGlobals.removeChannels(this.musicChannels, player)
        this.songVolumes.remove(player as PlayerComposite?)
        player.stop()
        player.deallocate()
        player.close()
        sound.setPlayerP(NoPlayer.NO_PLAYER)
    }

    open fun musicPaused(index: Int): Boolean {
        val music: GDGlobals.Channel? = this.musicChannels.get(index)
        return music != null && music!!.paused
    }

    open fun musicPlaying(index: Int): Boolean {
        val music: GDGlobals.Channel? = this.musicChannels.get(index)
        return music != null && !music!!.paused && music!!.player.getState() == Player.STARTED
    }

    open fun soundPaused(index: Int): Boolean {
        val channel: GDGlobals.Channel? = this.soundChannels.get(index)
        return channel != null && channel!!.paused
    }

    open fun soundStopped(index: Int): Boolean {
        val channel: GDGlobals.Channel? = this.soundChannels.get(index)
        if (channel == null) {
            return true
        }
        if (channel!!.paused) {
            return false
        }
        val state: Int = channel!!.player.getState()
        return state == Player.PREFETCHED || state == Player.CLOSED
    }

    private val extraChannels: HashMap<Int?, BasicArrayList?> = HashMap<Int?, BasicArrayList?>()

    open fun channelIndex(expression: GDNode, argument: String): Int {
        val objects: Array<Any?> = arrayOf<Any?>("", argument)
        expression.processExtensionParams(objects, IntArray(2), LongArray(2), FloatArray(2))
        return (expression.getReturnValue() as Number?)!!.toInt()
    }

    open fun channelList(channels: Array<BasicArrayList?>, index: Int): BasicArrayList? {
        if (index >= 0 && index < channels.size) {
            return channels[index]
        }
        if (index < 0) {
            throw IllegalArgumentException("Negative channel " + index)
        }
        if (!this.extraChannels.containsKey(index)) {
            this.extraChannels.put(index, BasicArrayListD())
        }
        return this.extraChannels.get(index)
    }

    open fun stopSoundChannel(index: Int) {
        val channel: GDGlobals.Channel? = this.soundChannels.remove(index)
        if (channel != null) {
            channel!!.player.stop()
        }
    }

    open fun stopMusicChannel(index: Int) {
        val channel: GDGlobals.Channel? = this.musicChannels.remove(index)
        if (channel != null) {
            channel!!.player.stop()
        }
    }

    open fun trackSound(index: Int, player: PlayerComposite, volume: Int) {
        this.soundChannels.put(index, this.Channel(player, volume))
        val pending: DoubleArray? = this.pendingSoundPositions.remove(index)
        if (pending != null) {
            this.positionSound(index, pending!![0], pending!![1], pending!![2])
        }
    }

    open fun trackMusic(index: Int, player: PlayerComposite, volume: Int) {
        this.songVolumes.put(player, volume)
        this.musicChannels.put(index, this.Channel(player, volume))
    }

    @JvmField val nullUtil: NullUtil = NullUtil.getInstance()

    @JvmField val arrayUtil: ArrayUtil = ArrayUtil.getInstance()

    @JvmField val groupFactory: GroupFactory = GroupFactory.getInstance()

    @JvmField val commonStrings: CommonStrings = CommonStrings.getInstance()

}


