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
// import java.util.HashMap
// import java.util.HashSet
// import javax.microedition.media.Control
// import javax.microedition.media.control.RateControl
// import org.allbinary.game.layout.GDNode
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import javax.microedition.media.Player
// import org.allbinary.media.audio.CompositeSound
// import org.allbinary.media.audio.NoPlayer
// import org.allbinary.media.audio.Sound
// import org.allbinary.media.audio.PlayerComposite
// import org.allbinary.game.identification.GroupFactory
// import org.allbinary.logic.NullUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.util.ArrayUtil
// import java.util.function.Predicate

@global export class GDGlobals extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGlobals";
    }
    extensionNodes: JHashMap | null = null;
    implicitStructureStrings: JHashMap | null = null;
    selectedLeaderboardIndex: i32 = 0;
    highScoresTitle: string | null = null;
    highScoresNameArray: StaticArray<string | null> | null = null;
    highScoresLongArray: StaticArray<i64> | null = null;
    masterVolume_f: f64 = 0.0;
    listenerX: f64 = 0.0;
    listenerY: f64 = 0.0;
    listenerZ: f64 = 0.0;
    pendingSoundPositions: JHashMap | null = null;
    songShare: i32 = 0;
    soundShare: i32 = 0;
    songVolumes: JHashMap | null = null;
    soundChannels: JHashMap | null = null;
    musicChannels: JHashMap | null = null;
    loadedSounds: JHashSet | null = null;
    extensionSounds: JHashMap | null = null;
    extraChannels: JHashMap | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    groupFactory: GroupFactory | null = null;
    commonStrings: CommonStrings | null = null;

    jfields_GDGlobals(): void {
    this.extensionNodes = new JHashMap().jinit_JHashMap_0();
    this.implicitStructureStrings = new JHashMap().jinit_JHashMap_0();
    this.selectedLeaderboardIndex = 0;
    this.highScoresTitle = "";
    this.highScoresNameArray = new StaticArray<string | null>(0);
    this.highScoresLongArray = new StaticArray<i64>(0);
    this.masterVolume_f = 100.0;
    this.listenerX = 0.0;
    this.listenerY = 0.0;
    this.listenerZ = 0.0;
    this.pendingSoundPositions = new JHashMap().jinit_JHashMap_0();
    this.songShare = 100;
    this.soundShare = 100;
    this.songVolumes = new JHashMap().jinit_JHashMap_0();
    this.soundChannels = new JHashMap().jinit_JHashMap_0();
    this.musicChannels = new JHashMap().jinit_JHashMap_0();
    this.loadedSounds = new JHashSet().jinit_JHashSet_0();
    this.extensionSounds = new JHashMap().jinit_JHashMap_0();
    this.extraChannels = new JHashMap().jinit_JHashMap_0();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.groupFactory = GroupFactory.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    }

    jinit_GDGlobals_0(): GDGlobals {
        super.jinit_JObject_0();
        this.jfields_GDGlobals();
        return this;
    }
    

    registerExtensionNode(name: string | null, node: GDNode | null): void {
        if (JThrowable.pending !== null) return;
        if (node != null) {
            this.extensionNodes!.put(name, node); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    extensionNode(name: string | null, registry: Object | null): GDNode | null {
        if (JThrowable.pending !== null) return null;
        if (this.extensionNodes!.containsKey(name)) { if (JThrowable.pending !== null) return null;
            return this.extensionNodes!.get(name);
        } if (JThrowable.pending !== null) return null;
        return changetype<GDNode | null>(jnp(jnp(JObject.jclassOf(registry)).getField(name)).get(registry));
    }
    

    positionSound(index: i32, x: f64, y: f64, z: f64): void {
        if (JThrowable.pending !== null) return;
        let sound: Channel | null = changetype<Channel | null>(this.soundChannels!.get(jbox(index))); if (JThrowable.pending !== null) return;
        if (sound == null) {
            this.pendingSoundPositions!.put(jbox(index), StaticArray.fromArray<f64>([x, y, z])); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        sound!.spatial = true;
        sound!.x = x;
        sound!.y = y;
        sound!.z = z;
        sound!.setVolume(sound!.volume); if (JThrowable.pending !== null) return;
    }
    

    moveListener(x: f64, y: f64, z: f64): void {
        if (JThrowable.pending !== null) return;
        if (this.listenerX == x && this.listenerY == y && this.listenerZ == z) {
            return;
        }
        this.listenerX = x;
        this.listenerY = y;
        this.listenerZ = z;
        const jiterable_1 = this.soundChannels!.values(); if (JThrowable.pending !== null) return;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let sound: Channel | null = changetype<Channel | null>(jiterator_1.next());
            if (sound!.spatial) {
                sound!.setVolume(sound!.volume); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    masterVolume(): f64 {
        return this.masterVolume_f;
    }
    

    setPlaybackVolume(player: PlayerComposite | null, requested: i32): void {
        if (JThrowable.pending !== null) return;
        let share: i32 = (this.songVolumes!.containsKey(player) ? this.songShare : this.soundShare); if (JThrowable.pending !== null) return;
        let level: i32 = (<i32>(JMath.round((<f64>(requested)) * this.masterVolume_f / 100.0 * (<f64>(share)) / 100.0))); if (JThrowable.pending !== null) return;
        player!.setVolume(level, level); if (JThrowable.pending !== null) return;
    }
    

    setSongVolume(player: PlayerComposite | null, requested: i32): void {
        if (JThrowable.pending !== null) return;
        this.songVolumes!.put(player, jbox(requested)); if (JThrowable.pending !== null) return;
        this.setPlaybackVolume(player, requested); if (JThrowable.pending !== null) return;
    }
    

    songLevel(requested: i32): i32 {
        return requested * this.songShare / 100;
    }
    

    setVolumeShares(songShare: i32, soundShare: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.songShare == songShare && this.soundShare == soundShare) {
            return;
        }
        this.songShare = songShare;
        this.soundShare = soundShare;
        const jiterable_2 = this.songVolumes!.keySet(); if (JThrowable.pending !== null) return;
        const jiterator_2 = jiterable_2!.iterator()!;
        while (jiterator_2.hasNext()) {
            let player: PlayerComposite | null = changetype<PlayerComposite | null>(jiterator_2.next());
            this.setPlaybackVolume(player, this.songVolumes!.get(player)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        const jiterable_3 = this.soundChannels!.values(); if (JThrowable.pending !== null) return;
        const jiterator_3 = jiterable_3!.iterator()!;
        while (jiterator_3.hasNext()) {
            let channel: Channel | null = changetype<Channel | null>(jiterator_3.next());
            channel!.setVolume(channel!.volume); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        const jiterable_4 = this.musicChannels!.values(); if (JThrowable.pending !== null) return;
        const jiterator_4 = jiterable_4!.iterator()!;
        while (jiterator_4.hasNext()) {
            let channel: Channel | null = changetype<Channel | null>(jiterator_4.next());
            channel!.setVolume(channel!.volume); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setMasterVolume(value: f64): void {
        if (JThrowable.pending !== null) return;
        { const jt = JMath.max(0, JMath.min(100, value)); if (JThrowable.pending !== null) return; this.masterVolume_f = jt; }; if (JThrowable.pending !== null) return;
        const jiterable_5 = this.soundChannels!.values(); if (JThrowable.pending !== null) return;
        const jiterator_5 = jiterable_5!.iterator()!;
        while (jiterator_5.hasNext()) {
            let channel: Channel | null = changetype<Channel | null>(jiterator_5.next());
            channel!.setVolume(channel!.volume); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        const jiterable_6 = this.musicChannels!.values(); if (JThrowable.pending !== null) return;
        const jiterator_6 = jiterable_6!.iterator()!;
        while (jiterator_6.hasNext()) {
            let channel: Channel | null = changetype<Channel | null>(jiterator_6.next());
            channel!.setVolume(channel!.volume); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    playExtensionSound_1(name: string | null): void {
        if (JThrowable.pending !== null) return;
        this.playExtensionSound_2(name, 100); if (JThrowable.pending !== null) return;
    }
    

    playExtensionSound_2(name: string | null, volume: i32): void {
        if (JThrowable.pending !== null) return;
        if (!JString.endsWith1(name, ".wav") || JString.contains1(name, "/") || JString.contains1(name, "\\") || JString.contains1(name, "..")) { if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Expected a packaged WAV resource")); return; }
        } if (JThrowable.pending !== null) return;
        if (!this.extensionSounds!.containsKey(name)) { if (JThrowable.pending !== null) return;
            this.extensionSounds!.put(name, new GDExtensionSound().jinit_GDExtensionSound_1(name)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let player: PlayerComposite | null = this.prepareAudio(this.extensionSounds!.get(name)); if (JThrowable.pending !== null) return;
        this.setPlaybackVolume(player, volume); if (JThrowable.pending !== null) return;
        player!.start(); if (JThrowable.pending !== null) return;
    }
    

    prepareAudio(sound: Sound | null): PlayerComposite | null {
        if (JThrowable.pending !== null) return null;
        this.loadedSounds!.add1(sound); if (JThrowable.pending !== null) return null;
        if (sound!.getPlayerP() == NoPlayer.NO_PLAYER) { if (JThrowable.pending !== null) return null;
            sound!.init(); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype<PlayerComposite | null>(sound!.getPlayerP());
    }
    

    includeLoadedAudio(sounds: BasicArrayList | null): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < sounds!.size()) && JThrowable.pending === null; i++) {
            this.loadedSounds!.add1(changetype<Sound | null>(sounds!.get(i))); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    unloadAllAudio(channels: StaticArray<BasicArrayList | null> | null): void {
        if (JThrowable.pending !== null) return;
        const jiterable_7 = new JHashSet().jinit_JHashSet_1(this.loadedSounds); if (JThrowable.pending !== null) return;
        const jiterator_7 = jiterable_7!.iterator()!;
        while (jiterator_7.hasNext()) {
            let sound: Sound | null = changetype<Sound | null>(jiterator_7.next());
            this.unloadAudio(sound); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.musicChannels!.clear(); if (JThrowable.pending !== null) return;
        this.pendingSoundPositions!.clear(); if (JThrowable.pending !== null) return;
        this.soundChannels!.clear(); if (JThrowable.pending !== null) return;
        this.extraChannels!.clear(); if (JThrowable.pending !== null) return;
        const jiterable_8 = channels;
        for (let jindex_8: i32 = 0; jindex_8 < jiterable_8!.length; jindex_8++) {
            let list: BasicArrayList | null = jiterable_8![jindex_8];
            if (list != null) {
                list!.clear(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    unloadAudio(sound: Sound | null): void {
        if (JThrowable.pending !== null) return;
        this.loadedSounds!.remove1(sound); if (JThrowable.pending !== null) return;
        if (sound!.getPlayerP() == NoPlayer.NO_PLAYER) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let player: Player | null = sound!.getPlayerP(); if (JThrowable.pending !== null) return;
        jnp(this.soundChannels!.values()).removeIf(new GDGlobals_Anon_unloadAudio_1().jinit_GDGlobals_Anon_unloadAudio_1_1(player)); if (JThrowable.pending !== null) return;
        jnp(this.musicChannels!.values()).removeIf(new GDGlobals_Anon_unloadAudio_2().jinit_GDGlobals_Anon_unloadAudio_2_1(player)); if (JThrowable.pending !== null) return;
        this.songVolumes!.remove1(player); if (JThrowable.pending !== null) return;
        player!.stop(); if (JThrowable.pending !== null) return;
        player!.deallocate(); if (JThrowable.pending !== null) return;
        player!.close(); if (JThrowable.pending !== null) return;
        sound!.setPlayerP(NoPlayer.NO_PLAYER); if (JThrowable.pending !== null) return;
    }
    

    musicPaused(index: i32): bool {
        if (JThrowable.pending !== null) return false;
        let music: Channel | null = changetype<Channel | null>(this.musicChannels!.get(jbox(index))); if (JThrowable.pending !== null) return false;
        return music != null && music!.paused;
    }
    

    musicPlaying(index: i32): bool {
        if (JThrowable.pending !== null) return false;
        let music: Channel | null = changetype<Channel | null>(this.musicChannels!.get(jbox(index))); if (JThrowable.pending !== null) return false;
        return music != null && !music!.paused && music!.player!.getState() == Player_JStatics.STARTED;
    }
    

    soundPaused(index: i32): bool {
        if (JThrowable.pending !== null) return false;
        let channel: Channel | null = changetype<Channel | null>(this.soundChannels!.get(jbox(index))); if (JThrowable.pending !== null) return false;
        return channel != null && channel!.paused;
    }
    

    soundStopped(index: i32): bool {
        if (JThrowable.pending !== null) return false;
        let channel: Channel | null = changetype<Channel | null>(this.soundChannels!.get(jbox(index))); if (JThrowable.pending !== null) return false;
        if (channel == null) {
            return true;
        }
        if (channel!.paused) {
            return false;
        }
        let state: i32 = channel!.player!.getState(); if (JThrowable.pending !== null) return false;
        return state == Player_JStatics.PREFETCHED || state == Player_JStatics.CLOSED;
    }
    

    channelIndex(expression: GDNode | null, argument: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        let objects: StaticArray<Object | null> | null = StaticArray.fromArray<Object | null>(["", argument]);
        expression!.processExtensionParams(objects, new StaticArray<i32>(2), new StaticArray<i64>(2), new StaticArray<f32>(2)); if (JThrowable.pending !== null) return 0;
        return jnp((changetype<JNumber | null>(expression!.getReturnValue()))).intValue();
    }
    

    channelList(channels: StaticArray<BasicArrayList | null> | null, index: i32): BasicArrayList | null {
        if (JThrowable.pending !== null) return null;
        if (index >= 0 && index < channels!.length) {
            return JArrays.get(channels, index);
        } if (JThrowable.pending !== null) return null;
        if (index < 0) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Negative channel ") + jstr(index))); return null; }
        } if (JThrowable.pending !== null) return null;
        if (!this.extraChannels!.containsKey(jbox(index))) { if (JThrowable.pending !== null) return null;
            this.extraChannels!.put(jbox(index), new BasicArrayListD().jinit_BasicArrayListD_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.extraChannels!.get(jbox(index));
    }
    

    stopSoundChannel(index: i32): void {
        if (JThrowable.pending !== null) return;
        let channel: Channel | null = changetype<Channel | null>(this.soundChannels!.remove1(jbox(index))); if (JThrowable.pending !== null) return;
        if (channel != null) {
            channel!.player!.stop(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    stopMusicChannel(index: i32): void {
        if (JThrowable.pending !== null) return;
        let channel: Channel | null = changetype<Channel | null>(this.musicChannels!.remove1(jbox(index))); if (JThrowable.pending !== null) return;
        if (channel != null) {
            channel!.player!.stop(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    static pitch(channel: Channel | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (channel == null) {
            return 1.0;
        }
        let control: Control | null = channel!.player!.getControl("RateControl"); if (JThrowable.pending !== null) return 0.0;
        if ((control instanceof RateControl)) {
            return (<f64>((<f64>((changetype<RateControl | null>(control))!.getRate())))) / 100000.0;
        } if (JThrowable.pending !== null) return 0.0;
        return 1.0;
    }
    

    static applyPitch(player: PlayerComposite | null, pitch: f64): void {
        if (JThrowable.pending !== null) return;
        let control: Control | null = player!.getControl("RateControl"); if (JThrowable.pending !== null) return;
        if ((control instanceof RateControl)) {
            (changetype<RateControl | null>(control))!.setRate((<i32>(JMath.round(JMath.max(0.5, JMath.min(4, pitch)) * 100000)))); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    trackSound(index: i32, player: PlayerComposite | null, volume: i32): void {
        if (JThrowable.pending !== null) return;
        this.soundChannels!.put(jbox(index), new Channel().jwithOuter_Channel(this).jinit_Channel_2(player, volume)); if (JThrowable.pending !== null) return;
        let pending: StaticArray<f64> | null = this.pendingSoundPositions!.remove1(jbox(index)); if (JThrowable.pending !== null) return;
        if (pending != null) {
            this.positionSound(index, JArrays.get(pending, 0), JArrays.get(pending, 1), JArrays.get(pending, 2)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    trackMusic(index: i32, player: PlayerComposite | null, volume: i32): void {
        if (JThrowable.pending !== null) return;
        this.songVolumes!.put(player, jbox(volume)); if (JThrowable.pending !== null) return;
        this.musicChannels!.put(jbox(index), new Channel().jwithOuter_Channel(this).jinit_Channel_2(player, volume)); if (JThrowable.pending !== null) return;
    }
}

// Sound and music channels have separate identifiers and persist across scenes.
@global export class Channel extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Channel";
    }
    jouter_Channel: GDGlobals | null = null;
    jwithOuter_Channel(outer: GDGlobals | null): Channel {
        this.jouter_Channel = outer;
        return this;
    }
    player: PlayerComposite | null = null;
    volume: i32 = 0;
    volumeFraction: f64 = 0.0;
    paused: bool = false;
    spatial: bool = false;
    x: f64 = 0.0;
    y: f64 = 0.0;
    z: f64 = 0.0;

    jfields_Channel(): void {
        
        
        this.volumeFraction = 0.0;
        this.paused = false;
        this.spatial = false;
        this.x = 0.0;
        this.y = 0.0;
        this.z = 0.0;
    }
        

        setVolume(volume: i32): void {
            if (JThrowable.pending !== null) return;
            this.volume = volume;
            if (!this.spatial) {
                this.jouter_Channel!.setPlaybackVolume(this.player, volume); if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            let dx: f64 = this.x - this.jouter_Channel!.listenerX;
            let dy: f64 = this.y - this.jouter_Channel!.listenerY;
            let dz: f64 = this.z - this.jouter_Channel!.listenerZ;
            let distance: f64 = JMath.sqrt(dx * dx + dy * dy + dz * dz); if (JThrowable.pending !== null) return;
            let horizontal: f64 = JMath.hypot(dx, dz); if (JThrowable.pending !== null) return;
            let pan: f64 = (horizontal == 0.0 ? 0 : dx / horizontal); if (JThrowable.pending !== null) return;
            let level: f64 = volume * this.jouter_Channel!.masterVolume_f * this.jouter_Channel!.soundShare / (10000 * JMath.max(1, distance)); if (JThrowable.pending !== null) return;
            let angle: f64 = (pan + 1.0) * JMath.PI / 4.0; if (JThrowable.pending !== null) return;
            this.player!.setVolume((<i32>(JMath.round(level * JMath.cos(angle)))), (<i32>(JMath.round(level * JMath.sin(angle))))); if (JThrowable.pending !== null) return;
        }
        

        jinit_Channel_2(player: PlayerComposite | null, volume: i32): Channel {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Channel();
            this.player = player;
            this.volume = volume;
            return this;
        }
}

@global export class GDGlobals_Anon_unloadAudio_1 extends JObject implements Predicate<Channel | null> {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGlobals_Anon_unloadAudio_1";
    }
    player: Player | null = null;

    jfields_GDGlobals_Anon_unloadAudio_1(): void {
        
    }
        

        jinit_GDGlobals_Anon_unloadAudio_1_1(player: Player | null): GDGlobals_Anon_unloadAudio_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_GDGlobals_Anon_unloadAudio_1();
            this.player = player;
            return this;
        }
        

        test(channel: Channel | null): bool {
            return channel!.player == this.player;
        }
}

@global export class GDGlobals_Anon_unloadAudio_2 extends JObject implements Predicate<Channel | null> {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGlobals_Anon_unloadAudio_2";
    }
    player: Player | null = null;

    jfields_GDGlobals_Anon_unloadAudio_2(): void {
        
    }
        

        jinit_GDGlobals_Anon_unloadAudio_2_1(player: Player | null): GDGlobals_Anon_unloadAudio_2 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_GDGlobals_Anon_unloadAudio_2();
            this.player = player;
            return this;
        }
        

        test(channel: Channel | null): bool {
            return channel!.player == this.player;
        }
}

