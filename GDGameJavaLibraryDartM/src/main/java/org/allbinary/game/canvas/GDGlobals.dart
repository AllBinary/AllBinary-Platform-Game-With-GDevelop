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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/java/util/HashSet.dart';
import 'package:allbinary/javax/microedition/media/Control.dart';
import 'package:allbinary/javax/microedition/media/control/RateControl.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNode.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/javax/microedition/media/Player.dart';
import 'package:allbinary/org/allbinary/media/audio/NoPlayer.dart';
import 'package:allbinary/org/allbinary/media/audio/Sound.dart';
import 'package:allbinary/org/allbinary/media/audio/PlayerComposite.dart';
import 'package:allbinary/org/allbinary/game/identification/GroupFactory.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/util/ArrayUtil.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDExtensionSound.dart';

class GDGlobals {
    late HashMap extensionNodes;
    late HashMap implicitStructureStrings;
    int selectedLeaderboardIndex = 0;
    late String highScoresTitle;
    late List<String?> highScoresNameArray;
    late List<int> highScoresLongArray;
    double masterVolume_jfield = 0.0;
    double listenerX = 0.0;
    double listenerY = 0.0;
    double listenerZ = 0.0;
    late HashMap pendingSoundPositions;
    int songShare = 0;
    int soundShare = 0;
    late HashMap songVolumes;
    late HashMap soundChannels;
    late HashMap musicChannels;
    late HashSet loadedSounds;
    late HashMap extensionSounds;
    late HashMap extraChannels;
    late NullUtil nullUtil;
    late ArrayUtil arrayUtil;
    late GroupFactory groupFactory;
    late CommonStrings commonStrings;

    // Java field initializers run after the base constructor
    void initFieldsGDGlobals() {
    this.extensionNodes = HashMap();
    this.implicitStructureStrings = HashMap();
    this.selectedLeaderboardIndex = 0;
    this.highScoresTitle = "";
    this.highScoresNameArray = List<String?>.filled(0, null);
    this.highScoresLongArray = jTagJavaArray('LONG', List<int>.filled(0, 0));
    this.masterVolume_jfield = 100.0;
    this.listenerX = 0.0;
    this.listenerY = 0.0;
    this.listenerZ = 0.0;
    this.pendingSoundPositions = HashMap();
    this.songShare = 100;
    this.soundShare = 100;
    this.songVolumes = HashMap();
    this.soundChannels = HashMap();
    this.musicChannels = HashMap();
    this.loadedSounds = HashSet();
    this.extensionSounds = HashMap();
    this.extraChannels = HashMap();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.groupFactory = GroupFactory.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    }

    GDGlobals() {
        this.initFieldsGDGlobals();
    }
    

    void registerExtensionNode(String name, dynamic node) {
        if (node != null) {
            this.extensionNodes.put(name, node);
        }
    }
    

    GDNode extensionNode(String name, dynamic registry) {
        if (this.extensionNodes.containsKey(name)) {
            return this.extensionNodes.get(name);
        }
        return jJavaCast<GDNode>(jClassName(registry).getField(name).get(registry));
    }
    

    void positionSound(int index, double x, double y, double z) {
        final dynamic sound = this.soundChannels.get(index);
        if (sound == null) {
            this.pendingSoundPositions.put(index, jTagJavaArray('DOUBLE', <double>[x, y, z]));
            return;
        }
        sound.spatial = true;
        sound.x = x;
        sound.y = y;
        sound.z = z;
        sound.setVolume(sound.volume);
    }
    

    void moveListener(double x, double y, double z) {
        if (this.listenerX == x && this.listenerY == y && this.listenerZ == z) {
            return;
        }
        this.listenerX = x;
        this.listenerY = y;
        this.listenerZ = z;
        for (Channel sound in jiterate<Channel>(this.soundChannels.values())) {
            if (sound.spatial) {
                sound.setVolume(sound.volume);
            }
        }
    }
    

    double masterVolume() {
        return this.masterVolume_jfield;
    }
    

    void setPlaybackVolume(PlayerComposite player, int requested) {
        final int share = (this.songVolumes.containsKey(player) ? this.songShare : this.soundShare);
        final int level = jint(JMath.round((requested).toDouble() * this.masterVolume_jfield / 100.0 * (share).toDouble() / 100.0));
        player.setVolume(level, level);
    }
    

