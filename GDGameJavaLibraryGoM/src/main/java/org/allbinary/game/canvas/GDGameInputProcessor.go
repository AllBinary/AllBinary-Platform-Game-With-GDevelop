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

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

type GDGameInputProcessor struct {
    LogUtil *LogUtil
    GameInputStrings *GameInputStrings
    HeldLetters []bool
    CurrentLetters *ConcurrentLinkedQueue[int]
    DigitEvents []*GameKeyEvent
    PhysicalSpace *GameKeyEvent
    PhysicalControl *GameKeyEvent
    GameKeyEventList IBasicArrayList
    RemovalGameKeyEventList IBasicArrayList
    KeyEventList IBasicArrayList
    RemovalKeyEventList IBasicArrayList
    PlayerGameInput IPlayerGameInput
}

var GDGameInputProcessor_LETTER_SCENES *JavaTypedMap[IGDSceneGlobals, *ConcurrentLinkedQueue[int]] = NewJavaTypedMap[IGDSceneGlobals, *ConcurrentLinkedQueue[int]]()
var GDGameInputProcessor_NO_LETTERS *ConcurrentLinkedQueue[int] = NewConcurrentLinkedQueue[int]()
var GDGameInputProcessor_ActiveLetters *ConcurrentLinkedQueue[int] = GDGameInputProcessor_NO_LETTERS
var GDGameInputProcessor_BoundLetters int
var GDGameInputProcessor_SPACE *PhysicalKey = NewPhysicalKey(32)
var GDGameInputProcessor_CONTROL *PhysicalKey = NewPhysicalKey(17)
var GDGameInputProcessor_RETURN *PhysicalKey = NewPhysicalKey(Canvas_KEY_NUM0)
var GDGameInputProcessor_DIGITS []*PhysicalKey = GDGameInputProcessor_CreateDigitKeys()

func (this *GDGameInputProcessor) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.GameInputStrings = GameInputStrings_GetInstance()
    this.HeldLetters = make([]bool, 26)
    this.CurrentLetters = GDGameInputProcessor_NO_LETTERS
    this.DigitEvents = this.CreateDigitEvents()
    this.PhysicalSpace = GameKeyEvent_CreateEvent(this, 0, GDGameInputProcessor_SPACE.Code)
    this.PhysicalControl = GameKeyEvent_CreateEvent(this, 0, GDGameInputProcessor_CONTROL.Code)
    this.GameKeyEventList = NewBasicArrayListD()
    this.RemovalGameKeyEventList = NewBasicArrayListD()
    this.KeyEventList = NewBasicArrayListD()
    this.RemovalKeyEventList = NewBasicArrayListD()
    this.PlayerGameInput = NewPlayerInput(this.KeyEventList, this.RemovalKeyEventList, this.GameKeyEventList, this.RemovalGameKeyEventList, 0)
}

func NewGDGameInputProcessor() *GDGameInputProcessor {
    this := &GDGameInputProcessor{}
    this.initFields()
    return this
}


func GDGameInputProcessor_EnqueueBoundLetter(letter int, down bool) bool {
        if letter < 'A' || letter > 'Z' || (GDGameInputProcessor_BoundLetters & (int(1) << (letter - 'A'))) == 0 {
            return false
        }
        return GDGameInputProcessor_EnqueueLetter(letter, down)
}


func GDGameInputProcessor_RegisterLetterInput(scene IGDSceneGlobals) {
        { // synchronized (GDGameInputProcessor_LETTER_SCENES)
            if !GDGameInputProcessor_LETTER_SCENES.ContainsKey(scene) {
                GDGameInputProcessor_LETTER_SCENES.Put(scene, NewConcurrentLinkedQueue())
            }
        }
}


func GDGameInputProcessor_EnqueueLetter(letter int, down bool) bool {
        var events *ConcurrentLinkedQueue[int] = GDGameInputProcessor_ActiveLetters; _ = events
        if Java_SameArray(events, GDGameInputProcessor_NO_LETTERS) || letter < 'A' || letter > 'Z' {
            return false
        }
        events.Offer(func() int { if down { return letter }; return -letter }())
        return true
}


