/*
        *
        *  AllBinary Open License Version 1
        *  Copyright (c) 2022 AllBinary
        *
        *  By agreeing to this license you and any business entity you represent are
        *  legally bound to the AllBinary Open License Version 1 legal agreement.
        *
        *  You may obtain the AllBinary Open License Version 1 legal agreement from
        *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
        *
        *  Created By: Travis Berthelot
*/
/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
import { Math } from '../../../../java/lang/Math.js';
import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap
import { HashSet } from '../../../../java/util/HashSet.js';
//not GWT import const GDNode
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//not plain js import { BasicArrayListD } 
const BasicArrayListD = globalThis.org.allbinary.util.BasicArrayListD;
import { PlayerI } from '../../../../javax/microedition/media/Player.js';
//not GWT import const CompositeSound
import { NoPlayer } from '../../../../org/allbinary/media/audio/NoPlayer.js';
//not GWT import const PlayerComposite
import { GroupFactory } from '../../../../org/allbinary/game/identification/GroupFactory.js';
//not GWT import const GroupFactory
//not plain js import { NullUtil } 
const NullUtil = globalThis.org.allbinary.logic.NullUtil;
//not plain js import { CommonStrings } 
const CommonStrings = globalThis.org.allbinary.string.CommonStrings;
//not plain js import { ArrayUtil } 
const ArrayUtil = globalThis.org.allbinary.util.ArrayUtil;
//Current folder imports from return types, extended types, and scope (deduplicated)
//import { Channel } from './Channel.js';
//sameFolderImports - not GWT import - same folder const Channel
import { GDExtensionSound } from './GDExtensionSound.js';
//sameFolderImports - not GWT import - same folder const GDExtensionSound
function jr$big(a) { return globalThis.BigInt(a); }
function jr$class(a) { if (a === null || a === undefined)
    jr$null(); const kind = (b) => { if (!Array.isArray(b))
    return typeof b === 'bigint' ? 'number' : typeof b; const first = b.find((c) => c !== null && c !== undefined); return (first === undefined ? 'object' : kind(first)) + '[]'; }; const b = kind(a); return jr$type(b === 'object' || b === 'function' ? a.constructor : b); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$has(a, ...names) { return a !== null && typeof a === 'object' && names.every((name) => typeof a[name] === 'function'); }
const jr$imul = globalThis.Math.imul;
function jr$int(a) { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.intValue(); }
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$null() { throw new TypeError('null'); }
function jr$num(a) { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$type(a) { var _a; var _b; const types = (_a = (_b = globalThis).jr$types) !== null && _a !== void 0 ? _a : (_b.jr$types = new globalThis.Map()); let b = types.get(a); if (!b) {
    const c = typeof a === 'string';
    const d = c ? a : a.name;
    const e = c && a.endsWith('[]');
    const f = (name) => { const g = new Error(name); g.name = 'java.lang.ReflectiveOperationException'; throw g; };
    b = { zero: /^(number|int|long|float|double|short|byte)$/.test(d) ? 0 : d === 'boolean' ? false : null, getName: () => d, getSimpleName: () => d, toString: () => d, isArray: () => e, getComponentType: () => e ? jr$type(a.slice(0, -2)) : null, getFields: () => [], getDeclaredFields: () => [], getField: f, getMethod: f, isAssignableFrom: (other) => other === b };
    types.set(a, b);
} return b; }
export class GDGlobals extends Object {
    constructor() {
        super(...arguments);
        // Sound and music channels have separate identifiers and persist across scenes.
        //inner= member=true isStatic=
        this.Channel = (() => {
            const outer$GDGlobals = this;
            return class extends Object {
                setVolume(volume) {
                    this.volume = volume;
                    if (!this.spatial) {
                        outer$GDGlobals.setPlaybackVolume(this.player, volume);
                        //if statement needs to be on the same line and ternary does not work the same way.
                        return;
                    }
                    let dx = this.x - outer$GDGlobals.listenerX;
                    ;
                    let dy = this.y - outer$GDGlobals.listenerY;
                    ;
                    let dz = this.z - outer$GDGlobals.listenerZ;
                    ;
                    let distance = Math.sqrt(dx * dx + dy * dy + dz * dz);
                    ;
                    let horizontal = Math.hypot(dx, dz);
                    ;
                    let pan = (horizontal == 0 ? 0 : dx / horizontal);
                    ;
                    let level = volume * outer$GDGlobals.masterVolume_ * outer$GDGlobals.soundShare / (10000 * Math.max(1, distance));
                    ;
                    let angle = (pan + 1) * Math.PI / 4;
                    ;
                    this.player.setVolume(jr$l2i(jr$d2l(Math.round(level * Math.cos(angle)))), jr$l2i(jr$d2l(Math.round(level * Math.sin(angle)))));
                }
                constructor(player, volume) {
                    super();
                    this.volume = 0;
                    this.volumeFraction = 0.0;
                    this.paused = false;
                    this.spatial = false;
                    this.x = 0.0;
                    this.y = 0.0;
                    this.z = 0.0;
                    this.player = player;
                    this.volume = volume;
                }
            };
        })();
        this.extensionNodes = new HashMap();
        this.implicitStructureStrings = new HashMap();
        this.selectedLeaderboardIndex = 0;
        this.highScoresTitle = "";
        this.highScoresNameArray = [];
        this.highScoresLongArray = [];
        this.masterVolume_ = 100;
        this.listenerX = 0.0;
        this.listenerY = 0.0;
        this.listenerZ = 0.0;
        this.pendingSoundPositions = new HashMap();
        this.songShare = 100;
        this.soundShare = 100;
        this.songVolumes = new HashMap();
        this.soundChannels = new HashMap();
        this.musicChannels = new HashMap();
        this.loadedSounds = new HashSet();
        this.extensionSounds = new HashMap();
        this.extraChannels = new HashMap();
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.groupFactory = GroupFactory.getInstance();
        this.commonStrings = CommonStrings.getInstance();
    }
    static removeChannels(channels, player) {
        let matching = new HashSet();
        ;
        for (const index of channels.keySet()) {
            if (channels.get(index).player == player) {
                matching.add(index);
            }
        }
        for (const index of matching) {
            channels.remove(index);
        }
    }
    static pitch(channel) {
        if (channel ==
            null) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 1;
        }
        let control = channel.player.getControl("RateControl");
        ;
        if (jr$has(control, 'getMaxRate', 'getMinRate', 'getRate', 'setRate')) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return control.getRate() / 100000.0;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return 1;
    }
    static applyPitch(player, pitch) {
        let control = player.getControl("RateControl");
        ;
        if (jr$has(control, 'getMaxRate', 'getMinRate', 'getRate', 'setRate')) {
            control.setRate(jr$l2i(jr$d2l(Math.round(Math.max(0.5, Math.min(4, pitch)) * 100000))));
        }
    }
    registerExtensionNode(name, node) {
        if (node !=
            null) {
            this.extensionNodes.put(name, node);
        }
    }
    //@Throws(Exception.constructor)
    extensionNode(name, registry) {
        if (this.extensionNodes.containsKey(name)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.extensionNodes.get(name);
            ;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$class(registry).getField(name).get(registry);
    }
    positionSound(index, x, y, z) {
        let sound = this.soundChannels.get(index);
        ;
        if (sound ==
            null) {
            this.pendingSoundPositions.put(index, [x, y, z]);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        sound.spatial = true;
        sound.x = x;
        sound.y = y;
        sound.z = z;
        sound.setVolume(sound.volume);
    }
    moveListener(x, y, z) {
        if (this.listenerX == x && this.listenerY == y && this.listenerZ == z) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.listenerX = x;
        this.listenerY = y;
        this.listenerZ = z;
        for (const sound of this.soundChannels.values()) {
            if (sound.spatial) {
                sound.setVolume(sound.volume);
            }
        }
    }
    masterVolume() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.masterVolume_;
    }
    setPlaybackVolume(player, requested) {
        let share = (this.songVolumes.containsKey(player) ? this.songShare : this.soundShare);
        ;
        let level = jr$l2i(jr$d2l(Math.round(requested * this.masterVolume_ / 100 * share / 100)));
        ;
        player.setVolume(level, level);
    }
    setSongVolume(player, requested) {
        this.songVolumes.put(player, requested);
        this.setPlaybackVolume(player, requested);
    }
    songLevel(requested) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (jr$imul(requested, this.songShare) / 100 | 0);
    }
    setVolumeShares(songShare, soundShare) {
        if (this.songShare == songShare && this.soundShare == soundShare) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.songShare = songShare;
        this.soundShare = soundShare;
        for (const player of this.songVolumes.keySet()) {
            this.setPlaybackVolume(player, jr$int(this.songVolumes.get(player)));
        }
        for (const channel of this.soundChannels.values()) {
            channel.setVolume(channel.volume);
        }
        for (const channel of this.musicChannels.values()) {
            channel.setVolume(channel.volume);
        }
    }
    setMasterVolume(value) {
        this.masterVolume_ = Math.max(0, Math.min(100, value));
        for (const channel of this.soundChannels.values()) {
            channel.setVolume(channel.volume);
        }
        for (const channel of this.musicChannels.values()) {
            channel.setVolume(channel.volume);
        }
    }
    playExtensionSound(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number')
            return this.playExtensionSound$overload2(args[0], args[1]);
        if (args.length === 1 && typeof args[0] === 'string')
            return this.playExtensionSound$overload1(args[0]);
        throw new TypeError('No matching overload: playExtensionSound');
    }
    //@Throws(Exception.constructor)
    playExtensionSound$overload1(name) {
        this.playExtensionSound$overload2(name, 100);
    }
    //@Throws(Exception.constructor)
    playExtensionSound$overload2(name, volume) {
        if (!name.endsWith(".wav") || name.includes("/") || name.includes("\\") || name.includes("..")) {
            throw new IllegalArgumentException("Expected a packaged WAV resource");
        }
        if (!this.extensionSounds.containsKey(name)) {
            this.extensionSounds.put(name, new GDExtensionSound(name));
        }
        let player = this.prepareAudio(this.extensionSounds.get(name));
        ;
        this.setPlaybackVolume(player, volume);
        player.start();
    }
    //@Throws(Exception.constructor)
    prepareAudio(sound) {
        this.loadedSounds.add(sound);
        if (sound.getPlayerP() == NoPlayer.NO_PLAYER) {
            sound.init();
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return sound.getPlayerP();
    }
    //@Throws(Exception.constructor)
    includeLoadedAudio(sounds) {
        for (let i = 0; i < sounds.size(); i++) {
            this.loadedSounds.add(sounds.get(i));
        }
    }
    //@Throws(Exception.constructor)
    unloadAllAudio(channels) {
        for (const sound of new HashSet(this.loadedSounds)) {
            this.unloadAudio(sound);
        }
        this.musicChannels.clear();
        this.pendingSoundPositions.clear();
        this.soundChannels.clear();
        this.extraChannels.clear();
        for (const list of channels) {
            if (list !=
                null) {
                list.clear();
            }
        }
    }
    //@Throws(Exception.constructor)
    unloadAudio(sound) {
        this.loadedSounds.remove(sound);
        if (sound.getPlayerP() == NoPlayer.NO_PLAYER) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let player = sound.getPlayerP();
        ;
        GDGlobals.removeChannels(this.soundChannels, player);
        GDGlobals.removeChannels(this.musicChannels, player);
        this.songVolumes.remove(player);
        player.stop();
        player.deallocate();
        player.close();
        sound.setPlayerP(NoPlayer.NO_PLAYER);
    }
    musicPaused(index) {
        let music = this.musicChannels.get(index);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return music !=
            null
            && music.paused;
    }
    musicPlaying(index) {
        let music = this.musicChannels.get(index);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return music !=
            null
            && !music.paused && music.player.getState() == PlayerI.STARTED;
    }
    soundPaused(index) {
        let channel = this.soundChannels.get(index);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return channel !=
            null
            && channel.paused;
    }
    soundStopped(index) {
        let channel = this.soundChannels.get(index);
        ;
        if (channel ==
            null) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return true;
        }
        if (channel.paused) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let state = channel.player.getState();
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return state == PlayerI.PREFETCHED || state == PlayerI.CLOSED;
    }
    channelIndex(expression, argument) {
        let objects = [
            "", argument
        ];
        ;
        expression.processExtensionParams(objects, new Array(2).fill(0), new Array(2).fill(0), new Array(2).fill(0));
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$d2i(jr$num(expression.getReturnValue()));
    }
    channelList(channels, index) {
        if (index >= 0 && index < channels.length) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return channels[index];
        }
        if (index < 0) {
            throw new IllegalArgumentException("Negative channel " + index);
        }
        if (!this.extraChannels.containsKey(index)) {
            this.extraChannels.put(index, new BasicArrayListD());
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.extraChannels.get(index);
        ;
    }
    //@Throws(Exception.constructor)
    stopSoundChannel(index) {
        let channel = this.soundChannels.remove(index);
        ;
        if (channel !=
            null) {
            channel.player.stop();
        }
    }
    //@Throws(Exception.constructor)
    stopMusicChannel(index) {
        let channel = this.musicChannels.remove(index);
        ;
        if (channel !=
            null) {
            channel.player.stop();
        }
    }
    trackSound(index, player, volume) {
        this.soundChannels.put(index, new this.Channel(player, volume));
        let pending = this.pendingSoundPositions.remove(index);
        ;
        if (pending !=
            null) {
            this.positionSound(index, pending[0], pending[1], pending[2]);
        }
    }
    trackMusic(index, player, volume) {
        this.songVolumes.put(player, volume);
        this.musicChannels.put(index, new this.Channel(player, volume));
    }
}
