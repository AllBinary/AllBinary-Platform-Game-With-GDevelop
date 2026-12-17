# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGameInputProcessor
extends JObject

const jinterfaces_GDGameInputProcessor = " "
const jclassname_GDGameInputProcessor = "org.allbinary.game.canvas.GDGameInputProcessor"
var logUtil = null
var gameInputStrings_pGDGameInputProcessor = null
var gameKeyEventList_pGDGameInputProcessor = null
var removalGameKeyEventList_pGDGameInputProcessor = null
var keyEventList_pGDGameInputProcessor = null
var removalKeyEventList_pGDGameInputProcessor = null
var playerGameInput_pGDGameInputProcessor = null

func jfields_GDGameInputProcessor():
    self.logUtil = LogUtil.getInstance_0()
    self.gameInputStrings_pGDGameInputProcessor = GameInputStrings.getInstance_0()
    self.gameKeyEventList_pGDGameInputProcessor = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.removalGameKeyEventList_pGDGameInputProcessor = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.keyEventList_pGDGameInputProcessor = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.removalKeyEventList_pGDGameInputProcessor = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.playerGameInput_pGDGameInputProcessor = PlayerInput.new().jinit_PlayerInput_5(self.keyEventList_pGDGameInputProcessor, self.removalKeyEventList_pGDGameInputProcessor, self.gameKeyEventList_pGDGameInputProcessor, self.removalGameKeyEventList_pGDGameInputProcessor, 0)
    return self

func jinit_GDGameInputProcessor_0():
    super.jinit_JObject_0()
    self.jfields_GDGameInputProcessor()
    return self

func process_2(allbinaryLayerManager, specialAnimation):
    if J.jsame(specialAnimation, SpecialAnimation.getInstance_0()):
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var globals = (specialAnimation).getGlobals_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gameKeyEvent = null
    var size = self.gameKeyEventList_pGDGameInputProcessor.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            gameKeyEvent = self.gameKeyEventList_pGDGameInputProcessor.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            globals.inputProcessorArray[gameKeyEvent.getKey_0()].processEvent_2(allbinaryLayerManager, gameKeyEvent)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size2 = self.removalGameKeyEventList_pGDGameInputProcessor.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size2):
            gameKeyEvent = self.removalGameKeyEventList_pGDGameInputProcessor.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            globals.inputProcessorArray[gameKeyEvent.getKey_0()].processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var keyAsInteger = null
    var size3 = self.keyEventList_pGDGameInputProcessor.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (size3 > 0):
        keyAsInteger = self.keyEventList_pGDGameInputProcessor.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        globals.anyKeyProcessorArray[0].process_2(allbinaryLayerManager, keyAsInteger)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size3):
            keyAsInteger = self.keyEventList_pGDGameInputProcessor.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            globals.unmappedInputProcessorArray[J.d_intValue_0(keyAsInteger)].process_2(allbinaryLayerManager, keyAsInteger)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size4 = self.removalKeyEventList_pGDGameInputProcessor.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size4):
            keyAsInteger = self.removalKeyEventList_pGDGameInputProcessor.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            globals.unmappedInputProcessorArray[J.d_intValue_0(keyAsInteger)].processReleased_2(allbinaryLayerManager, keyAsInteger)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    processInput_1(allbinaryLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processInput_1(allbinaryLayerManager):
    while true:
        self.playerGameInput_pGDGameInputProcessor.update_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(commonStrings.EXCEPTION, self, self.gameInputStrings_pGDGameInputProcessor.PROCESS_INPUT)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getPlayerGameInput_0():
    return self.playerGameInput_pGDGameInputProcessor

func getGameKeyEventList_0():
    return self.gameKeyEventList_pGDGameInputProcessor

