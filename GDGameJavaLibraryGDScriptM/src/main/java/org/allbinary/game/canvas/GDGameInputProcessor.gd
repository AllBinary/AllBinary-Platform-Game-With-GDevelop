# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGameInputProcessor
extends JObject

const jinterfaces_GDGameInputProcessor = " "
const jclassname_GDGameInputProcessor = "org.allbinary.game.canvas.GDGameInputProcessor"
var logUtil = null
var gameInputStrings_pGDGameInputProcessor = null
var heldLetters_pGDGameInputProcessor = null
var currentLetters_pGDGameInputProcessor = null
var digitEvents_pGDGameInputProcessor = null
var physicalSpace_pGDGameInputProcessor = null
var physicalControl_pGDGameInputProcessor = null
var gameKeyEventList_pGDGameInputProcessor = null
var removalGameKeyEventList_pGDGameInputProcessor = null
var keyEventList_pGDGameInputProcessor = null
var removalKeyEventList_pGDGameInputProcessor = null
var playerGameInput_pGDGameInputProcessor = null
static var LETTER_SCENES = null
static func jget_LETTER_SCENES():
    jclinit_GDGameInputProcessor()
    return LETTER_SCENES
static func jset_LETTER_SCENES(value):
    jclinit_GDGameInputProcessor()
    LETTER_SCENES = value
    return value
static var NO_LETTERS = null
static func jget_NO_LETTERS():
    jclinit_GDGameInputProcessor()
    return NO_LETTERS
static func jset_NO_LETTERS(value):
    jclinit_GDGameInputProcessor()
    NO_LETTERS = value
    return value
static var activeLetters = null
static func jget_activeLetters():
    jclinit_GDGameInputProcessor()
    return activeLetters
static func jset_activeLetters(value):
    jclinit_GDGameInputProcessor()
    activeLetters = value
    return value
static var boundLetters = 0
static func jget_boundLetters():
    jclinit_GDGameInputProcessor()
    return boundLetters
static func jset_boundLetters(value):
    jclinit_GDGameInputProcessor()
    boundLetters = value
    return value
static var SPACE = null
static func jget_SPACE():
    jclinit_GDGameInputProcessor()
    return SPACE
static func jset_SPACE(value):
    jclinit_GDGameInputProcessor()
    SPACE = value
    return value
static var CONTROL = null
static func jget_CONTROL():
    jclinit_GDGameInputProcessor()
    return CONTROL
static func jset_CONTROL(value):
    jclinit_GDGameInputProcessor()
    CONTROL = value
    return value
static var RETURN = null
static func jget_RETURN():
    jclinit_GDGameInputProcessor()
    return RETURN
static func jset_RETURN(value):
    jclinit_GDGameInputProcessor()
    RETURN = value
    return value
static var DIGITS = null
static func jget_DIGITS():
    jclinit_GDGameInputProcessor()
    return DIGITS
static func jset_DIGITS(value):
    jclinit_GDGameInputProcessor()
    DIGITS = value
    return value

static var jclinitstate_GDGameInputProcessor = false
static func jclinit_GDGameInputProcessor():
    if jclinitstate_GDGameInputProcessor:
        return
    jclinitstate_GDGameInputProcessor = true
    LETTER_SCENES = WeakHashMap.new().jinit_WeakHashMap_0()
    NO_LETTERS = ConcurrentLinkedQueue.new().jinit_ConcurrentLinkedQueue_0()
    activeLetters = GDGameInputProcessor.NO_LETTERS
    SPACE = PhysicalKey.new().jinit_PhysicalKey_1(32)
    CONTROL = PhysicalKey.new().jinit_PhysicalKey_1(17)
    RETURN = PhysicalKey.new().jinit_PhysicalKey_1(Canvas.jget_KEY_NUM0())
    DIGITS = GDGameInputProcessor.createDigitKeys_0()

