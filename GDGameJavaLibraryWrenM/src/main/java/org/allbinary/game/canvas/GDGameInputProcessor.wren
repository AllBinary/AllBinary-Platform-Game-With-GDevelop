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
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class GDGameInputProcessor is JObject {
  javaClassName { "org.allbinary.game.canvas.GDGameInputProcessor" }

    static LETTER_SCENES {
    if (__LETTER_SCENES_set == null) {
      __LETTER_SCENES_set = true
      __LETTER_SCENES = WeakHashMap.new()
    }
    return __LETTER_SCENES
  }
  static LETTER_SCENES=(value) {
    __LETTER_SCENES_set = true
    __LETTER_SCENES = value
  }
    static NO_LETTERS {
    if (__NO_LETTERS_set == null) {
      __NO_LETTERS_set = true
      __NO_LETTERS = ConcurrentLinkedQueue.new()
    }
    return __NO_LETTERS
  }
  static NO_LETTERS=(value) {
    __NO_LETTERS_set = true
    __NO_LETTERS = value
  }
    static activeLetters {
    if (__activeLetters_set == null) {
      __activeLetters_set = true
      __activeLetters = GDGameInputProcessor.NO_LETTERS
    }
    return __activeLetters
  }
  static activeLetters=(value) {
    __activeLetters_set = true
    __activeLetters = value
  }
    static boundLetters {
    if (__boundLetters_set == null) {
      __boundLetters_set = true
      __boundLetters = 0
    }
    return __boundLetters
  }
  static boundLetters=(value) {
    __boundLetters_set = true
    __boundLetters = value
  }
    static SPACE {
    if (__SPACE_set == null) {
      __SPACE_set = true
      __SPACE = GDGameInputProcessor_PhysicalKey.new(32)
    }
    return __SPACE
  }
  static SPACE=(value) {
    __SPACE_set = true
    __SPACE = value
  }
    static CONTROL {
    if (__CONTROL_set == null) {
      __CONTROL_set = true
      __CONTROL = GDGameInputProcessor_PhysicalKey.new(17)
    }
    return __CONTROL
  }
  static CONTROL=(value) {
    __CONTROL_set = true
    __CONTROL = value
  }
    static RETURN {
    if (__RETURN_set == null) {
      __RETURN_set = true
      __RETURN = GDGameInputProcessor_PhysicalKey.new(Canvas.KEY_NUM0)
    }
    return __RETURN
  }
  static RETURN=(value) {
    __RETURN_set = true
    __RETURN = value
  }
    static DIGITS {
    if (__DIGITS_set == null) {
      __DIGITS_set = true
      __DIGITS = GDGameInputProcessor.createDigitKeys()
    }
    return __DIGITS
  }
  static DIGITS=(value) {
    __DIGITS_set = true
    __DIGITS = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  gameInputStrings { _gameInputStrings }
  gameInputStrings=(value) { _gameInputStrings = value }
  heldLetters { _heldLetters }
  heldLetters=(value) { _heldLetters = value }
  currentLetters { _currentLetters }
  currentLetters=(value) { _currentLetters = value }
  digitEvents { _digitEvents }
  digitEvents=(value) { _digitEvents = value }
  physicalSpace { _physicalSpace }
  physicalSpace=(value) { _physicalSpace = value }
  physicalControl { _physicalControl }
  physicalControl=(value) { _physicalControl = value }
  gameKeyEventList { _gameKeyEventList }
  gameKeyEventList=(value) { _gameKeyEventList = value }
  removalGameKeyEventList { _removalGameKeyEventList }
  removalGameKeyEventList=(value) { _removalGameKeyEventList = value }
  keyEventList { _keyEventList }
  keyEventList=(value) { _keyEventList = value }
  removalKeyEventList { _removalKeyEventList }
  removalKeyEventList=(value) { _removalKeyEventList = value }
  playerGameInput { _playerGameInput }
  playerGameInput=(value) { _playerGameInput = value }

  initZeroes_GDGameInputProcessor() {
    _logUtil = null
    _gameInputStrings = null
    _heldLetters = null
    _currentLetters = null
    _digitEvents = null
    _physicalSpace = null
    _physicalControl = null
    _gameKeyEventList = null
    _removalGameKeyEventList = null
    _keyEventList = null
    _removalKeyEventList = null
    _playerGameInput = null
  }
  initFields_GDGameInputProcessor() {
        _logUtil = LogUtil.getInstance()
        _gameInputStrings = GameInputStrings.getInstance()
        _heldLetters = List.filled(26, false)
        _currentLetters = GDGameInputProcessor.NO_LETTERS
        _digitEvents = this.createDigitEvents()
        _physicalSpace = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.SPACE.code)
        _physicalControl = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.CONTROL.code)
        _gameKeyEventList = BasicArrayListD.new()
        _removalGameKeyEventList = BasicArrayListD.new()
        _keyEventList = BasicArrayListD.new()
        _removalKeyEventList = BasicArrayListD.new()
        _playerGameInput = PlayerInput.new(_keyEventList, _removalKeyEventList, _gameKeyEventList, _removalGameKeyEventList, 0)
  }

  construct new() {
    initZeroes_GDGameInputProcessor()
    super()
    initFields_GDGameInputProcessor()
  }
    

    static enqueueBoundLetter(letter, down) {
        if ((((letter < "A".bytes[0]) || (letter > "Z".bytes[0])) || ((JR.and(GDGameInputProcessor.boundLetters, (JR.shl(1, (JR.i32(letter - "A".bytes[0])))))) == 0))) {
            return false
        }
        return GDGameInputProcessor.enqueueLetter(letter, down)
    }
    

    static registerLetterInput(scene) {
        if (true) {
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(scene)) {
                GDGameInputProcessor.LETTER_SCENES.put(scene, ConcurrentLinkedQueue.new())
            }
        }
    }
    

    static enqueueLetter(letter, down) {
        var events = GDGameInputProcessor.activeLetters
        if ((((events == GDGameInputProcessor.NO_LETTERS) || (letter < "A".bytes[0])) || (letter > "Z".bytes[0]))) {
            return false
        }
        events.offer((down ? letter : JR.i32(-letter)))
        return true
    }
    

    processLetters(globals, manager) {
        var events = null
        var polled = globals.instructions.polledLetterMask()
        if (true) {
            if (((polled != 0) && !GDGameInputProcessor.LETTER_SCENES.containsKey(globals))) {
                GDGameInputProcessor.registerLetterInput(globals)
            }
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
                if (true) {
                    var key = JR.i32("a".bytes[0])
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            key = JR.i32(key + 1)
                        }
                        jfirst = false
                        if (!(((key <= "z".bytes[0]) && (key < globals.inputProcessorArray.count)))) break
                    if ((globals.inputProcessorArray[key] is GDRGameInputProcessor)) {
                        GDGameInputProcessor.registerLetterInput(globals)
                        break
                    }
                    }
                }
            }
            events = GDGameInputProcessor.LETTER_SCENES.getOrDefault(globals, GDGameInputProcessor.NO_LETTERS)
        }
        if ((_currentLetters != events)) {
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < _heldLetters.count))) break
                _heldLetters[i] = false
                }
            }
            _currentLetters = events
        }
        GDGameInputProcessor.activeLetters = events
        if ((events == GDGameInputProcessor.NO_LETTERS)) {
            GDGameInputProcessor.boundLetters = 0
            return
        }
        var edge = events.poll()
        if ((edge != null)) {
            var letter = (edge).abs
            globals.instructions.key(letter, (edge > 0))
            _heldLetters[JR.i32(letter - "A".bytes[0])] = (edge > 0)
        }
        var bindings = polled
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _heldLetters.count))) break
            var code = JR.i32("a".bytes[0] + i)
            if (((code >= globals.inputProcessorArray.count) || !((globals.inputProcessorArray[code] is GDRGameInputProcessor)))) {
                continue
            }
            bindings = JR.or(bindings, JR.shl(1, i))
            var released = ((edge != null) && (edge == JR.i32(-(JR.i32("A".bytes[0] + i)))))
            if ((!_heldLetters[i] && !released)) {
                continue
            }
            var key = GameKeyEvent.createEvent(this, 0, code)
            if (released) {
                globals.inputProcessorArray[code].processReleasedEvent(manager, key)
            } else {
                globals.inputProcessorArray[code].processEvent(manager, key)
            }
            }
        }
        GDGameInputProcessor.boundLetters = bindings
    }
    

    static createDigitKeys() {
        var keys = List.filled(10, null)
        keys[0] = GDGameInputProcessor.RETURN
        if (true) {
            var digit = 1
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    digit = JR.i32(digit + 1)
                }
                jfirst = false
                if (!((digit < keys.count))) break
            keys[digit] = GDGameInputProcessor_PhysicalKey.new(JR.i32(Canvas.KEY_NUM0 + digit))
            }
        }
        return keys
    }
    

    createDigitEvents() {
        var events = List.filled(GDGameInputProcessor.DIGITS.count, null)
        if (true) {
            var digit = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    digit = JR.i32(digit + 1)
                }
                jfirst = false
                if (!((digit < events.count))) break
            events[digit] = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.DIGITS[digit].code)
            }
        }
        return events
    }
    

    static enqueueDigit(digit, down) {
        return GDGameInputProcessor.DIGITS[digit].enqueue(down)
    }
    

    static enqueueControl(down) {
        return GDGameInputProcessor.CONTROL.enqueue(down)
    }
    

    static enqueueSpace(down) {
        return GDGameInputProcessor.SPACE.enqueue(down)
    }
    

    static enqueueReturn(down) {
        return GDGameInputProcessor.RETURN.enqueue(down)
    }
    

    process(allbinaryLayerManager, specialAnimation) {
        if ((specialAnimation == SpecialAnimation.getInstance())) {
            return
        }
        var globals = (specialAnimation).getGlobals()
        this.processLetters(globals, allbinaryLayerManager)
        GDGameInputProcessor.SPACE.process(globals, allbinaryLayerManager, _physicalSpace)
        GDGameInputProcessor.CONTROL.process(globals, allbinaryLayerManager, _physicalControl)
        if (true) {
            var digit = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    digit = JR.i32(digit + 1)
                }
                jfirst = false
                if (!((digit < GDGameInputProcessor.DIGITS.count))) break
            GDGameInputProcessor.DIGITS[digit].process(globals, allbinaryLayerManager, _digitEvents[digit])
            }
        }
        var gameKeyEvent = null
        var size = _gameKeyEventList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            gameKeyEvent = _gameKeyEventList.get(index)
            globals.instructions.key(gameKeyEvent.getKey(), true)
            globals.inputProcessorArray[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent)
            }
        }
        var size2 = _removalGameKeyEventList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size2))) break
            gameKeyEvent = _removalGameKeyEventList.get(index)
            globals.instructions.key(gameKeyEvent.getKey(), false)
            globals.inputProcessorArray[gameKeyEvent.getKey()].processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
            }
        }
        var keyAsInteger = null
        var size3 = _keyEventList.size()
        if ((size3 > 0)) {
            keyAsInteger = _keyEventList.get(0)
            globals.anyKeyProcessorArray[0].process(allbinaryLayerManager, keyAsInteger)
        }
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size3))) break
            keyAsInteger = _keyEventList.get(index)
            globals.unmappedInputProcessorArray[JR.intValue(keyAsInteger)].process(allbinaryLayerManager, keyAsInteger)
            }
        }
        var size4 = _removalKeyEventList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size4))) break
            keyAsInteger = _removalKeyEventList.get(index)
            globals.unmappedInputProcessorArray[JR.intValue(keyAsInteger)].processReleased(allbinaryLayerManager, keyAsInteger)
            }
        }
        this.processInput(allbinaryLayerManager)
    }
    

    processInput(allbinaryLayerManager) {
        var jerror0 = Fiber.new {
            _playerGameInput.update()
        }.try()
        if (jerror0 != null) {
            var jcaught0 = JR.caught(jerror0)
            if (JR.isA(jcaught0, "Exception")) {
                var e = jcaught0
            var commonStrings = CommonStrings.getInstance()
            _logUtil.putF(commonStrings.EXCEPTION, this, _gameInputStrings.PROCESS_INPUT)
            } else {
                Fiber.abort(jcaught0)
            }
        }
    }
    

    getPlayerGameInput() {
        return _playerGameInput
    }
    

    getGameKeyEventList() {
        return _gameKeyEventList
    }
}

