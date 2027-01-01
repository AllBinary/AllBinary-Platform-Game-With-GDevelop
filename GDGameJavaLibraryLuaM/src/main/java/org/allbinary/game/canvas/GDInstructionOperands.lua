-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDInstructionOperands = {}
package.loaded["org.allbinary.game.canvas.GDInstructionOperands"] = GDInstructionOperands

local PositionFilter = {}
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

local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local Array = java_lazy("java.lang.reflect.Array")
local NumberFormat = java_lazy("java.text.NumberFormat")
local ArrayList = java_lazy("java.util.ArrayList")
local HashMap = java_lazy("java.util.HashMap")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDRichText = java_lazy("org.allbinary.game.layer.GDRichText")
local SoftJoystickInterface = java_lazy("org.allbinary.game.layer.SoftJoystickInterface")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GDCharacterSelector = java_lazy("org.allbinary.game.canvas.GDCharacterSelector")
local GDDialogueBox = java_lazy("org.allbinary.game.canvas.GDDialogueBox")
local GDDirectories = java_lazy("org.allbinary.game.canvas.GDDirectories")
local GDFieldPath = java_lazy("org.allbinary.game.canvas.GDFieldPath")
local GDGlobals = java_lazy("org.allbinary.game.canvas.GDGlobals")
local GDInstruction = java_lazy("org.allbinary.game.canvas.GDInstruction")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local GDInstructionVariables = java_lazy("org.allbinary.game.canvas.GDInstructionVariables")
local GDLinkedGrid = java_lazy("org.allbinary.game.canvas.GDLinkedGrid")
local GDRecolorizer = java_lazy("org.allbinary.game.canvas.GDRecolorizer")
local GDSceneGlobals = java_lazy("org.allbinary.game.canvas.GDSceneGlobals")
local GDShopDialog = java_lazy("org.allbinary.game.canvas.GDShopDialog")
local GDUpgradePicker = java_lazy("org.allbinary.game.canvas.GDUpgradePicker")
local GDWeaponHud = java_lazy("org.allbinary.game.canvas.GDWeaponHud")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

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

-- Resolve operands against the selected instance and the generated scene and game globals. 
-- class table GDInstructionOperands is declared before the requires
GDInstructionOperands.__index = GDInstructionOperands
GDInstructionOperands.className = "GDInstructionOperands"
GDInstructionOperands.javaClassName = "org.allbinary.game.canvas.GDInstructionOperands"
-- class table PositionFilter is declared before the requires
    PositionFilter.__index = PositionFilter
    PositionFilter.className = "PositionFilter"
    PositionFilter.javaClassName = "org.allbinary.game.canvas.GDInstructionOperands$PositionFilter"
    GDInstructionOperands.PositionFilter = PositionFilter

    function PositionFilter:_init_fields()
        if self.target == nil then self.target = nil end
        if self.horizontal == nil then self.horizontal = false end
        if self.op == nil then self.op = nil end
        if self.threshold == nil then self.threshold = nil end
        if self.inverted == nil then self.inverted = false end
    end
    

    function PositionFilter._jinit(self, target, horizontal, op, threshold, inverted)
        PositionFilter._init_fields(self)
            self.target = target
            self.horizontal = horizontal
            self.op = op
            self.threshold = threshold
            self.inverted = inverted
        return self
    end

    function PositionFilter.new(...)
        local self = setmetatable({}, PositionFilter)
        PositionFilter._jinit(self, ...)
        return self
    end


function GDInstructionOperands:_init_fields()
    if self.scene == nil then self.scene = nil end
    if self.game == nil then self.game = nil end
    if self.state == nil then self.state = nil end
    if self.variables == nil then self.variables = nil end
    self.util = GDUtil.getInstance()
    self.arguments = HashMap.new()
    self.selection = ArrayList.new()
    self.other_pGDInstructionOperands = ArrayList.new()
    self.context = java_new_array(nil, 0)
    if self.selected == nil then self.selected = 0 end
    self.nearestNode = -(1)
    self.instanceFilters = GDInstructionOperands.NO_FILTERS
    if self.pointerSource == nil then self.pointerSource = false end
    self.pointerSelection = ""
    self.countLayers_pGDInstructionOperands = ArrayList.new()
    self.positionFilters_pGDInstructionOperands = ArrayList.new()
    if self.pointOffsetX == nil then self.pointOffsetX = 0 end
    if self.pointOffsetY == nil then self.pointOffsetY = 0 end
end