func jfields_GDGameInputProcessor():
    self.logUtil = LogUtil.getInstance_0()
    self.gameInputStrings_pGDGameInputProcessor = GameInputStrings.getInstance_0()
    self.heldLetters_pGDGameInputProcessor = J.jnewarray(26, false)
    self.currentLetters_pGDGameInputProcessor = GDGameInputProcessor.NO_LETTERS
    self.digitEvents_pGDGameInputProcessor = createDigitEvents_0()
    self.physicalSpace_pGDGameInputProcessor = GameKeyEvent.createEvent_3(self, 0, GDGameInputProcessor.SPACE.code_pPhysicalKey)
    self.physicalControl_pGDGameInputProcessor = GameKeyEvent.createEvent_3(self, 0, GDGameInputProcessor.CONTROL.code_pPhysicalKey)
    self.gameKeyEventList_pGDGameInputProcessor = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.removalGameKeyEventList_pGDGameInputProcessor = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.keyEventList_pGDGameInputProcessor = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.removalKeyEventList_pGDGameInputProcessor = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.playerGameInput_pGDGameInputProcessor = PlayerInput.new().jinit_PlayerInput_5(self.keyEventList_pGDGameInputProcessor, self.removalKeyEventList_pGDGameInputProcessor, self.gameKeyEventList_pGDGameInputProcessor, self.removalGameKeyEventList_pGDGameInputProcessor, 0)
    return self

func jinit_GDGameInputProcessor_0():
    jclinit_GDGameInputProcessor()
    super.jinit_JObject_0()
    self.jfields_GDGameInputProcessor()
    return self

static func enqueueBoundLetter_2(letter, down):
    jclinit_GDGameInputProcessor()
    if (((letter < 65) or (letter > 90)) or (((GDGameInputProcessor.boundLetters & (J.jint(1 << ((J.jint(letter - 65)) & 31))))) == 0)):
        return false
    return GDGameInputProcessor.enqueueLetter_2(letter, down)