// throws Exception
func (this *GDGameInputProcessor) ProcessLetters(globals IGDSceneGlobals, manager IAllBinaryLayerManager) {
        var events *ConcurrentLinkedQueue[int]; _ = events
        var polled int = globals.GDSceneGlobals_().Instructions.PolledLetterMask(); _ = polled
        { // synchronized (GDGameInputProcessor_LETTER_SCENES)
            if polled != 0 && !GDGameInputProcessor_LETTER_SCENES.ContainsKey(globals) {
                GDGameInputProcessor_RegisterLetterInput(globals)
            }
            if !GDGameInputProcessor_LETTER_SCENES.ContainsKey(globals) {
                for key := int(int('a')); key <= 'z' && key < len(globals.GDSceneGlobals_().InputProcessorArray); key++ {
                    if func() bool { _, ok := any(globals.GDSceneGlobals_().InputProcessorArray[key]).(*GDRGameInputProcessor); return ok }() {
                        GDGameInputProcessor_RegisterLetterInput(globals)
                        break
                    }
                }
            }
            events = GDGameInputProcessor_LETTER_SCENES.GetOrDefault(globals, GDGameInputProcessor_NO_LETTERS)
        }
        if !Java_SameArray(this.CurrentLetters, events) {
            for i := int(0); i < len(this.HeldLetters); i++ {
                this.HeldLetters[i] = false
            }
            this.CurrentLetters = events
        }
        GDGameInputProcessor_ActiveLetters = events
        if Java_SameArray(events, GDGameInputProcessor_NO_LETTERS) {
            GDGameInputProcessor_BoundLetters = 0
            return
        }
        var edge int = Java_CollectionValue[int](events.Poll()); _ = edge
        if edge != 0 {
            var letter int = max(edge, -(edge)); _ = letter
            globals.GDSceneGlobals_().Instructions.Key(letter, edge > 0)
            this.HeldLetters[letter - 'A'] = edge > 0
        }
        var bindings int = polled; _ = bindings
        for i := int(0); i < len(this.HeldLetters); i++ {
            var code int = 'a' + i; _ = code
            if code >= len(globals.GDSceneGlobals_().InputProcessorArray) || !(func() bool { _, ok := any(globals.GDSceneGlobals_().InputProcessorArray[code]).(*GDRGameInputProcessor); return ok }()) {
                continue
            }
            bindings |= int(1) << i
            var released bool = edge != 0 && edge == -('A' + i); _ = released
            if !this.HeldLetters[i] && !released {
                continue
            }
            var key *GameKeyEvent = GameKeyEvent_CreateEvent(this, 0, code); _ = key
            if released {
                globals.GDSceneGlobals_().InputProcessorArray[code].ProcessReleasedEvent(manager, key)
            } else {
                globals.GDSceneGlobals_().InputProcessorArray[code].ProcessEvent(manager, key)
            }
        }
        GDGameInputProcessor_BoundLetters = bindings
}


func GDGameInputProcessor_CreateDigitKeys() []*PhysicalKey {
        var keys []*PhysicalKey = make([]*PhysicalKey, 10); _ = keys
        keys[0] = GDGameInputProcessor_RETURN
        for digit := int(1); digit < len(keys); digit++ {
            keys[digit] = NewPhysicalKey(Canvas_KEY_NUM0 + digit)
        }
        return keys
}


func (this *GDGameInputProcessor) CreateDigitEvents() []*GameKeyEvent {
        var events []*GameKeyEvent = make([]*GameKeyEvent, len(GDGameInputProcessor_DIGITS)); _ = events
        for digit := int(0); digit < len(events); digit++ {
            events[digit] = GameKeyEvent_CreateEvent(this, 0, GDGameInputProcessor_DIGITS[digit].Code)
        }
        return events
}


func GDGameInputProcessor_EnqueueDigit(digit int, down bool) bool {
        return GDGameInputProcessor_DIGITS[digit].Enqueue(down)
}


func GDGameInputProcessor_EnqueueControl(down bool) bool {
        return GDGameInputProcessor_CONTROL.Enqueue(down)
}


func GDGameInputProcessor_EnqueueSpace(down bool) bool {
        return GDGameInputProcessor_SPACE.Enqueue(down)
}


func GDGameInputProcessor_EnqueueReturn(down bool) bool {
        return GDGameInputProcessor_RETURN.Enqueue(down)
}


