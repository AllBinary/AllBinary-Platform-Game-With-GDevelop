# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name PlayerInput
extends PlayerGameInput

const jinterfaces_PlayerInput = " DownKeyEventListenerInterface UpKeyEventListenerInterface "
const jclassname_PlayerInput = "org.allbinary.game.input.PlayerInput"
var keyEventList_pPlayerInput = null
var removalKeyEventList_pPlayerInput = null

func jfields_PlayerInput():
    return self

func jinit_PlayerInput_5(keyEventList, removalKeyEventList, gameKeyEventList, removalGameKeyEventList, playerInputId):
    super.jinit_PlayerGameInput_3(gameKeyEventList, removalGameKeyEventList, playerInputId)
    self.jfields_PlayerInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.keyEventList_pPlayerInput = keyEventList
    self.removalKeyEventList_pPlayerInput = removalKeyEventList
    return self

func onDownKey_1(keyInteger):
    if (J.d_intValue_0(keyInteger) > 0):
        addKey_1(keyInteger)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

func onUpKeyEvent_1(keyInteger):
    if (J.d_intValue_0(keyInteger) > 0):
        addKeyForRemoval_1(keyInteger)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

func addKey_1(keyInteger):
    if (self.isRemoveDuplicateKeyPresses and self.keyEventList_pPlayerInput.contains_1(keyInteger)):
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (keyInteger != null):
        self.keyEventList_pPlayerInput.add_1(keyInteger)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.logUtil.putF_3("Danger Passed Null KeyEvent", self, self.commonStrings.ADD)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func addKeyForRemoval_1(keyInteger):
    self.removalKeyEventList_pPlayerInput.add_1(keyInteger)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isKeyForRemoval_1(keyInteger):
    return self.removalKeyEventList_pPlayerInput.contains_1(keyInteger)

func clear_0():
    super.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyEventList_pPlayerInput.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeNonAIInputGameKeyEvents_0():
    super.removeNonAIInputGameKeyEvents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var list = self.keyEventList_pPlayerInput
    if true:
        var index = list.size_0()
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp1 = index
            if not ((jtemp1 >= 0)): break
            list.removeAt_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    super.update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var removeList = self.removalKeyEventList_pPlayerInput
    var list = self.keyEventList_pPlayerInput
    var size = removeList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var anyType = removeList.objectArray[index]
            if true:
                var index2 = list.size_0()
                var jfor2 = true
                while true:
                    if jfor2:
                        jfor2 = false
                    else:
                        pass
                    index2 = J.jint(index2 - 1)
                    var jtemp2 = index2
                    if not ((jtemp2 >= 0)): break
                    if J.jsame(list.objectArray[index2], anyType):
                        list.removeAt_1(index2)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    removeList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

