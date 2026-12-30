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
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaMonitor import java_monitor, java_wait
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
import threading
from java.lang.JavaRuntimeStatic import lazy_static


class GDGameInputProcessor:
    LETTER_SCENES: WeakHashMap[GDSceneGlobals, ConcurrentLinkedQueue[int]] = None
    NO_LETTERS: ConcurrentLinkedQueue[int] = None
    activeLetters: ConcurrentLinkedQueue[int] = None
    boundLetters: int = 0
    SPACE: PhysicalKey = None
    CONTROL: PhysicalKey = None
    RETURN: PhysicalKey = None
    DIGITS: list[PhysicalKey] = None
    _lock = threading.RLock()
    # Deliver physical keys to the active scene, one edge per game tick.
    class PhysicalKey:

        def _init_fields(self) -> None:
            from java.util.concurrent.ConcurrentLinkedQueue import ConcurrentLinkedQueue
            if "code" not in vars(self): self.code: int = 0
            self.edges: ConcurrentLinkedQueue[bool] = ConcurrentLinkedQueue()
            if "bound" not in vars(self): self.bound: bool = False
            if "held" not in vars(self): self.held: bool = False
        

        def __init__(self, code: int) -> None:
            __class__._init_fields(self)
            self.code = code
        

        def enqueue(self, down: bool) -> bool:
            if not (self.bound):
                return False
            self.edges.offer(down)
            return True
        

        # throws Exception
        def process(self, globals: GDSceneGlobals, manager: AllBinaryLayerManager, key: GameKeyEvent) -> None:
            from org.allbinary.game.input.GDRGameInputProcessor import GDRGameInputProcessor
            from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
            from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
            hasHandler: bool = isinstance(globals.inputProcessorArray[self.code], GDRGameInputProcessor)
            if not (hasHandler) and not (globals.instructions.pollsPhysicalKey(self.code)):
                if self.bound:
                    self.bound = False
                    self.edges.clear()
                self.held = False
                return
            self.bound = True
            edge: bool = self.edges.poll()
            if edge is not None:
                self.held = java_unbox(edge)
                globals.instructions.key(self.code, self.held)
                if not (self.held) and hasHandler:
                    globals.inputProcessorArray[self.code].processReleasedEvent(manager, key)
            if self.held and hasHandler:
                globals.inputProcessorArray[self.code].processEvent(manager, key)

    def _init_fields(self) -> None:
        from org.allbinary.game.input.GameInputStrings import GameInputStrings
        from org.allbinary.game.input.PlayerInput import PlayerInput
        from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.gameInputStrings: GameInputStrings = GameInputStrings.getInstance()
        self.heldLetters: list[bool] = [False] * (26)
        self.currentLetters: ConcurrentLinkedQueue[int] = GDGameInputProcessor.NO_LETTERS
        self.digitEvents: list[GameKeyEvent] = self.createDigitEvents()
        self.physicalSpace: GameKeyEvent = GameKeyEvent.createEvent(self, 0, GDGameInputProcessor.SPACE.code)
        self.physicalControl: GameKeyEvent = GameKeyEvent.createEvent(self, 0, GDGameInputProcessor.CONTROL.code)
        self.gameKeyEventList: BasicArrayList = BasicArrayListD()
        self.removalGameKeyEventList: BasicArrayList = BasicArrayListD()
        self.keyEventList: BasicArrayList = BasicArrayListD()
        self.removalKeyEventList: BasicArrayList = BasicArrayListD()
        self.playerGameInput: PlayerGameInput = PlayerInput(self.keyEventList, self.removalKeyEventList, self.gameKeyEventList, self.removalGameKeyEventList, 0)

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def enqueueBoundLetter(letter: int, down: bool) -> bool:
        if letter < ord('A') or letter > ord('Z') or (GDGameInputProcessor.boundLetters & (((((1) << ((((_jw if (_jw := letter - ord('A')) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) & 31)) + 0x80000000) % 0x100000000 - 0x80000000))) == 0:
            return False
        return GDGameInputProcessor.enqueueLetter(letter, down)
    

    @staticmethod
    def registerLetterInput(scene: GDSceneGlobals) -> None:
        from java.util.concurrent.ConcurrentLinkedQueue import ConcurrentLinkedQueue
        with java_monitor(GDGameInputProcessor.LETTER_SCENES):
            if not (GDGameInputProcessor.LETTER_SCENES.containsKey(scene)):
                GDGameInputProcessor.LETTER_SCENES.put(scene, ConcurrentLinkedQueue())
    

    @staticmethod
    def enqueueLetter(letter: int, down: bool) -> bool:
        from java.util.concurrent.ConcurrentLinkedQueue import ConcurrentLinkedQueue
        events: ConcurrentLinkedQueue[int] = GDGameInputProcessor.activeLetters
        if events is GDGameInputProcessor.NO_LETTERS or letter < ord('A') or letter > ord('Z'):
            return False
        events.offer((letter if down else (_jw if (_jw := -letter) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        return True
    

    # throws Exception
    def processLetters(self, globals: GDSceneGlobals, manager: AllBinaryLayerManager) -> None:
        from java.util.concurrent.ConcurrentLinkedQueue import ConcurrentLinkedQueue
        from org.allbinary.game.input.GDRGameInputProcessor import GDRGameInputProcessor
        from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
        from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
        events: ConcurrentLinkedQueue[int] = None
        polled: int = globals.instructions.polledLetterMask()
        with java_monitor(GDGameInputProcessor.LETTER_SCENES):
            if polled != 0 and not (GDGameInputProcessor.LETTER_SCENES.containsKey(globals)):
                GDGameInputProcessor.registerLetterInput(globals)
            if not (GDGameInputProcessor.LETTER_SCENES.containsKey(globals)):
                key = ord('a')
                while key <= ord('z') and key < len(globals.inputProcessorArray):
                    if isinstance(globals.inputProcessorArray[key], GDRGameInputProcessor):
                        GDGameInputProcessor.registerLetterInput(globals)
                        break
                    key += 1
            events = GDGameInputProcessor.LETTER_SCENES.getOrDefault(globals, GDGameInputProcessor.NO_LETTERS)
        if self.currentLetters is not events:
            for i in range(0, len(self.heldLetters)):
                self.heldLetters[i] = False
            self.currentLetters = events
        GDGameInputProcessor.activeLetters = events
        if events is GDGameInputProcessor.NO_LETTERS:
            GDGameInputProcessor.boundLetters = 0
            return
        edge: int = events.poll()
        if edge is not None:
            letter: int = (edge if edge == -2147483648 else abs(edge))
            globals.instructions.key(letter, edge > 0)
            self.heldLetters[letter - ord('A')] = edge > 0
        bindings: int = polled
        for i in range(0, len(self.heldLetters)):
            code: int = (_jw if (_jw := ord('a') + i) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if code >= len(globals.inputProcessorArray) or not (isinstance(globals.inputProcessorArray[code], GDRGameInputProcessor)):
                continue
            bindings |= ((((1) << ((i) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)
            released: bool = edge is not None and edge == (_jw if (_jw := -(_jw if (_jw := ord('A') + i) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if not (self.heldLetters[i]) and not (released):
                continue
            key: GameKeyEvent = GameKeyEvent.createEvent(self, 0, code)
            if released:
                globals.inputProcessorArray[code].processReleasedEvent(manager, key)
            else:
                globals.inputProcessorArray[code].processEvent(manager, key)
        GDGameInputProcessor.boundLetters = bindings
    

    @staticmethod
    def createDigitKeys() -> list[PhysicalKey]:
        from javax.microedition.lcdui.Canvas import Canvas
        keys: list[PhysicalKey] = [None] * (10)
        keys[0] = GDGameInputProcessor.RETURN
        for digit in range(1, len(keys)):
            keys[digit] = GDGameInputProcessor.PhysicalKey((_jw if (_jw := Canvas.KEY_NUM0 + digit) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        return keys
    

    def createDigitEvents(self) -> list[GameKeyEvent]:
        from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
        events: list[GameKeyEvent] = [None] * (len(GDGameInputProcessor.DIGITS))
        for digit in range(0, len(events)):
            events[digit] = GameKeyEvent.createEvent(self, 0, GDGameInputProcessor.DIGITS[digit].code)
        return events
    

    @staticmethod
    def enqueueDigit(digit: int, down: bool) -> bool:
        return GDGameInputProcessor.DIGITS[digit].enqueue(down)
    

    @staticmethod
    def enqueueControl(down: bool) -> bool:
        return GDGameInputProcessor.CONTROL.enqueue(down)
    

    @staticmethod
    def enqueueSpace(down: bool) -> bool:
        return GDGameInputProcessor.SPACE.enqueue(down)
    

    @staticmethod
    def enqueueReturn(down: bool) -> bool:
        return GDGameInputProcessor.RETURN.enqueue(down)
    

    # throws Exception
    def process(self, allbinaryLayerManager: AllBinaryLayerManager, specialAnimation: Animation) -> None:
        from org.allbinary.animation.Animation import Animation
        from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
        from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
        from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
        if specialAnimation is SpecialAnimation.getInstance():
            return
        globals: GDSceneGlobals = (specialAnimation).getGlobals()
        self.processLetters(globals, allbinaryLayerManager)
        GDGameInputProcessor.SPACE.process(globals, allbinaryLayerManager, self.physicalSpace)
        GDGameInputProcessor.CONTROL.process(globals, allbinaryLayerManager, self.physicalControl)
        for digit in range(0, len(GDGameInputProcessor.DIGITS)):
            GDGameInputProcessor.DIGITS[digit].process(globals, allbinaryLayerManager, self.digitEvents[digit])
        gameKeyEvent: GameKeyEvent = None
        size: int = self.gameKeyEventList.size()
        for index in range(0, size):
            gameKeyEvent = self.gameKeyEventList.get(index)
            globals.instructions.key(gameKeyEvent.getKey(), True)
            globals.inputProcessorArray[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent)
        size2: int = self.removalGameKeyEventList.size()
        for index in range(0, size2):
            gameKeyEvent = self.removalGameKeyEventList.get(index)
            globals.instructions.key(gameKeyEvent.getKey(), False)
            globals.inputProcessorArray[gameKeyEvent.getKey()].processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
        keyAsInteger: int = None
        size3: int = self.keyEventList.size()
        if size3 > 0:
            keyAsInteger = self.keyEventList.get(0)
            globals.anyKeyProcessorArray[0].process(allbinaryLayerManager, keyAsInteger)
        for index in range(0, size3):
            keyAsInteger = self.keyEventList.get(index)
            globals.unmappedInputProcessorArray[int(keyAsInteger)].process(allbinaryLayerManager, keyAsInteger)
        size4: int = self.removalKeyEventList.size()
        for index in range(0, size4):
            keyAsInteger = self.removalKeyEventList.get(index)
            globals.unmappedInputProcessorArray[int(keyAsInteger)].processReleased(allbinaryLayerManager, keyAsInteger)
        self.processInput(allbinaryLayerManager)
    

    # throws Exception
    def processInput(self, allbinaryLayerManager: AllBinaryLayerManager) -> None:
        from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
        from org.allbinary.string.CommonStrings import CommonStrings
        try:
            self.playerGameInput.update()
        except Exception as e:
            commonStrings: CommonStrings = CommonStrings.getInstance()
            self.logUtil.putF(commonStrings.EXCEPTION, self, self.gameInputStrings.PROCESS_INPUT)
    

    def getPlayerGameInput(self) -> PlayerGameInput:
        from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
        return self.playerGameInput
    

    def getGameKeyEventList(self) -> BasicArrayList:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        return self.gameKeyEventList
# from java.util.WeakHashMap import WeakHashMap
# from java.util.concurrent.ConcurrentLinkedQueue import ConcurrentLinkedQueue
# from javax.microedition.lcdui.Canvas import Canvas
# from org.allbinary.animation.Animation import Animation
# from org.allbinary.game.input.GDRGameInputProcessor import GDRGameInputProcessor
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.input.GameInputStrings import GameInputStrings
# from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
# from org.allbinary.game.input.PlayerInput import PlayerInput
# from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
# from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD


def _GDGameInputProcessor_LETTER_SCENES() -> object:
    from java.util.WeakHashMap import WeakHashMap
    from java.util.concurrent.ConcurrentLinkedQueue import ConcurrentLinkedQueue
    return WeakHashMap()

lazy_static(GDGameInputProcessor, "LETTER_SCENES", _GDGameInputProcessor_LETTER_SCENES)

def _GDGameInputProcessor_NO_LETTERS() -> object:
    from java.util.concurrent.ConcurrentLinkedQueue import ConcurrentLinkedQueue
    return ConcurrentLinkedQueue()

lazy_static(GDGameInputProcessor, "NO_LETTERS", _GDGameInputProcessor_NO_LETTERS)

def _GDGameInputProcessor_activeLetters() -> object:
    from java.util.concurrent.ConcurrentLinkedQueue import ConcurrentLinkedQueue
    return GDGameInputProcessor.NO_LETTERS

lazy_static(GDGameInputProcessor, "activeLetters", _GDGameInputProcessor_activeLetters)

def _GDGameInputProcessor_SPACE() -> object:
    return GDGameInputProcessor.PhysicalKey(32)

lazy_static(GDGameInputProcessor, "SPACE", _GDGameInputProcessor_SPACE)

def _GDGameInputProcessor_CONTROL() -> object:
    return GDGameInputProcessor.PhysicalKey(17)

lazy_static(GDGameInputProcessor, "CONTROL", _GDGameInputProcessor_CONTROL)

def _GDGameInputProcessor_RETURN() -> object:
    from javax.microedition.lcdui.Canvas import Canvas
    return GDGameInputProcessor.PhysicalKey(Canvas.KEY_NUM0)

lazy_static(GDGameInputProcessor, "RETURN", _GDGameInputProcessor_RETURN)

def _GDGameInputProcessor_DIGITS() -> object:
    return GDGameInputProcessor.createDigitKeys()

lazy_static(GDGameInputProcessor, "DIGITS", _GDGameInputProcessor_DIGITS)