static func registerLetterInput_1(scene):
    jclinit_GDGameInputProcessor()
    if true:
        var jguardN114306 = JMonitor.acquire(GDGameInputProcessor.LETTER_SCENES)
        if ((not GDGameInputProcessor.LETTER_SCENES.containsKey_1(scene))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN114398 = ConcurrentLinkedQueue.new().jinit_ConcurrentLinkedQueue_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            GDGameInputProcessor.LETTER_SCENES.put_2(scene, jcN114398)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        jguardN114306.release()
    if jexc_pending[0] and JThrowable.pending != null: return

static func enqueueLetter_2(letter, down):
    jclinit_GDGameInputProcessor()
    var events = GDGameInputProcessor.activeLetters
    if ((J.jsame(events, GDGameInputProcessor.NO_LETTERS) or (letter < 65)) or (letter > 90)):
        return false
    events.offer_1((letter if down else J.jint(-letter)))
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func processLetters_2(globals, manager):
    var events = null
    var polled = globals.instructions.polledLetterMask_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var jguardN114989 = JMonitor.acquire(GDGameInputProcessor.LETTER_SCENES)
        if (((polled != 0) and (not GDGameInputProcessor.LETTER_SCENES.containsKey_1(globals)))) and not (jexc_pending[0] and JThrowable.pending != null):
            GDGameInputProcessor.registerLetterInput_1(globals)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not GDGameInputProcessor.LETTER_SCENES.containsKey_1(globals))) and not (jexc_pending[0] and JThrowable.pending != null):
            if true:
                var key = 97
                while (((key <= 122) and (key < J.jlen(globals.inputProcessorArray)))):
                    if J.jinstanceof(globals.inputProcessorArray[key], "GDRGameInputProcessor"):
                        GDGameInputProcessor.registerLetterInput_1(globals)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        break
                    if jexc_pending[0] and JThrowable.pending != null: return
                    key = J.jint(key + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        events = GDGameInputProcessor.LETTER_SCENES.getOrDefault_2(globals, GDGameInputProcessor.NO_LETTERS)
        if jexc_pending[0] and JThrowable.pending != null: return
        jguardN114989.release()
    if jexc_pending[0] and JThrowable.pending != null: return
    if not J.jsame(self.currentLetters_pGDGameInputProcessor, events):
        if true:
            var i = 0
            while ((i < J.jlen(self.heldLetters_pGDGameInputProcessor))):
                self.heldLetters_pGDGameInputProcessor[i] = false
                i = J.jint(i + 1)
        self.currentLetters_pGDGameInputProcessor = events
    GDGameInputProcessor.activeLetters = events
    if J.jsame(events, GDGameInputProcessor.NO_LETTERS):
        GDGameInputProcessor.boundLetters = 0
        return
    var edge = events.poll_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (edge != null):
        var letter = Math.abs_1(edge)
        if jexc_pending[0] and JThrowable.pending != null: return
        globals.instructions.key_2(letter, (edge > 0))
        if jexc_pending[0] and JThrowable.pending != null: return
        self.heldLetters_pGDGameInputProcessor[J.jint(letter - 65)] = (edge > 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    var bindings = polled
    if true:
        var i = 0
        var jfor2 = true
        while true:
            if jfor2:
                jfor2 = false
            else:
                i = J.jint(i + 1)
            if not (((i < J.jlen(self.heldLetters_pGDGameInputProcessor)))): break
            var code = J.jint(97 + i)
            if ((code >= J.jlen(globals.inputProcessorArray)) or (not (J.jinstanceof(globals.inputProcessorArray[code], "GDRGameInputProcessor")))):
                continue
            bindings = (bindings | J.jint(1 << (i & 31)))
            var released = ((edge != null) and (edge == J.jint(-(J.jint(65 + i)))))
            if ((not self.heldLetters_pGDGameInputProcessor[i]) and (not released)):
                continue
            var key = GameKeyEvent.createEvent_3(self, 0, code)
            if jexc_pending[0] and JThrowable.pending != null: return
            if released:
                globals.inputProcessorArray[code].processReleasedEvent_2(manager, key)
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                globals.inputProcessorArray[code].processEvent_2(manager, key)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    GDGameInputProcessor.boundLetters = bindings

static func createDigitKeys_0():
    jclinit_GDGameInputProcessor()
    var keys = J.jnewarray(10, null)
    keys[0] = GDGameInputProcessor.RETURN
    if true:
        var digit = 1
        while ((digit < J.jlen(keys))):
            var jcN118310 = PhysicalKey.new().jinit_PhysicalKey_1((((int(Canvas.jget_KEY_NUM0() + digit) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            keys[digit] = jcN118310
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            digit = J.jint(digit + 1)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return keys

func createDigitEvents_0():
    var events = J.jnewarray(J.jlen(GDGameInputProcessor.DIGITS), null)
    if true:
        var digit = 0
        while ((digit < J.jlen(events))):
            var jcN118598 = GameKeyEvent.createEvent_3(self, 0, GDGameInputProcessor.DIGITS[digit].code_pPhysicalKey)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            events[digit] = jcN118598
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            digit = J.jint(digit + 1)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return events

static func enqueueDigit_2(digit, down):
    jclinit_GDGameInputProcessor()
    return GDGameInputProcessor.DIGITS[digit].enqueue_1(down)

static func enqueueControl_1(down):
    jclinit_GDGameInputProcessor()
    return GDGameInputProcessor.CONTROL.enqueue_1(down)

static func enqueueSpace_1(down):
    jclinit_GDGameInputProcessor()
    return GDGameInputProcessor.SPACE.enqueue_1(down)

static func enqueueReturn_1(down):
    jclinit_GDGameInputProcessor()
    return GDGameInputProcessor.RETURN.enqueue_1(down)

func process_2(allbinaryLayerManager, specialAnimation):
    if (J.jsame(specialAnimation, SpecialAnimation.getInstance_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var globals = (specialAnimation).getGlobals_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    processLetters_2(globals, allbinaryLayerManager)
    if jexc_pending[0] and JThrowable.pending != null: return
    GDGameInputProcessor.SPACE.process_3(globals, allbinaryLayerManager, self.physicalSpace_pGDGameInputProcessor)
    if jexc_pending[0] and JThrowable.pending != null: return
    GDGameInputProcessor.CONTROL.process_3(globals, allbinaryLayerManager, self.physicalControl_pGDGameInputProcessor)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var digit = 0
        while ((digit < J.jlen(GDGameInputProcessor.DIGITS))):
            GDGameInputProcessor.DIGITS[digit].process_3(globals, allbinaryLayerManager, self.digitEvents_pGDGameInputProcessor[digit])
            if jexc_pending[0] and JThrowable.pending != null: return
            digit = J.jint(digit + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var gameKeyEvent = null
    var size = self.gameKeyEventList_pGDGameInputProcessor.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < size)):
            gameKeyEvent = self.gameKeyEventList_pGDGameInputProcessor.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN120233 = globals.instructions
            var jcN120251 = gameKeyEvent.getKey_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN120233.key_2(jcN120251, true)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN120291 = gameKeyEvent.getKey_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            globals.inputProcessorArray[jcN120291].processEvent_2(allbinaryLayerManager, gameKeyEvent)
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var size2 = self.removalGameKeyEventList_pGDGameInputProcessor.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < size2)):
            gameKeyEvent = self.removalGameKeyEventList_pGDGameInputProcessor.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN120541 = globals.instructions
            var jcN120559 = gameKeyEvent.getKey_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN120541.key_2(jcN120559, false)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN120599 = gameKeyEvent.getKey_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            globals.inputProcessorArray[jcN120599].processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent)
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var keyAsInteger = null
    var size3 = self.keyEventList_pGDGameInputProcessor.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (size3 > 0):
        keyAsInteger = self.keyEventList_pGDGameInputProcessor.get_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return
        globals.anyKeyProcessorArray[0].process_2(allbinaryLayerManager, keyAsInteger)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < size3)):
            keyAsInteger = self.keyEventList_pGDGameInputProcessor.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN121017 = J.d_intValue_0(keyAsInteger)
            if jexc_pending[0] and JThrowable.pending != null: return
            globals.unmappedInputProcessorArray[jcN121017].process_2(allbinaryLayerManager, keyAsInteger)
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var size4 = self.removalKeyEventList_pGDGameInputProcessor.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < size4)):
            keyAsInteger = self.removalKeyEventList_pGDGameInputProcessor.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN121274 = J.d_intValue_0(keyAsInteger)
            if jexc_pending[0] and JThrowable.pending != null: return
            globals.unmappedInputProcessorArray[jcN121274].processReleased_2(allbinaryLayerManager, keyAsInteger)
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    processInput_1(allbinaryLayerManager)
    if jexc_pending[0] and JThrowable.pending != null: return

