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

var GDGameInputProcessor_LETTER_SCENES *JavaTypedMap[IGDSceneGlobals, *ConcurrentLinkedQueue[int]] 
var GDGameInputProcessor_NO_LETTERS *ConcurrentLinkedQueue[int] 
var GDGameInputProcessor_ActiveLetters *ConcurrentLinkedQueue[int] 
var GDGameInputProcessor_BoundLetters int
var GDGameInputProcessor_SPACE *PhysicalKey 
var GDGameInputProcessor_CONTROL *PhysicalKey 
var GDGameInputProcessor_RETURN *PhysicalKey 
var GDGameInputProcessor_DIGITS []*PhysicalKey 

func (this *GDGameInputProcessor) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.GameInputStrings = GameInputStrings_GetInstance()
    this.HeldLetters = make([]bool, 26)
    this.CurrentLetters = (*GDGameInputProcessor_NO_LETTERS_Access())
    this.DigitEvents = this.CreateDigitEvents()
    this.PhysicalSpace = GameKeyEvent_CreateEvent(this, 0, (*GDGameInputProcessor_SPACE_Access()).Code)
    this.PhysicalControl = GameKeyEvent_CreateEvent(this, 0, (*GDGameInputProcessor_CONTROL_Access()).Code)
    this.GameKeyEventList = NewBasicArrayListD()
    this.RemovalGameKeyEventList = NewBasicArrayListD()
    this.KeyEventList = NewBasicArrayListD()
    this.RemovalKeyEventList = NewBasicArrayListD()
    this.PlayerGameInput = NewPlayerInput(this.KeyEventList, this.RemovalKeyEventList, this.GameKeyEventList, this.RemovalGameKeyEventList, 0)
}

func NewGDGameInputProcessor() *GDGameInputProcessor {
javaObject := new(GDGameInputProcessor)
 return JavaInit_NewGDGameInputProcessor(javaObject, javaObject) }
func JavaInit_NewGDGameInputProcessor(this *GDGameInputProcessor, javaSelf any) *GDGameInputProcessor {
GDGameInputProcessor_EnsureInitialized()

    
    this.initFields()
    return this
}


func GDGameInputProcessor_EnqueueBoundLetter(letter int, down bool) bool {
GDGameInputProcessor_EnsureInitialized()

        if letter < 'A' || letter > 'Z' || (GDGameInputProcessor_BoundLetters & (int(1) << (letter - int('A')))) == 0 {
            return false
        }
        return GDGameInputProcessor_EnqueueLetter(letter, down)
}


func GDGameInputProcessor_RegisterLetterInput(scene IGDSceneGlobals) {
scene = JavaDesktopDynamic(scene)

GDGameInputProcessor_EnsureInitialized()

        { // synchronized (GDGameInputProcessor_LETTER_SCENES)
            if !(*GDGameInputProcessor_LETTER_SCENES_Access()).ContainsKey(scene) {
                (*GDGameInputProcessor_LETTER_SCENES_Access()).Put(scene, NewConcurrentLinkedQueue[int]())
            }
        }
}


func GDGameInputProcessor_EnqueueLetter(letter int, down bool) bool {
GDGameInputProcessor_EnsureInitialized()

        var events *ConcurrentLinkedQueue[int] = (*GDGameInputProcessor_ActiveLetters_Access()); _ = events
        if Java_SameArray(events, (*GDGameInputProcessor_NO_LETTERS_Access())) || letter < 'A' || letter > 'Z' {
            return false
        }
        events.Offer(func() int { if down { return letter }; return -letter }())
        return true
}


