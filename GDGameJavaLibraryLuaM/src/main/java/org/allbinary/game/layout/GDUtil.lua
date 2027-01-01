-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2026 AllBinary 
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
-- package org.allbinary.game.layout

local GDUtil = {}
package.loaded["org.allbinary.game.layout.GDUtil"] = GDUtil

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

local Date = java_lazy("java.util.Date")
local GDSceneGlobals = java_lazy("org.allbinary.game.canvas.GDSceneGlobals")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local GameGlobalsFactory = java_lazy("org.allbinary.canvas.GameGlobalsFactory")
local GDStructure = java_lazy("org.allbinary.game.configuration.persistance.GDStructure")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")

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

local function java_round_i(value)
    value = value + 0.5
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    return (value // 1) | 0
end

local function java_round_l(value)
    value = value + 0.5
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
    return (value // 1) | 0
end

local function java_fmax(a, b)
    if a ~= a then return a end
    if b ~= b then return b end
    if a == 0 and b == 0 then if 1 / a < 0 then return b end return a end
    if a >= b then return a end
    return b
end

local function java_fmin(a, b)
    if a ~= a then return a end
    if b ~= b then return b end
    if a == 0 and b == 0 then if 1 / b < 0 then return b end return a end
    if a <= b then return a end
    return b
end

-- class table GDUtil is declared before the requires
GDUtil.__index = GDUtil
GDUtil.className = "GDUtil"
GDUtil.javaClassName = "org.allbinary.game.layout.GDUtil"

function GDUtil:_init_fields()
    self.commonSeps_pGDUtil = CommonSeps.getInstance()
    self.smallIntegerSingletonFactory_pGDUtil = SmallIntegerSingletonFactory.getInstance()
    self.randomFactory_pGDUtil = MyRandomFactory.getInstance()
    self.gameGlobalsFactory_pGDUtil = GameGlobalsFactory.getInstance()
    self.gameTickDisplayInfoSingleton_pGDUtil = GameTickDisplayInfoSingleton.getInstance()
    self.globalsGameTickTimeDelayHelper = GameTickTimeDelayHelper.new(require("java.lang.System").currentTimeMillis())
    if self.adaptResolution_pGDUtil == nil then self.adaptResolution_pGDUtil = false end
    self.resizeMode_pGDUtil = ""
    if self.resolutionWidth_pGDUtil == nil then self.resolutionWidth_pGDUtil = 0 end
    if self.resolutionHeight_pGDUtil == nil then self.resolutionHeight_pGDUtil = 0 end
    self.currentSceneName_pGDUtil = ""
    self.fStringMaker_pGDUtil = StringMaker.new()
end

function GDUtil._jinit(self)
    GDUtil._init_fields(self)
    return self
end

function GDUtil.new()
    return GDUtil._jinit(setmetatable({}, GDUtil))
end


function GDUtil.getInstance()
        return GDUtil.instance_f
end


function GDUtil:TimeDelta()
        return (self.globalsGameTickTimeDelayHelper.timeDelta + 0.0) * .001
end


function GDUtil:setAdaptResolution(enabled, projectWidth, projectHeight)
        if enabled and rawequal(self.resolutionWidth_pGDUtil, 0) then
            self:setResolution(projectWidth, projectHeight)
        end
        self.adaptResolution_pGDUtil = enabled
end


function GDUtil:setResizeMode(mode)
        self.resizeMode_pGDUtil = mode
end


function GDUtil:mouseInsideCanvas()
        local x = self:MouseX()
        local y = self:MouseY()
        return x >= 0 and y >= 0 and x < self:ScreenWidth() and y < self.gameTickDisplayInfoSingleton_pGDUtil:getLastHeight()
end


function GDUtil:setResolution(width, height)
        if width > 0 and height > 0 then
            self.resolutionWidth_pGDUtil = width
            self.resolutionHeight_pGDUtil = height
        end
end


function GDUtil:resetResolution()
        self.adaptResolution_pGDUtil = false
        self.resizeMode_pGDUtil = ""
        self.resolutionWidth_pGDUtil = 0
        self.resolutionHeight_pGDUtil = 0
end


function GDUtil:ScreenWidth()
        return self.gameTickDisplayInfoSingleton_pGDUtil:getLastWidth()
end


function GDUtil:setCurrentSceneName(name)
        self.currentSceneName_pGDUtil = name
end


function GDUtil:CurrentSceneName()
        return self.currentSceneName_pGDUtil
end


function GDUtil:SceneWindowWidth()
        local physical = self.gameTickDisplayInfoSingleton_pGDUtil:getLastWidth()
        local other = self.gameTickDisplayInfoSingleton_pGDUtil:getLastHeight()
        if self.adaptResolution_pGDUtil and self.resolutionHeight_pGDUtil > 0 and physical > 0 and other > 0 and ((("adaptWidth") == self.resizeMode_pGDUtil) or ((("scaleOuter") == self.resizeMode_pGDUtil) and physical * self.resolutionHeight_pGDUtil > other * self.resolutionWidth_pGDUtil)) then
            return ((((java_ldiv(self.resolutionHeight_pGDUtil * physical, other))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        return (function() if self.resolutionWidth_pGDUtil > 0 then return self.resolutionWidth_pGDUtil else return physical end end)()
end


function GDUtil:getWindowHeightScale(designHeight)
        local height = self.gameTickDisplayInfoSingleton_pGDUtil:getLastHeight()
        return (function() if height > 0 then return ((height + 0.0)) / (designHeight + 0.0) else return 1.0 end end)()
end


function GDUtil:SceneWindowHeight()
        local physical = self.gameTickDisplayInfoSingleton_pGDUtil:getLastHeight()
        local other = self.gameTickDisplayInfoSingleton_pGDUtil:getLastWidth()
        if self.adaptResolution_pGDUtil and self.resolutionWidth_pGDUtil > 0 and physical > 0 and other > 0 and ((("adaptHeight") == self.resizeMode_pGDUtil) or ((("scaleOuter") == self.resizeMode_pGDUtil) and physical * self.resolutionWidth_pGDUtil > other * self.resolutionHeight_pGDUtil)) then
            return ((((java_ldiv(self.resolutionWidth_pGDUtil * physical, other))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        return (function() if self.resolutionHeight_pGDUtil > 0 then return self.resolutionHeight_pGDUtil else return physical end end)()
end


function GDUtil:createTint(argb)
        return BasicColorFactory.getInstance():createInstanceA(argb & (0xff000000 - 0x100000000), argb & 0xffffff)
end


function GDUtil:RandomInRange(a, b)
        return (((math.min(a, b) + self:Random((((math.abs((((b - a) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDUtil:CameraBorderLeft_j0()
        return (((self:CameraX("", 0) - java_idiv(self:SceneWindowWidth(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDUtil:CameraBorderLeft_j1(layer)
        return self:CameraBorderLeft(layer, 0)
end


function GDUtil:CameraBorderTop_j1(layer)
        return self:CameraBorderTop(layer, 0)
end


function GDUtil:CameraBorderBottom_j1(layer)
        return self:CameraBorderBottom(layer, 0)
end


function GDUtil:CameraZoom(layer, camera)
        return (function() if GDSceneGlobals.hasCurrent() then return GDSceneGlobals.current().instructions:cameraZoom(layer) else return 1.0 end end)()
end


function GDUtil:CameraBorderLeft_j2(layer, camera)
        return (((self:CameraX(layer, camera) - java_idiv(self:SceneWindowWidth(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
function GDUtil:CameraBorderLeft(...)
    local count = select("#", ...)
    if count == 0 then return self:CameraBorderLeft_j0(...) end
    if count == 1 then return self:CameraBorderLeft_j1(...) end
    if count == 2 then return self:CameraBorderLeft_j2(...) end
    error("No method CameraBorderLeft takes " .. count .. " arguments")
end
GDUtil.CameraBorderLeft__jdispatcher = GDUtil.CameraBorderLeft


function GDUtil:CameraBorderTop_j2(layer, camera)
        return (((self:CameraY(layer, camera) - java_idiv(self:SceneWindowHeight(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDUtil:CameraBorderRight_j2(layer, camera)
        return (((self:CameraBorderLeft(layer, camera) + self:SceneWindowWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDUtil:CameraBorderBottom_j2(layer, camera)
        return (((self:CameraBorderTop(layer, camera) + self:SceneWindowHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDUtil:CameraBorderTop_j0()
        return (((self:CameraY("", 0) - java_idiv(self:SceneWindowHeight(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
function GDUtil:CameraBorderTop(...)
    local count = select("#", ...)
    if count == 1 then return self:CameraBorderTop_j1(...) end
    if count == 2 then return self:CameraBorderTop_j2(...) end
    if count == 0 then return self:CameraBorderTop_j0(...) end
    error("No method CameraBorderTop takes " .. count .. " arguments")
end
GDUtil.CameraBorderTop__jdispatcher = GDUtil.CameraBorderTop


function GDUtil:CameraBorderRight_j0()
        return (((self:CameraBorderLeft() + self:SceneWindowWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDUtil:CameraBorderRight_j1(layer)
        local width = self:SceneWindowWidth()
        return (((self:CameraX(layer, 0) - java_idiv(width, 2) + width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
function GDUtil:CameraBorderRight(...)
    local count = select("#", ...)
    if count == 2 then return self:CameraBorderRight_j2(...) end
    if count == 0 then return self:CameraBorderRight_j0(...) end
    if count == 1 then return self:CameraBorderRight_j1(...) end
    error("No method CameraBorderRight takes " .. count .. " arguments")
end
GDUtil.CameraBorderRight__jdispatcher = GDUtil.CameraBorderRight


function GDUtil:CameraBorderBottom_j0()
        return (((self:CameraBorderTop() + self:SceneWindowHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
function GDUtil:CameraBorderBottom(...)
    local count = select("#", ...)
    if count == 1 then return self:CameraBorderBottom_j1(...) end
    if count == 2 then return self:CameraBorderBottom_j2(...) end
    if count == 0 then return self:CameraBorderBottom_j0(...) end
    error("No method CameraBorderBottom takes " .. count .. " arguments")
end
GDUtil.CameraBorderBottom__jdispatcher = GDUtil.CameraBorderBottom


function GDUtil:CursorX_j0()
        return (((self:MouseX() + self:CameraBorderLeft()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDUtil:CursorY_j0()
        return (((self:MouseY() + self:CameraBorderTop()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDUtil:CursorX_j2(layer, camera)
        return (((self:MouseX() + self:CameraBorderLeft(layer, camera)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
function GDUtil:CursorX(...)
    local count = select("#", ...)
    if count == 0 then return self:CursorX_j0(...) end
    if count == 2 then return self:CursorX_j2(...) end
    error("No method CursorX takes " .. count .. " arguments")
end
GDUtil.CursorX__jdispatcher = GDUtil.CursorX


function GDUtil:CursorY_j2(layer, camera)
        return (((self:MouseY() + self:CameraBorderTop(layer, camera)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
function GDUtil:CursorY(...)
    local count = select("#", ...)
    if count == 0 then return self:CursorY_j0(...) end
    if count == 2 then return self:CursorY_j2(...) end
    error("No method CursorY takes " .. count .. " arguments")
end
GDUtil.CursorY__jdispatcher = GDUtil.CursorY


function GDUtil:Random_j1_1(range)
        return self.randomFactory_pGDUtil:getAbsoluteNextInt((((range + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
end


function GDUtil:DistanceBetweenPositions(x, y, otherX, otherY)
        x = x + 0.0
        y = y + 0.0
        otherX = otherX + 0.0
        otherY = otherY + 0.0
        local dx = otherX - x
        local dy = otherY - y
        return math.sqrt(dx * dx + dy * dy)
end


function GDUtil:lerp(start, end_, fraction)
        fraction = fraction + 0.0
        return (((java_round_l((start + 0.0) + ((end_ + 0.0) - (start + 0.0)) * fraction)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDUtil:RandomWithStep_j3_1(min, max, step)
        min = min + 0.0
        max = max + 0.0
        step = step + 0.0
        if max <= min or step <= 0.0 then
            return min
        end
        local intervals = (max - min) / step
        local choices = math.floor(intervals + require("java.lang.Math").ulp(intervals)) + 1.0
        return java_fmin(max, min + math.floor(math.random() * choices) * step)
end


function GDUtil:RandomWithStep_j3_2(min, max, step)
        if max <= min then
            return min
        end
        local stride = math.max(1, step)
        local choices = java_ldiv((max - min), stride) + 1
        if choices <= require("java.lang.Integer").MAX_VALUE then
            return java_int((min + self:Random(((((((choices) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) * stride))
        end
        return ((((min + java_long((math.random() * (choices + 0.0))) * stride)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
function GDUtil:RandomWithStep(...)
    local count = select("#", ...)
    if count == 3 then return self:RandomWithStep_j3(...) end
    error("No method RandomWithStep takes " .. count .. " arguments")
end
GDUtil.RandomWithStep__jdispatcher = GDUtil.RandomWithStep
function GDUtil:RandomWithStep_j3(...)
    local java_a1, java_a2, java_a3 = ...
    if true and math.type(java_a1) == "integer" and math.type(java_a2) == "integer" and math.type(java_a3) == "integer" then return GDUtil.RandomWithStep_j3_2(self, ...) end
    return GDUtil.RandomWithStep_j3_1(self, ...)
end


function GDUtil:RandomFloat(range)
        range = range + 0.0
        if range <= 0.0 then
            return 0.0
        end
        return (self:Random(range) + 0.0)
end


function GDUtil:Random_j1_2(range)
        range = range + 0.0
        return ((self.randomFactory_pGDUtil:getAbsoluteNextInt(java_int((range * 1000.0))) + 0.0)) / 1000.0
end
function GDUtil:Random(...)
    local count = select("#", ...)
    if count == 1 then return self:Random_j1(...) end
    error("No method Random takes " .. count .. " arguments")
end
GDUtil.Random__jdispatcher = GDUtil.Random
function GDUtil:Random_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDUtil.Random_j1_1(self, ...) end
    return GDUtil.Random_j1_2(self, ...)
end


function GDUtil:RandomFloatInRange_j2_1(min, max)
        min = min + 0.0
        max = max + 0.0
        local next = (max - min)
        local nextF = next * 1000.0
        local nextI = java_round_i(nextF)
        local random = self.randomFactory_pGDUtil:getAbsoluteNextInt(nextI)
        local randomF = (random + 0.0)
        local result = min + (randomF / 1000.0)
        return result
end


function GDUtil:RandomFloatInRange_j2_2(min, max)
        min = min + 0.0
        max = max + 0.0
        local nextF = (max - min) * 1000.0
        local nextI = java_round_i(nextF)
        local random = self.randomFactory_pGDUtil:getAbsoluteNextInt(nextI)
        local randomF = (random + 0.0)
        local result = min + (randomF / 1000.0)
        return result
end
function GDUtil:RandomFloatInRange(...)
    local count = select("#", ...)
    if count == 2 then return self:RandomFloatInRange_j2(...) end
    error("No method RandomFloatInRange takes " .. count .. " arguments")
end
GDUtil.RandomFloatInRange__jdispatcher = GDUtil.RandomFloatInRange
function GDUtil:RandomFloatInRange_j2(...)
    local java_a1, java_a2 = ...
    if true and type(java_a1) == "number" and type(java_a2) == "number" then return GDUtil.RandomFloatInRange_j2_1(self, ...) end
    return GDUtil.RandomFloatInRange_j2_2(self, ...)
end


function GDUtil:Variable_j1_1(value)
        return value
end


function GDUtil:Variable_j1_2(value)
        value = value + 0.0
        return value
end


function GDUtil:Variable_j1_3(value)
        value = value + 0.0
        return value
end


function GDUtil:Variable_j1_4(value)
        return value
end
function GDUtil:Variable(...)
    local count = select("#", ...)
    if count == 1 then return self:Variable_j1(...) end
    error("No method Variable takes " .. count .. " arguments")
end
GDUtil.Variable__jdispatcher = GDUtil.Variable
function GDUtil:Variable_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDUtil.Variable_j1_1(self, ...) end
    if true and (java_a1 == nil or type(java_a1) == "string") then return GDUtil.Variable_j1_4(self, ...) end
    if true and type(java_a1) == "number" then return GDUtil.Variable_j1_2(self, ...) end
    return GDUtil.Variable_j1_3(self, ...)
end


function GDUtil:VariableString_j1_1(string_)
        return string_
end


function GDUtil:VariableString_j1_2(anyType)
        return require("allbinary_java").to_string(anyType)
end


function GDUtil:VariableString_j1_3(value)
        return value
end
function GDUtil:VariableString(...)
    local count = select("#", ...)
    if count == 1 then return self:VariableString_j1(...) end
    error("No method VariableString takes " .. count .. " arguments")
end
GDUtil.VariableString__jdispatcher = GDUtil.VariableString
function GDUtil:VariableString_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or type(java_a1) == "string") then return GDUtil.VariableString_j1_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.VariableString_j1_3(self, ...) end
    return GDUtil.VariableString_j1_2(self, ...)
end


function GDUtil:VariableChildCount_j1_1(array)
        return (array.n or #array)
end


function GDUtil:VariableChildCount_j1_2(array)
        return (array.n or #array)
end
function GDUtil:VariableChildCount(...)
    local count = select("#", ...)
    if count == 1 then return self:VariableChildCount_j1(...) end
    error("No method VariableChildCount takes " .. count .. " arguments")
end
GDUtil.VariableChildCount__jdispatcher = GDUtil.VariableChildCount
function GDUtil:VariableChildCount_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "string"))) then return GDUtil.VariableChildCount_j1_1(self, ...) end
    return GDUtil.VariableChildCount_j1_2(self, ...)
end


function GDUtil:GlobalVariable_j1_1(value)
        return value
end


function GDUtil:GlobalVariable_j1_2(value)
        value = value + 0.0
        return value
end


function GDUtil:GlobalVariable_j1_3(value)
        return value
end


function GDUtil:GlobalVariable_j1_4(value)
        return value
end
function GDUtil:GlobalVariable(...)
    local count = select("#", ...)
    if count == 1 then return self:GlobalVariable_j1(...) end
    error("No method GlobalVariable takes " .. count .. " arguments")
end
GDUtil.GlobalVariable__jdispatcher = GDUtil.GlobalVariable
function GDUtil:GlobalVariable_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or type(java_a1) == "string") then return GDUtil.GlobalVariable_j1_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.GlobalVariable_j1_3(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.GlobalVariable_j1_4(self, ...) end
    return GDUtil.GlobalVariable_j1_2(self, ...)
end


function GDUtil:GlobalVariableString_j1_1(value)
        return require("java.lang.Integer").toString(value)
end


function GDUtil:GlobalVariableString_j1_2(value)
        return require("java.lang.Long").toString(value)
end


function GDUtil:GlobalVariableString_j1_3(value)
        return value
end
function GDUtil:GlobalVariableString(...)
    local count = select("#", ...)
    if count == 1 then return self:GlobalVariableString_j1(...) end
    error("No method GlobalVariableString takes " .. count .. " arguments")
end
GDUtil.GlobalVariableString__jdispatcher = GDUtil.GlobalVariableString
function GDUtil:GlobalVariableString_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDUtil.GlobalVariableString_j1_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.GlobalVariableString_j1_2(self, ...) end
    return GDUtil.GlobalVariableString_j1_3(self, ...)
end


function GDUtil:GlobalVariableChildCount_j1_1(array)
        return (array.n or #array)
end


function GDUtil:GlobalVariableChildCount_j1_2(array)
        return (array.n or #array)
end


function GDUtil:GlobalVariableChildCount_j1_3(array)
        return (array.n or #array)
end
function GDUtil:GlobalVariableChildCount(...)
    local count = select("#", ...)
    if count == 1 then return self:GlobalVariableChildCount_j1(...) end
    error("No method GlobalVariableChildCount takes " .. count .. " arguments")
end
GDUtil.GlobalVariableChildCount__jdispatcher = GDUtil.GlobalVariableChildCount
function GDUtil:GlobalVariableChildCount_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "string"))) then return GDUtil.GlobalVariableChildCount_j1_1(self, ...) end
    if true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == "I") and (java_a1[1] == nil or math.type(java_a1[1]) == "integer"))) then return GDUtil.GlobalVariableChildCount_j1_2(self, ...) end
    return GDUtil.GlobalVariableChildCount_j1_3(self, ...)
end


function GDUtil:GlobalVarToJSON_j1_1(value)
        return value
end


function GDUtil:GlobalVarToJSON_j1_2(value)
        return require("java.lang.Integer").toString(value)
end


function GDUtil:GlobalVarToJSON_j1_3(value)
        return require("java.lang.Long").toString(value)
end
function GDUtil:GlobalVarToJSON(...)
    local count = select("#", ...)
    if count == 1 then return self:GlobalVarToJSON_j1(...) end
    error("No method GlobalVarToJSON takes " .. count .. " arguments")
end
GDUtil.GlobalVarToJSON__jdispatcher = GDUtil.GlobalVarToJSON
function GDUtil:GlobalVarToJSON_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or type(java_a1) == "string") then return GDUtil.GlobalVarToJSON_j1_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.GlobalVarToJSON_j1_2(self, ...) end
    return GDUtil.GlobalVarToJSON_j1_3(self, ...)
end


function GDUtil:ToJSONType(value)
        return value:getJSONType()
end


function GDUtil:ToJSON_j1_1(value)
        return value:toJSONAsString()
end


function GDUtil:ToJSON_j1_2(value)
        return value
end


function GDUtil:ToJSON_j1_3(value)
        return require("java.lang.Integer").toString(value)
end


function GDUtil:ToJSON_j1_4(value)
        return require("java.lang.Long").toString(value)
end
function GDUtil:ToJSON(...)
    local count = select("#", ...)
    if count == 1 then return self:ToJSON_j1(...) end
    error("No method ToJSON takes " .. count .. " arguments")
end
GDUtil.ToJSON__jdispatcher = GDUtil.ToJSON
function GDUtil:ToJSON_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or java_is(java_a1, "GDStructure")) then return GDUtil.ToJSON_j1_1(self, ...) end
    if true and (java_a1 == nil or type(java_a1) == "string") then return GDUtil.ToJSON_j1_2(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.ToJSON_j1_3(self, ...) end
    return GDUtil.ToJSON_j1_4(self, ...)
end


function GDUtil:SceneInstancesCount(size)
        return size
end


function GDUtil:MouseX_j0()
        return self.gameGlobalsFactory_pGDUtil.point:getX()
end


function GDUtil:MouseY_j0()
        return self.gameGlobalsFactory_pGDUtil.point:getY()
end


function GDUtil:MouseX_j2(layer, camera)
        local zoom = (function() if GDSceneGlobals.hasCurrent() then return GDSceneGlobals.current().instructions:cameraZoom(layer) else return 1.0 end end)()
        local offset = (((self:MouseX() - java_idiv(self:SceneWindowWidth(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return (((self:CameraX(layer, camera) + (((java_round_l((offset + 0.0) / zoom)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
function GDUtil:MouseX(...)
    local count = select("#", ...)
    if count == 0 then return self:MouseX_j0(...) end
    if count == 2 then return self:MouseX_j2(...) end
    error("No method MouseX takes " .. count .. " arguments")
end
GDUtil.MouseX__jdispatcher = GDUtil.MouseX


function GDUtil:MouseY_j2(layer, camera)
        local zoom = (function() if GDSceneGlobals.hasCurrent() then return GDSceneGlobals.current().instructions:cameraZoom(layer) else return 1.0 end end)()
        local offset = (((self:MouseY() - java_idiv(self:SceneWindowHeight(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return (((self:CameraY(layer, camera) + (((java_round_l((offset + 0.0) / zoom)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
function GDUtil:MouseY(...)
    local count = select("#", ...)
    if count == 0 then return self:MouseY_j0(...) end
    if count == 2 then return self:MouseY_j2(...) end
    error("No method MouseY takes " .. count .. " arguments")
end
GDUtil.MouseY__jdispatcher = GDUtil.MouseY


function GDUtil:CameraCenterX_j0()
        return self:CameraX("", 0)
end


function GDUtil:CameraCenterY_j0()
        return self:CameraY("", 0)
end


function GDUtil:CameraCenterX_j1(layer)
        return self:CameraX(layer, 0)
end


function GDUtil:CameraCenterY_j1(layer)
        return self:CameraY(layer, 0)
end


function GDUtil:CameraCenterX_j2(layer, camera)
        return self:CameraX(layer, camera)
end
function GDUtil:CameraCenterX(...)
    local count = select("#", ...)
    if count == 0 then return self:CameraCenterX_j0(...) end
    if count == 1 then return self:CameraCenterX_j1(...) end
    if count == 2 then return self:CameraCenterX_j2(...) end
    error("No method CameraCenterX takes " .. count .. " arguments")
end
GDUtil.CameraCenterX__jdispatcher = GDUtil.CameraCenterX


function GDUtil:CameraCenterY_j2(layer, camera)
        return self:CameraY(layer, camera)
end
function GDUtil:CameraCenterY(...)
    local count = select("#", ...)
    if count == 0 then return self:CameraCenterY_j0(...) end
    if count == 1 then return self:CameraCenterY_j1(...) end
    if count == 2 then return self:CameraCenterY_j2(...) end
    error("No method CameraCenterY takes " .. count .. " arguments")
end
GDUtil.CameraCenterY__jdispatcher = GDUtil.CameraCenterY


function GDUtil:CameraX_j0()
        return self:CameraX("", 0)
end


function GDUtil:CameraX_j2(layer, camera)
        return (((((function() if GDSceneGlobals.hasCurrent() then return GDSceneGlobals.current().instructions:cameraLeft(layer) else return 0 end end)()) + java_idiv(self:SceneWindowWidth(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
function GDUtil:CameraX(...)
    local count = select("#", ...)
    if count == 0 then return self:CameraX_j0(...) end
    if count == 2 then return self:CameraX_j2(...) end
    error("No method CameraX takes " .. count .. " arguments")
end
GDUtil.CameraX__jdispatcher = GDUtil.CameraX


function GDUtil:CameraY(layer, camera)
        return (((((function() if GDSceneGlobals.hasCurrent() then return GDSceneGlobals.current().instructions:cameraTop(layer) else return 0 end end)()) + java_idiv(self:SceneWindowHeight(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDUtil:CameraWidth_j0()
        return self:CameraWidth("", 0)
end


function GDUtil:CameraHeight_j0()
        return self:CameraHeight("", 0)
end


function GDUtil:CameraWidth_j2(layer, camera)
        return self:SceneWindowWidth()
end
function GDUtil:CameraWidth(...)
    local count = select("#", ...)
    if count == 0 then return self:CameraWidth_j0(...) end
    if count == 2 then return self:CameraWidth_j2(...) end
    error("No method CameraWidth takes " .. count .. " arguments")
end
GDUtil.CameraWidth__jdispatcher = GDUtil.CameraWidth


function GDUtil:CameraHeight_j2(layer, camera)
        return self:SceneWindowHeight()
end
function GDUtil:CameraHeight(...)
    local count = select("#", ...)
    if count == 0 then return self:CameraHeight_j0(...) end
    if count == 2 then return self:CameraHeight_j2(...) end
    error("No method CameraHeight takes " .. count .. " arguments")
end
GDUtil.CameraHeight__jdispatcher = GDUtil.CameraHeight


function GDUtil:TimerElapsedTime(timeDelayHelper)
        return java_ldiv(timeDelayHelper:getElapsed(self.globalsGameTickTimeDelayHelper.lastStartTime), 1000)
end


function GDUtil:GetArgumentAsNumber(value)
        return value
end


function GDUtil:trunc(value)
        value = value + 0.0
        return java_int(value)
end


function GDUtil:floor_j1_1(value)
        return value
end


function GDUtil:floor_j1_2(value)
        return (value + 0.0)
end


function GDUtil:floor_j1_3(value)
        value = value + 0.0
        return math.floor(value)
end


function GDUtil:floor_j1_4(value)
        value = value + 0.0
        return java_int(math.floor(value))
end
function GDUtil:floor(...)
    local count = select("#", ...)
    if count == 1 then return self:floor_j1(...) end
    error("No method floor takes " .. count .. " arguments")
end
GDUtil.floor__jdispatcher = GDUtil.floor
function GDUtil:floor_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDUtil.floor_j1_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.floor_j1_2(self, ...) end
    if true and type(java_a1) == "number" then return GDUtil.floor_j1_3(self, ...) end
    return GDUtil.floor_j1_4(self, ...)
end


function GDUtil:mod_j2_1(value, mod)
        value = value + 0.0
        mod = mod + 0.0
        return (java_fmod(value, mod))
end


function GDUtil:mod_j2_2(value, mod)
        return java_irem(value, mod)
end
function GDUtil:mod(...)
    local count = select("#", ...)
    if count == 2 then return self:mod_j2(...) end
    error("No method mod takes " .. count .. " arguments")
end
GDUtil.mod__jdispatcher = GDUtil.mod
function GDUtil:mod_j2(...)
    local java_a1, java_a2 = ...
    if true and math.type(java_a1) == "integer" and math.type(java_a2) == "integer" then return GDUtil.mod_j2_2(self, ...) end
    return GDUtil.mod_j2_1(self, ...)
end


function GDUtil:XFromAngleAndDistance(degrees, distance)
        degrees = degrees + 0.0
        distance = distance + 0.0
        return distance * math.cos(math.rad(degrees))
end


function GDUtil:YFromAngleAndDistance(degrees, distance)
        degrees = degrees + 0.0
        distance = distance + 0.0
        return distance * math.sin(math.rad(degrees))
end


function GDUtil:AngleDifference(first, second)
        first = first + 0.0
        second = second + 0.0
        return (require("java.lang.Math").IEEEremainder(first - second, 360.0) + 0.0)
end


function GDUtil:AngleBetweenPositions(x1, y1, x2, y2)
        x1 = x1 + 0.0
        y1 = y1 + 0.0
        x2 = x2 + 0.0
        y2 = y2 + 0.0
        return math.deg(math.atan(y2 - y1, x2 - x1))
end


function GDUtil:clamp(value, minimum, maximum)
        return math.min(maximum, math.max(minimum, value))
end


function GDUtil:round_j1_1(value)
        return value
end


function GDUtil:round_j1_2(value)
        return value
end


function GDUtil:round_j1_3(value)
        value = value + 0.0
        return java_round_l(value)
end


function GDUtil:round_j1_4(value)
        value = value + 0.0
        return (java_round_i(value) + 0.0)
end
function GDUtil:round(...)
    local count = select("#", ...)
    if count == 1 then return self:round_j1(...) end
    error("No method round takes " .. count .. " arguments")
end
GDUtil.round__jdispatcher = GDUtil.round
function GDUtil:round_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDUtil.round_j1_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.round_j1_2(self, ...) end
    if true and type(java_a1) == "number" then return GDUtil.round_j1_3(self, ...) end
    return GDUtil.round_j1_4(self, ...)
end


function GDUtil:abs_j1_1(value)
        return (((math.abs(value)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDUtil:abs_j1_2(value)
        value = value + 0.0
        return math.abs(value)
end


function GDUtil:abs_j1_3(value)
        value = value + 0.0
        return math.abs(value)
end
function GDUtil:abs(...)
    local count = select("#", ...)
    if count == 1 then return self:abs_j1(...) end
    error("No method abs takes " .. count .. " arguments")
end
GDUtil.abs__jdispatcher = GDUtil.abs
function GDUtil:abs_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDUtil.abs_j1_1(self, ...) end
    if true and type(java_a1) == "number" then return GDUtil.abs_j1_2(self, ...) end
    return GDUtil.abs_j1_3(self, ...)
end


function GDUtil:log2(value)
        return math.log((value + 0.0))
end


function GDUtil:sqrt(value)
        value = value + 0.0
        return math.sqrt(value)
end


function GDUtil:sin(angle)
        angle = angle + 0.0
        return math.sin(angle)
end


function GDUtil:cos(angle)
        angle = angle + 0.0
        return math.cos(angle)
end


function GDUtil:min_j2_1(first, second)
        first = first + 0.0
        second = second + 0.0
        return java_fmin(first, second)
end


function GDUtil:max_j2_1(first, second)
        first = first + 0.0
        second = second + 0.0
        return java_fmax(first, second)
end


function GDUtil:min_j2_2(min, max)
        return math.min(min, max)
end
function GDUtil:min(...)
    local count = select("#", ...)
    if count == 2 then return self:min_j2(...) end
    error("No method min takes " .. count .. " arguments")
end
GDUtil.min__jdispatcher = GDUtil.min
function GDUtil:min_j2(...)
    local java_a1, java_a2 = ...
    if true and math.type(java_a1) == "integer" and math.type(java_a2) == "integer" then return GDUtil.min_j2_2(self, ...) end
    return GDUtil.min_j2_1(self, ...)
end


function GDUtil:max_j2_2(min, max)
        return math.max(min, max)
end
function GDUtil:max(...)
    local count = select("#", ...)
    if count == 2 then return self:max_j2(...) end
    error("No method max takes " .. count .. " arguments")
end
GDUtil.max__jdispatcher = GDUtil.max
function GDUtil:max_j2(...)
    local java_a1, java_a2 = ...
    if true and math.type(java_a1) == "integer" and math.type(java_a2) == "integer" then return GDUtil.max_j2_2(self, ...) end
    return GDUtil.max_j2_1(self, ...)
end


function GDUtil:ceil(value)
        value = value + 0.0
        return java_int(math.ceil(value))
end


function GDUtil:ToRad(angdeg)
        angdeg = angdeg + 0.0
        return angdeg
end


function GDUtil:Time(field)
        local now = Date.new()
        do
            local switch_value = field
            if switch_value == "timestamp" then
                return now:getTime()
            elseif switch_value == "hour" then
                return now:getHours()
            elseif switch_value == "min" then
                return now:getMinutes()
            elseif switch_value == "sec" then
                return now:getSeconds()
            elseif switch_value == "mday" then
                return now:getDate()
            elseif switch_value == "mon" then
                return now:getMonth()
            elseif switch_value == "year" then
                return now:getYear()
            elseif switch_value == "wday" then
                return now:getDay()
            elseif switch_value == "yday" then
                return java_ldiv((now:getTime() - Date.new(now:getYear(), 0, 0):getTime()), 86400000)
            else
                return 0
            end
            ::switch_N80086::
        end
end


function GDUtil:TimeFromStart()
        return java_ldiv(self.globalsGameTickTimeDelayHelper:getTimeFromStart(), 100)
end


function GDUtil:NewLine()
        return self.commonSeps_pGDUtil.NEW_LINE
end


function GDUtil:LastTouchId()
        return 0
end


function GDUtil:LastEndedTouchId()
        return 0
end


function GDUtil:StartedTouchCount()
        return GDSceneGlobals.current().instructions:startedTouches()
end


function GDUtil:StartedTouchId(index)
        return GDSceneGlobals.current().instructions:startedId(index)
end


function GDUtil:TouchX_j1(touchId)
        return GDSceneGlobals.current().instructions:touchCoordinate(touchId, true)
end


function GDUtil:TouchY_j1(touchId)
        return GDSceneGlobals.current().instructions:touchCoordinate(touchId, false)
end


function GDUtil:TouchX_j3(touchId, name, unknown)
        return (((self:TouchX(touchId) + GDSceneGlobals.current().instructions:cameraLeft(name)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
function GDUtil:TouchX(...)
    local count = select("#", ...)
    if count == 1 then return self:TouchX_j1(...) end
    if count == 3 then return self:TouchX_j3(...) end
    error("No method TouchX takes " .. count .. " arguments")
end
GDUtil.TouchX__jdispatcher = GDUtil.TouchX


function GDUtil:TouchY_j3(touchId, name, unknown)
        return (((self:TouchY(touchId) + GDSceneGlobals.current().instructions:cameraTop(name)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
function GDUtil:TouchY(...)
    local count = select("#", ...)
    if count == 1 then return self:TouchY_j1(...) end
    if count == 3 then return self:TouchY_j3(...) end
    error("No method TouchY takes " .. count .. " arguments")
end
GDUtil.TouchY__jdispatcher = GDUtil.TouchY


function GDUtil:ToNumber(string_)
        return require("java.lang.Float").parseFloat(string_)
end


function GDUtil:StrLength(string_)
        return #string_
end


function GDUtil:StrFind(string_, key)
        return ((string.find(string_, key, 1, true) or 0) - 1)
end


function GDUtil:StrReplaceAll(string_, find, replace)
        return string_:replace(find, replace)
end


function GDUtil:SubStr(string_, startIndex, endIndex)
        return string.sub(string_, (startIndex) + 1, endIndex)
end


function GDUtil:ToString_j1_1(value)
        return value
end


function GDUtil:ToString_j1_2(value)
        if self:abs(value) > 499 then
            return require("java.lang.Integer").toString(value)
        else
            return self.smallIntegerSingletonFactory_pGDUtil:getString(value)
        end
end


function GDUtil:ToString_j1_3(value)
        return require("java.lang.Long").toString(value)
end


function GDUtil:LargeNumberToString_j1_1(value)
        return require("java.lang.Long").toString(value)
end


function GDUtil:LargeNumberToString_j1_2(value)
        value = value + 0.0
        return require("java.lang.Long").toString(java_long(value))
end
function GDUtil:LargeNumberToString(...)
    local count = select("#", ...)
    if count == 1 then return self:LargeNumberToString_j1(...) end
    error("No method LargeNumberToString takes " .. count .. " arguments")
end
GDUtil.LargeNumberToString__jdispatcher = GDUtil.LargeNumberToString
function GDUtil:LargeNumberToString_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDUtil.LargeNumberToString_j1_1(self, ...) end
    return GDUtil.LargeNumberToString_j1_2(self, ...)
end


function GDUtil:ToString_j1_4(value)
        value = value + 0.0
        self.fStringMaker_pGDUtil:delete(0, self.fStringMaker_pGDUtil:length())
        return require("allbinary_java").to_string(self.fStringMaker_pGDUtil:appendfloat(value))
end
function GDUtil:ToString(...)
    local count = select("#", ...)
    if count == 1 then return self:ToString_j1(...) end
    error("No method ToString takes " .. count .. " arguments")
end
GDUtil.ToString__jdispatcher = GDUtil.ToString
function GDUtil:ToString_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or type(java_a1) == "string") then return GDUtil.ToString_j1_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.ToString_j1_2(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.ToString_j1_3(self, ...) end
    return GDUtil.ToString_j1_4(self, ...)
end


function GDUtil:ToNotString(value)
        return value
end

GDUtil.instance_f = GDUtil.new()

return GDUtil

