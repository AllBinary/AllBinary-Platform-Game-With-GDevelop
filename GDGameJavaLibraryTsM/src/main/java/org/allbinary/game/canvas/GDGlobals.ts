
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
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap

import { HashSet } from '../../../../java/util/HashSet.js';
//not GWT import const HashSet

import { Control } from '../../../../javax/microedition/media/Control.js';
//not GWT import const Control

import { RateControl } from '../../../../javax/microedition/media/control/RateControl.js';
//not GWT import const RateControl

import { GDNode } from '../../../../org/allbinary/game/layout/GDNode.js';
//not GWT import const GDNode

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

//not plain js import { BasicArrayListD } 
const BasicArrayListD = globalThis.org.allbinary.util.BasicArrayListD;
type BasicArrayListD<T = any, U = any> = typeof BasicArrayListD extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayListD;

import { Player, PlayerI } from '../../../../javax/microedition/media/Player.js';
//not GWT import const Player

import { CompositeSound } from '../../../../org/allbinary/media/audio/CompositeSound.js';
//not GWT import const CompositeSound

import { NoPlayer } from '../../../../org/allbinary/media/audio/NoPlayer.js';
//not GWT import const NoPlayer

import { Sound } from '../../../../org/allbinary/media/audio/Sound.js';
//not GWT import const Sound

import { PlayerComposite } from '../../../../org/allbinary/media/audio/PlayerComposite.js';
//not GWT import const PlayerComposite

import { GroupFactory } from '../../../../org/allbinary/game/identification/GroupFactory.js';
//not GWT import const GroupFactory

//not plain js import { NullUtil } 
const NullUtil = globalThis.org.allbinary.logic.NullUtil;
type NullUtil<T = any, U = any> = typeof NullUtil extends abstract new (...args: any[]) => infer Instance ? Instance : typeof NullUtil;

//not plain js import { CommonStrings } 
const CommonStrings = globalThis.org.allbinary.string.CommonStrings;
type CommonStrings<T = any, U = any> = typeof CommonStrings extends abstract new (...args: any[]) => infer Instance ? Instance : typeof CommonStrings;

