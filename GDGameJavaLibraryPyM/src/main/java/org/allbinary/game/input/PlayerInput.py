# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.input

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
import threading
from java.lang.JavaRuntimeStatic import java_bases
from org.allbinary.game.input.event.DownKeyEventListenerInterface import DownKeyEventListenerInterface
from org.allbinary.game.input.event.UpKeyEventListenerInterface import UpKeyEventListenerInterface
from org.allbinary.game.input.PlayerGameInput import PlayerGameInput


@java_inherited_overloads
class PlayerInput(*java_bases(PlayerGameInput, DownKeyEventListenerInterface, UpKeyEventListenerInterface)):
    _lock = threading.RLock()
    def _java_defaults(self):
        vars(self).setdefault("keyEventList", None)
        vars(self).setdefault("removalKeyEventList", None)

    def _init_fields(self) -> None:
        if "keyEventList" not in vars(self): self.keyEventList: BasicArrayList = None
        if "removalKeyEventList" not in vars(self): self.removalKeyEventList: BasicArrayList = None
    

    def __init__(self, keyEventList: BasicArrayList, removalKeyEventList: BasicArrayList, gameKeyEventList: BasicArrayList, removalGameKeyEventList: BasicArrayList, playerInputId: int) -> None:
        __class__._java_defaults(self)
        from org.allbinary.util.BasicArrayList import BasicArrayList
        super().__init__(gameKeyEventList, removalGameKeyEventList, playerInputId)
        __class__._init_fields(self)
        self.keyEventList = keyEventList
        self.removalKeyEventList = removalKeyEventList
    

    def onDownKey(self, keyInteger: int) -> None:
        with self._lock:
            return __class__.__dict__["_onDownKey_unlocked"].__get__(self, __class__)(keyInteger)

    def _onDownKey_unlocked(self, keyInteger: int) -> None:
        if int(keyInteger) > 0:
            self.addKey(keyInteger)
        else:
            pass
    

    def onUpKeyEvent(self, keyInteger: int) -> None:
        with self._lock:
            return __class__.__dict__["_onUpKeyEvent_unlocked"].__get__(self, __class__)(keyInteger)

    def _onUpKeyEvent_unlocked(self, keyInteger: int) -> None:
        if int(keyInteger) > 0:
            self.addKeyForRemoval(keyInteger)
        else:
            pass
    

    def addKey(self, keyInteger: int) -> None:
        with self._lock:
            return __class__.__dict__["_addKey_unlocked"].__get__(self, __class__)(keyInteger)

    def _addKey_unlocked(self, keyInteger: int) -> None:
        if self.isRemoveDuplicateKeyPresses and self.keyEventList.contains(keyInteger):
            return
        if keyInteger is not None:
            self.keyEventList.add(keyInteger)
        else:
            self.logUtil.putF("Danger Passed Null KeyEvent", self, self.commonStrings.ADD)
    

    def addKeyForRemoval(self, keyInteger: int) -> None:
        with self._lock:
            return __class__.__dict__["_addKeyForRemoval_unlocked"].__get__(self, __class__)(keyInteger)

    def _addKeyForRemoval_unlocked(self, keyInteger: int) -> None:
        self.removalKeyEventList.add(keyInteger)
    

    def isKeyForRemoval(self, keyInteger: int) -> bool:
        with self._lock:
            return __class__.__dict__["_isKeyForRemoval_unlocked"].__get__(self, __class__)(keyInteger)

    def _isKeyForRemoval_unlocked(self, keyInteger: int) -> bool:
        return self.removalKeyEventList.contains(keyInteger)
    

    def clear(self) -> None:
        with self._lock:
            return __class__.__dict__["_clear_unlocked"].__get__(self, __class__)()

    def _clear_unlocked(self) -> None:
        java_super_call(super(), "clear")
        self.keyEventList.clear()
    

    def removeNonAIInputGameKeyEvents(self) -> None:
        with self._lock:
            return __class__.__dict__["_removeNonAIInputGameKeyEvents_unlocked"].__get__(self, __class__)()

    def _removeNonAIInputGameKeyEvents_unlocked(self) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        java_super_call(super(), "removeNonAIInputGameKeyEvents")
        list_: BasicArrayList = self.keyEventList
        index = list_.size()
        while (index := index - 1 if index > -1073741823 else (index - 1 if index != -2147483648 else 2147483647)) >= 0:
            list_.removeAt(index)
    

    def update(self) -> None:
        with self._lock:
            return __class__.__dict__["_update_unlocked"].__get__(self, __class__)()

    def _update_unlocked(self) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        java_super_call(super(), "update")
        removeList: BasicArrayList = self.removalKeyEventList
        list_: BasicArrayList = self.keyEventList
        size: int = removeList.size()
        for index in range(0, size):
            anyType: object = removeList.objectArray[index]
            index2 = list_.size()
            while (index2 := index2 - 1 if index2 > -1073741823 else (index2 - 1 if index2 != -2147483648 else 2147483647)) >= 0:
                if list_.objectArray[index2] is anyType:
                    list_.removeAt(index2)
        removeList.clear()
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList


