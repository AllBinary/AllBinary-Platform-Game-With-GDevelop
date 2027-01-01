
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
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//not GWT import const WeakHashMap

import { ConcurrentLinkedQueue } from '../../../../java/util/concurrent/ConcurrentLinkedQueue.js';
//not GWT import const ConcurrentLinkedQueue

import { Canvas } from '../../../../javax/microedition/lcdui/Canvas.js';
//not GWT import const Canvas

import { Animation } from '../../../../org/allbinary/animation/Animation.js';
//not GWT import const Animation

import { GDRGameInputProcessor } from '../../../../org/allbinary/game/input/GDRGameInputProcessor.js';
//not GWT import const GDRGameInputProcessor

import { SpecialAnimation } from '../../../../org/allbinary/animation/special/SpecialAnimation.js';
//not GWT import const SpecialAnimation

import { GameInputStrings } from '../../../../org/allbinary/game/input/GameInputStrings.js';
//not GWT import const GameInputStrings

import { PlayerGameInput } from '../../../../org/allbinary/game/input/PlayerGameInput.js';
//not GWT import const PlayerGameInput

import { PlayerInput } from '../../../../org/allbinary/game/input/PlayerInput.js';
//not GWT import const PlayerInput

import { GameKeyEvent } from '../../../../org/allbinary/game/input/event/GameKeyEvent.js';
//not GWT import const GameKeyEvent

import { AllBinaryLayerManager } from '../../../../org/allbinary/layer/AllBinaryLayerManager.js';
//not GWT import const AllBinaryLayerManager

//not plain js import { CommonStrings } 
const CommonStrings = globalThis.org.allbinary.string.CommonStrings;
type CommonStrings<T = any, U = any> = typeof CommonStrings extends abstract new (...args: any[]) => infer Instance ? Instance : typeof CommonStrings;

//not plain js import { LogUtil } 
const LogUtil = globalThis.org.allbinary.logic.communication.log.LogUtil;
type LogUtil<T = any, U = any> = typeof LogUtil extends abstract new (...args: any[]) => infer Instance ? Instance : typeof LogUtil;

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

//not plain js import { BasicArrayListD } 
const BasicArrayListD = globalThis.org.allbinary.util.BasicArrayListD;
type BasicArrayListD<T = any, U = any> = typeof BasicArrayListD extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayListD;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDSceneGlobals } from './GDSceneGlobals.js';
//sameFolderImports - not GWT import - same folder const GDSceneGlobals
//import { PhysicalKey } from './PhysicalKey.js';
//sameFolderImports - not GWT import - same folder const PhysicalKey
import { GDSpecialAnimation } from './GDSpecialAnimation.js';
//sameFolderImports - not GWT import - same folder const GDSpecialAnimation

function jr$bool(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.booleanValue ? a.booleanValue() : a.valueOf(); }
function jr$int(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.intValue(); }
function jr$null(): never { throw new TypeError('null'); }

export class GDGameInputProcessor
            extends Object
         {
        
// Deliver physical keys to the active scene, one edge per game tick.
//inner= member=true isStatic=static
static PhysicalKey = class PhysicalKey
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly code: number;

    private readonly edges: ConcurrentLinkedQueue<Boolean> = new ConcurrentLinkedQueue();

    private bound: boolean= false;

    private held: boolean= false;

private constructor (code: number){

            super();
        this.code= code;
    
}


    enqueue(down: boolean): boolean{

                        if(!this.bound)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                
this.edges.offer(down);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


                //@Throws(Exception.constructor)
            
    process(globals: GDSceneGlobals, manager: AllBinaryLayerManager, key: GameKeyEvent){

    let hasHandler: boolean = globals.inputProcessorArray[this.code]! instanceof GDRGameInputProcessor;;
    

                        if(!hasHandler &&  !globals.instructions.pollsPhysicalKey(this.code))
                        
                                    {
                                    
                        if(this.bound)
                        
                                    {
                                    this.bound= false;
    
this.edges.clear();
    

                                    }
                                
this.held= false;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.bound= true;
    

    let edge: Boolean = this.edges.poll()!;;
    

                        if(edge != 
                                    null
                                )
                        
                                    {
                                    this.held= jr$bool(edge);
    
globals.instructions.key(this.code, this.held);
    

                        if(!this.held && hasHandler)
                        
                                    {
                                    globals.inputProcessorArray[this.code]!.processReleasedEvent(manager, key);
    

                                    }
                                

                                    }
                                

                        if(this.held && hasHandler)
                        
                                    {
                                    globals.inputProcessorArray[this.code]!.processEvent(manager, key);
    

                                    }
                                
}


}
    private static readonly LETTER_SCENES: WeakHashMap<GDSceneGlobals, ConcurrentLinkedQueue> = new WeakHashMap();

    private static readonly NO_LETTERS: ConcurrentLinkedQueue<Integer> = new ConcurrentLinkedQueue();

    private static activeLetters: ConcurrentLinkedQueue<Integer> = GDGameInputProcessor.NO_LETTERS;

    private static boundLetters: number= 0;

    public static enqueueBoundLetter(letter: number, down: boolean): boolean{

                        if(letter < 65 || letter > 90 || (GDGameInputProcessor.boundLetters&(1<<(letter -65))) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDGameInputProcessor.enqueueLetter(letter, down);;
    
}


    static registerLetterInput(scene: GDSceneGlobals){

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(GDGameInputProcessor.LETTER_SCENES) 

        //mutex.withLock
        

                        if(!GDGameInputProcessor.LETTER_SCENES.containsKey(scene))
                        
                                    {
                                    GDGameInputProcessor.LETTER_SCENES.put(scene, new ConcurrentLinkedQueue());
    

                                    }
                                


}


    public static enqueueLetter(letter: number, down: boolean): boolean{

    let events: ConcurrentLinkedQueue<Integer> = GDGameInputProcessor.activeLetters;;
    

                        if(events == GDGameInputProcessor.NO_LETTERS || letter < 65 || letter > 90)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                
events.offer((down ? letter : ( -letter | 0)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


    private static readonly SPACE = new GDGameInputProcessor.PhysicalKey(32);

    private static readonly CONTROL = new GDGameInputProcessor.PhysicalKey(17);

    private static readonly RETURN = new GDGameInputProcessor.PhysicalKey(Canvas.KEY_NUM0);

    private static readonly DIGITS: PhysicalKey[] = GDGameInputProcessor.createDigitKeys()!;

    static createDigitKeys(): PhysicalKey[]{

    let keys: PhysicalKey[] = new Array(10).fill(null);;
    
keys[0]= GDGameInputProcessor.RETURN;
    




                        for (
    let digit: number = 1;digit < keys.length; digit++)
        {
keys[digit]= new GDGameInputProcessor.PhysicalKey((Canvas.KEY_NUM0 +digit | 0));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return keys;
    
}


    public static enqueueDigit(digit: number, down: boolean): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDGameInputProcessor.DIGITS[digit]!.enqueue(down);;
    
}


    public static enqueueControl(down: boolean): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDGameInputProcessor.CONTROL.enqueue(down);;
    
}


    public static enqueueSpace(down: boolean): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDGameInputProcessor.SPACE.enqueue(down);;
    
}


    public static enqueueReturn(down: boolean): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDGameInputProcessor.RETURN.enqueue(down);;
    
}


    readonly logUtil: LogUtil = LogUtil.getInstance()!;

    private readonly gameInputStrings: GameInputStrings = GameInputStrings.getInstance()!;

    private readonly heldLetters: boolean[] = new Array(26).fill(false);

    private currentLetters: ConcurrentLinkedQueue<Integer> = GDGameInputProcessor.NO_LETTERS;

                //@Throws(Exception.constructor)
            
    processLetters(globals: GDSceneGlobals, manager: AllBinaryLayerManager){

    let events: ConcurrentLinkedQueue<Integer>;;
    

    let polled: number = globals.instructions.polledLetterMask()!;;
    

        
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(GDGameInputProcessor.LETTER_SCENES) 

        //mutex.withLock
        

                        if(polled != 0 &&  !GDGameInputProcessor.LETTER_SCENES.containsKey(globals))
                        
                                    {
                                    GDGameInputProcessor.registerLetterInput(globals);
    

                                    }
                                

                        if(!GDGameInputProcessor.LETTER_SCENES.containsKey(globals))
                        
                                    {
                                    



                        for (
    let key: number = 97;key <= 122 && key < globals.inputProcessorArray!.length; key= key +1 | 0)
        {

                        if(globals.inputProcessorArray[key]! instanceof GDRGameInputProcessor)
                        
                                    {
                                    GDGameInputProcessor.registerLetterInput(globals);
    
break;

                    

                                    }
                                
}


                                    }
                                
events= GDGameInputProcessor.LETTER_SCENES.getOrDefault(globals, GDGameInputProcessor.NO_LETTERS);
    



                        if(this.currentLetters != events)
                        
                                    {
                                    



                        for (
    let i: number = 0;i < this.heldLetters!.length; i++)
        {
this.heldLetters[i]= false;
    
}

this.currentLetters= events;
    

                                    }
                                
GDGameInputProcessor.activeLetters= events;
    

                        if(events == GDGameInputProcessor.NO_LETTERS)
                        
                                    {
                                    GDGameInputProcessor.boundLetters= 0;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let edge: Integer = events.poll()!;;
    

                        if(edge != 
                                    null
                                )
                        
                                    {
                                    
    let letter: number = Math.abs(jr$int(edge)) | 0;;
    
globals.instructions.key(letter, jr$int(edge) > 0);
    
this.heldLetters[letter -65]= jr$int(edge) > 0;
    

                                    }
                                

    let bindings: number = polled;;
    




                        for (
    let i: number = 0;i < this.heldLetters!.length; i++)
        {

    let code: number = 97 +i | 0;;
    

                        if(code >= globals.inputProcessorArray!.length ||  !(globals.inputProcessorArray[code]! instanceof GDRGameInputProcessor))
                        
                                    {
                                    

                        continue

                                    }
                                
bindings= bindings | (1<<i);
    

    let released: boolean = edge != 
                                    null
                                 && jr$int(edge) == ( -(65 +i) | 0);;
    

                        if(!this.heldLetters[i]! &&  !released)
                        
                                    {
                                    

                        continue

                                    }
                                

    let key: GameKeyEvent = GameKeyEvent.createEvent(this, 0, code)!;;
    

                        if(released)
                        
                                    {
                                    globals.inputProcessorArray[code]!.processReleasedEvent(manager, key);
    

                                    }
                                
                        else {
                            globals.inputProcessorArray[code]!.processEvent(manager, key);
    

                        }
                            
}

GDGameInputProcessor.boundLetters= bindings;
    
}


    private readonly digitEvents: GameKeyEvent[] = this.createDigitEvents()!;

    createDigitEvents(): GameKeyEvent[]{

    let events: GameKeyEvent[] = new Array(GDGameInputProcessor.DIGITS.length).fill(null);;
    




                        for (
    let digit: number = 0;digit < events.length; digit++)
        {
events[digit]= GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.DIGITS[digit]!.code);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return events;
    
}


    private readonly physicalSpace: GameKeyEvent = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.SPACE.code)!;

    private readonly physicalControl: GameKeyEvent = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.CONTROL.code)!;

    private readonly gameKeyEventList: BasicArrayList = new BasicArrayListD();

    private readonly removalGameKeyEventList: BasicArrayList = new BasicArrayListD();

    private readonly keyEventList: BasicArrayList = new BasicArrayListD();

    private readonly removalKeyEventList: BasicArrayList = new BasicArrayListD();

    private readonly playerGameInput: PlayerGameInput = new PlayerInput(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0);

                //@Throws(Exception.constructor)
            
    public process(allbinaryLayerManager: AllBinaryLayerManager, specialAnimation: Animation){

                        if(specialAnimation == SpecialAnimation.getInstance())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let globals: GDSceneGlobals = (specialAnimation as GDSpecialAnimation).getGlobals()!;;
    
this.processLetters(globals, allbinaryLayerManager);
    
GDGameInputProcessor.SPACE.process(globals, allbinaryLayerManager, this.physicalSpace);
    
GDGameInputProcessor.CONTROL.process(globals, allbinaryLayerManager, this.physicalControl);
    




                        for (
    let digit: number = 0;digit < GDGameInputProcessor.DIGITS.length; digit++)
        {
GDGameInputProcessor.DIGITS[digit]!.process(globals, allbinaryLayerManager, this.digitEvents[digit]!);
    
}


    let gameKeyEvent: GameKeyEvent;;
    

    let size: number = this.gameKeyEventList!.size()!;;
    




                        for (
    let index: number = 0;index < size; index++)
        {
gameKeyEvent= this.gameKeyEventList!.get(index) as GameKeyEvent;
    
globals.instructions.key(gameKeyEvent!.getKey(), true);
    
globals.inputProcessorArray[gameKeyEvent!.getKey()]!.processEvent(allbinaryLayerManager, gameKeyEvent);
    
}


    let size2: number = this.removalGameKeyEventList!.size()!;;
    




                        for (
    let index: number = 0;index < size2; index++)
        {
gameKeyEvent= this.removalGameKeyEventList!.get(index) as GameKeyEvent;
    
globals.instructions.key(gameKeyEvent!.getKey(), false);
    
globals.inputProcessorArray[gameKeyEvent!.getKey()]!.processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
    
}


    let keyAsInteger: Integer;;
    

    let size3: number = this.keyEventList!.size()!;;
    

                        if(size3 > 0)
                        
                                    {
                                    keyAsInteger= this.keyEventList!.get(0) as Integer;
    
globals.anyKeyProcessorArray[0]!.process(allbinaryLayerManager, keyAsInteger);
    

                                    }
                                




                        for (
    let index: number = 0;index < size3; index++)
        {
keyAsInteger= this.keyEventList!.get(index) as Integer;
    
globals.unmappedInputProcessorArray[jr$int(keyAsInteger)]!.process(allbinaryLayerManager, keyAsInteger);
    
}


    let size4: number = this.removalKeyEventList!.size()!;;
    




                        for (
    let index: number = 0;index < size4; index++)
        {
keyAsInteger= this.removalKeyEventList!.get(index) as Integer;
    
globals.unmappedInputProcessorArray[jr$int(keyAsInteger)]!.processReleased(allbinaryLayerManager, keyAsInteger);
    
}

this.processInput(allbinaryLayerManager);
    
}


                //@Throws(Exception.constructor)
            
    public processInput(allbinaryLayerManager: AllBinaryLayerManager){

 try { this.playerGameInput!.update();
    
 }
 catch (caught: any) {
 {
  const e = caught;
  

    let commonStrings: CommonStrings = CommonStrings.getInstance()!;;
    
this.logUtil!.putF(commonStrings!.EXCEPTION, this, this.gameInputStrings!.PROCESS_INPUT);
    

 }
   }
 
}


    public getPlayerGameInput(): PlayerGameInput{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.playerGameInput;
    
}


    public getGameKeyEventList(): BasicArrayList{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.gameKeyEventList;
    
}


}