//not plain js import { ArrayUtil } 
const ArrayUtil = globalThis.org.allbinary.util.ArrayUtil;
type ArrayUtil<T = any, U = any> = typeof ArrayUtil extends abstract new (...args: any[]) => infer Instance ? Instance : typeof ArrayUtil;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { Channel } from './Channel.js';
//sameFolderImports - not GWT import - same folder const Channel
import { GDExtensionSound } from './GDExtensionSound.js';
//sameFolderImports - not GWT import - same folder const GDExtensionSound

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$class(a: any): any { if (a === null || a === undefined) jr$null(); const kind = (b: any): any => { if (!Array.isArray(b)) return typeof b === 'bigint' ? 'number' : typeof b; const first = b.find((c: any) => c !== null && c !== undefined); return (first === undefined ? 'object' : kind(first)) + '[]'; }; const b = kind(a); return jr$type(b === 'object' || b === 'function' ? a.constructor : b); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$has(a: any, ...names: string[]): boolean { return a !== null && typeof a === 'object' && names.every((name) => typeof a[name] === 'function'); }
const jr$imul = globalThis.Math.imul;
function jr$int(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.intValue(); }
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$null(): never { throw new TypeError('null'); }
function jr$num(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$type(a: any): any { const types = (globalThis as any).jr$types ??= new globalThis.Map(); let b = types.get(a); if (!b) { const c = typeof a === 'string'; const d = c ? a : a.name; const e = c && a.endsWith('[]'); const f = (name: any): never => { const g: any = new Error(name); g.name = 'java.lang.ReflectiveOperationException'; throw g; }; b = { zero: /^(number|int|long|float|double|short|byte)$/.test(d) ? 0 : d === 'boolean' ? false : null, getName: () => d, getSimpleName: () => d, toString: () => d, isArray: () => e, getComponentType: () => e ? jr$type(a.slice(0, -2)) : null, getFields: () => [], getDeclaredFields: () => [], getField: f, getMethod: f, isAssignableFrom: (other: any) => other === b }; types.set(a, b); } return b; }
type Channel = InstanceType<GDGlobals['Channel']>;

export class GDGlobals
            extends Object
         {
        

    static removeChannels(channels: HashMap<Integer, Channel>, player: Player){

    let matching: HashSet<Integer> = new HashSet<Integer>();;
    

                        for (const index of channels.keySet())
        {

                        if(channels.get(index)!.player == player)
                        
                                    {
                                    matching.add(index);
    

                                    }
                                
}


                        for (const index of matching)
        {
channels.remove(index);
    
}

}


    public static pitch(channel: Channel): number{

                        if(channel == 
                                    null
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 1;
    

                                    }
                                

    let control: Control = channel.player.getControl("RateControl")!;;
    

                        if(jr$has(control, 'getMaxRate', 'getMinRate', 'getRate', 'setRate'))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (control as RateControl).getRate() /100000.0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 1;
    
}


    public static applyPitch(player: PlayerComposite, pitch: number){

    let control: Control = player.getControl("RateControl")!;;
    

                        if(jr$has(control, 'getMaxRate', 'getMinRate', 'getRate', 'setRate'))
                        
                                    {
                                    (control as RateControl).setRate(jr$l2i(jr$d2l(Math.round(Math.max(0.5, Math.min(4, pitch)) *100000))));
    

                                    }
                                
}

// Sound and music channels have separate identifiers and persist across scenes.
//inner= member=true isStatic=
Channel = (() => { const outer$GDGlobals = this; return class
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly player: PlayerComposite;

    volume: number= 0;

    volumeFraction: number= 0.0;

    paused: boolean= false;

    spatial: boolean= false;

    x: number= 0.0;

    y: number= 0.0;

    z: number= 0.0;

    setVolume(volume: number){
this.volume= volume;
    

                        if(!this.spatial)
                        
                                    {
                                    outer$GDGlobals.setPlaybackVolume(this.player, volume);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let dx: number = this.x -outer$GDGlobals.listenerX;;
    

    let dy: number = this.y -outer$GDGlobals.listenerY;;
    

    let dz: number = this.z -outer$GDGlobals.listenerZ;;
    

    let distance: number = Math.sqrt(dx *dx +dy *dy +dz *dz)!;;
    

    let horizontal: number = Math.hypot(dx, dz)!;;
    

    let pan: number = (horizontal == 0 ? 0 : dx /horizontal);;
    

    let level: number = volume *outer$GDGlobals.masterVolume_ *outer$GDGlobals.soundShare /(10000 *Math.max(1, distance));;
    

    let angle: number = (pan +1) *Math.PI /4;;
    
this.player.setVolume(jr$l2i(jr$d2l(Math.round(level *Math.cos(angle)))), jr$l2i(jr$d2l(Math.round(level *Math.sin(angle)))));
    
}


 constructor (player: PlayerComposite, volume: number){

            super();
        this.player= player;
    
this.volume= volume;
    
}


}; })();
    private readonly extensionNodes: HashMap<string, GDNode> = new HashMap<string, GDNode>();

    public registerExtensionNode(name: string, node: GDNode){

                        if(node != 
                                    null
                                )
                        
                                    {
                                    this.extensionNodes!.put(name, node);
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    extensionNode(name: string, registry: any): GDNode{

                        if(this.extensionNodes!.containsKey(name))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.extensionNodes!.get(name);;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$class(registry).getField(name)!.get(registry) as GDNode;
    
}


    readonly implicitStructureStrings: HashMap<string, string> = new HashMap<string, string>();

    public selectedLeaderboardIndex: number= 0;

    public highScoresTitle: string = "";

    public highScoresNameArray: string[] = [];

    public highScoresLongArray: number[] = [];

    private masterVolume_: number = 100;

    private listenerX: number= 0.0;

    private listenerY: number= 0.0;

    private listenerZ: number= 0.0;

    private readonly pendingSoundPositions: HashMap<Integer, number[]> = new HashMap<Integer, number[]>();

    public positionSound(index: number, x: number, y: number, z: number){

    let sound = this.soundChannels!.get(index)!;;
    

                        if(sound == 
                                    null
                                )
                        
                                    {
                                    this.pendingSoundPositions!.put(index, [x,y,z]);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
sound.spatial= true;
    
sound.x= x;
    
sound.y= y;
    
sound.z= z;
    
sound.setVolume(sound.volume);
    
}


    public moveListener(x: number, y: number, z: number){

                        if(this.listenerX == x && this.listenerY == y && this.listenerZ == z)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.listenerX= x;
    
this.listenerY= y;
    
this.listenerZ= z;
    

                        for (const sound of this.soundChannels!.values())
        {

                        if(sound.spatial)
                        
                                    {
                                    sound.setVolume(sound.volume);
    

                                    }
                                
}

}


    public masterVolume(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.masterVolume_;
    
}


    private songShare: number = 100;

    private soundShare: number = 100;

    private readonly songVolumes: HashMap<PlayerComposite, Integer> = new HashMap<PlayerComposite, Integer>();

    public setPlaybackVolume(player: PlayerComposite, requested: number){

    let share: number = (this.songVolumes!.containsKey(player) ? this.songShare : this.soundShare);;
    

    let level: number = jr$l2i(jr$d2l(Math.round(requested *this.masterVolume_ /100 *share /100)));;
    
player.setVolume(level, level);
    
}


    public setSongVolume(player: PlayerComposite, requested: number){
this.songVolumes!.put(player, requested);
    
this.setPlaybackVolume(player, requested);
    
}


    public songLevel(requested: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (jr$imul(requested, this.songShare) /100 | 0);
    
}


    public setVolumeShares(songShare: number, soundShare: number){

                        if(this.songShare == songShare && this.soundShare == soundShare)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.songShare= songShare;
    
this.soundShare= soundShare;
    

                        for (const player of this.songVolumes!.keySet())
        {
this.setPlaybackVolume(player, jr$int(this.songVolumes!.get(player)));
    
}


                        for (const channel of this.soundChannels!.values())
        {
channel.setVolume(channel.volume);
    
}


                        for (const channel of this.musicChannels!.values())
        {
channel.setVolume(channel.volume);
    
}

}


    public setMasterVolume(value: number){
this.masterVolume_= Math.max(0, Math.min(100, value));
    

                        for (const channel of this.soundChannels!.values())
        {
channel.setVolume(channel.volume);
    
}


                        for (const channel of this.musicChannels!.values())
        {
channel.setVolume(channel.volume);
    
}

}


    readonly soundChannels: HashMap<Integer, Channel> = new HashMap<Integer, Channel>();

    readonly musicChannels: HashMap<Integer, Channel> = new HashMap<Integer, Channel>();

    private readonly loadedSounds: HashSet<Sound> = new HashSet<Sound>();

    private readonly extensionSounds: HashMap<string, Sound> = new HashMap<string, Sound>();
playExtensionSound(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.playExtensionSound$overload2(args[0], args[1]);
   
    if (args.length === 1 && typeof args[0] === 'string') return this.playExtensionSound$overload1(args[0]);
   
   throw new TypeError('No matching overload: playExtensionSound'); }
  
                //@Throws(Exception.constructor)
            
    playExtensionSound$overload1(name: string){
this.playExtensionSound$overload2(name, 100);
    
}


                //@Throws(Exception.constructor)
            
    public playExtensionSound$overload2(name: string, volume: number){

                        if(!name.endsWith(".wav") || name.includes("/") || name.includes("\\") || name.includes(".."))
                        
                                    {
                                    


                            throw new IllegalArgumentException("Expected a packaged WAV resource");
                    

                                    }
                                

                        if(!this.extensionSounds!.containsKey(name))
                        
                                    {
                                    this.extensionSounds!.put(name, new GDExtensionSound(name));
    

                                    }
                                

    let player: PlayerComposite = this.prepareAudio(this.extensionSounds!.get(name))!;;
    
this.setPlaybackVolume(player, volume);
    
player.start();
    
}


                //@Throws(Exception.constructor)
            
    public prepareAudio(sound: Sound): PlayerComposite{
this.loadedSounds!.add(sound);
    

                        if(sound.getPlayerP() == NoPlayer.NO_PLAYER)
                        
                                    {
                                    sound.init();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return sound.getPlayerP() as PlayerComposite;
    
}


                //@Throws(Exception.constructor)
            
    includeLoadedAudio(sounds: BasicArrayList){




                        for (
    let i: number = 0;i < sounds.size(); i++)
        {
this.loadedSounds!.add(sounds.get(i) as Sound);
    
}

}


                //@Throws(Exception.constructor)
            
    public unloadAllAudio(channels: BasicArrayList[]){

                        for (const sound of new HashSet<Sound>(this.loadedSounds))
        {
this.unloadAudio(sound);
    
}

this.musicChannels!.clear();
    
this.pendingSoundPositions!.clear();
    
this.soundChannels!.clear();
    
this.extraChannels!.clear();
    

                        for (const list of channels)
        {

                        if(list != 
                                    null
                                )
                        
                                    {
                                    list.clear();
    

                                    }
                                
}

}


                //@Throws(Exception.constructor)
            
    public unloadAudio(sound: Sound){
this.loadedSounds!.remove(sound);
    

                        if(sound.getPlayerP() == NoPlayer.NO_PLAYER)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let player: Player = sound.getPlayerP()!;;
    
GDGlobals.removeChannels(this.soundChannels, player);
    
GDGlobals.removeChannels(this.musicChannels, player);
    
this.songVolumes!.remove(player);
    
player.stop();
    
player.deallocate();
    
player.close();
    
sound.setPlayerP(NoPlayer.NO_PLAYER);
    
}


    public musicPaused(index: number): boolean{

    let music = this.musicChannels!.get(index)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return music != 
                                    null
                                 && music.paused;
    
}


    public musicPlaying(index: number): boolean{

    let music = this.musicChannels!.get(index)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return music != 
                                    null
                                 &&  !music.paused && music.player.getState() == PlayerI.STARTED;
    
}


    public soundPaused(index: number): boolean{

    let channel = this.soundChannels!.get(index)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return channel != 
                                    null
                                 && channel.paused;
    
}


    public soundStopped(index: number): boolean{

    let channel = this.soundChannels!.get(index)!;;
    

                        if(channel == 
                                    null
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                

                        if(channel.paused)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let state: number = channel.player.getState()!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return state == PlayerI.PREFETCHED || state == PlayerI.CLOSED;
    
}


    private readonly extraChannels: HashMap<Integer, BasicArrayList> = new HashMap<Integer, BasicArrayList>();

    public channelIndex(expression: GDNode, argument: string): number{

    let objects: any[] = 
                                                        [
                                                            "",argument
                                                        ];;
    
expression.processExtensionParams(objects, new Array(2).fill(0), new Array(2).fill(0), new Array(2).fill(0));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$d2i(jr$num(expression.getReturnValue() as Number));
    
}


    public channelList(channels: BasicArrayList[], index: number): BasicArrayList{

                        if(index >= 0 && index < channels.length)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return channels[index]!;
    

                                    }
                                

                        if(index < 0)
                        
                                    {
                                    


                            throw new IllegalArgumentException("Negative channel " +index);
                    

                                    }
                                

                        if(!this.extraChannels!.containsKey(index))
                        
                                    {
                                    this.extraChannels!.put(index, new BasicArrayListD());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.extraChannels!.get(index);;
    
}


                //@Throws(Exception.constructor)
            
    public stopSoundChannel(index: number){

    let channel = this.soundChannels!.remove(index)!;;
    

                        if(channel != 
                                    null
                                )
                        
                                    {
                                    channel.player.stop();
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    public stopMusicChannel(index: number){

    let channel = this.musicChannels!.remove(index)!;;
    

                        if(channel != 
                                    null
                                )
                        
                                    {
                                    channel.player.stop();
    

                                    }
                                
}


    public trackSound(index: number, player: PlayerComposite, volume: number){
this.soundChannels!.put(index, new this.Channel(player, volume));
    

    let pending: number[] = this.pendingSoundPositions!.remove(index)!;;
    

                        if(pending != 
                                    null
                                )
                        
                                    {
                                    this.positionSound(index, pending[0]!, pending[1]!, pending[2]!);
    

                                    }
                                
}


    public trackMusic(index: number, player: PlayerComposite, volume: number){
this.songVolumes!.put(player, volume);
    
this.musicChannels!.put(index, new this.Channel(player, volume));
    
}


    readonly nullUtil: NullUtil = NullUtil.getInstance()!;

    readonly arrayUtil: ArrayUtil = ArrayUtil.getInstance()!;

    readonly groupFactory: GroupFactory = GroupFactory.getInstance()!;

    readonly commonStrings: CommonStrings = CommonStrings.getInstance()!;

}

