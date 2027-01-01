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
package org.allbinary.game.canvas;

import jre.util.HashMap;
import jre.util.HashSet;
import javax.microedition.media.Control;
import javax.microedition.media.control.RateControl;
import org.allbinary.game.layout.GDNode;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import javax.microedition.media.Player;
import org.allbinary.media.audio.CompositeSound;
import org.allbinary.media.audio.NoPlayer;
import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.logic.NullUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.ArrayUtil;
using StringTools;
using jre.lang.JavaStringMethods;

@:allow(org.allbinary.game.canvas) class GDGlobals {
    private final extensionNodes : HashMap<String, GDNode> = new HashMap<String, GDNode>();
    public function registerExtensionNode(name : String, node : GDNode) : Void {
        if (node != null) {
            this.extensionNodes.put(name, node);
        }
    }

    // throws Exception
    public function extensionNode(name : String, registry : Any) : GDNode {
        if (this.extensionNodes.containsKey(name)) {
            return this.extensionNodes.get(name);
        }
        return (cast jre.lang.JavaClass.getField(std.Type.getClass(registry), name).get(registry) : GDNode);
    }

    public final implicitStructureStrings : HashMap<String, String> = new HashMap<String, String>();
    public var selectedLeaderboardIndex : Int = 0;
    public var highScoresTitle : String = "";
    public var highScoresNameArray : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    public var highScoresLongArray : haxe.ds.Vector<haxe.Int64> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) haxe.Int64.ofInt(0)]);
    private var masterVolumeField : Float = 100.0;
    private var listenerX : Float = 0.0;
    private var listenerY : Float = 0.0;
    private var listenerZ : Float = 0.0;
    private final pendingSoundPositions : HashMap<Null<Int>, haxe.ds.Vector<Float>> = new HashMap<Null<Int>, haxe.ds.Vector<Float>>();
    public function positionSound(index : Int, x : Float, y : Float, z : Float) : Void {
        final sound : GDGlobals_Channel = this.soundChannels.get(index);
        if (sound == null) {
            this.pendingSoundPositions.put(index, haxe.ds.Vector.fromArrayCopy(([x, y, z] : Array<Float>)));
            return;
        }
        sound.spatial = true;
        sound.x = x;
        sound.y = y;
        sound.z = z;
        sound.setVolume(sound.volume);
    }

    public function moveListener(x : Float, y : Float, z : Float) : Void {
        if (this.listenerX == x && this.listenerY == y && this.listenerZ == z) {
            return;
        }
        this.listenerX = x;
        this.listenerY = y;
        this.listenerZ = z;
        for (jforeachN68862 in jre.lang.JavaIterable.of(this.soundChannels.values())) {
            var sound : GDGlobals_Channel = jforeachN68862;
            if (sound.spatial) {
                sound.setVolume(sound.volume);
            }
        }
    }

    public function masterVolume() : Float {
        return this.masterVolumeField;
    }

    private var songShare : Int = 100;
    private var soundShare : Int = 100;
    private final songVolumes : HashMap<PlayerComposite, Null<Int>> = new HashMap<PlayerComposite, Null<Int>>();
    public function setPlaybackVolume(player : PlayerComposite, requested : Int) : Void {
        final share : Int = (this.songVolumes.containsKey(player) ? this.songShare : this.soundShare);
        final level : Int = (jre.lang.JavaMath.roundD(requested * this.masterVolumeField / 100.0 * share / 100.0)).low;
        player.setVolume(level, level);
    }

    public function setSongVolume(player : PlayerComposite, requested : Int) : Void {
        this.songVolumes.put(player, requested);
        this.setPlaybackVolume(player, requested);
    }

    public function songLevel(requested : Int) : Int {
        return Std.int(requested * this.songShare / 100);
    }

    public function setVolumeShares(songShare : Int, soundShare : Int) : Void {
        if (this.songShare == songShare && this.soundShare == soundShare) {
            return;
        }
        this.songShare = songShare;
        this.soundShare = soundShare;
        for (jforeachN69939 in jre.lang.JavaIterable.of(this.songVolumes.keySet())) {
            var player : PlayerComposite = jforeachN69939;
            this.setPlaybackVolume(player, this.songVolumes.get(player));
        }
        for (jforeachN70055 in jre.lang.JavaIterable.of(this.soundChannels.values())) {
            var channel : GDGlobals_Channel = jforeachN70055;
            channel.setVolume(channel.volume);
        }
        for (jforeachN70154 in jre.lang.JavaIterable.of(this.musicChannels.values())) {
            var channel : GDGlobals_Channel = jforeachN70154;
            channel.setVolume(channel.volume);
        }
    }

    public function setMasterVolume(value : Float) : Void {
        this.masterVolumeField = jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(100, value));
        for (jforeachN70395 in jre.lang.JavaIterable.of(this.soundChannels.values())) {
            var channel : GDGlobals_Channel = jforeachN70395;
            channel.setVolume(channel.volume);
        }
        for (jforeachN70494 in jre.lang.JavaIterable.of(this.musicChannels.values())) {
            var channel : GDGlobals_Channel = jforeachN70494;
            channel.setVolume(channel.volume);
        }
    }

    public final soundChannels : HashMap<Null<Int>, GDGlobals_Channel> = new HashMap<Null<Int>, GDGlobals_Channel>();
    public final musicChannels : HashMap<Null<Int>, GDGlobals_Channel> = new HashMap<Null<Int>, GDGlobals_Channel>();
    private final loadedSounds : HashSet<Sound> = new HashSet<Sound>();
    private final extensionSounds : HashMap<String, Sound> = new HashMap<String, Sound>();
    public function playExtensionSound(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.playExtensionSound_String(args[0]);
            return null;
        }
        if (args.length == 2) {
            this.playExtensionSound_String_int(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: playExtensionSound");
    }

    // throws Exception
    public function playExtensionSound_String(name : String) : Void {
        this.playExtensionSound_String_int(name, 100);
    }

    // throws Exception
    public function playExtensionSound_String_int(name : String, volume : Int) : Void {
        if (!StringTools.endsWith(name, ".wav") || StringTools.contains(name, "/") || StringTools.contains(name, "\\") || StringTools.contains(name, "..")) {
            throw new IllegalArgumentException("Expected a packaged WAV resource");
        }
        if (!this.extensionSounds.containsKey(name)) {
            this.extensionSounds.put(name, new GDExtensionSound(name));
        }
        final player : PlayerComposite = this.prepareAudio(this.extensionSounds.get(name));
        this.setPlaybackVolume(player, volume);
        player.start();
    }

    // throws Exception
    public function prepareAudio(sound : Sound) : PlayerComposite {
        this.loadedSounds.add(sound);
        if (jre.lang.JavaNumber.promoted(sound.getPlayerP() == NoPlayer.NO_PLAYER)) {
            sound.init();
        }
        return (cast sound.getPlayerP() : PlayerComposite);
    }

    // throws Exception
    public function includeLoadedAudio(sounds : BasicArrayList) : Void {
        for (i in 0...Std.int(sounds.size())) {
            this.loadedSounds.add((cast sounds.get(i) : Sound));
        }
    }

    // throws Exception
    public function unloadAllAudio(channels : haxe.ds.Vector<BasicArrayList>) : Void {
        for (jforeachN71919 in jre.lang.JavaIterable.of(new HashSet<Sound>(this.loadedSounds))) {
            var sound : Sound = jforeachN71919;
            this.unloadAudio(sound);
        }
        this.musicChannels.clear();
        this.pendingSoundPositions.clear();
        this.soundChannels.clear();
        this.extraChannels.clear();
        for (jforeachN72115 in jre.lang.JavaIterable.of(channels)) {
            var list : BasicArrayList = jforeachN72115;
            if (list != null) {
                list.clear();
            }
        }
    }

    private static function removeChannels(channels : HashMap<Null<Int>, GDGlobals_Channel>, player : Player) : Void {
        final matching : HashSet<Null<Int>> = new HashSet<Null<Int>>();
        for (jforeachN72351 in jre.lang.JavaIterable.of(channels.keySet())) {
            var index : Null<Int> = jforeachN72351;
            if (jre.lang.JavaNumber.promoted(channels.get(index).player == player)) {
                matching.add(index);
            }
        }
        for (jforeachN72498 in jre.lang.JavaIterable.of(matching)) {
            var index : Null<Int> = jforeachN72498;
            channels.remove(index);
        }
    }

    // throws Exception
    public function unloadAudio(sound : Sound) : Void {
        this.loadedSounds.remove(sound);
        if (jre.lang.JavaNumber.promoted(sound.getPlayerP() == NoPlayer.NO_PLAYER)) {
            return;
        }
        final player : Player = sound.getPlayerP();
        GDGlobals.removeChannels(this.soundChannels, player);
        GDGlobals.removeChannels(this.musicChannels, player);
        this.songVolumes.remove(player);
        player.stop();
        player.deallocate();
        player.close();
        sound.setPlayerP(NoPlayer.NO_PLAYER);
    }

    public function musicPaused(index : Int) : Bool {
        final music : GDGlobals_Channel = this.musicChannels.get(index);
        return music != null && music.paused;
    }

    public function musicPlaying(index : Int) : Bool {
        final music : GDGlobals_Channel = this.musicChannels.get(index);
        return music != null && !music.paused && jre.lang.JavaNumber.promoted(music.player.getState() == javax.microedition.media.Player.PlayerFields.STARTED);
    }

    public function soundPaused(index : Int) : Bool {
        final channel : GDGlobals_Channel = this.soundChannels.get(index);
        return channel != null && channel.paused;
    }

    public function soundStopped(index : Int) : Bool {
        final channel : GDGlobals_Channel = this.soundChannels.get(index);
        if (channel == null) {
            return true;
        }
        if (channel.paused) {
            return false;
        }
        final state : Int = channel.player.getState();
        return jre.lang.JavaNumber.promoted(state == javax.microedition.media.Player.PlayerFields.PREFETCHED) || jre.lang.JavaNumber.promoted(state == javax.microedition.media.Player.PlayerFields.CLOSED);
    }

    private final extraChannels : HashMap<Null<Int>, BasicArrayList> = new HashMap<Null<Int>, BasicArrayList>();
    public function channelIndex(expression : GDNode, argument : String) : Int {
        final objects : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy((["", argument] : Array<Any>));
        expression.processExtensionParams(objects, haxe.ds.Vector.fromArrayCopy([for (index in 0...2) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...2) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...2) 0.0]));
        return jre.lang.JavaObject.intValue(((cast expression.getReturnValue() : Dynamic)));
    }

    public function channelList(channels : haxe.ds.Vector<BasicArrayList>, index : Int) : BasicArrayList {
        if (index >= 0 && index < channels.length) {
            return channels[index];
        }
        if (index < 0) {
            throw new IllegalArgumentException("Negative channel " + index);
        }
        if (!this.extraChannels.containsKey(index)) {
            this.extraChannels.put(index, new BasicArrayListD());
        }
        return this.extraChannels.get(index);
    }

    // throws Exception
    public function stopSoundChannel(index : Int) : Void {
        final channel : GDGlobals_Channel = this.soundChannels.remove(index);
        if (channel != null) {
            channel.player.stop();
        }
    }

    // throws Exception
    public function stopMusicChannel(index : Int) : Void {
        final channel : GDGlobals_Channel = this.musicChannels.remove(index);
        if (channel != null) {
            channel.player.stop();
        }
    }

    public static function pitch(channel : GDGlobals_Channel) : Float {
        if (channel == null) {
            return 1.0;
        }
        final control : Control = channel.player.getControl("RateControl");
        if (Std.isOfType(control, RateControl)) {
            return ((cast control : RateControl)).getRate() / 100000.0;
        }
        return 1.0;
    }

    public static function applyPitch(player : PlayerComposite, pitch : Float) : Void {
        final control : Control = player.getControl("RateControl");
        if (Std.isOfType(control, RateControl)) {
            ((cast control : RateControl)).setRate((jre.lang.JavaMath.roundD(cast (jre.lang.JavaMath.dmax(0.5, jre.lang.JavaMath.dmin(4, pitch)) * 100000.0))).low);
        }
    }

    public function trackSound(index : Int, player : PlayerComposite, volume : Int) : Void {
        this.soundChannels.put(index, new GDGlobals_Channel(this, player, volume));
        final pending : haxe.ds.Vector<Float> = this.pendingSoundPositions.remove(index);
        if (pending != null) {
            this.positionSound(index, pending[0], pending[1], pending[2]);
        }
    }

    public function trackMusic(index : Int, player : PlayerComposite, volume : Int) : Void {
        this.songVolumes.put(player, volume);
        this.musicChannels.put(index, new GDGlobals_Channel(this, player, volume));
    }

    public final nullUtil : NullUtil = NullUtil.getInstance();
    public final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    public final groupFactory : GroupFactory = GroupFactory.getInstance();
    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    public function new() {
    }
}