function GDInstructionOperands.cardColor(id)
        id = id + 0.0
        return (function() if id <= ((((2 * GDInstructionOperands.RANKS_PER_SUIT - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) then return "Red" else return "Black" end end)()
end


-- throws Exception
function GDInstructionOperands:cardId(layer, behavior)
        local path = "__behavior." .. require("allbinary_java").to_string(behavior) .. ".CardId"
        if not (self.variables:has(layer.gdObject, path)) then
            return 0.0
        end
        return self:numericVariable(layer.gdObject, path)
end


-- throws Exception
function GDInstructionOperands:setCardId(layer, behavior, id)
        id = id + 0.0
        self.variables:set(layer.gdObject, "__behavior." .. require("allbinary_java").to_string(behavior) .. ".CardId", id)
end


function GDInstructionOperands.cardNumber(id, member)
        id = id + 0.0
        if (("Value") == member) then
            return java_fmod(id, (GDInstructionOperands.RANKS_PER_SUIT + 0.0))
        end
        if (("SuiteId") == member) then
            return math.floor(id / (GDInstructionOperands.RANKS_PER_SUIT + 0.0))
        end
        if (("Id") == member) then
            return id
        end
        error(require("java.lang.IllegalArgumentException").new("Unknown card property " .. require("allbinary_java").to_string(member)), 0)
end


-- throws Exception
function GDInstructionOperands:checkCard(layer, type, behavior, expression)
        local id = self:cardId(layer, behavior)
        if ("::CheckColor" == "" or string.sub(type, -#"::CheckColor") == "::CheckColor") then
            return (GDInstructionOperands.cardColor(id) == self:text(expression))
        end
        return rawequal(GDInstructionOperands.cardNumber(id, string.sub(type, (type:lastIndexOf("::Check") + 7) + 1)), self:number(expression))
end


function GDInstructionOperands:sourceLayer(candidates)
        if self.pointerSource then
            for java_i_N67828, candidate in require("allbinary_java").each(candidates) do
                if self.state:overPointer(candidate, self.util:MouseX(), self.util:MouseY()) then
                    return candidate
                end
            end
        end
        if self.nearestNode >= 0 and self.state.nearestByNode:containsKey(self.nearestNode) then
            local nearest = self.state.nearestByNode:get(self.nearestNode)
            if candidates:contains(nearest) then
                return nearest
            end
        end
        if self.selected < self.selection:size() and candidates:contains(self.selection:get(self.selected)) then
            return self.selection:get(self.selected)
        end
        for java_i_N68313, candidate in require("allbinary_java").each(self.context) do
            if not rawequal(candidate, nil) and candidates:contains(candidate) then
                return candidate
            end
        end
        return candidates:get(0)
end


function GDInstructionOperands:addPositionFilter(target, horizontal, op, threshold, inverted)
        self.positionFilters_pGDInstructionOperands:add(PositionFilter.new(target, horizontal, op, threshold, inverted))
end


-- throws Exception
function GDInstructionOperands:pickedCount(target, candidates)
        if self.positionFilters_pGDInstructionOperands:isEmpty() then
            return candidates:size()
        end
        local count = 0
        for java_i_N69372, candidate in require("allbinary_java").each(candidates) do
            local picked = true
            for java_i_N69407, filter in require("allbinary_java").each(self.positionFilters_pGDInstructionOperands) do
                if (filter.target == target) then
                    local position = ((function() if filter.horizontal then return candidate.gdObject:X() else return candidate.gdObject:Y() end end)() + 0.0)
                    if rawequal(filter.inverted, GDInstructionOperands.compare(position, filter.op, self:number(filter.threshold))) then
                        picked = false
                        break
                    end
                end
            end
            if picked then
                count = (((count + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return count
end


-- throws Exception
function GDInstructionOperands:countInstances(target, picked)
        if picked then
            self:collect(target, self.countLayers_pGDInstructionOperands)
        else
            self:collectScene(target, self.countLayers_pGDInstructionOperands)
        end
        return (function() if picked then return self:pickedCount(target, self.countLayers_pGDInstructionOperands) else return self.countLayers_pGDInstructionOperands:size() end end)()
end


function GDInstructionOperands._jinit(self, scene, game)
    GDInstructionOperands._init_fields(self)
        self.scene = scene
        self.game = game
        self.state = scene.instructions
        self.variables = self.state.variables
    return self
end

function GDInstructionOperands.new(...)
    local self = setmetatable({}, GDInstructionOperands)
    GDInstructionOperands._jinit(self, ...)
    return self
end


-- throws Exception
function GDInstructionOperands:collect(name, list)
        self:collectScene(name, list)
        if not ((#self.pointerSelection == 0)) and (self.pointerSelection == name) then
            for n = list:size() - 1, 0, -1 do
                if not (self.state:overPointer(list:get(n), self.util:MouseX(), self.util:MouseY())) then
                    list:remove(n)
                end
            end
        end
        for java_i_N70684, node in require("allbinary_java").each(self.instanceFilters) do
            self.state:picks(node):restrict(list)
        end
end


-- throws Exception
function GDInstructionOperands:copyGridFields(source, target, fields)
        if rawequal(source, nil) or rawequal(target, nil) or source:isDestroyed() or target:isDestroyed() then
            return false
        end
        for java_i_N70974, field in require("allbinary_java").each(fields) do
            do
            if not ((source.gdObject.name_f == field[1])) then
                goto continue_N70974
            end
            local path = field[2]
            local value = (function() if self.variables:has(source.gdObject, path) then return self.variables:get(source.gdObject, path) else return field[3] end end)()
            self.variables:set(target.gdObject, path, value)
            end
            ::continue_N70974::
        end
        return true
end


-- throws Exception
function GDInstructionOperands:collectScene(name, list)
        list:clear()
        if self.state.releasedGroups:containsKey(name) then
            local picked = self.state.releasedGroups:get(name)
            if not (picked:isDestroyed()) then
                list:add(picked)
            end
            return
        end
        self.variables:collect(self.scene, name, list)
        if list:isEmpty() then
            self.variables:collect(self.game, name, list)
        end
end


-- throws Exception
function GDInstructionOperands:owner(path)
        local dot = ((string.find(path, ".", 1, true) or 0) - 1)
        local bracket = ((string.find(path, "[", 1, true) or 0) - 1)
        local end_ = (function() if bracket < 0 then return dot else return (function() if dot < 0 then return bracket else return math.min(dot, bracket) end end)() end end)()
        local root = (function() if end_ < 0 then return path else return string.sub(path, (0) + 1, end_) end end)()
        if not (self.variables:has(self.scene, root)) and self.variables:has(self.game, root) then
            return self.game
        end
        return self.scene
end


function GDInstructionOperands.unquote(value)
        if value:length() >= 2 and value:startsWith("\"") and value:endsWith("\"") then
            local literal = value:substring(1, value:length() - 1)
            if ((string.find(literal, "\\", 1, true) or 0) - 1) < 0 then
                return literal
            end
            local text = require("java.lang.StringBuilder").new()
            for i = 0, #literal - 1 do
                local ch = string.sub(literal, (i) + 1, (i) + 1)
                if rawequal(ch, "\\") and (((i + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < #literal then
                    local escaped = (function(java_s, java_c) return string.sub(java_s, java_c + 1, java_c + 1) end)(literal, (function() local java_v = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) i = java_v return java_v end)())
                    if not rawequal(escaped, "\\") and not rawequal(escaped, "\"") then
                        text:append("\\")
                    end
                    text:append(escaped)
                else
                    text:append(ch)
                end
            end
            return require("allbinary_java").to_string(text)
        end
        return value
end


function GDInstructionOperands.compare(left, op, right)
        left = left + 0.0
        right = right + 0.0
        do
            local switch_value = op
            if switch_value == "=" or switch_value == "==" then
                return rawequal(left, right)
            elseif switch_value == "!=" or switch_value == "<>" then
                return not rawequal(left, right)
            elseif switch_value == "<" then
                return left < right
            elseif switch_value == "<=" then
                return left <= right
            elseif switch_value == ">" then
                return left > right
            elseif switch_value == ">=" then
                return left >= right
            else
                error(require("java.lang.IllegalArgumentException").new("Comparison " .. require("allbinary_java").to_string(op)), 0)
            end
            ::switch_N73216::
        end
end


function GDInstructionOperands:expressionProperty(anyType, name)
        return GDInstructionOperands.property(anyType, name)
end


function GDInstructionOperands.halfExtent(anyType, horizontal)
        local width = ((function() if horizontal then return anyType.width else return anyType.height end end)() + 0.0)
        local height = ((function() if horizontal then return anyType.height else return anyType.width end end)() + 0.0)
        local angle = java_fmod(anyType:Angle(), 180)
        if rawequal(angle, 0) then
            return width * 0.5
        end
        if rawequal((((math.abs(angle)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 90) then
            return height * 0.5
        end
        local radians = math.rad(angle)
        return (math.abs(math.cos(radians)) * width + math.abs(math.sin(radians)) * height) * 0.5
end


function GDInstructionOperands.edgeCoordinate(layer, side)
        local horizontal = (("BoundingBoxLeft") == side) or (("BoundingBoxRight") == side)
        return GDInstructionOperands.property(layer.gdObject, side) - (((function() if horizontal then return layer:spriteOriginX() else return layer:spriteOriginY() end end)()) + 0.0)
end


function GDInstructionOperands.movingCenter(layer, horizontal)
        local origin = (function() if horizontal then return layer:spriteOriginX() else return layer:spriteOriginY() end end)()
        if rawequal(origin, 0) then
            return GDInstructionOperands.property(layer.gdObject, (function() if horizontal then return "BoundingBoxCenterX" else return "BoundingBoxCenterY" end end)())
        end
        return ((function() if horizontal then return (layer.gdObject:X() + 0.0) + (layer.gdObject.width + 0.0) * 0.5 else return (layer.gdObject:Y() + 0.0) + (layer.gdObject.height + 0.0) * 0.5 end end)()) - (origin + 0.0)
end


function GDInstructionOperands.distanceToClosestEdge(center, moving)
        local x = GDInstructionOperands.movingCenter(moving, true)
        local y = GDInstructionOperands.movingCenter(moving, false)
        local left = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft")
        local right = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight")
        local top = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop")
        local bottom = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom")
        if x >= left and x <= right and y >= top and y <= bottom then
            return java_fmin(java_fmin(x - left, right - x), java_fmin(y - top, bottom - y))
        end
        return require("java.lang.Math").hypot(x - java_fmax(left, java_fmin(right, x)), y - java_fmax(top, java_fmin(bottom, y)))
end


-- throws Exception
function GDInstructionOperands:rectangleObjects(name)
        if java_instanceof(self.arguments:get(name), GDGameLayer) then
            self.other_pGDInstructionOperands:clear()
            self.other_pGDInstructionOperands:add(self.arguments:get(name))
        else
            self:collect(name, self.other_pGDInstructionOperands)
        end
end


function GDInstructionOperands.property(anyType, name)
        do
            local switch_value = name
            if switch_value == "Opacity" then
                return anyType.opacity
            elseif switch_value == "CurrentTime" then
                return anyType.video:time()
            elseif switch_value == "Duration" then
                return anyType.video:duration()
            elseif switch_value == "Volume" then
                return (anyType.video:volume() + 0.0)
            elseif switch_value == "PlaybackSpeed" then
                return 1.0
            elseif switch_value == "Width" then
                return (anyType.width + 0.0)
            elseif switch_value == "Height" then
                return (anyType.height + 0.0)
            elseif switch_value == "X" then
                return (anyType:X() + 0.0)
            elseif switch_value == "Y" then
                return (anyType:Y() + 0.0)
            elseif switch_value == "BoundingBoxLeft" then
                return (anyType:X() + 0.0) + (anyType.width + 0.0) * 0.5 - GDInstructionOperands.halfExtent(anyType, true)
            elseif switch_value == "BoundingBoxTop" then
                return (anyType:Y() + 0.0) + (anyType.height + 0.0) * 0.5 - GDInstructionOperands.halfExtent(anyType, false)
            elseif switch_value == "CenterX" or switch_value == "BoundingBoxCenterX" then
                return (anyType:X() + 0.0) + (anyType.width + 0.0) * (0.5 - anyType.maskAnchorX)
            elseif switch_value == "CenterY" or switch_value == "BoundingBoxCenterY" then
                return (anyType:Y() + 0.0) + (anyType.height + 0.0) * (0.5 - anyType.maskAnchorY)
            elseif switch_value == "BoundingBoxRight" then
                return (anyType:X() + 0.0) + (anyType.width + 0.0) * 0.5 + GDInstructionOperands.halfExtent(anyType, true)
            elseif switch_value == "BoundingBoxBottom" then
                return (anyType:Y() + 0.0) + (anyType.height + 0.0) * 0.5 + GDInstructionOperands.halfExtent(anyType, false)
            elseif switch_value == "Animation" then
                return (anyType.animation + 0.0)
            elseif switch_value == "AnimationSpeedScale" then
                return anyType.timeScale
            elseif switch_value == "SpineObject::Animation" or switch_value == "SpineObject::SpineObject::Animation" then
                return anyType.animationMixingDuration
            elseif switch_value == "ZOrder" then
                return ((((anyType.zOrder - anyType.placementDepthBase) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
            elseif switch_value == "Direction" then
                return (anyType:directionOrAngle() + 0.0)
            elseif switch_value == "ScaleX" then
                return anyType.scaleX
            elseif switch_value == "ScaleY" then
                return anyType.scaleY
            elseif switch_value == "Angle" then
                return (anyType:Angle() + 0.0)
            else
                error(require("java.lang.IllegalArgumentException").new("Object property " .. require("allbinary_java").to_string(name)), 0)
            end
            ::switch_N76153::
        end
end


function GDInstructionOperands.operator(expression, operators)
        local depth = 0
        local last = -(1)
        local quoted = false
        do
            local i = 0
            while i < #expression do
            do
            local ch = string.sub(expression, (i) + 1, (i) + 1)
            if quoted and rawequal(ch, "\\") then
                i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                goto continue_N77650
            end
            if rawequal(ch, "\"") then
                quoted = not (quoted)
            end
            if quoted then
                goto continue_N77650
            end
            if rawequal(ch, "(") or rawequal(ch, "[") then
                depth = (((depth + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
            if rawequal(ch, ")") or rawequal(ch, "]") then
                depth = (((depth - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
            if depth < 0 then
                error(require("java.lang.IllegalArgumentException").new("Unbalanced expression " .. require("allbinary_java").to_string(expression)), 0)
            end
            if rawequal(depth, 0) and ((string.find(operators, ch, 1, true) or 0) - 1) >= 0 then
                local previous = (((i - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                while previous >= 0 and (string.match(string.sub(expression, (previous) + 1, (previous) + 1), "^%s$") ~= nil) do
                    previous = (((previous - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
                if previous < 0 or ((string.find(("+-*/("), string.sub(expression, (previous) + 1, (previous) + 1), 1, true) or 0) - 1) >= 0 then
                    goto continue_N77650
                end
                if previous > 0 and ((string.find(("eE"), string.sub(expression, (previous) + 1, (previous) + 1), 1, true) or 0) - 1) >= 0 and (string.match(string.sub(expression, ((((previous - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, ((((previous - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1), "^%d$") ~= nil) and (rawequal(ch, "+") or rawequal(ch, "-")) then
                    goto continue_N77650
                end
                last = i
            end
            end
            ::continue_N77650::
            i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        if not rawequal(depth, 0) or quoted then
            error(require("java.lang.IllegalArgumentException").new("Unbalanced expression " .. require("allbinary_java").to_string(expression)), 0)
        end
        return last
end


function GDInstructionOperands.term(value)
        local term = value:trim()
        if (string.sub(term, 1, #"this.gdUtil.") == "this.gdUtil.") then
            return string.sub(term, (#("this.gdUtil.")) + 1)
        end
        if (string.sub(term, 1, #"gdUtil.") == "gdUtil.") then
            return string.sub(term, (#("gdUtil.")) + 1)
        end
        return term
end


function GDInstructionOperands.path(value)
        local name = value:trim()
        if (string.sub(name, 1, #"this.globals.") == "this.globals.") then
            return string.sub(name, (#("this.globals.")) + 1)
        end
        if (string.sub(name, 1, #"this.gameGlobals.") == "this.gameGlobals.") then
            return string.sub(name, (#("this.gameGlobals.")) + 1)
        end
        if (string.sub(name, 1, #"globals.") == "globals.") then
            return string.sub(name, (#("globals.")) + 1)
        end
        if (string.sub(name, 1, #"gameGlobals.") == "gameGlobals.") then
            return string.sub(name, (#("gameGlobals.")) + 1)
        end
        if (string.sub(name, 1, #"this.") == "this.") then
            return string.sub(name, (#("this.")) + 1)
        end
        return name
end


-- throws Exception
function GDInstructionOperands:scope(expression)
        if (string.sub(expression, 1, #"this.gameGlobals.") == "this.gameGlobals.") or (string.sub(expression, 1, #"gameGlobals.") == "gameGlobals.") then
            return self.game
        end
        if (string.sub(expression, 1, #"this.") == "this.") or (string.sub(expression, 1, #"globals.") == "globals.") then
            return self.scene
        end
        return self:owner(expression)
end


function GDInstructionOperands.stringValue(value)
        if (type(value) == "number") then
            local number = value
            if rawequal((number + 0.0), (require("allbinary_java").number_value(number, "longValue") + 0.0)) then
                return require("java.lang.Long").toString(require("allbinary_java").number_value(number, "longValue"))
            end
        end
        return require("allbinary_java").to_string(value)
end


-- throws Exception
function GDInstructionOperands:variableText(owner, path)
        local open = ((string.find(path, "[", 1, true) or 0) - 1)
        if open > 0 and ("]" == "" or string.sub(path, -#"]") == "]") and not ((string.find(path, "][", 1, true) ~= nil)) then
            local base = string.sub(path, (0) + 1, open)
            if self.variables:has(owner, base) then
                local array = self.variables:get(owner, base)
                if require("allbinary_java").get_class(array):isArray() then
                    local index = java_int(self:number(string.sub(path, ((((open + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, #path - 1)))
                    if index < 0 or index >= Array.getLength(array) then
                        return ""
                    end
                    return GDInstructionOperands.stringValue(Array.get(array, index))
                end
            end
        end
        if not (self.variables:has(owner, path)) then
            return ""
        end
        return GDInstructionOperands.stringValue(self.variables:get(owner, path))
end


function GDInstructionOperands.channel(hue, saturation, lightness, offset)
        hue = hue + 0.0
        saturation = saturation + 0.0
        lightness = lightness + 0.0
        local k = java_fmod(((offset + 0.0) + hue / 30.0), 12.0)
        local amplitude = saturation * java_fmin(lightness, 1.0 - lightness)
        local factor = java_fmax(-(1), java_fmin(1, java_fmin(k - 3.0, 9.0 - k)))
        return (((java_round_l(255.0 * (lightness - amplitude * factor))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


-- throws Exception
function GDInstructionOperands:rgbMean(arguments)
        local last = GDInstructionOperands.operator(arguments, ",")
        local first = GDInstructionOperands.operator(arguments:substring(0, last), ",")
        local low = GDRichText.rgb(self:text(arguments:substring(0, first)))
        local high = GDRichText.rgb(self:text(arguments:substring((((first + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), last)))
        local ratio = self:number(arguments:substring((((last + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        local color = require("java.lang.StringBuilder").new()
        for shift = 16, 0, -8 do
            if shift < 16 then
                color:append(";")
            end
            local a = (((((low) & 0xFFFFFFFF) >> ((shift) & 31) ~ 0x80000000) - 0x80000000)) & 255
            local b = (((((high) & 0xFFFFFFFF) >> ((shift) & 31) ~ 0x80000000) - 0x80000000)) & 255
            color:append(math.max(0, math.min(255, (((java_round_l((a + 0.0) + ratio * ((b - a) + 0.0))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))))
        end
        return require("allbinary_java").to_string(color)
end


-- throws Exception
function GDInstructionOperands:hslToRgb(arguments)
        local last = GDInstructionOperands.operator(arguments, ",")
        if last <= 0 then
            error(require("java.lang.IllegalArgumentException").new("Expected HSL components"), 0)
        end
        local first = GDInstructionOperands.operator(arguments:substring(0, last), ",")
        if first <= 0 or GDInstructionOperands.operator(arguments:substring(0, first), ",") >= 0 then
            error(require("java.lang.IllegalArgumentException").new("Expected three HSL components"), 0)
        end
        local hue = java_fmod((java_fmod(self:number(arguments:substring(0, first)), 360.0) + 360.0), 360.0)
        local saturation = java_fmax(0, java_fmin(100, self:number(arguments:substring((((first + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), last)))) / 100.0
        local lightness = java_fmax(0, java_fmin(100, self:number(arguments:substring((((last + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))))) / 100.0
        return require("allbinary_java").to_string(GDInstructionOperands.channel(hue, saturation, lightness, 0)) .. ";" .. require("allbinary_java").to_string(GDInstructionOperands.channel(hue, saturation, lightness, 8)) .. ";" .. require("allbinary_java").to_string(GDInstructionOperands.channel(hue, saturation, lightness, 4))
end


-- throws Exception
function GDInstructionOperands:cameraLayer(arguments)
        local comma = GDInstructionOperands.operator(arguments, ",")
        return self:text((function() if comma < 0 then return arguments else return arguments:substring(0, comma) end end)())
end


-- throws Exception
function GDInstructionOperands:structurePath(raw)
        local path = GDInstructionOperands.path(raw)
        local result = require("java.lang.StringBuilder").new()
        local start = 0
        local open = ((string.find(path, "[", 1, true) or 0) - 1)
        while open >= 0 do
            local end_ = ((string.find(path, "]", (open) + 1, true) or 0) - 1)
            if rawequal(end_, -(1)) then
                return path
            end
            local identifier = string.sub(path, ((((open + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, end_)
            local base = string.sub(path, (0) + 1, open)
            local arrayOwner = self:owner(base)
            if rawequal(start, 0) and self.variables:has(arrayOwner, base) and require("allbinary_java").get_class(self.variables:get(arrayOwner, base)):isArray() then
                result:append(base):append("."):append(java_int(self:number(identifier)))
            elseif ((string.find(identifier, ".", 1, true) or 0) - 1) > 0 and not ((string.sub(identifier, 1, #"\"") == "\"")) then
                result:append(path, start, open):append("."):append(self:text(identifier))
            elseif self.arguments:containsKey(identifier) then
                result:append(path, start, open):append("."):append(self.arguments:get(identifier))
            elseif (string.sub(identifier, 1, #"\"") == "\"") or (")" == "" or string.sub(identifier, -#")") == ")") then
                result:append(path, start, open):append("."):append(self:text(identifier))
            else
                result:append(path, start, open):append("."):append(identifier)
            end
            start = (((end_ + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            open = ((string.find(path, "[", (start) + 1, true) or 0) - 1)
        end
        return require("allbinary_java").to_string(result:append(string.sub(path, (start) + 1)))
end


-- throws Exception
function GDInstructionOperands:objectText(name, field)
        self:collect(name, self.other_pGDInstructionOperands)
        if self.other_pGDInstructionOperands:isEmpty() then
            return ""
        end
        local owner = self:sourceLayer(self.other_pGDInstructionOperands).gdObject
        return (function() if self.variables:has(owner, field) then return self:variableText(owner, field) else return "" end end)()
end


-- throws Exception
function GDInstructionOperands:choose(argument)
        local choices = self:text(argument):split(",", -(1))
        return choices[self.util:Random((choices.n or #choices) - 1) + 1]
end


function GDInstructionOperands.parseChoice(raw)
        local value = string.match(raw, "^%s*(.-)%s*$")
        local index = (function() if value:startsWith("+") or value:startsWith("-") then return 1 else return 0 end end)()
        local start = index
        while index < value:length() and value:charAt(index) >= "0" and value:charAt(index) <= "9" do
            index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        local digits = (((index - start) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if index < value:length() and rawequal(value:charAt(index), ".") then
            index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            while index < value:length() and value:charAt(index) >= "0" and value:charAt(index) <= "9" do
                index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                digits = (((digits + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        if rawequal(digits, 0) then
            return (require("java.lang.Double").NaN + 0.0)
        end
        if index < value:length() and (rawequal(value:charAt(index), "E") or rawequal(value:charAt(index), "e")) then
            local exp = (function() local java_v = index index = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)()
            if index < value:length() and (rawequal(value:charAt(index), "-") or rawequal(value:charAt(index), "+")) then
                index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
            local after = index
            while index < value:length() and value:charAt(index) >= "0" and value:charAt(index) <= "9" do
                index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
            if rawequal(index, after) then
                index = exp
            end
        end
        return require("java.lang.Double").parseDouble(value:substring(0, index))
end


function GDInstructionOperands:digits(value, size)
        local text = require("java.lang.Long").toString(value)
        return (function() if text:length() < size then return require("allbinary_java").to_string(string.sub(("000"), (0) + 1, (((size - text:length()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) .. require("allbinary_java").to_string(text) else return text end end)()
end


-- throws Exception
function GDInstructionOperands:text(value)
        local expression = GDInstructionOperands.term(value)
        if (#expression == 0) or (expression == "EMPTY_STRING") then
            return ""
        end
        local plus = GDInstructionOperands.operator(expression, "+")
        if plus > 0 then
            return require("allbinary_java").to_string(self:text(string.sub(expression, (0) + 1, plus))) .. require("allbinary_java").to_string(self:text(string.sub(expression, ((((plus + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)))
        end
        if (string.sub(expression, 1, #"\"") == "\"") then
            return GDInstructionOperands.unquote(expression)
        end
        if (".ClickedButtonId()" == "" or string.sub(expression, -#".ClickedButtonId()") == ".ClickedButtonId()") then
            local objectName = GDInstructionOperands.path(string.sub(expression, (0) + 1, ((string.find(expression, ".ClickedButtonId()", 1, true) or 0) - 1)))
            return self.state.titleClicks:getOrDefault(objectName, "")
        end
        local open = ((string.find(expression, "(", 1, true) or 0) - 1)
        if open >= 0 and (")" == "" or string.sub(expression, -#")") == ")") then
            local function_ = string.sub(expression, (0) + 1, open)
            local arg = string.match(string.sub(expression, ((((open + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, #expression - 1), "^%s*(.-)%s*$")
            if (string.sub(function_, 1, #"DialogueTree::") == "DialogueTree::") then
                local operation = GDInstructionOperands.term(string.sub(function_, (#("DialogueTree::")) + 1))
                if (("Option") == operation) then
                    return self.state.dialogue:option(java_int(self:number(arg)))
                end
                if (("OptionsCount") == operation) then
                    return require("java.lang.Integer").toString(self.state.dialogue:optionCount())
                end
                return self.state.dialogue:expression(operation, GDInstructionOperands.unquote(arg))
            end
            if (".PickedChoice" == "" or string.sub(function_, -#".PickedChoice") == ".PickedChoice") or (".FocusedChoice" == "" or string.sub(function_, -#".FocusedChoice") == ".FocusedChoice") or (".Speaker" == "" or string.sub(function_, -#".Speaker") == ".Speaker") or (".Portrait" == "" or string.sub(function_, -#".Portrait") == ".Portrait") then
                self:collect(string.sub(function_, (0) + 1, ((string.find(function_, ".", 1, true) or 0) - 1)), self.other_pGDInstructionOperands)
                if not (self.other_pGDInstructionOperands:isEmpty()) then
                    local box = self:sourceLayer(self.other_pGDInstructionOperands).dialogueBox
                    if not rawequal(box, GDDialogueBox.EMPTY) then
                        if (".PickedChoice" == "" or string.sub(function_, -#".PickedChoice") == ".PickedChoice") then
                            return box:picked(self.state:frameIndex())
                        end
                        if (".FocusedChoice" == "" or string.sub(function_, -#".FocusedChoice") == ".FocusedChoice") then
                            return box:focusedChoice()
                        end
                        if (".Speaker" == "" or string.sub(function_, -#".Speaker") == ".Speaker") then
                            return box:speaker()
                        end
                        return box:portrait()
                    end
                end
            end
            if (".SelectedItem" == "" or string.sub(function_, -#".SelectedItem") == ".SelectedItem") or (".LockedItemChoice" == "" or string.sub(function_, -#".LockedItemChoice") == ".LockedItemChoice") or (".FocusedItem" == "" or string.sub(function_, -#".FocusedItem") == ".FocusedItem") then
                self:collect(string.sub(function_, (0) + 1, ((string.find(function_, ".", 1, true) or 0) - 1)), self.other_pGDInstructionOperands)
                if self.other_pGDInstructionOperands:isEmpty() then
                    return ""
                end
                local owner = self:sourceLayer(self.other_pGDInstructionOperands)
                if not rawequal(owner.characterSelector, GDCharacterSelector.EMPTY) then
                    if (".LockedItemChoice" == "" or string.sub(function_, -#".LockedItemChoice") == ".LockedItemChoice") then
                        return owner.characterSelector:lockedChoice()
                    end
                    if (".FocusedItem" == "" or string.sub(function_, -#".FocusedItem") == ".FocusedItem") then
                        return owner.characterSelector:focused()
                    end
                    return owner.characterSelector:selected()
                end
                return self:variableText(owner.gdObject, "SelectedItemId")
            end
            if (".ItemIcon" == "" or string.sub(function_, -#".ItemIcon") == ".ItemIcon") or (".EquippedItem" == "" or string.sub(function_, -#".EquippedItem") == ".EquippedItem") or (".FailureReason" == "" or string.sub(function_, -#".FailureReason") == ".FailureReason") then
                self:collect(string.sub(function_, (0) + 1, ((string.find(function_, ".", 1, true) or 0) - 1)), self.other_pGDInstructionOperands)
                if self.other_pGDInstructionOperands:isEmpty() then
                    return ""
                end
                local shop = self.other_pGDInstructionOperands:get(0).shop
                if (".FailureReason" == "" or string.sub(function_, -#".FailureReason") == ".FailureReason") then
                    return shop:failure()
                end
                return (function() if (".ItemIcon" == "" or string.sub(function_, -#".ItemIcon") == ".ItemIcon") then return shop:image(self:text(arg)) else return shop:equipped(self:text(arg)) end end)()
            end
            if (function_ == "SettingsDialog::ChoiceValue") or (function_ == "SettingsDialog::this.gdUtil.ChoiceValue") then
                return self.state.dialogs:label(self:text(arg))
            end
            if (string.find(function_, ".Swipe::", 1, true) ~= nil) and ("Average4Direction" == "" or string.sub(function_, -#"Average4Direction") == "Average4Direction") then
                return self.state.objectSwipe:average(false)
            end
            if (string.find(function_, ".Swipe::", 1, true) ~= nil) and ("Average8Direction" == "" or string.sub(function_, -#"Average8Direction") == "Average8Direction") then
                return self.state.objectSwipe:average(true)
            end
            do
                local switch_value = function_
                local globalTextPath
                local comma
                local source
                local values
                local last
                local first
                local whole
                local find
                local replacement
                local found
                local end_
                local split
                local original
                local begin
                local length
                local layoutComma
                local millis
                local clock
                if switch_value == "" then
                    return self:text(arg)
                elseif switch_value == "FileSystem.DesktopPath" or switch_value == "FileSystem::DesktopPath" or switch_value == "FileSystem::this.gdUtil.DesktopPath" then
                    return GDDirectories.getInstance():desktopPath()
                elseif switch_value == "FileSystem.DocumentsPath" or switch_value == "FileSystem::DocumentsPath" or switch_value == "FileSystem::this.gdUtil.DocumentsPath" then
                    return GDDirectories.getInstance():documentsPath()
                elseif switch_value == "FileSystem.PathDelimiter" or switch_value == "FileSystem::PathDelimiter" or switch_value == "FileSystem::this.gdUtil.PathDelimiter" then
                    return require("allbinary_java").to_string(FileSystem.PathDelimiter())
                elseif switch_value == "FileSystem.UserHomePath" or switch_value == "FileSystem::UserHomePath" or switch_value == "FileSystem::this.gdUtil.UserHomePath" then
                    return FileSystem.UserHomePath()
                elseif switch_value == "FileSystem.DirectoryName" or switch_value == "FileSystem::DirectoryName" or switch_value == "FileSystem::this.gdUtil.DirectoryName" then
                    return FileSystem.DirectoryName(self:text(arg))
                elseif switch_value == "FileSystem.ExtensionName" or switch_value == "FileSystem::ExtensionName" or switch_value == "FileSystem::this.gdUtil.ExtensionName" then
                    return FileSystem.ExtensionName(self:text(arg))
                elseif switch_value == "LastPressedKey" then
                    return self.state:lastPressedKey()
                elseif switch_value == "Toolbar::SelectedTool" or switch_value == "Toolbar::this.gdUtil.SelectedTool" then
                    return self.state.selectedTool
                elseif switch_value == "NewLine" then
                    return "\n"
                elseif switch_value == "GetArgumentAsString" then
                    return GDInstructionOperands.stringValue(self.arguments:getOrDefault(GDInstructionOperands.unquote(arg), ""))
                elseif switch_value == "VariableString" then
                    return self:variableText(self:scope(arg), (function() if (string.find(arg, "[", 1, true) ~= nil) then return self:structurePath(arg) else return GDInstructionOperands.path(arg) end end)())
                elseif switch_value == "GlobalVariableString" then
                    globalTextPath = (function() if (string.find(arg, "][", 1, true) ~= nil) or (string.find(arg, ".", 1, true) ~= nil) then return self:structurePath(arg) else return GDInstructionOperands.path(arg) end end)()
                    if self.game.implicitStructureStrings:containsKey(globalTextPath) then
                        return self.game.implicitStructureStrings:get(globalTextPath)
                    end
                    return self:variableText(self.game, globalTextPath)
                elseif switch_value == "Choose::RandomString" or switch_value == "Choose::this.gdUtil.RandomString" then
                    return self:choose(arg)
                elseif switch_value == "ArrayTools::Join" or switch_value == "ArrayTools::this.gdUtil.Join" then
                    comma = GDInstructionOperands.operator(arg, ",")
                    source = string.match(string.sub(arg, (0) + 1, comma), "^%s*(.-)%s*$")
                    values = self.variables:get(self:scope(source), GDInstructionOperands.path(source))
                    if not (java_instanceof(values, table)) then
                        return ""
                    end
                    return require("java.lang.String").join(self:text(string.sub(arg, ((((comma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)), values)
                elseif switch_value == "StrReplaceAll" or switch_value == "StrReplaceOne" then
                    last = GDInstructionOperands.operator(arg, ",")
                    first = GDInstructionOperands.operator(string.sub(arg, (0) + 1, last), ",")
                    whole = self:text(string.sub(arg, (0) + 1, first))
                    find = self:text(string.sub(arg, ((((first + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, last))
                    replacement = self:text(string.sub(arg, ((((last + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
                    if (function_ == "StrReplaceAll") then
                        return whole:replace(find, replacement)
                    end
                    found = ((string.find(whole, find, 1, true) or 0) - 1)
                    return (function() if found < 0 then return whole else return require("allbinary_java").to_string(string.sub(whole, (0) + 1, found)) .. require("allbinary_java").to_string(replacement) .. require("allbinary_java").to_string(string.sub(whole, ((((found + #find) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)) end end)()
                elseif switch_value == "SubStr" then
                    end_ = GDInstructionOperands.operator(arg, ",")
                    split = GDInstructionOperands.operator(string.sub(arg, (0) + 1, end_), ",")
                    original = self:text(string.sub(arg, (0) + 1, split))
                    begin = math.min(#original, math.max(0, java_int(self:number(string.sub(arg, ((((split + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, end_)))))
                    length = math.max(0, java_int(self:number(string.sub(arg, ((((end_ + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))))
                    return string.sub(original, (begin) + 1, (((begin + math.min(length, (((#original - begin) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                elseif switch_value == "VoiceRecognition::RetrieveStatus" or switch_value == "VoiceRecognition::this.gdUtil.RetrieveStatus" then
                    return self.state.voiceRecognition:status()
                elseif switch_value == "VoiceRecognition::RetrieveError" or switch_value == "VoiceRecognition::this.gdUtil.RetrieveError" then
                    return self.state.voiceRecognition:error()
                elseif switch_value == "VoiceRecognition::RetrievetResultText" or switch_value == "VoiceRecognition::this.gdUtil.RetrievetResultText" then
                    return self.state.voiceRecognition:result()
                elseif switch_value == "Gamepads::this.gdUtil.GamepadType" then
                    return self.state:gamepadType(java_int(self:number(arg)))
                elseif switch_value == "Gamepads::this.gdUtil.LastButtonString" then
                    layoutComma = GDInstructionOperands.operator(arg, ",")
                    return self.state:lastGamepadButton(java_int(self:number(string.sub(arg, (0) + 1, layoutComma))), self:text(string.sub(arg, ((((layoutComma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)))
                elseif switch_value == "CommonUtils::this.gdUtil.ToLocaleString" then
                    return NumberFormat.getNumberInstance():format(self:number(arg))
                elseif switch_value == "TimeFormatter::ClipTime" or switch_value == "TimeFormatter::this.gdUtil.ClipTime" then
                    do
                        local seconds = math.max(0, java_round_l(self:number(arg)))
                        local partial = require("allbinary_java").to_string(self:digits(java_fmod(java_ldiv(seconds, 60), 60), 2)) .. ":" .. require("allbinary_java").to_string(self:digits(java_fmod(seconds, 60), 2))
                        return (function() if seconds < 3600 then return partial else return require("allbinary_java").to_string(self:digits(java_ldiv(seconds, 3600), 2)) .. ":" .. require("allbinary_java").to_string(partial) end end)()
                    end
                elseif switch_value == "TimeFormatter::this.gdUtil.SecondsToHHMMSS000" then
                    millis = require("java.lang.Math").floorMod(java_long((self:number(arg) * 1000.0)), 86400000)
                    clock = require("allbinary_java").to_string(self:digits(java_ldiv(millis, 3600000), 2)) .. ":" .. require("allbinary_java").to_string(self:digits(java_fmod(java_ldiv(millis, 60000), 60), 2)) .. ":" .. require("allbinary_java").to_string(self:digits(java_fmod(java_ldiv(millis, 1000), 60), 2)) .. "." .. require("allbinary_java").to_string(self:digits(java_fmod(millis, 1000), 3))
                    return (function() if millis < 3600000 then return string.sub(clock, (3) + 1) else return clock end end)()
                elseif switch_value == "PlayerAuthentication::this.gdUtil.Username" then
                    return ""
                elseif switch_value == "SwipeGesture::Layer" or switch_value == "SwipeGesture::this.gdUtil.Layer" then
                    return self.state.swipe.layer
                elseif switch_value == "LargeNumberToString" or switch_value == "ToString" then
                    return GDInstructionOperands.stringValue(self:number(arg))
                elseif switch_value == "PlayingCard::Color" or switch_value == "PlayingCard::this.gdUtil.Color" then
                    return GDInstructionOperands.cardColor(self:number(arg))
                elseif switch_value == "ColorConversion::HslToRgb" or switch_value == "ColorConversion::this.gdUtil.HslToRgb" then
                    return self:hslToRgb(arg)
                elseif switch_value == "ColorConversion::RgbMean" or switch_value == "ColorConversion::this.gdUtil.RgbMean" then
                    return self:rgbMean(arg)
                else
                    if (".VariableString" == "" or string.sub(function_, -#".VariableString") == ".VariableString") and self.selected < self.selection:size() then
                        local anyType = self.selection:get(self.selected).gdObject
                        if (function_ == require("allbinary_java").to_string(anyType.name_f) .. ".VariableString") then
                            return self:variableText(anyType, GDInstructionOperands.path(arg))
                        end
                    end
                    if (".AnimationName" == "" or string.sub(function_, -#".AnimationName") == ".AnimationName") then
                        self:collect(string.sub(function_, (0) + 1, #function_ - #(".AnimationName")), self.other_pGDInstructionOperands)
                        if self.other_pGDInstructionOperands:isEmpty() then
                            return ""
                        end
                        local anyType = self:sourceLayer(self.other_pGDInstructionOperands).gdObject
                        return anyType:getAnimationFromIndex(anyType.animation)
                    end
                    if (".ObjectName" == "" or string.sub(function_, -#".ObjectName") == ".ObjectName") then
                        self:collect(string.sub(function_, (0) + 1, #function_ - #(".ObjectName")), self.other_pGDInstructionOperands)
                        return (function() if self.other_pGDInstructionOperands:isEmpty() then return "" else return self.other_pGDInstructionOperands:get(0).gdObject.name_f end end)()
                    end
                    if (".String" == "" or string.sub(function_, -#".String") == ".String") then
                        self:collect(string.sub(function_, (0) + 1, #function_ - #(".String")), self.other_pGDInstructionOperands)
                        return (function() if self.other_pGDInstructionOperands:isEmpty() then return "" else return self.other_pGDInstructionOperands:get(0):Text() end end)()
                    end
                    if ("GDGameLayer.Text" == "" or string.sub(function_, -#"GDGameLayer.Text") == "GDGameLayer.Text") then
                        self:collect(string.sub(function_, (0) + 1, #function_ - #("GDGameLayer.Text")), self.other_pGDInstructionOperands)
                        return (function() if self.other_pGDInstructionOperands:isEmpty() then return "" else return self:sourceLayer(self.other_pGDInstructionOperands):Text() end end)()
                    end
                    if (".VariableString" == "" or string.sub(function_, -#".VariableString") == ".VariableString") then
                        return self:objectText(string.sub(function_, (0) + 1, ((string.find(function_, ".", 1, true) or 0) - 1)), arg)
                    end
                    if (".Animation::Name" == "" or string.sub(function_, -#".Animation::Name") == ".Animation::Name") or (".Animation::this.gdUtil.Name" == "" or string.sub(function_, -#".Animation::this.gdUtil.Name") == ".Animation::this.gdUtil.Name") then
                        self:collect(string.sub(function_, (0) + 1, ((string.find(function_, ".", 1, true) or 0) - 1)), self.other_pGDInstructionOperands)
                        if self.other_pGDInstructionOperands:isEmpty() then
                            return ""
                        end
                        local animated = self:sourceLayer(self.other_pGDInstructionOperands).gdObject
                        return animated:getAnimationFromIndex(animated.animation)
                    end
                    if (".AnimationName" == "" or string.sub(function_, -#".AnimationName") == ".AnimationName") then
                        self:collect(string.sub(function_, (0) + 1, #function_ - #(".AnimationName")), self.other_pGDInstructionOperands)
                        if self.other_pGDInstructionOperands:isEmpty() then
                            return ""
                        end
                        local anyType = self:sourceLayer(self.other_pGDInstructionOperands).gdObject
                        return anyType:getAnimationFromIndex(anyType.animation)
                    end
                    if (".ObjectName" == "" or string.sub(function_, -#".ObjectName") == ".ObjectName") then
                        if not ((#self.state.clickedObject == 0)) then
                            return self.state.clickedObject
                        end
                        self:collect(string.sub(function_, (0) + 1, #function_ - 11), self.other_pGDInstructionOperands)
                        return (function() if self.other_pGDInstructionOperands:isEmpty() then return "" else return self.other_pGDInstructionOperands:get(0).gdObject.name_f end end)()
                    end
                    if (".Layer" == "" or string.sub(function_, -#".Layer") == ".Layer") then
                        local name = string.sub(function_, (0) + 1, #function_ - 6)
                        if java_instanceof(self.arguments:get(name), GDGameLayer) then
                            return (self.arguments:get(name)).gdObject.gdLayerName
                        end
                        if self.selected < self.selection:size() and (name == self.selection:get(self.selected).gdObject.name_f) then
                            return self.selection:get(self.selected).gdObject.gdLayerName
                        end
                        self:collect(name, self.other_pGDInstructionOperands)
                        return (function() if self.other_pGDInstructionOperands:isEmpty() then return "" else return self.other_pGDInstructionOperands:get(0).gdObject.gdLayerName end end)()
                    end
                    return GDInstructionOperands.stringValue(self:number(expression))
                end
                ::switch_N90049::
            end
        end
        if self.state.eventNumbers:containsKey(expression) then
            return GDInstructionOperands.stringValue(self.state.eventNumbers:get(expression))
        end
        if self.arguments:containsKey(expression) then
            return GDInstructionOperands.stringValue(self.arguments:get(expression))
        end
        local name = GDInstructionOperands.path(expression)
        local separator = ((string.find(expression, ".", 1, true) or 0) - 1)
        if separator > 0 and not ((string.sub(expression, 1, #"this.") == "this.")) and not ((string.sub(expression, 1, #"globals.") == "globals.")) and not ((string.sub(expression, 1, #"gameGlobals.") == "gameGlobals.")) then
            self:collect(string.sub(expression, (0) + 1, separator), self.other_pGDInstructionOperands)
            if not (self.other_pGDInstructionOperands:isEmpty()) then
                local data = self:sourceLayer(self.other_pGDInstructionOperands).gdObject
                local property = string.sub(expression, ((((separator + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)
                local arrayStart = ((string.find(property, "[", 1, true) or 0) - 1)
                if arrayStart > 0 and ("]" == "" or string.sub(property, -#"]") == "]") and self.variables:has(data, string.sub(property, (0) + 1, arrayStart)) then
                    return self:variableText(data, property)
                end
                if self.variables:has(data, property) then
                    return self:variableText(data, property)
                end
            end
        end
        local bracket = ((string.find(name, "[", 1, true) or 0) - 1)
        if bracket > 0 and ("]" == "" or string.sub(name, -#"]") == "]") and self.variables:has(self:owner(name), string.sub(name, (0) + 1, bracket)) then
            return self:variableText(self:owner(name), name)
        end
        local close = ((string.find(name, "].", ((((bracket + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, true) or 0) - 1)
        if bracket > 0 and close > bracket then
            local index = java_int(self:number(string.sub(name, ((((bracket + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, close)))
            local field = require("allbinary_java").to_string(string.sub(name, (0) + 1, (((bracket + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) .. require("allbinary_java").to_string(index) .. require("allbinary_java").to_string(string.sub(name, (close) + 1))
            if self.state.structureStrings:containsKey(field) then
                return self.state.structureStrings:get(field)
            end
            local childPath = self:structurePath(field)
            local childOwner = self:scope(expression)
            if self.variables:has(childOwner, childPath) then
                return self:variableText(childOwner, childPath)
            end
        end
        local scope = self:scope(expression)
        if self.variables:has(scope, name) then
            return self:variableText(scope, name)
        end
        local field = ((string.find(expression, ".", 1, true) or 0) - 1)
        if field > 0 and require("java.lang.Character").isJavaIdentifierStart(string.sub(expression, (0) + 1, (0) + 1)) then
            return self:objectText(string.sub(expression, (0) + 1, field), string.sub(expression, (require("allbinary_java").to_string(field) .. require("allbinary_java").to_string(1)) + 1))
        end
        return expression
end


-- throws Exception
function GDInstructionOperands:numericVariable(scope, path)
        if rawequal(scope, self.scene) and self.state.sliderNumbers:containsKey(path) then
            return (self.state.sliderNumbers:get(path) + 0.0)
        end
        if not (self.variables:has(scope, path)) then
            return 0.0
        end
        local value = self.variables:get(scope, path)
        if (type(value) == "number") then
            return ((value) + 0.0)
        end
        if (type(value) == "boolean") then
            return ((function() if require("allbinary_java").equals(true, value) then return 1 else return 0 end end)() + 0.0)
        end
        local literal = string.match(require("allbinary_java").to_string(value), "^%s*(.-)%s*$")
        if (#literal == 0) then
            return 0.0
        end
        return require("java.lang.Double").parseDouble(literal)
end


-- throws Exception
function GDInstructionOperands:behaviorValue(layer, function_, argument)
        local method = function_:replace("::this.gdUtil.", "::")
        if (string.find(method, ".PlayingCard::", 1, true) ~= nil) then
            return GDInstructionOperands.cardNumber(self:cardId(layer, "PlayingCard"), string.sub(method, (method:lastIndexOf("::") + 2) + 1))
        end
        if ("::AimingAngle" == "" or string.sub(method, -#"::AimingAngle") == "::AimingAngle") then
            return layer.gdObject:turret(string.sub(method, (((string.find(method, ".", 1, true) or 0) - 1) + 1) + 1, ((string.find(method, "::", 1, true) or 0) - 1))):angle()
        end
        if (".PathPainter::IntersectionX" == "" or string.sub(method, -#".PathPainter::IntersectionX") == ".PathPainter::IntersectionX") or (".PathPainter::IntersectionY" == "" or string.sub(method, -#".PathPainter::IntersectionY") == ".PathPainter::IntersectionY") then
            if self.state.fieldPaths:containsKey(layer) then
                local path = self.state.fieldPaths:get(layer)
                return (function() if ("IntersectionX" == "" or string.sub(method, -#"IntersectionX") == "IntersectionX") then return path.hitX else return path.hitY end end)()
            end
            local field = "__behavior.PathPainter.MarchingSquare" .. require("allbinary_java").to_string(string.sub(method, (((string.find(method, "::", 1, true) or 0) - 1) + 2) + 1))
            if self.variables:has(layer.gdObject, field) then
                return self:numericVariable(layer.gdObject, field)
            end
        end
        error(require("java.lang.IllegalArgumentException").new("Unknown behavior expression " .. require("allbinary_java").to_string(function_)), 0)
end


-- throws Exception
function GDInstructionOperands:groupCenter(group, horizontal)
        local layers = ArrayList.new()
        self:collect(string.match(group, "^%s*(.-)%s*$"), layers)
        local min = (require("java.lang.Double").POSITIVE_INFINITY + 0.0)
        local max = (require("java.lang.Double").NEGATIVE_INFINITY + 0.0)
        for java_i_N101092, layer in require("allbinary_java").each(layers) do
            do
            if layer:isDestroyed() then
                goto continue_N101092
            end
            min = java_fmin(min, GDInstructionOperands.property(layer.gdObject, (function() if horizontal then return "BoundingBoxLeft" else return "BoundingBoxTop" end end)()))
            max = java_fmax(max, GDInstructionOperands.property(layer.gdObject, (function() if horizontal then return "BoundingBoxRight" else return "BoundingBoxBottom" end end)()))
            end
            ::continue_N101092::
        end
        return (function() if min <= max then return (min + max) * 0.5 else return 0 end end)()
end


-- throws Exception
function GDInstructionOperands:betweenPositions(coordinates, distance)
        local third = GDInstructionOperands.operator(coordinates, ",")
        local second = GDInstructionOperands.operator(string.sub(coordinates, (0) + 1, third), ",")
        local first = GDInstructionOperands.operator(string.sub(coordinates, (0) + 1, second), ",")
        local x1 = self:number(string.sub(coordinates, (0) + 1, first))
        local y1 = self:number(string.sub(coordinates, ((((first + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, second))
        local x2 = self:number(string.sub(coordinates, ((((second + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, third))
        local y2 = self:number(string.sub(coordinates, ((((third + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
        if distance then
            return require("java.lang.Math").hypot(x2 - x1, y2 - y1)
        end
        return math.deg(math.atan(y2 - y1, x2 - x1))
end


-- throws Exception
function GDInstructionOperands:number(value)
        local expression = GDInstructionOperands.term(value)
        if (#expression == 0) then
            return 0.0
        end
        if (expression == "gameTickTimeDelayHelper.startTime") or (expression == "this.gameTickTimeDelayHelper.startTime") then
            return (self.util.globalsGameTickTimeDelayHelper.startTime + 0.0)
        end
        local try_ok, try_error, try_value = pcall(function()
            do return "__jreturn", require("java.lang.Double").parseDouble(expression) end
        end)
        if not try_ok then
            try_error = require("allbinary_java").throwable(try_error)
            if require("allbinary_java").catches(try_error, "NumberFormatException") then
                try_ok = true
                local notLiteral = try_error
            end
        end
        if not try_ok then error(try_error, 0) end
        if try_ok and try_error == "__jreturn" then return try_value end
        local split = GDInstructionOperands.operator(expression, "+-")
        if split < 0 then
            split = GDInstructionOperands.operator(expression, "*/")
        end
        if split > 0 then
            local left = self:number(string.sub(expression, (0) + 1, split))
            local right = self:number(string.sub(expression, ((((split + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
            do
                local switch_value = string.sub(expression, (split) + 1, (split) + 1)
                if switch_value == "+" then
                    return left + right
                elseif switch_value == "-" then
                    return left - right
                elseif switch_value == "*" then
                    return left * right
                else
                    return left / right
                end
                ::switch_N102907::
            end
        end
        if (string.sub(expression, 1, #"-") == "-") then
            return -(self:number(string.sub(expression, (1) + 1)))
        end
        local open = ((string.find(expression, "(", 1, true) or 0) - 1)
        if open >= 0 and (")" == "" or string.sub(expression, -#")") == ")") then
            local function_ = string.sub(expression, (0) + 1, open)
            local arg = string.sub(expression, ((((open + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, #expression - 1)
            if (string.find(function_, ".Swipe::", 1, true) ~= nil) then
                return self.state.objectSwipe:measure(function_)
            end
            if (string.sub(function_, 1, #"SwipeGesture::") == "SwipeGesture::") then
                return self.state.swipe:value(function_, self.state:sceneTime())
            end
            do
                local switch_value = function_
                local axes
                local centerX
                local mouseLayerX
                local centerY
                local mouseLayerY
                local divider
                local lhs
                local rhs
                local weight
                local boundary
                local from
                local last
                local first
                local idExpression
                local touchSeparator
                local touchId
                local moduloComma
                local divisor
                local powerComma
                local pixelComma
                local px
                local py
                local roundSeparator
                local precision
                local stepSeparator
                local limitSeparator
                local floatComma
                local comma
                local angleSeparator
                local axis
                local music
                local splitAt
                local sourceName
                local items
                local sought
                local separator
                local inventoryName
                local itemName
                local dot
                if switch_value == "Gamepads::GamepadCount" or switch_value == "Gamepads::this.gdUtil.GamepadCount" then
                    return (self.state:gamepadCount() + 0.0)
                elseif switch_value == "SpriteMultitouchJoystick::StickAngle" or switch_value == "SpriteMultitouchJoystick::this.gdUtil.StickAngle" or switch_value == "SpriteMultitouchJoystick::StickForce" or switch_value == "SpriteMultitouchJoystick::this.gdUtil.StickForce" then
                    do
                        local separator = GDInstructionOperands.operator(arg, ",")
                        if separator < 0 then
                            return 0.0
                        end
                        return self.state:touchStick(java_int(self:number(string.sub(arg, (0) + 1, separator))), self:text(string.sub(arg, ((((separator + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)), ("StickAngle" == "" or string.sub(function_, -#"StickAngle") == "StickAngle"))
                    end
                elseif switch_value == "Gamepads::StickAngle" or switch_value == "Gamepads::this.gdUtil.StickAngle" or switch_value == "Gamepads::StickForce" or switch_value == "Gamepads::this.gdUtil.StickForce" then
                    do
                        local stickComma = GDInstructionOperands.operator(arg, ",")
                        return (self.state:stick(java_int(self:number(string.sub(arg, (0) + 1, stickComma))), self:text(string.sub(arg, ((((stickComma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)), ("StickAngle" == "" or string.sub(function_, -#"StickAngle") == "StickAngle")) + 0.0)
                    end
                elseif switch_value == "Gamepads::LastButtonID" or switch_value == "Gamepads::this.gdUtil.LastButtonID" then
                    return (self.state:lastButtonId(java_int(self:number(arg))) + 0.0)
                elseif switch_value == "Gamepads::AxisValue" or switch_value == "Gamepads::this.gdUtil.AxisValue" then
                    do
                        local lastComma = GDInstructionOperands.operator(arg, ",")
                        local firstComma = GDInstructionOperands.operator(string.sub(arg, (0) + 1, lastComma), ",")
                        return self.state:axisValue(java_int(self:number(string.sub(arg, (0) + 1, firstComma))), self:text(string.sub(arg, ((((firstComma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, lastComma)), self:text(string.sub(arg, ((((lastComma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)))
                    end
                elseif switch_value == "SettingsDialog::NumberValue" or switch_value == "SettingsDialog::this.gdUtil.NumberValue" then
                    return (self.state.dialogs:number(self:text(arg)) + 0.0)
                elseif switch_value == "StrFind" then
                    do
                        local separator = GDInstructionOperands.operator(arg, ",")
                        if separator < 0 then
                            return (-(1) + 0.0)
                        end
                        local searched = self:text(string.sub(arg, (0) + 1, separator))
                        return (((string.find(searched, self:text(string.sub(arg, ((((separator + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)), 1, true) or 0) - 1) + 0.0)
                    end
                elseif switch_value == "StrLength" then
                    return (#self:text(arg) + 0.0)
                elseif switch_value == "DistanceBetweenPositions" then
                    return self:betweenPositions(arg, true)
                elseif switch_value == "DeviceSensors::OrientationAlpha" or switch_value == "DeviceSensors::this.gdUtil.OrientationAlpha" then
                    return self.state:orientationAlpha()
                elseif switch_value == "DeviceSensors::OrientationBeta" or switch_value == "DeviceSensors::this.gdUtil.OrientationBeta" then
                    return self.state:orientationBeta()
                elseif switch_value == "DeviceSensors::OrientationGamma" or switch_value == "DeviceSensors::this.gdUtil.OrientationGamma" then
                    return self.state:orientationGamma()
                elseif switch_value == "SaveState::TimeSinceLastSave" or switch_value == "SaveState::this.gdUtil.TimeSinceLastSave" then
                    return self.state.saves:elapsed(true, self.state:sceneTime())
                elseif switch_value == "SaveState::TimeSinceLastLoad" or switch_value == "SaveState::this.gdUtil.TimeSinceLastLoad" then
                    return self.state.saves:elapsed(false, self.state:sceneTime())
                elseif switch_value == "ToRad" then
                    return math.rad(self:number(arg))
                elseif switch_value == "ToDeg" then
                    return math.deg(self:number(arg))
                elseif switch_value == "cos" then
                    return math.cos(self:number(arg))
                elseif switch_value == "sign" then
                    return require("java.lang.Math").signum(self:number(arg))
                elseif switch_value == "sin" then
                    return math.sin(self:number(arg))
                elseif switch_value == "atan2" then
                    axes = GDInstructionOperands.operator(arg, ",")
                    return math.atan(self:number(string.sub(arg, (0) + 1, axes)), self:number(string.sub(arg, ((((axes + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)))
                elseif switch_value == "AngleBetweenPositions" then
                    return self:betweenPositions(arg, false)
                elseif switch_value == "FindCenterOfObjects::CenterOfObjectsX" or switch_value == "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX" or switch_value == "FindCenterOfObjects::CenterOfObjectsY" or switch_value == "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY" then
                    do
                        self:collect(GDInstructionOperands.path(arg), self.other_pGDInstructionOperands)
                        local horizontal = ("X" == "" or string.sub(function_, -#"X") == "X")
                        local min = require("java.lang.Integer").MAX_VALUE
                        local max = require("java.lang.Integer").MIN_VALUE
                        for java_i_N106299, item in require("allbinary_java").each(self.other_pGDInstructionOperands) do
                            if not (item:isDestroyed()) then
                                min = math.min(min, (function() if horizontal then return item:getXP() else return item:getYP() end end)())
                                max = math.max(max, (function() if horizontal then return item:getX2() else return item:getY2() end end)())
                            end
                        end
                        if max < min then
                            return (((function() if horizontal then return (((self.state:cameraLeft("") + java_idiv(self.util:SceneWindowWidth(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return (((self.state:cameraTop("") + java_idiv(self.util:SceneWindowHeight(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()) + 0.0)
                        end
                        return ((max + 0.0) + (min + 0.0)) / 2.0
                    end
                elseif switch_value == "DungeonGenerator::RoomID" or switch_value == "DungeonGenerator::this.gdUtil.RoomID" or switch_value == "DungeonGenerator::NeighborCount" or switch_value == "DungeonGenerator::this.gdUtil.NeighborCount" then
                    self:collect(GDInstructionOperands.path(arg), self.other_pGDInstructionOperands)
                    return (function() if self.other_pGDInstructionOperands:isEmpty() then return 0 else return self:numericVariable(self:sourceLayer(self.other_pGDInstructionOperands).gdObject, (function() if ("RoomID" == "" or string.sub(function_, -#"RoomID") == "RoomID") then return "__DungeonGenerator.RoomID" else return "__DungeonGenerator.Neighbors" end end)()) end end)()
                elseif switch_value == "MinesweeperFunctions::NeighborCount" or switch_value == "MinesweeperFunctions::this.gdUtil.NeighborCount" then
                    self:collect(GDInstructionOperands.path(arg), self.other_pGDInstructionOperands)
                    return (function() if self.other_pGDInstructionOperands:isEmpty() then return 0 else return self:numericVariable(self:sourceLayer(self.other_pGDInstructionOperands).gdObject, GDInstructionOperands.GRID_NEIGHBORS) end end)()
                elseif switch_value == "Count" then
                    return (self:countInstances(GDInstructionOperands.path(arg), true) + 0.0)
                elseif switch_value == "" or switch_value == "Variable" or switch_value == "VariableNumber" then
                    if (string.find(arg, "][", 1, true) ~= nil) or (string.find(arg, "].", 1, true) ~= nil) or (string.find(arg, ".VariableString(", 1, true) ~= nil) or (string.find(arg, "[\"", 1, true) ~= nil) then
                        return self:numericVariable(self:scope(arg), self:structurePath(arg))
                    end
                    return self:number(arg)
                elseif switch_value == "GlobalVariable" then
                    return self:numericVariable(self.game, GDInstructionOperands.path(arg))
                elseif switch_value == "GetArgumentAsNumber" then
                    do
                        local argument = string.match(require("allbinary_java").to_string(self.arguments:getOrDefault(GDInstructionOperands.unquote(arg), 0)), "^%s*(.-)%s*$")
                        return (function() if (#argument == 0) then return 0.0 else return require("java.lang.Double").parseDouble(argument) end end)()
                    end
                elseif switch_value == "SceneWindowWidth" or switch_value == "CameraWidth" then
                    return (self.util:SceneWindowWidth() + 0.0)
                elseif switch_value == "ScreenHeight" or switch_value == "SceneWindowHeight" or switch_value == "CameraHeight" then
                    return (self.util:SceneWindowHeight() + 0.0)
                elseif switch_value == "MouseX" or switch_value == "CursorX" then
                    centerX = (self.util:SceneWindowWidth() + 0.0) / 2.0
                    mouseLayerX = self:cameraLayer(arg)
                    return (self.state:projectedOrigin(mouseLayerX, true) + 0.0) + centerX + ((self.util:MouseX() + 0.0) - centerX) / self.state:cameraZoom(mouseLayerX)
                elseif switch_value == "MouseY" or switch_value == "CursorY" then
                    centerY = (self.util:SceneWindowHeight() + 0.0) / 2.0
                    mouseLayerY = self:cameraLayer(arg)
                    return (self.state:projectedOrigin(mouseLayerY, false) + 0.0) + centerY + ((self.util:MouseY() + 0.0) - centerY) / self.state:cameraZoom(mouseLayerY)
                elseif switch_value == "min" or switch_value == "max" then
                    divider = GDInstructionOperands.operator(arg, ",")
                    lhs = self:number(string.sub(arg, (0) + 1, divider))
                    rhs = self:number(string.sub(arg, ((((divider + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
                    return (function() if (("min") == function_) then return java_fmin(lhs, rhs) else return java_fmax(lhs, rhs) end end)()
                elseif switch_value == "lerp" then
                    weight = GDInstructionOperands.operator(arg, ",")
                    boundary = GDInstructionOperands.operator(string.sub(arg, (0) + 1, weight), ",")
                    from = self:number(string.sub(arg, (0) + 1, boundary))
                    return from + (self:number(string.sub(arg, ((((boundary + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, weight)) - from) * self:number(string.sub(arg, ((((weight + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
                elseif switch_value == "clamp" then
                    last = GDInstructionOperands.operator(arg, ",")
                    first = GDInstructionOperands.operator(string.sub(arg, (0) + 1, last), ",")
                    return java_fmax(self:number(string.sub(arg, ((((first + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, last)), java_fmin(self:number(string.sub(arg, ((((last + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)), self:number(string.sub(arg, (0) + 1, first))))
                elseif switch_value == "PinchGesture::CurrentCenterX" or switch_value == "PinchGesture::this.gdUtil.CurrentCenterX" then
                    return self.state:pinchCenter(true, self:text(arg))
                elseif switch_value == "PinchGesture::CurrentCenterY" or switch_value == "PinchGesture::this.gdUtil.CurrentCenterY" then
                    return self.state:pinchCenter(false, self:text(arg))
                elseif switch_value == "StartedTouchOrMouseCount" or switch_value == "StartedTouchCount" then
                    return (self.state:startedTouches() + 0.0)
                elseif switch_value == "StartedTouchOrMouseId" or switch_value == "StartedTouchId" then
                    return (self.state:startedId(java_int(self:number(arg))) + 0.0)
                elseif switch_value == "TouchX" or switch_value == "TouchY" then
                    idExpression = arg
                    touchSeparator = GDInstructionOperands.operator(idExpression, ",")
                    while touchSeparator >= 0 do
                        idExpression = string.sub(idExpression, (0) + 1, touchSeparator)
                        touchSeparator = GDInstructionOperands.operator(idExpression, ",")
                    end
                    touchId = java_int(self:number(idExpression))
                    return (self.state:touchCoordinate(touchId, (("TouchX") == function_)) + 0.0)
                elseif switch_value == "ToNumber" then
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", require("java.lang.Double").parseDouble(self:text(arg)) end
                    end)
                    if not try_ok then
                        try_error = require("allbinary_java").throwable(try_error)
                        if require("allbinary_java").catches(try_error, "NumberFormatException") then
                            try_ok = true
                            local invalid = try_error
                        return 0.0
                        end
                    end
                    if not try_ok then error(try_error, 0) end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return math.sqrt(self:number(arg))
                elseif switch_value == "sqrt" then
                    return math.sqrt(self:number(arg))
                elseif switch_value == "mod" then
                    moduloComma = GDInstructionOperands.operator(arg, ",")
                    divisor = self:number(string.sub(arg, ((((moduloComma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
                    return (function() if rawequal(divisor, 0.0) then return 0 else return java_fmod(self:number(string.sub(arg, (0) + 1, moduloComma)), divisor) end end)()
                elseif switch_value == "pow" then
                    powerComma = GDInstructionOperands.operator(arg, ",")
                    return ((self:number(string.sub(arg, (0) + 1, powerComma))) ^ (self:number(string.sub(arg, ((((powerComma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))))
                elseif switch_value == "floor" then
                    return math.floor(self:number(arg))
                elseif switch_value == "ReadPixels::this.gdUtil.ReadPixelRed" or switch_value == "ReadPixels::this.gdUtil.ReadPixelGreen" or switch_value == "ReadPixels::this.gdUtil.ReadPixelBlue" or switch_value == "ReadPixels::this.gdUtil.ReadPixelAlpha" or switch_value == "ReadPixels::ReadPixelRed" or switch_value == "ReadPixels::ReadPixelGreen" or switch_value == "ReadPixels::ReadPixelBlue" or switch_value == "ReadPixels::ReadPixelAlpha" then
                    pixelComma = GDInstructionOperands.operator(arg, ",")
                    px = java_int(self:number(string.sub(arg, (0) + 1, pixelComma)))
                    py = java_int(self:number(string.sub(arg, ((((pixelComma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)))
                    return (self.state:channel(function_, px, py) + 0.0)
                elseif switch_value == "roundTo" then
                    roundSeparator = GDInstructionOperands.operator(arg, ",")
                    precision = ((10) ^ (self:number(string.sub(arg, ((((roundSeparator + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))))
                    return math.floor(self:number(string.sub(arg, (0) + 1, roundSeparator)) * precision + 0.5) / precision
                elseif switch_value == "round" then
                    return math.floor(self:number(arg) + 0.5)
                elseif switch_value == "ceil" then
                    return math.ceil(self:number(arg))
                elseif switch_value == "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX" or switch_value == "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY" or switch_value == "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX" or switch_value == "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY" then
                    return self:groupCenter(arg, ("X" == "" or string.sub(function_, -#"X") == "X"))
                elseif switch_value == "PlayingCard::Value" or switch_value == "PlayingCard::this.gdUtil.Value" or switch_value == "PlayingCard::SuiteId" or switch_value == "PlayingCard::this.gdUtil.SuiteId" then
                    return GDInstructionOperands.cardNumber(self:number(arg), string.sub(function_, (function_:lastIndexOf("::") + 2) + 1):replace("this.gdUtil.", ""))
                elseif switch_value == "PlayingCard::Count" or switch_value == "PlayingCard::this.gdUtil.Count" then
                    return ((((GDInstructionOperands.RANKS_PER_SUIT * GDInstructionOperands.SUITS) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
                elseif switch_value == "RectangleMovement::DistanceToClosestEdge" or switch_value == "RectangleMovement::this.gdUtil.DistanceToClosestEdge" then
                    do
                        local edgeSeparator = GDInstructionOperands.operator(arg, ",")
                        if edgeSeparator < 0 then
                            return 0.0
                        end
                        self:rectangleObjects(string.match(string.sub(arg, (0) + 1, edgeSeparator), "^%s*(.-)%s*$"))
                        if self.other_pGDInstructionOperands:isEmpty() then
                            return 0.0
                        end
                        local center = self:sourceLayer(self.other_pGDInstructionOperands)
                        self:rectangleObjects(string.match(string.sub(arg, ((((edgeSeparator + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1), "^%s*(.-)%s*$"))
                        if self.other_pGDInstructionOperands:isEmpty() then
                            return 0.0
                        end
                        return GDInstructionOperands.distanceToClosestEdge(center, self:sourceLayer(self.other_pGDInstructionOperands))
                    end
                elseif switch_value == "PlayingCard::MaxValue" or switch_value == "PlayingCard::this.gdUtil.MaxValue" then
                    return ((((GDInstructionOperands.RANKS_PER_SUIT - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
                elseif switch_value == "CurvedMovement::PathEndX" or switch_value == "CurvedMovement::PathEndY" or switch_value == "CurvedMovement::this.gdUtil.PathEndX" or switch_value == "CurvedMovement::this.gdUtil.PathEndY" then
                    return self.state.curves:endpoint(self:text(arg), ("X" == "" or string.sub(function_, -#"X") == "X"))
                elseif switch_value == "XFromAngleAndDistance" or switch_value == "YFromAngleAndDistance" then
                    do
                        local splitAt = GDInstructionOperands.operator(arg, ",")
                        if splitAt < 0 then
                            error(require("java.lang.IllegalArgumentException").new("Expected angle and distance"), 0)
                        end
                        local radians = math.rad(self:number(string.sub(arg, (0) + 1, splitAt)))
                        local distance = self:number(string.sub(arg, ((((splitAt + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
                        return distance * ((function() if (string.sub(function_, 1, #"X") == "X") then return math.cos(radians) else return math.sin(radians) end end)())
                    end
                elseif switch_value == "Choose::RandomNumber" or switch_value == "Choose::this.gdUtil.RandomNumber" then
                    return GDInstructionOperands.parseChoice(self:choose(arg))
                elseif switch_value == "RandomWithStep" then
                    stepSeparator = GDInstructionOperands.operator(arg, ",")
                    limitSeparator = GDInstructionOperands.operator(string.sub(arg, (0) + 1, stepSeparator), ",")
                    return self.util:RandomWithStep(java_int(self:number(string.sub(arg, (0) + 1, limitSeparator))), java_int(self:number(string.sub(arg, ((((limitSeparator + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, stepSeparator))), java_int(self:number(string.sub(arg, ((((stepSeparator + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))))
                elseif switch_value == "Noise::Seed" or switch_value == "Noise::this.gdUtil.Seed" then
                    return (self.state.noise:seed() + 0.0)
                elseif switch_value == "Noise::Simplex2" or switch_value == "Noise::this.gdUtil.Simplex2" then
                    do
                        local noiseSeparator = GDInstructionOperands.operator(arg, ",")
                        return self.state:noise2d("", self:number(string.sub(arg, (0) + 1, noiseSeparator)), self:number(string.sub(arg, ((((noiseSeparator + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)))
                    end
                elseif switch_value == "Noise::Noise2d" or switch_value == "Noise::this.gdUtil.Noise2d" then
                    do
                        local noiseSecondComma = GDInstructionOperands.operator(arg, ",")
                        local noiseFirstComma = GDInstructionOperands.operator(string.sub(arg, (0) + 1, noiseSecondComma), ",")
                        local generator = self:text(string.sub(arg, (0) + 1, noiseFirstComma))
                        return self.state:noise2d(generator, self:number(string.sub(arg, ((((noiseFirstComma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, noiseSecondComma)), self:number(string.sub(arg, ((((noiseSecondComma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)))
                    end
                elseif switch_value == "ExtendedMath::Map" or switch_value == "ExtendedMath::this.gdUtil.Map" then
                    do
                        local numbers = java_typed_array("D", java_new_array(0.0, 5))
                        local end_ = #arg
                        for index = 4, 0, -1 do
                            local start = GDInstructionOperands.operator(string.sub(arg, (0) + 1, end_), ",")
                            numbers[index + 1] = self:number(string.sub(arg, ((((start + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, end_))
                            end_ = start
                        end
                        if rawequal(numbers[3], numbers[2]) then
                            return numbers[4]
                        end
                        return numbers[4] + (numbers[1] - numbers[2]) * (numbers[5] - numbers[4]) / (numbers[3] - numbers[2])
                    end
                elseif switch_value == "RandomFloat" then
                    return self.util:RandomFloat(self:number(arg))
                elseif switch_value == "RandomFloatInRange" then
                    floatComma = GDInstructionOperands.operator(arg, ",")
                    return self.util:RandomFloatInRange(self:number(string.sub(arg, (0) + 1, floatComma)), self:number(string.sub(arg, ((((floatComma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)))
                elseif switch_value == "RandomInRange" then
                    comma = GDInstructionOperands.operator(arg, ",")
                    return (self.util:RandomInRange(java_int(self:number(string.sub(arg, (0) + 1, comma))), java_int(self:number(string.sub(arg, ((((comma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)))) + 0.0)
                elseif switch_value == "Random" then
                    return (self.util:Random(java_int(self:number(arg))) + 0.0)
                elseif switch_value == "DialogueTree::OptionsCount" or switch_value == "DialogueTree::this.gdUtil.OptionsCount" then
                    return (self.state.dialogue:optionCount() + 0.0)
                elseif switch_value == "AngleDifference" then
                    angleSeparator = GDInstructionOperands.operator(arg, ",")
                    return require("java.lang.Math").IEEEremainder(self:number(string.sub(arg, (0) + 1, angleSeparator)) - self:number(string.sub(arg, ((((angleSeparator + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)), 360.0)
                elseif switch_value == "exp" then
                    return math.exp(self:number(arg))
                elseif switch_value == "abs" then
                    return math.abs(self:number(arg))
                elseif switch_value == "MousePointerLock::MovementX" or switch_value == "MousePointerLock::this.gdUtil.MovementX" or switch_value == "MousePointerLock::MovementY" or switch_value == "MousePointerLock::this.gdUtil.MovementY" then
                    self.state.relativePointer:hover(self.util:MouseX(), self.util:MouseY())
                    return (function() if ("MovementX" == "" or string.sub(function_, -#"MovementX") == "MovementX") then return self.state.relativePointer.dx else return self.state.relativePointer.dy end end)()
                elseif switch_value == "MousePointerLock::TouchSpeedFactor" or switch_value == "MousePointerLock::this.gdUtil.TouchSpeedFactor" then
                    return self.state.relativePointer.touchSpeed
                elseif switch_value == "MousePointerLock::TouchX" or switch_value == "MousePointerLock::this.gdUtil.TouchX" or switch_value == "MousePointerLock::TouchY" or switch_value == "MousePointerLock::this.gdUtil.TouchY" then
                    return (self.state:touchCoordinate(java_int(self:number(arg)), ("TouchX" == "" or string.sub(function_, -#"TouchX") == "TouchX")) + 0.0)
                elseif switch_value == "WithThreeJS::this.gdUtil.CameraAngle" then
                    axis = self:text(arg)
                    if (("X") == axis) then
                        return -(require("java.lang.Math").IEEEremainder(self.state.cameraPitch, 360))
                    end
                    if (("Y") == axis) then
                        return require("java.lang.Math").IEEEremainder(self.state.cameraYaw, 360)
                    end
                    error(require("java.lang.UnsupportedOperationException").new("Camera axis " .. require("allbinary_java").to_string(axis)), 0)
                elseif switch_value == "TimerElapsedTime" then
                    return self.state:timerSeconds(self:text(arg))
                elseif switch_value == "Raycaster3D::IntersectionX" or switch_value == "Raycaster3D::this.gdUtil.IntersectionX" then
                    return self.state.intersectionX
                elseif switch_value == "Raycaster3D::IntersectionY" or switch_value == "Raycaster3D::this.gdUtil.IntersectionY" then
                    return self.state.intersectionY
                elseif switch_value == "ColorConversion::Hue" or switch_value == "ColorConversion::this.gdUtil.Hue" then
                    return GDRecolorizer.Hsl.new(GDInstruction.tintColor(self:text(arg))).hue * 360.0
                elseif switch_value == "ColorConversion::Saturation" or switch_value == "ColorConversion::this.gdUtil.Saturation" then
                    return GDRecolorizer.Hsl.new(GDInstruction.tintColor(self:text(arg))).saturation * 100.0
                elseif switch_value == "ColorConversion::Lightness" or switch_value == "ColorConversion::this.gdUtil.Lightness" then
                    return GDRecolorizer.Hsl.new(GDInstruction.tintColor(self:text(arg))).lightness * 100.0
                elseif switch_value == "LinkTools::CostSum" or switch_value == "LinkTools::this.gdUtil.CostSum" then
                    self:collect(string.match(arg, "^%s*(.-)%s*$"), self.other_pGDInstructionOperands)
                    if self.other_pGDInstructionOperands:isEmpty() then
                        return 0.0
                    end
                    return self:numericVariable(self:sourceLayer(self.other_pGDInstructionOperands).gdObject, GDLinkedGrid.DISTANCE)
                elseif switch_value == "FPS::FPS" or switch_value == "FPS::PreciseFPS" then
                    return self.state:frameRate()
                elseif switch_value == "TimeDelta" then
                    return self.util:TimeDelta()
                elseif switch_value == "SoundChannelVolume" or switch_value == "MusicChannelVolume" then
                    do
                        local volumeChannel = ((function() if (("SoundChannelVolume") == function_) then return self.game.soundChannels else return self.game.musicChannels end end)()):get(java_int(self:number(arg)))
                        return ((function() if rawequal(volumeChannel, nil) then return 0 else return volumeChannel.volume + volumeChannel.volumeFraction end end)() + 0.0)
                    end
                elseif switch_value == "MusicChannelPlayingOffset" then
                    music = self.game.musicChannels:get(java_int(self:number(arg)))
                    return ((function() if rawequal(music, nil) then return 0 else return music.player:getMediaTime() / 1000000.0 end end)() + 0.0)
                elseif switch_value == "TimeFromStart" then
                    return (self.state:sceneTime() + 0.0) * 0.001
                elseif switch_value == "TimeScale" then
                    return self.state.timeScale
                elseif switch_value == "LayerTimeScale" then
                    return (self.state.layerTimeScale:getOrDefault(self:text(arg), 1.0) + 0.0)
                elseif switch_value == "Time" then
                    return (self.util:Time(self:text(arg)) + 0.0)
                elseif switch_value == "CameraZoom" then
                    return self.state:cameraZoom(self:cameraLayer(arg))
                elseif switch_value == "CameraX" or switch_value == "CameraCenterX" then
                    return (self.state:cameraLeft(self:cameraLayer(arg)) + 0.0) + (self.util:SceneWindowWidth() + 0.0) / 2.0
                elseif switch_value == "CameraY" or switch_value == "CameraCenterY" then
                    return (self.state:cameraTop(self:cameraLayer(arg)) + 0.0) + (self.util:SceneWindowHeight() + 0.0) / 2.0
                elseif switch_value == "CameraRotation" or switch_value == "VueRotation" or switch_value == "CameraAngle" then
                    return (self.state.cameraAngles:getOrDefault(self:cameraLayer(arg), 0.0) + 0.0)
                elseif switch_value == "CameraBorderLeft" then
                    return (self.state:cameraLeft(self:cameraLayer(arg)) + 0.0)
                elseif switch_value == "CameraBorderTop" then
                    return (self.state:cameraTop(self:cameraLayer(arg)) + 0.0)
                elseif switch_value == "CameraBorderRight" then
                    return ((((self.state:cameraLeft(self:cameraLayer(arg)) + self.util:SceneWindowWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
                elseif switch_value == "CameraBorderBottom" then
                    return ((((self.state:cameraTop(self:cameraLayer(arg)) + self.util:SceneWindowHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
                elseif switch_value == "ArrayTools::IndexOf" or switch_value == "ArrayTools::this.gdUtil.IndexOf" then
                    splitAt = GDInstructionOperands.operator(arg, ",")
                    if splitAt < 0 then
                        return (-(1) + 0.0)
                    end
                    sourceName = GDInstructionOperands.path(string.match(string.sub(arg, (0) + 1, splitAt), "^%s*(.-)%s*$"))
                    items = self.variables:get(self:scope(sourceName), sourceName)
                    if not (require("allbinary_java").get_class(items):isArray()) then
                        return (-(1) + 0.0)
                    end
                    sought = self:number(string.sub(arg, ((((splitAt + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
                    for at = 0, Array.getLength(items) - 1 do
                        local item = Array.get(items, at)
                        if (type(item) == "number") and rawequal(((item) + 0.0), sought) then
                            return (at + 0.0)
                        end
                    end
                    return (-(1) + 0.0)
                elseif switch_value == "Inventory::Count" or switch_value == "Inventories::ItemCount" or switch_value == "Inventories::this.gdUtil.ItemCount" or switch_value == "Inventories::ItemCapacity" or switch_value == "Inventories::this.gdUtil.ItemCapacity" then
                    separator = GDInstructionOperands.operator(arg, ",")
                    if separator < 0 then
                        return 0.0
                    end
                    inventoryName = self:text(string.sub(arg, (0) + 1, separator))
                    itemName = self:text(string.sub(arg, ((((separator + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
                    if (#itemName == 0) then
                        return 0.0
                    end
                    return self:numericVariable(self.scene, "Inventories." .. require("allbinary_java").to_string(inventoryName) .. "." .. require("allbinary_java").to_string(itemName) .. require("allbinary_java").to_string(((function() if ("ItemCapacity" == "" or string.sub(function_, -#"ItemCapacity") == "ItemCapacity") then return ".Capacity" else return ".Count" end end)())))
                elseif switch_value == "SceneInstancesCount" then
                    return (self:countInstances(GDInstructionOperands.path(arg), false) + 0.0)
                elseif switch_value == "PickedInstancesCount" then
                    return (self:countInstances(GDInstructionOperands.path(arg), true) + 0.0)
                elseif switch_value == "VariableChildCount" then
                    return (self.variables:count(self:scope(arg), (function() if (string.find(arg, "][", 1, true) ~= nil) then return self:structurePath(arg) else return GDInstructionOperands.path(arg) end end)()) + 0.0)
                elseif switch_value == "GlobalVariableChildCount" then
                    return (self.variables:count(self.game, GDInstructionOperands.path(arg)) + 0.0)
                else
                    dot = ((string.find(function_, ".", 1, true) or 0) - 1)
                    if dot > 0 then
                        local name = string.sub(function_, (0) + 1, dot)
                        local method = string.sub(function_, ((((dot + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)
                        local layer = nil
                        if self.selected < self.selection:size() and (name == self.selection:get(self.selected).gdObject.name_f) then
                            layer = self.selection:get(self.selected)
                        else
                            self:collect(name, self.other_pGDInstructionOperands)
                            if self.other_pGDInstructionOperands:isEmpty() then
                                return 0.0
                            end
                            layer = self:sourceLayer(self.other_pGDInstructionOperands)
                        end
                        local behaviorSeparator = ((string.find(method, "::", 1, true) or 0) - 1)
                        if not rawequal(layer.dialogueBox, GDDialogueBox.EMPTY) then
                            if (method == "LineCount") then
                                return (layer.dialogueBox:lineCount() + 0.0)
                            end
                            if (method == "CurrentLineIndex") then
                                return (layer.dialogueBox:lineIndex() + 0.0)
                            end
                        end
                        if not rawequal(layer.weaponHud, GDWeaponHud.EMPTY) and (method == "ActiveSlot") then
                            return (layer.weaponHud:selected() + 0.0)
                        end
                        if (string.sub(method, 1, #"FireBullet::") == "FireBullet::") then
                            local stat = GDInstructionOperands.term(string.sub(method, (#("FireBullet::")) + 1))
                            if (stat == "ReloadTimeLeft") then
                                return java_fmax(0, self:numericVariable(layer.gdObject, "__behavior.FireBullet.ReloadDuration") - self.state:readObjectTimer(layer, "__FireBullet.ReloadingTimer"))
                            end
                            if (stat == "ShotsPerReload") or (stat == "ShotsBeforeNextReload") or (stat == "AmmoQuantity") or (stat == "ReloadDuration") then
                                return self:numericVariable(layer.gdObject, "__behavior.FireBullet." .. require("allbinary_java").to_string(stat))
                            end
                        end
                        if not rawequal(layer.upgradePicker, GDUpgradePicker.EMPTY) then
                            if (method == "RerollCount") or (method == "this.gdUtil.RerollCount") then
                                return (layer.upgradePicker.rerolls + 0.0)
                            end
                            if (method == "CardCount") or (method == "this.gdUtil.CardCount") then
                                return (layer.upgradePicker:count() + 0.0)
                            end
                        end
                        if (string.sub(method, 1, #"PlayingCard::") == "PlayingCard::") then
                            return self:behaviorValue(layer, function_, arg)
                        end
                        if behaviorSeparator > 0 and ("Id" == "" or string.sub(method, -#"Id") == "Id") and (#arg == 0) then
                            local behavior = string.sub(method, (0) + 1, (((behaviorSeparator + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                            local property = GDInstructionOperands.term(string.sub(method, ((((behaviorSeparator + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
                            return self:numericVariable(layer.gdObject, require("allbinary_java").to_string(behavior) .. require("allbinary_java").to_string(property))
                        end
                        if (method == "TweenBehavior::Progress") or (method == "TweenBehavior::this.gdUtil.Progress") then
                            return self.state.tweens:progress(layer, self:text(arg), self.state:sceneTime())
                        end
                        if (("JoystickAngle") == method) or (("JoystickForce") == method) or (("StickAngle") == method) then
                            return self.state:joystick(layer, not ((("JoystickForce") == method)))
                        end
                        if (("StickForce") == method) and java_instanceof(layer.gdObject, SoftJoystickInterface) then
                            return self.state:joystick(layer, false)
                        end
                        if (method == "PlatformerObject::MaxSpeed") or (method == "PlatformerObject::this.gdUtil.MaxSpeed") then
                            return self.state.platforms:maximumSpeed(layer)
                        end
                        if (string.sub(method, 1, #"PlatformerObject::") == "PlatformerObject::") then
                            local setting = string.sub(method, ((((behaviorSeparator + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1):replace("this.gdUtil.", "")
                            do
                                local switch_value = setting
                                if switch_value == "Gravity" then
                                    return (self.state.platforms:gravity(layer) + 0.0)
                                elseif switch_value == "MaxFallingSpeed" then
                                    return (self.state.platforms:maxFall(layer) + 0.0)
                                elseif switch_value == "JumpSustainTime" then
                                    return (self.state.platforms:sustain(layer) + 0.0)
                                elseif switch_value == "JumpSpeed" then
                                    return (self.state.platforms:jumpSpeed(layer) + 0.0)
                                end
                                ::switch_N122583::
                            end
                        end
                        if (string.sub(method, 1, #"PlatformerEvaluator::") == "PlatformerEvaluator::") then
                            local measurement = string.sub(method, ((((behaviorSeparator + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1):replace("this.gdUtil.", "")
                            local jumpSeparator = GDInstructionOperands.operator(arg, ",")
                            if (measurement == "JumpPeakY") or (measurement == "JumpPeakTime") then
                                return self.state.platforms:evaluateJump(layer, measurement, 0, self:number(arg))
                            end
                            if jumpSeparator >= 0 and ((measurement == "JumpY") or (measurement == "JumpUpTime") or (measurement == "JumpDownTime")) then
                                return self.state.platforms:evaluateJump(layer, measurement, self:number(string.sub(arg, (0) + 1, jumpSeparator)), self:number(string.sub(arg, ((((jumpSeparator + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)))
                            end
                        end
                        if ("::CurrentSpeed" == "" or string.sub(method, -#"::CurrentSpeed") == "::CurrentSpeed") or ("::this.gdUtil.CurrentSpeed" == "" or string.sub(method, -#"::this.gdUtil.CurrentSpeed") == "::this.gdUtil.CurrentSpeed") then
                            return self.state.platforms:horizontalSpeed(layer)
                        end
                        if (string.sub(method, 1, #"Physics2::") == "Physics2::") or (string.sub(method, 1, #"Physics2Behavior::") == "Physics2Behavior::") then
                            local property = string.sub(method, (((string.find(method, "::", 1, true) or 0) - 1) + 2) + 1):replace("this.gdUtil.", "")
                            if (property == "TimeScale") then
                                return (self.state:physics():timeScale() + 0.0)
                            end
                            if (string.find(property, "Joint", 1, true) ~= nil) and not ((property == "JointReactionForce")) then
                                return self.state:physics():jointValue(property, java_int(self:number(arg)))
                            end
                            if (property == "Mass") then
                                return self.state:physics():mass(layer)
                            end
                            if (property == "MassCenterX") then
                                return self.state:physics():massCenter(layer, true)
                            end
                            if (property == "MassCenterY") then
                                return self.state:physics():massCenter(layer, false)
                            end
                            if (property == "LinearVelocityAngle") then
                                if not (self.state:physics():ready()) then
                                    return 0.0
                                end
                                return math.deg(math.atan(self.state:physics():velocity(layer, false), self.state:physics():velocity(layer, true)))
                            end
                            if (property == "LinearVelocity") or (property == "LinearVelocityLength") then
                                if not (self.state:physics():ready()) then
                                    return 0.0
                                end
                                return require("java.lang.Math").hypot(self.state:physics():velocity(layer, true), self.state:physics():velocity(layer, false))
                            end
                            if (property == "LinearVelocityX") or (property == "LinearVelocityY") then
                                if self.state:physics():ready() then
                                    return (self.state:physics():velocity(layer, ("X" == "" or string.sub(property, -#"X") == "X")) + 0.0)
                                end
                            end
                        end
                        if ("::JointReactionForce" == "" or string.sub(method, -#"::JointReactionForce") == "::JointReactionForce") or ("::this.gdUtil.JointReactionForce" == "" or string.sub(method, -#"::this.gdUtil.JointReactionForce") == "::this.gdUtil.JointReactionForce") then
                            return self.state:physics():reactionForce(java_int(self:number(arg)))
                        end
                        if (string.sub(method, 1, #"RectangleMovement::") == "RectangleMovement::") then
                            return layer.rectanglePath:value(string.sub(method, (method:lastIndexOf(":") + 1) + 1):replace("this.gdUtil.", ""))
                        end
                        if (string.sub(method, 1, #"SpeedPathMovement::") == "SpeedPathMovement::") and ("MovementAngle" == "" or string.sub(method, -#"MovementAngle") == "MovementAngle") then
                            return self.state.curves:angle(layer)
                        end
                        if (string.sub(method, 1, #"SpeedPathMovement::") == "SpeedPathMovement::") and ("Speed" == "" or string.sub(method, -#"Speed") == "Speed") then
                            return self.state.curves:speed(layer)
                        end
                        if (("TopDownMovement::Angle") == method) or (("TopDownMovement::this.gdUtil.Angle") == method) then
                            return self.state.topDown:angle(layer)
                        end
                        if (method == "Territory::Completion") or (method == "Territory::this.gdUtil.Completion") then
                            return (layer.field:completion() + 0.0)
                        end
                        if (string.sub(method, 1, #"MarchingSquaresBehavior::") == "MarchingSquaresBehavior::") then
                            local fieldMethod = GDInstructionOperands.term(string.sub(method, (((string.find(method, "::", 1, true) or 0) - 1) + 2) + 1))
                            if (("CellWidth") == fieldMethod) then
                                return layer.field:cellWidth()
                            end
                            if (("CellHeight") == fieldMethod) then
                                return layer.field:cellHeight()
                            end
                            if (("ContourThreshold") == fieldMethod) then
                                return layer.field:threshold()
                            end
                            if (("DimensionX") == fieldMethod) then
                                return (layer.field:columns() + 0.0)
                            end
                            if (("DimensionY") == fieldMethod) then
                                return (layer.field:rows() + 0.0)
                            end
                            if (("AreaLeft") == fieldMethod) or (("AreaTop") == fieldMethod) then
                                return 0.0
                            end
                            if (("AreaRight") == fieldMethod) then
                                return (layer.field:width() + 0.0)
                            end
                            if (("AreaBottom") == fieldMethod) then
                                return (layer.field:height() + 0.0)
                            end
                            if (("NormalX") == fieldMethod) or (("NormalY") == fieldMethod) or (("NormalZ") == fieldMethod) then
                                local normalSeparator = GDInstructionOperands.operator(arg, ",")
                                return layer.field:normal(self:number(string.sub(arg, (0) + 1, normalSeparator)), self:number(string.sub(arg, ((((normalSeparator + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)), string.sub(fieldMethod, (6) + 1, (6) + 1) - "X")
                            end
                            if (("FieldValue") == fieldMethod) then
                                local pointComma = GDInstructionOperands.operator(arg, ",")
                                return layer.field:valueAt(self:number(string.sub(arg, (0) + 1, pointComma)), self:number(string.sub(arg, ((((pointComma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)))
                            end
                        end
                        if (string.find(method, "::", 1, true) ~= nil) and not ((string.sub(method, 1, #"DraggableSliderControl::") == "DraggableSliderControl::")) and not ((string.sub(method, 1, #"Physics2::this.gdUtil.LinearVelocity") == "Physics2::this.gdUtil.LinearVelocity")) then
                            return self:behaviorValue(layer, function_, arg)
                        end
                        if (method == "Charges") or (method == "this.gdUtil.Charges") then
                            return (layer.abilities:charges(self:text(arg)) + 0.0)
                        end
                        if (method == "ForceLength") then
                            return self.state.eventForces:speed(layer)
                        end
                        if (method == "ForceX") or (method == "ForceY") then
                            return self.state.eventForces:component(layer, (method == "ForceX"), self.state:frameIndex())
                        end
                        if (method == "ForceAngle") then
                            return self.state.eventForces:angle(layer)
                        end
                        if (method == "ObjectTimerElapsedTime") then
                            return self.state:readObjectTimer(layer, self:text(arg))
                        end
                        if (method == "AngleToObject") then
                            self:collect(string.match(arg, "^%s*(.-)%s*$"), self.other_pGDInstructionOperands)
                            if self.other_pGDInstructionOperands:isEmpty() then
                                return 0.0
                            end
                            local center = self:sourceLayer(self.other_pGDInstructionOperands).gdObject
                            return math.deg(math.atan(center:CenterY() - layer.gdObject:CenterY(), center:CenterX() - layer.gdObject:CenterX()))
                        end
                        if (method == "AngleToPosition") then
                            local angleSeparatorForPoint = GDInstructionOperands.operator(arg, ",")
                            return math.deg(math.atan(self:number(string.sub(arg, ((((angleSeparatorForPoint + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)) - (layer.gdObject:CenterY() + 0.0), self:number(string.sub(arg, (0) + 1, angleSeparatorForPoint)) - (layer.gdObject:CenterX() + 0.0)))
                        end
                        if (method == "VariableChildCount") then
                            return (self.variables:count(layer.gdObject, GDInstructionOperands.path(arg)) + 0.0)
                        end
                        if (method == "Sprite") then
                            return (layer:getIndexedAnimationInterface():getFrame() + 0.0)
                        end
                        if (method == "XOffset") then
                            return layer.textureOffsetX
                        end
                        if (method == "YOffset") then
                            return layer.textureOffsetY
                        end
                        if (method == "ClaimedReward") then
                            return self:numericVariable(layer.gdObject, "ClaimedAmount")
                        end
                        if (method == "ActiveSlot") then
                            return self:numericVariable(layer.gdObject, "ActiveSlotNum")
                        end
                        if (method == "Variable") then
                            return self:numericVariable(layer.gdObject, arg)
                        end
                        if (("Physics2::this.gdUtil.LinearVelocityX") == method) then
                            return (layer:isMovingX() + 0.0)
                        end
                        if (("Physics2::this.gdUtil.LinearVelocityY") == method) then
                            return (layer:isMovingY() + 0.0)
                        end
                        if (("DistanceToPosition") == method) then
                            local distanceComma = GDInstructionOperands.operator(arg, ",")
                            return require("java.lang.Math").hypot(self:number(string.sub(arg, (0) + 1, distanceComma)) - (layer.gdObject:CenterX() + 0.0), self:number(string.sub(arg, ((((distanceComma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)) - (layer.gdObject:CenterY() + 0.0))
                        end
                        if (("Distance") == method) then
                            self:collect(arg, self.other_pGDInstructionOperands)
                            if self.other_pGDInstructionOperands:isEmpty() then
                                return 0.0
                            end
                            local target = self.other_pGDInstructionOperands:get(0).gdObject
                            return require("java.lang.Math").hypot((((target:CenterX() - layer.gdObject:CenterX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((target:CenterY() - layer.gdObject:CenterY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                        end
                        if (("ChosenLevel") == method) then
                            return (layer.selector.chosen + 0.0)
                        end
                        if (("ItemLevel") == method) then
                            return (layer.shop:level(self:text(arg)) + 0.0)
                        end
                        if (("Money") == method) then
                            return (layer.shop:money(self:text(arg)) + 0.0)
                        end
                        if (("Scale::Value") == method) or (("Scale::this.gdUtil.Value") == method) then
                            return layer.gdObject.scaleX
                        end
                        if (("Value") == method) or (("this.gdUtil.Value") == method) then
                            return self.state.panelControls:get(layer)
                        end
                        if (("DraggableSliderControl::this.gdUtil.Value") == method) or (("DraggableSliderControl::Value") == method) then
                            return (self.state.sliderValues:getOrDefault(layer, 0.0) + 0.0)
                        end
                        if ((("PointX") == method) or (("PointY") == method)) and self.state:hasPhysics() and self.state:physics():hasAnchor(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg))) then
                            return self.state:physics():anchorValue(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)), (("PointX") == method))
                        end
                        if (("PointX") == method) or (("PointY") == method) then
                            local horizontal = (("PointX") == method)
                            local point = GDInstructionOperands.path(GDInstructionOperands.unquote(arg))
                            if self.state:hasOffsetOrigin(layer.gdObject, point) and not (self.state.platforms:usesLayerBounds(layer)) then
                                return (self.state:spriteWorldPoint(layer.gdObject, point, horizontal) + 0.0)
                            end
                            local coordinate = self.state:pointOffset(layer, point, (function() if horizontal then return 0 else return 1 end end)(), (function() if horizontal then return self.pointOffsetX else return self.pointOffsetY end end)())
                            local scale = (function() if horizontal then return layer.gdObject.scaleX else return layer.gdObject.scaleY end end)()
                            local offset = java_round_i(math.abs(scale) * (coordinate + 0.0))
                            local dimension = (function() if horizontal then return layer.gdObject.width else return layer.gdObject.height end end)()
                            return ((((((function() if horizontal then return layer:getXP() else return layer:getYP() end end)()) + ((function() if scale < 0.0 then return (((dimension - offset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return offset end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
                        end
                        return self:expressionProperty(layer.gdObject, method)
                    end
                end
                ::switch_N103618::
            end
            error(require("java.lang.IllegalArgumentException").new("Unsupported numeric expression " .. require("allbinary_java").to_string(expression)), 0)
        end
        if self.arguments:containsKey(expression) then
            return require("java.lang.Double").parseDouble(require("allbinary_java").to_string(self.arguments:get(expression)))
        end
        if self.state.eventNumbers:containsKey(expression) then
            return (self.state.eventNumbers:get(expression) + 0.0)
        end
        local arrayStart = ((string.find(expression, "[", 1, true) or 0) - 1)
        local arrayEnd = ((string.find(expression, "].", ((((arrayStart + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, true) or 0) - 1)
        if arrayStart > 0 and arrayEnd > arrayStart and not (self.state.structureStrings:isEmpty()) then
            local arrayName = GDInstructionOperands.path(string.sub(expression, (0) + 1, arrayStart))
            local item = java_int(self:number(string.sub(expression, ((((arrayStart + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, arrayEnd)))
            local key = require("allbinary_java").to_string(arrayName) .. require("allbinary_java").to_string("[") .. require("allbinary_java").to_string(item) .. require("allbinary_java").to_string(string.sub(expression, (arrayEnd) + 1))
            if self.state.structureStrings:containsKey(key) then
                local valueText = self.state.structureStrings:get(key)
                return (function() if (#valueText == 0) then return 0 else return require("java.lang.Double").parseDouble(valueText) end end)()
            end
        end
        local dot = ((string.find(expression, ".", 1, true) or 0) - 1)
        if dot > 0 and not ((string.sub(expression, 1, #"this.") == "this.")) then
            self:collect(string.sub(expression, (0) + 1, dot), self.other_pGDInstructionOperands)
            if not (self.other_pGDInstructionOperands:isEmpty()) then
                local owner = self:sourceLayer(self.other_pGDInstructionOperands).gdObject
                local path = string.sub(expression, ((((dot + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)
                local bracket = ((string.find(path, "[", 1, true) or 0) - 1)
                if bracket > 0 and ("]" == "" or string.sub(path, -#"]") == "]") then
                    local fieldName = string.sub(path, (0) + 1, bracket)
                    if not (self.variables:has(owner, fieldName)) then
                        return 0.0
                    end
                    local array = self.variables:get(owner, fieldName)
                    local index = java_int(self:number(string.sub(path, ((((bracket + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, #path - 1)))
                    if not (require("allbinary_java").get_class(array):isArray()) or index < 0 or index >= Array.getLength(array) then
                        return 0.0
                    end
                    return require("java.lang.Double").parseDouble(require("allbinary_java").to_string(Array.get(array, index)))
                end
                return self:numericVariable(owner, path)
            end
        end
        local bracketStart = ((string.find(expression, "[", 1, true) or 0) - 1)
        if bracketStart > 0 and ("]" == "" or string.sub(expression, -#"]") == "]") then
            local container = string.sub(expression, (0) + 1, bracketStart)
            local parent = self:scope(container)
            local field = GDInstructionOperands.path(container)
            if not (self.variables:has(parent, field)) then
                return 0.0
            end
            local values = self.variables:get(parent, field)
            if not (require("allbinary_java").get_class(values):isArray()) and (string.find(string.sub(expression, (bracketStart) + 1), ".", 1, true) ~= nil) then
                return self:numericVariable(parent, self:structurePath(expression))
            end
            local nested = ((string.find(expression, "][", ((((bracketStart + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, true) or 0) - 1)
            if nested > 0 and java_instanceof(values, table) then
                local row = java_int(self:number(string.sub(expression, ((((bracketStart + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, nested)))
                local col = java_int(self:number(string.sub(expression, ((((nested + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, #expression - 1)))
                local rows = values
                if row < 0 or row >= (rows.n or #rows) or col < 0 or col >= (rows[row + 1].n or #rows[row + 1]) then
                    return 0.0
                end
                return require("java.lang.Double").parseDouble(rows[row + 1][col + 1])
            end
            local index = java_int(self:number(string.sub(expression, ((((bracketStart + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, #expression - 1)))
            if not (require("allbinary_java").get_class(values):isArray()) or index < 0 or index >= Array.getLength(values) then
                return 0.0
            end
            local entry = Array.get(values, index)
            if rawequal(entry, nil) then
                return 0.0
            end
            if (type(entry) == "number") then
                return ((entry) + 0.0)
            end
            return require("java.lang.Double").parseDouble(require("allbinary_java").to_string(entry))
        end
        return self:numericVariable(self:scope(expression), GDInstructionOperands.path(expression))
end

GDInstructionOperands.RANKS_PER_SUIT = 13
GDInstructionOperands.SUITS = 4
GDInstructionOperands.GRID_NEIGHBORS = "__Minesweeper.Neighbors"
GDInstructionOperands.NO_FILTERS = java_typed_array("I", java_new_array(0, 0))

return GDInstructionOperands