import "../../../../java/util/WeakHashMap" for WeakHashMap
import "../../../../java/util/concurrent/ConcurrentLinkedQueue" for ConcurrentLinkedQueue
import "../../../../javax/microedition/lcdui/Canvas" for Canvas
import "../../../../org/allbinary/game/input/GDRGameInputProcessor" for GDRGameInputProcessor
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation
import "../../../../org/allbinary/game/input/GameInputStrings" for GameInputStrings
import "../../../../org/allbinary/game/input/PlayerInput" for PlayerInput
import "../../../../org/allbinary/game/input/event/GameKeyEvent" for GameKeyEvent
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD

// Deliver physical keys to the active scene, one edge per game tick.
class GDGameInputProcessor_PhysicalKey is JObject {
  javaClassName { "org.allbinary.game.canvas.GDGameInputProcessor_PhysicalKey" }

  code { _code }
  code=(value) { _code = value }
  edges { _edges }
  edges=(value) { _edges = value }
  bound { _bound }
  bound=(value) { _bound = value }
  held { _held }
  held=(value) { _held = value }

  initZeroes_GDGameInputProcessor_PhysicalKey() {
    _code = 0
    _edges = null
    _bound = false
    _held = false
  }
  initFields_GDGameInputProcessor_PhysicalKey() {
            
            _edges = ConcurrentLinkedQueue.new()
            
            
  }
        
        construct new(code) {
    initZeroes_GDGameInputProcessor_PhysicalKey()
        super()
        initFields_GDGameInputProcessor_PhysicalKey()
            _code = code
        }
        

        enqueue(down) {
            if (!_bound) {
                return false
            }
            _edges.offer(down)
            return true
        }
        

        process(globals, manager, key) {
            var hasHandler = (globals.inputProcessorArray[_code] is GDRGameInputProcessor)
            if ((!hasHandler && !globals.instructions.pollsPhysicalKey(_code))) {
                if (_bound) {
                    _bound = false
                    _edges.clear()
                }
                _held = false
                return
            }
            _bound = true
            var edge = _edges.poll()
            if ((edge != null)) {
                _held = edge
                globals.instructions.key(_code, _held)
                if ((!_held && hasHandler)) {
                    globals.inputProcessorArray[_code].processReleasedEvent(manager, key)
                }
            }
            if ((_held && hasHandler)) {
                globals.inputProcessorArray[_code].processEvent(manager, key)
            }
        }
}