    void setSongVolume(PlayerComposite player, int requested) {
        this.songVolumes.put(player, requested);
        this.setPlaybackVolume(player, requested);
    }
    

    int songLevel(int requested) {
        return jint(requested * this.songShare) ~/ 100;
    }
    

    void setVolumeShares(int songShare, int soundShare) {
        if (this.songShare == songShare && this.soundShare == soundShare) {
            return;
        }
        this.songShare = songShare;
        this.soundShare = soundShare;
        for (PlayerComposite player in jiterate<PlayerComposite>(this.songVolumes.keySet())) {
            this.setPlaybackVolume(player, this.songVolumes.get(player));
        }
        for (Channel channel in jiterate<Channel>(this.soundChannels.values())) {
            channel.setVolume(channel.volume);
        }
        for (Channel channel in jiterate<Channel>(this.musicChannels.values())) {
            channel.setVolume(channel.volume);
        }
    }
    

    void setMasterVolume(double value) {
        this.masterVolume_jfield = JMath.maxDouble(0.0, JMath.minDouble(100.0, value));
        for (Channel channel in jiterate<Channel>(this.soundChannels.values())) {
            channel.setVolume(channel.volume);
        }
        for (Channel channel in jiterate<Channel>(this.musicChannels.values())) {
            channel.setVolume(channel.volume);
        }
    }
    

    void playExtensionSound([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<String>(p0)) {
            this.playExtensionSound$1(p0);
            return;
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            this.playExtensionSound$2(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'playExtensionSound');
    }

    void playExtensionSound$1(String name) {
        this.playExtensionSound(name, 100);
    }
    

    void playExtensionSound$2(String name, int volume) {
        if (!name.endsWith(".wav") || name.contains("/") || name.contains("\\") || name.contains("..")) {
            throw JException('IllegalArgumentException', "Expected a packaged WAV resource");
        }
        if (!this.extensionSounds.containsKey(name)) {
            this.extensionSounds.put(name, GDExtensionSound(name));
        }
        final PlayerComposite player = this.prepareAudio(this.extensionSounds.get(name));
        this.setPlaybackVolume(player, volume);
        player.start();
    }
    

    PlayerComposite prepareAudio(dynamic sound) {
        this.loadedSounds.add(sound);
        if (identical(sound.getPlayerP(), NoPlayer.NO_PLAYER)) {
            sound.init();
        }
        return jJavaCast<PlayerComposite>(sound.getPlayerP());
    }
    

    void includeLoadedAudio(BasicArrayList sounds) {
        for (int i = 0; i < sounds.size(); i++) {
            this.loadedSounds.add(jJavaCast<Sound>(sounds.get(i)));
        }
    }
    

    void unloadAllAudio(List<BasicArrayList?> channels) {
        for (Sound sound in jiterate<Sound>(HashSet(this.loadedSounds))) {
            this.unloadAudio(sound);
        }
        this.musicChannels.clear();
        this.pendingSoundPositions.clear();
        this.soundChannels.clear();
        this.extraChannels.clear();
        for (BasicArrayList list in jiterate<BasicArrayList>(channels)) {
            if (list != null) {
                list.clear();
            }
        }
    }
    

    static void removeChannels(HashMap channels, Player player) {
        final HashSet matching = HashSet();
        for (int index in jiterate<int>(channels.keySet())) {
            if (identical(channels.get(index).player, player)) {
                matching.add(index);
            }
        }
        for (int index in jiterate<int>(matching)) {
            channels.remove(index);
        }
    }
    

    void unloadAudio(Sound sound) {
        this.loadedSounds.remove(sound);
        if (identical(sound.getPlayerP(), NoPlayer.NO_PLAYER)) {
            return;
        }
        final Player player = sound.getPlayerP();
        GDGlobals.removeChannels(this.soundChannels, player);
        GDGlobals.removeChannels(this.musicChannels, player);
        this.songVolumes.remove(player);
        player.stop();
        player.deallocate();
        player.close();
        sound.setPlayerP(NoPlayer.NO_PLAYER);
    }
    

    bool musicPaused(int index) {
        final dynamic music = this.musicChannels.get(index);
        return music != null && music.paused;
    }
    

    bool musicPlaying(int index) {
        final dynamic music = this.musicChannels.get(index);
        return music != null && !music.paused && music.player.getState() == Player.STARTED;
    }
    

    bool soundPaused(int index) {
        final dynamic channel = this.soundChannels.get(index);
        return channel != null && channel.paused;
    }
    

    bool soundStopped(int index) {
        final dynamic channel = this.soundChannels.get(index);
        if (channel == null) {
            return true;
        }
        if (channel.paused) {
            return false;
        }
        final int state = channel.player.getState();
        return state == Player.PREFETCHED || state == Player.CLOSED;
    }
    

    int channelIndex(GDNode expression, String argument) {
        final List<Object?> objects = <Object?>["", argument];
        expression.processExtensionParams(objects, jTagJavaArray('INT', List<int>.filled(2, 0)), jTagJavaArray('LONG', List<int>.filled(2, 0)), jTagJavaArray('FLOAT', List<double>.filled(2, 0.0)));
        return JBox.intValue((jJavaCast<num>(expression.getReturnValue())));
    }
    

    BasicArrayList channelList(List<BasicArrayList?> channels, int index) {
        if (index >= 0 && index < channels.length) {
            return (channels[index] as dynamic);
        }
        if (index < 0) {
            throw JException('IllegalArgumentException', "Negative channel " + jstr(index));
        }
        if (!this.extraChannels.containsKey(index)) {
            this.extraChannels.put(index, BasicArrayListD());
        }
        return this.extraChannels.get(index);
    }
    

    void stopSoundChannel(int index) {
        final dynamic channel = this.soundChannels.remove(index);
        if (channel != null) {
            channel.player.stop();
        }
    }
    

    void stopMusicChannel(int index) {
        final dynamic channel = this.musicChannels.remove(index);
        if (channel != null) {
            channel.player.stop();
        }
    }
    

    static double pitch(dynamic channel) {
        if (channel == null) {
            return 1.0;
        }
        final Control control = channel.player.getControl("RateControl");
        if ((control is RateControl)) {
            return ((control).getRate()).toDouble() / 100000.0;
        }
        return 1.0;
    }
    

    static void applyPitch(PlayerComposite player, double pitch) {
        final Control control = player.getControl("RateControl");
        if ((control is RateControl)) {
            (control).setRate(jint(JMath.round(JMath.maxDouble(0.5, JMath.minDouble(4.0, pitch)) * 100000.0)));
        }
    }
    

    void trackSound(int index, PlayerComposite player, int volume) {
        this.soundChannels.put(index, Channel(this, player, volume));
        final dynamic pending = this.pendingSoundPositions.remove(index);
        if (pending != null) {
            this.positionSound(index, pending[0], pending[1], pending[2]);
        }
    }
    

    void trackMusic(int index, PlayerComposite player, int volume) {
        this.songVolumes.put(player, volume);
        this.musicChannels.put(index, Channel(this, player, volume));
    }
}

// Sound and music channels have separate identifiers and persist across scenes.
class Channel {
    covariant late GDGlobals jouter;

    dynamic player;
    int volume = 0;
    double volumeFraction = 0.0;
    bool paused = false;
    bool spatial = false;
    double x = 0.0;
    double y = 0.0;
    double z = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsChannel() {
        
        
        this.volumeFraction = 0.0;
        this.paused = false;
        this.spatial = false;
        this.x = 0.0;
        this.y = 0.0;
        this.z = 0.0;
    }
        

        void setVolume(int volume) {
            this.volume = volume;
            if (!this.spatial) {
                this.jouter.setPlaybackVolume(this.player, volume);
                return;
            }
            final double dx = this.x - this.jouter.listenerX;
            final double dy = this.y - this.jouter.listenerY;
            final double dz = this.z - this.jouter.listenerZ;
            final double distance = JMath.sqrt(dx * dx + dy * dy + dz * dz);
            final double horizontal = JMath.hypot(dx, dz);
            final double pan = (horizontal == 0.0 ? 0.0 : dx / horizontal);
            final double level = (volume).toDouble() * this.jouter.masterVolume_jfield * (this.jouter.soundShare).toDouble() / (10000.0 * JMath.maxDouble(1.0, distance));
            final double angle = (pan + 1.0) * JMath.PI / 4.0;
            this.player.setVolume(jint(JMath.round(level * JMath.cos(angle))), jint(JMath.round(level * JMath.sin(angle))));
        }
        

        Channel(this.jouter, PlayerComposite player, int volume) {
            this.initFieldsChannel();
            this.player = player;
            this.volume = volume;
        }
}