// throws Exception
func (this *GDGameInputProcessor) ProcessLetters(globals IGDSceneGlobals, manager IAllBinaryLayerManager) {
manager = JavaDesktopDynamic(manager)

globals = JavaDesktopDynamic(globals)

        var events *ConcurrentLinkedQueue[int]; _ = events
        var polled int = globals.GDSceneGlobals_().Instructions.PolledLetterMask(); _ = polled
        { // synchronized (GDGameInputProcessor_LETTER_SCENES)
            if polled != 0 && !(*GDGameInputProcessor_LETTER_SCENES_Access()).ContainsKey(globals) {
                GDGameInputProcessor_RegisterLetterInput(globals)
            }
            if !(*GDGameInputProcessor_LETTER_SCENES_Access()).ContainsKey(globals) {
                for key := int(int('a')); key <= 'z' && key < len(globals.GDSceneGlobals_().InputProcessorArray); key++ {
                    if func() bool { _, ok := any(globals.GDSceneGlobals_().InputProcessorArray[key]).(*GDRGameInputProcessor); return ok }() {
                        GDGameInputProcessor_RegisterLetterInput(globals)
                        break
                    }
                }
            }
            events = (*GDGameInputProcessor_LETTER_SCENES_Access()).GetOrDefault(globals, (*GDGameInputProcessor_NO_LETTERS_Access()))
        }
        if !Java_SameArray(this.CurrentLetters, events) {
            for i := int(0); i < len(this.HeldLetters); i++ {
                this.HeldLetters[i] = false
            }
            this.CurrentLetters = events
        }
        (*GDGameInputProcessor_ActiveLetters_Access()) = events
        if Java_SameArray(events, (*GDGameInputProcessor_NO_LETTERS_Access())) {
            GDGameInputProcessor_BoundLetters = 0
            return
        }
        var edge int = Java_CollectionValue[int](events.Poll()); _ = edge
        if edge != 0 {
            var letter int = max(edge, -(edge)); _ = letter
            globals.GDSceneGlobals_().Instructions.Key(letter, edge > 0)
            this.HeldLetters[letter - int('A')] = edge > 0
        }
        var bindings int = polled; _ = bindings
        for i := int(0); i < len(this.HeldLetters); i++ {
            var code int = int('a') + i; _ = code
            if code >= len(globals.GDSceneGlobals_().InputProcessorArray) || !(func() bool { _, ok := any(globals.GDSceneGlobals_().InputProcessorArray[code]).(*GDRGameInputProcessor); return ok }()) {
                continue
            }
            bindings |= int(1) << i
            var released bool = edge != 0 && edge == -(int('A') + i); _ = released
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
GDGameInputProcessor_EnsureInitialized()

        var keys []*PhysicalKey = make([]*PhysicalKey, 10); _ = keys
        keys[0] = (*GDGameInputProcessor_RETURN_Access())
        for digit := int(1); digit < len(keys); digit++ {
            keys[digit] = NewPhysicalKey(Canvas_KEY_NUM0 + digit)
        }
        return keys
}


func (this *GDGameInputProcessor) CreateDigitEvents() []*GameKeyEvent {
        var events []*GameKeyEvent = make([]*GameKeyEvent, len((*GDGameInputProcessor_DIGITS_Access()))); _ = events
        for digit := int(0); digit < len(events); digit++ {
            events[digit] = GameKeyEvent_CreateEvent(this, 0, (*GDGameInputProcessor_DIGITS_Access())[digit].Code)
        }
        return events
}


func GDGameInputProcessor_EnqueueDigit(digit int, down bool) bool {
GDGameInputProcessor_EnsureInitialized()

        return (*GDGameInputProcessor_DIGITS_Access())[digit].Enqueue(down)
}


func GDGameInputProcessor_EnqueueControl(down bool) bool {
GDGameInputProcessor_EnsureInitialized()

        return (*GDGameInputProcessor_CONTROL_Access()).Enqueue(down)
}


func GDGameInputProcessor_EnqueueSpace(down bool) bool {
GDGameInputProcessor_EnsureInitialized()

        return (*GDGameInputProcessor_SPACE_Access()).Enqueue(down)
}


func GDGameInputProcessor_EnqueueReturn(down bool) bool {
GDGameInputProcessor_EnsureInitialized()

        return (*GDGameInputProcessor_RETURN_Access()).Enqueue(down)
}


// throws Exception
func (this *GDGameInputProcessor) Process(allbinaryLayerManager IAllBinaryLayerManager, specialAnimation IAnimation) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

specialAnimation = JavaDesktopDynamic(specialAnimation)

        if specialAnimation == SpecialAnimation_GetInstance() {
            return
        }
        var globals IGDSceneGlobals = (func() IGDSpecialAnimation { value := any(specialAnimation); if value == nil { var zero IGDSpecialAnimation; return zero }; return value.(IGDSpecialAnimation) }()).GetGlobals(); _ = globals
        this.ProcessLetters(globals, allbinaryLayerManager)
        (*GDGameInputProcessor_SPACE_Access()).Process(globals, allbinaryLayerManager, this.PhysicalSpace)
        (*GDGameInputProcessor_CONTROL_Access()).Process(globals, allbinaryLayerManager, this.PhysicalControl)
        for digit := int(0); digit < len((*GDGameInputProcessor_DIGITS_Access())); digit++ {
            (*GDGameInputProcessor_DIGITS_Access())[digit].Process(globals, allbinaryLayerManager, this.DigitEvents[digit])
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
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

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
javaObject := new(PhysicalKey)
 return JavaInit_NewPhysicalKey(javaObject, javaObject, code) }
func JavaInit_NewPhysicalKey(this *PhysicalKey, javaSelf any, code int) *PhysicalKey {
        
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
manager = JavaDesktopDynamic(manager)

globals = JavaDesktopDynamic(globals)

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


var GDGameInputProcessor_classInit JavaClassInit
func GDGameInputProcessor_EnsureInitialized() {
GDGameInputProcessor_classInit.Ensure(func() {
GDGameInputProcessor_LETTER_SCENES = NewJavaTypedMap[IGDSceneGlobals, *ConcurrentLinkedQueue[int]]()
GDGameInputProcessor_NO_LETTERS = NewConcurrentLinkedQueue[int]()
GDGameInputProcessor_ActiveLetters = (*GDGameInputProcessor_NO_LETTERS_Access())
GDGameInputProcessor_SPACE = NewPhysicalKey(32)
GDGameInputProcessor_CONTROL = NewPhysicalKey(17)
GDGameInputProcessor_RETURN = NewPhysicalKey(Canvas_KEY_NUM0)
GDGameInputProcessor_DIGITS = GDGameInputProcessor_CreateDigitKeys()
})
}
func GDGameInputProcessor_LETTER_SCENES_Access() **JavaTypedMap[IGDSceneGlobals, *ConcurrentLinkedQueue[int]] { GDGameInputProcessor_EnsureInitialized(); return &GDGameInputProcessor_LETTER_SCENES }
func GDGameInputProcessor_NO_LETTERS_Access() **ConcurrentLinkedQueue[int] { GDGameInputProcessor_EnsureInitialized(); return &GDGameInputProcessor_NO_LETTERS }
func GDGameInputProcessor_ActiveLetters_Access() **ConcurrentLinkedQueue[int] { GDGameInputProcessor_EnsureInitialized(); return &GDGameInputProcessor_ActiveLetters }
func GDGameInputProcessor_SPACE_Access() **PhysicalKey { GDGameInputProcessor_EnsureInitialized(); return &GDGameInputProcessor_SPACE }
func GDGameInputProcessor_CONTROL_Access() **PhysicalKey { GDGameInputProcessor_EnsureInitialized(); return &GDGameInputProcessor_CONTROL }
func GDGameInputProcessor_RETURN_Access() **PhysicalKey { GDGameInputProcessor_EnsureInitialized(); return &GDGameInputProcessor_RETURN }
func GDGameInputProcessor_DIGITS_Access() *[]*PhysicalKey { GDGameInputProcessor_EnsureInitialized(); return &GDGameInputProcessor_DIGITS }