// throws Exception
func (this *GDGameInputProcessor) Process(allbinaryLayerManager IAllBinaryLayerManager, specialAnimation IAnimation) {
        if specialAnimation == SpecialAnimation_GetInstance() {
            return
        }
        var globals IGDSceneGlobals = (func() IGDSpecialAnimation { value := any(specialAnimation); if value == nil { var zero IGDSpecialAnimation; return zero }; return value.(IGDSpecialAnimation) }()).GetGlobals(); _ = globals
        this.ProcessLetters(globals, allbinaryLayerManager)
        GDGameInputProcessor_SPACE.Process(globals, allbinaryLayerManager, this.PhysicalSpace)
        GDGameInputProcessor_CONTROL.Process(globals, allbinaryLayerManager, this.PhysicalControl)
        for digit := int(0); digit < len(GDGameInputProcessor_DIGITS); digit++ {
            GDGameInputProcessor_DIGITS[digit].Process(globals, allbinaryLayerManager, this.DigitEvents[digit])
        }
        var gameKeyEvent *GameKeyEvent; _ = gameKeyEvent
        var size int = this.GameKeyEventList.Size(); _ = size
        for index := int(0); index < size; index++ {
            gameKeyEvent = func() *GameKeyEvent { value := any(this.GameKeyEventList.Get(index)); if value == nil { var zero *GameKeyEvent; return zero }; return value.(*GameKeyEvent) }()
            globals.GDSceneGlobals_().Instructions.Key(gameKeyEvent.GetKey(), true)
            globals.GDSceneGlobals_().InputProcessorArray[gameKeyEvent.GetKey()].ProcessEvent(allbinaryLayerManager, gameKeyEvent)
        }
        var size2 int = this.RemovalGameKeyEventList.Size(); _ = size2
        for index := int(0); index < size2; index++ {
            gameKeyEvent = func() *GameKeyEvent { value := any(this.RemovalGameKeyEventList.Get(index)); if value == nil { var zero *GameKeyEvent; return zero }; return value.(*GameKeyEvent) }()
            globals.GDSceneGlobals_().Instructions.Key(gameKeyEvent.GetKey(), false)
            globals.GDSceneGlobals_().InputProcessorArray[gameKeyEvent.GetKey()].ProcessReleasedEvent(allbinaryLayerManager, gameKeyEvent)
        }
        var keyAsInteger int; _ = keyAsInteger
        var size3 int = this.KeyEventList.Size(); _ = size3
        if size3 > 0 {
            keyAsInteger = func() int { value := any(this.KeyEventList.Get(0)); if value == nil { var zero int; return zero }; return value.(int) }()
            globals.GDSceneGlobals_().AnyKeyProcessorArray[0].Process(allbinaryLayerManager, keyAsInteger)
        }
        for index := int(0); index < size3; index++ {
            keyAsInteger = func() int { value := any(this.KeyEventList.Get(index)); if value == nil { var zero int; return zero }; return value.(int) }()
            globals.GDSceneGlobals_().UnmappedInputProcessorArray[int(keyAsInteger)].Process(allbinaryLayerManager, keyAsInteger)
        }
        var size4 int = this.RemovalKeyEventList.Size(); _ = size4
        for index := int(0); index < size4; index++ {
            keyAsInteger = func() int { value := any(this.RemovalKeyEventList.Get(index)); if value == nil { var zero int; return zero }; return value.(int) }()
            globals.GDSceneGlobals_().UnmappedInputProcessorArray[int(keyAsInteger)].ProcessReleased(allbinaryLayerManager, keyAsInteger)
        }
        this.ProcessInput(allbinaryLayerManager)
}


// throws Exception
func (this *GDGameInputProcessor) ProcessInput(allbinaryLayerManager IAllBinaryLayerManager) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
            this.LogUtil.PutF(commonStrings.EXCEPTION, this, this.GameInputStrings.PROCESS_INPUT)
                }
            }()
            this.PlayerGameInput.Update()
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGameInputProcessor) GetPlayerGameInput() IPlayerGameInput {
        return this.PlayerGameInput
}


func (this *GDGameInputProcessor) GetGameKeyEventList() IBasicArrayList {
        return this.GameKeyEventList
}

// Deliver physical keys to the active scene, one edge per game tick.
type PhysicalKey struct {
    Code int
    Edges *ConcurrentLinkedQueue[bool]
    Bound bool
    Held bool
}


func (this *PhysicalKey) initFields() {
        
        this.Edges = NewConcurrentLinkedQueue[bool]()
        
        
}
    

    func NewPhysicalKey(code int) *PhysicalKey {
        this := &PhysicalKey{}
        this.initFields()
            this.Code = code
        return this
    }
    

    func (this *PhysicalKey) Enqueue(down bool) bool {
            if !this.Bound {
                return false
            }
            this.Edges.Offer(down)
            return true
    }
    

    // throws Exception
    func (this *PhysicalKey) Process(globals IGDSceneGlobals, manager IAllBinaryLayerManager, key *GameKeyEvent) {
            var hasHandler bool = func() bool { _, ok := any(globals.GDSceneGlobals_().InputProcessorArray[this.Code]).(*GDRGameInputProcessor); return ok }(); _ = hasHandler
            if !hasHandler && !globals.GDSceneGlobals_().Instructions.PollsPhysicalKey(this.Code) {
                if this.Bound {
                    this.Bound = false
                    this.Edges.Clear()
                }
                this.Held = false
                return
            }
            this.Bound = true
            var edge bool = Java_CollectionValue[bool](this.Edges.Poll()); _ = edge
            if edge != false {
                this.Held = edge
                globals.GDSceneGlobals_().Instructions.Key(this.Code, this.Held)
                if !this.Held && hasHandler {
                    globals.GDSceneGlobals_().InputProcessorArray[this.Code].ProcessReleasedEvent(manager, key)
                }
            }
            if this.Held && hasHandler {
                globals.GDSceneGlobals_().InputProcessorArray[this.Code].ProcessEvent(manager, key)
            }
    }