func processInput_1(allbinaryLayerManager):
    while true:
        self.playerGameInput_pGDGameInputProcessor.update_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.logUtil.putF_3(commonStrings.EXCEPTION, self, self.gameInputStrings_pGDGameInputProcessor.PROCESS_INPUT)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func getPlayerGameInput_0():
    return self.playerGameInput_pGDGameInputProcessor

func getGameKeyEventList_0():
    return self.gameKeyEventList_pGDGameInputProcessor
class PhysicalKey extends JObject:
    const jinterfaces_PhysicalKey = " "
    const jclassname_PhysicalKey = "org.allbinary.game.canvas.PhysicalKey"
    var code_pPhysicalKey = 0
    var edges_pPhysicalKey = null
    var bound_pPhysicalKey = false
    var held_pPhysicalKey = false
    
    func jfields_PhysicalKey():
        self.edges_pPhysicalKey = ConcurrentLinkedQueue.new().jinit_ConcurrentLinkedQueue_0()
        return self
    
    func jinit_PhysicalKey_1(code):
        super.jinit_JObject_0()
        self.jfields_PhysicalKey()
        self.code_pPhysicalKey = code
        return self
    
    func enqueue_1(down):
        if (not self.bound_pPhysicalKey):
            return false
        self.edges_pPhysicalKey.offer_1(down)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    
    func process_3(globals, manager, key):
        var hasHandler = J.jinstanceof(globals.inputProcessorArray[self.code_pPhysicalKey], "GDRGameInputProcessor")
        if (((not hasHandler) and (not globals.instructions.pollsPhysicalKey_1(self.code_pPhysicalKey)))) and not (jexc_pending[0] and JThrowable.pending != null):
            if self.bound_pPhysicalKey:
                self.bound_pPhysicalKey = false
                self.edges_pPhysicalKey.clear_0()
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            self.held_pPhysicalKey = false
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        self.bound_pPhysicalKey = true
        var edge = self.edges_pPhysicalKey.poll_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if (edge != null):
            self.held_pPhysicalKey = edge
            globals.instructions.key_2(self.code_pPhysicalKey, self.held_pPhysicalKey)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((not self.held_pPhysicalKey) and hasHandler):
                globals.inputProcessorArray[self.code_pPhysicalKey].processReleasedEvent_2(manager, key)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if (self.held_pPhysicalKey and hasHandler):
            globals.inputProcessorArray[self.code_pPhysicalKey].processEvent_2(manager, key)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return

