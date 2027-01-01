-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDGameInputProcessor = {}
package.loaded["org.allbinary.game.canvas.GDGameInputProcessor"] = GDGameInputProcessor

require("java.lang.String")
local function java_lazy(name)
    local module
    return setmetatable({}, {__jmodule = name,
        __index = function(_, key) module = module or require(name) return module[key] end,
        __newindex = function(_, key, value) module = module or require(name) module[key] = value end})
end
local function java_real(class)
    local metatable = type(class) == "table" and getmetatable(class)
    if metatable and rawget(metatable, "__jmodule") then return require(metatable.__jmodule) end
    return class
end

local WeakHashMap = java_lazy("java.util.WeakHashMap")
local ConcurrentLinkedQueue = java_lazy("java.util.concurrent.ConcurrentLinkedQueue")
local Canvas = java_lazy("javax.microedition.lcdui.Canvas")
local Animation = java_lazy("org.allbinary.animation.Animation")
local GDRGameInputProcessor = java_lazy("org.allbinary.game.input.GDRGameInputProcessor")
local SpecialAnimation = java_lazy("org.allbinary.animation.special.SpecialAnimation")
local GameInputStrings = java_lazy("org.allbinary.game.input.GameInputStrings")
local PlayerGameInput = java_lazy("org.allbinary.game.input.PlayerGameInput")
local PlayerInput = java_lazy("org.allbinary.game.input.PlayerInput")
local GameKeyEvent = java_lazy("org.allbinary.game.input.event.GameKeyEvent")
local AllBinaryLayerManager = java_lazy("org.allbinary.layer.AllBinaryLayerManager")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local GDSceneGlobals = java_lazy("org.allbinary.game.canvas.GDSceneGlobals")
local GDSpecialAnimation = java_lazy("org.allbinary.game.canvas.GDSpecialAnimation")

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) > 0 then
        for index = 1, size do array[index] = java_new_array(default, ...) end
    else
        for index = 1, size do array[index] = default end
    end
    return array
end

-- JNI element code (I, J, S, B, F, D) of a primitive array for the overload type dispatch
local function java_typed_array(code, array)
    array.jt = code
    return array
end

local function java_instanceof_interface(interface, wanted, depth)
    interface = java_real(interface)
    if interface == wanted then return true end
    if type(interface) ~= "table" or depth > 32 then return false end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_instanceof_interface(each, wanted, depth + 1) then return true end end
    end
    return false
end

local function java_instanceof(object, class)
    class = java_real(class)
    local metatable = getmetatable(object)
    while metatable do
        if metatable == class then return true end
        local interfaces = rawget(metatable, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_instanceof_interface(each, class, 0) then return true end end
        end
        local parent = getmetatable(metatable)
        metatable = parent and java_real(parent.__index)
    end
    return false
end

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth > 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
end

local java_fmod = math.fmod
local function java_div_zero()
    error(require("java.lang.ArithmeticException").new("/ by zero"), 0)
end

local function java_idiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    if q == 0x80000000 then return -0x80000000 end
    return q | 0
end

local function java_ldiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    return q | 0
end

local function java_irem(a, b)
    if b == 0 then java_div_zero() end
    return java_fmod(a, b)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        if b == 0 then java_div_zero() end
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_rem(a, b)
    if b == 0 and math.type(a) == "integer" and math.type(b) == "integer" then java_div_zero() end
    return java_fmod(a, b)
end

local function java_lsar(a, n)
    n = n & 63
    if n == 63 then if a < 0 then return -1 end return 0 end
    return a // (1 << n)
end

local function java_int(value)
    if math.type(value) == "integer" then return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000 end
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_long(value)
    if math.type(value) == "integer" then return value end
    if type(value) == "string" then return java_int(value) end
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

-- class table GDGameInputProcessor is declared before the requires
GDGameInputProcessor.__index = GDGameInputProcessor
GDGameInputProcessor.className = "GDGameInputProcessor"
GDGameInputProcessor.javaClassName = "org.allbinary.game.canvas.GDGameInputProcessor"
-- Deliver physical keys to the active scene, one edge per game tick.
    local PhysicalKey = {}
    PhysicalKey.__index = PhysicalKey
    PhysicalKey.className = "PhysicalKey"
    PhysicalKey.javaClassName = "org.allbinary.game.canvas.GDGameInputProcessor$PhysicalKey"
    GDGameInputProcessor.PhysicalKey = PhysicalKey

    function PhysicalKey:_init_fields()
        if self.code_pPhysicalKey == nil then self.code_pPhysicalKey = 0 end
        self.edges_pPhysicalKey = ConcurrentLinkedQueue.new()
        if self.bound_pPhysicalKey == nil then self.bound_pPhysicalKey = false end
        if self.held_pPhysicalKey == nil then self.held_pPhysicalKey = false end
    end
    

    function PhysicalKey._jinit(self, code)
        PhysicalKey._init_fields(self)
            self.code_pPhysicalKey = code
        return self
    end

    function PhysicalKey.new(...)
        local self = setmetatable({}, PhysicalKey)
        PhysicalKey._jinit(self, ...)
        return self
    end
    

    function PhysicalKey:enqueue(down)
            if not (self.bound_pPhysicalKey) then
                return false
            end
            self.edges_pPhysicalKey:offer(down)
            return true
    end
    

    -- throws Exception
    function PhysicalKey:process(globals, manager, key)
            local hasHandler = java_instanceof(globals.inputProcessorArray[self.code_pPhysicalKey + 1], GDRGameInputProcessor)
            if not (hasHandler) and not (globals.instructions:pollsPhysicalKey(self.code_pPhysicalKey)) then
                if self.bound_pPhysicalKey then
                    self.bound_pPhysicalKey = false
                    self.edges_pPhysicalKey:clear()
                end
                self.held_pPhysicalKey = false
                return
            end
            self.bound_pPhysicalKey = true
            local edge = self.edges_pPhysicalKey:poll()
            if not rawequal(edge, nil) then
                self.held_pPhysicalKey = edge
                globals.instructions:key(self.code_pPhysicalKey, self.held_pPhysicalKey)
                if not (self.held_pPhysicalKey) and hasHandler then
                    globals.inputProcessorArray[self.code_pPhysicalKey + 1]:processReleasedEvent(manager, key)
                end
            end
            if self.held_pPhysicalKey and hasHandler then
                globals.inputProcessorArray[self.code_pPhysicalKey + 1]:processEvent(manager, key)
            end
    end


function GDGameInputProcessor:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.gameInputStrings_pGDGameInputProcessor = GameInputStrings.getInstance()
    self.heldLetters_pGDGameInputProcessor = java_new_array(false, 26)
    self.currentLetters_pGDGameInputProcessor = GDGameInputProcessor.NO_LETTERS
    self.digitEvents_pGDGameInputProcessor = self:createDigitEvents()
    self.physicalSpace_pGDGameInputProcessor = GameKeyEvent.createEvent(self, 0, GDGameInputProcessor.SPACE.code_pPhysicalKey)
    self.physicalControl_pGDGameInputProcessor = GameKeyEvent.createEvent(self, 0, GDGameInputProcessor.CONTROL.code_pPhysicalKey)
    self.gameKeyEventList_pGDGameInputProcessor = BasicArrayListD.new()
    self.removalGameKeyEventList_pGDGameInputProcessor = BasicArrayListD.new()
    self.keyEventList_pGDGameInputProcessor = BasicArrayListD.new()
    self.removalKeyEventList_pGDGameInputProcessor = BasicArrayListD.new()
    self.playerGameInput_pGDGameInputProcessor = PlayerInput.new(self.keyEventList_pGDGameInputProcessor, self.removalKeyEventList_pGDGameInputProcessor, self.gameKeyEventList_pGDGameInputProcessor, self.removalGameKeyEventList_pGDGameInputProcessor, 0)
end

function GDGameInputProcessor._jinit(self)
    GDGameInputProcessor._init_fields(self)
    return self
end

function GDGameInputProcessor.new()
    return GDGameInputProcessor._jinit(setmetatable({}, GDGameInputProcessor))
end


function GDGameInputProcessor.enqueueBoundLetter(letter, down)
        if letter < require("allbinary_java").char_code("A") or letter > require("allbinary_java").char_code("Z") or rawequal((GDGameInputProcessor.boundLetters & ((((((1) << ((((((letter - require("allbinary_java").char_code("A")) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000))), 0) then
            return false
        end
        return GDGameInputProcessor.enqueueLetter(letter, down)
end


function GDGameInputProcessor.registerLetterInput(scene)
        do -- synchronized
            if (GDGameInputProcessor.LETTER_SCENES) == nil then error(require("java.lang.NullPointerException").new(), 0) end
            if not (GDGameInputProcessor.LETTER_SCENES:containsKey(scene)) then
                GDGameInputProcessor.LETTER_SCENES:put(scene, ConcurrentLinkedQueue.new())
            end
        end
end


function GDGameInputProcessor.enqueueLetter(letter, down)
        local events = GDGameInputProcessor.activeLetters
        if rawequal(events, GDGameInputProcessor.NO_LETTERS) or letter < require("allbinary_java").char_code("A") or letter > require("allbinary_java").char_code("Z") then
            return false
        end
        events:offer((function() if down then return letter else return (((-(letter)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)())
        return true
end


-- throws Exception
function GDGameInputProcessor:processLetters(globals, manager)
        local events = nil
        local polled = globals.instructions:polledLetterMask()
        do -- synchronized
            if (GDGameInputProcessor.LETTER_SCENES) == nil then error(require("java.lang.NullPointerException").new(), 0) end
            if not rawequal(polled, 0) and not (GDGameInputProcessor.LETTER_SCENES:containsKey(globals)) then
                GDGameInputProcessor.registerLetterInput(globals)
            end
            if not (GDGameInputProcessor.LETTER_SCENES:containsKey(globals)) then
                do
                    local key = require("allbinary_java").char_code("a")
                    while key <= require("allbinary_java").char_code("z") and key < (globals.inputProcessorArray.n or #globals.inputProcessorArray) do
                    if java_instanceof(globals.inputProcessorArray[key + 1], GDRGameInputProcessor) then
                        GDGameInputProcessor.registerLetterInput(globals)
                        break
                    end
                    key = (((key + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    end
                end
            end
            events = GDGameInputProcessor.LETTER_SCENES:getOrDefault(globals, GDGameInputProcessor.NO_LETTERS)
        end
        if not rawequal(self.currentLetters_pGDGameInputProcessor, events) then
            for i = 0, (self.heldLetters_pGDGameInputProcessor.n or #self.heldLetters_pGDGameInputProcessor) - 1 do
                self.heldLetters_pGDGameInputProcessor[i + 1] = false
            end
            self.currentLetters_pGDGameInputProcessor = events
        end
        GDGameInputProcessor.activeLetters = events
        if rawequal(events, GDGameInputProcessor.NO_LETTERS) then
            GDGameInputProcessor.boundLetters = 0
            return
        end
        local edge = events:poll()
        if not rawequal(edge, nil) then
            local letter = (((math.abs(edge)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            globals.instructions:key(letter, edge > 0)
            self.heldLetters_pGDGameInputProcessor[letter - require("allbinary_java").char_code("A") + 1] = edge > 0
        end
        local bindings = polled
        for i = 0, (self.heldLetters_pGDGameInputProcessor.n or #self.heldLetters_pGDGameInputProcessor) - 1 do
            do
            local code = (((require("allbinary_java").char_code("a") + i) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if code >= (globals.inputProcessorArray.n or #globals.inputProcessorArray) or not (java_instanceof(globals.inputProcessorArray[code + 1], GDRGameInputProcessor)) then
                goto continue_N68303
            end
            bindings = bindings | ((((((1) << ((i) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000))
            local released = not rawequal(edge, nil) and rawequal(edge, (((-(require("allbinary_java").char_code("A") + i)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            if not (self.heldLetters_pGDGameInputProcessor[i + 1]) and not (released) then
                goto continue_N68303
            end
            local key = GameKeyEvent.createEvent(self, 0, code)
            if released then
                globals.inputProcessorArray[code + 1]:processReleasedEvent(manager, key)
            else
                globals.inputProcessorArray[code + 1]:processEvent(manager, key)
            end
            end
            ::continue_N68303::
        end
        GDGameInputProcessor.boundLetters = bindings
end


function GDGameInputProcessor.createDigitKeys()
        local keys = java_new_array(nil, 10)
        keys[1] = GDGameInputProcessor.RETURN
        for digit = 1, (keys.n or #keys) - 1 do
            keys[digit + 1] = PhysicalKey.new((((Canvas.KEY_NUM0 + digit) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        end
        return keys
end


function GDGameInputProcessor:createDigitEvents()
        local events = java_new_array(nil, (GDGameInputProcessor.DIGITS.n or #GDGameInputProcessor.DIGITS))
        for digit = 0, (events.n or #events) - 1 do
            events[digit + 1] = GameKeyEvent.createEvent(self, 0, GDGameInputProcessor.DIGITS[digit + 1].code_pPhysicalKey)
        end
        return events
end


function GDGameInputProcessor.enqueueDigit(digit, down)
        return GDGameInputProcessor.DIGITS[digit + 1]:enqueue(down)
end


function GDGameInputProcessor.enqueueControl(down)
        return GDGameInputProcessor.CONTROL:enqueue(down)
end


function GDGameInputProcessor.enqueueSpace(down)
        return GDGameInputProcessor.SPACE:enqueue(down)
end


function GDGameInputProcessor.enqueueReturn(down)
        return GDGameInputProcessor.RETURN:enqueue(down)
end


-- throws Exception
function GDGameInputProcessor:process(allbinaryLayerManager, specialAnimation)
        if rawequal(specialAnimation, SpecialAnimation.getInstance()) then
            return
        end
        local globals = (specialAnimation):getGlobals()
        self:processLetters(globals, allbinaryLayerManager)
        GDGameInputProcessor.SPACE:process(globals, allbinaryLayerManager, self.physicalSpace_pGDGameInputProcessor)
        GDGameInputProcessor.CONTROL:process(globals, allbinaryLayerManager, self.physicalControl_pGDGameInputProcessor)
        for digit = 0, (GDGameInputProcessor.DIGITS.n or #GDGameInputProcessor.DIGITS) - 1 do
            GDGameInputProcessor.DIGITS[digit + 1]:process(globals, allbinaryLayerManager, self.digitEvents_pGDGameInputProcessor[digit + 1])
        end
        local gameKeyEvent = nil
        local size = self.gameKeyEventList_pGDGameInputProcessor:size()
        for index = 0, size - 1 do
            gameKeyEvent = self.gameKeyEventList_pGDGameInputProcessor:get(index)
            globals.instructions:key(gameKeyEvent:getKey(), true)
            globals.inputProcessorArray[gameKeyEvent:getKey() + 1]:processEvent(allbinaryLayerManager, gameKeyEvent)
        end
        local size2 = self.removalGameKeyEventList_pGDGameInputProcessor:size()
        for index = 0, size2 - 1 do
            gameKeyEvent = self.removalGameKeyEventList_pGDGameInputProcessor:get(index)
            globals.instructions:key(gameKeyEvent:getKey(), false)
            globals.inputProcessorArray[gameKeyEvent:getKey() + 1]:processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
        end
        local keyAsInteger = nil
        local size3 = self.keyEventList_pGDGameInputProcessor:size()
        if size3 > 0 then
            keyAsInteger = self.keyEventList_pGDGameInputProcessor:get(0)
            globals.anyKeyProcessorArray[1]:process(allbinaryLayerManager, keyAsInteger)
        end
        for index = 0, size3 - 1 do
            keyAsInteger = self.keyEventList_pGDGameInputProcessor:get(index)
            globals.unmappedInputProcessorArray[require("allbinary_java").number_value(keyAsInteger, "intValue") + 1]:process(allbinaryLayerManager, keyAsInteger)
        end
        local size4 = self.removalKeyEventList_pGDGameInputProcessor:size()
        for index = 0, size4 - 1 do
            keyAsInteger = self.removalKeyEventList_pGDGameInputProcessor:get(index)
            globals.unmappedInputProcessorArray[require("allbinary_java").number_value(keyAsInteger, "intValue") + 1]:processReleased(allbinaryLayerManager, keyAsInteger)
        end
        self:processInput(allbinaryLayerManager)
end


-- throws Exception
function GDGameInputProcessor:processInput(allbinaryLayerManager)
        local try_ok, try_error, try_value = pcall(function()
            self.playerGameInput_pGDGameInputProcessor:update()
        end)
        if not try_ok then
            try_error = require("allbinary_java").throwable(try_error)
            if require("allbinary_java").catches(try_error, "Exception") then
                try_ok = true
                local e = try_error
            local commonStrings = CommonStrings.getInstance()
            self.logUtil:putF(commonStrings.EXCEPTION, self, self.gameInputStrings_pGDGameInputProcessor.PROCESS_INPUT)
            end
        end
        if not try_ok then error(try_error, 0) end
end


function GDGameInputProcessor:getPlayerGameInput()
        return self.playerGameInput_pGDGameInputProcessor
end


function GDGameInputProcessor:getGameKeyEventList()
        return self.gameKeyEventList_pGDGameInputProcessor
end

GDGameInputProcessor.LETTER_SCENES = WeakHashMap.new()
GDGameInputProcessor.NO_LETTERS = ConcurrentLinkedQueue.new()
GDGameInputProcessor.activeLetters = GDGameInputProcessor.NO_LETTERS
GDGameInputProcessor.boundLetters = 0
GDGameInputProcessor.SPACE = PhysicalKey.new(32)
GDGameInputProcessor.CONTROL = PhysicalKey.new(17)
GDGameInputProcessor.RETURN = PhysicalKey.new(Canvas.KEY_NUM0)
GDGameInputProcessor.DIGITS = GDGameInputProcessor.createDigitKeys()

return GDGameInputProcessor

