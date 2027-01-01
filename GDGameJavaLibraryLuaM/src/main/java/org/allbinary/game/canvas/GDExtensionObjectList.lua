-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDExtensionObjectList = {}
package.loaded["org.allbinary.game.canvas.GDExtensionObjectList"] = GDExtensionObjectList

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

local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDObjectFactory = java_lazy("org.allbinary.game.layout.GDObjectFactory")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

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

-- Creation bindings for an object-list parameter, including when the live list is empty. 
-- class table GDExtensionObjectList is declared before the requires
GDExtensionObjectList.__index = GDExtensionObjectList
GDExtensionObjectList.className = "GDExtensionObjectList"
GDExtensionObjectList.javaClassName = "org.allbinary.game.canvas.GDExtensionObjectList"

function GDExtensionObjectList:_init_fields()
    if self.layout_f_pGDExtensionObjectList == nil then self.layout_f_pGDExtensionObjectList = 0 end
    if self.name_f_pGDExtensionObjectList == nil then self.name_f_pGDExtensionObjectList = nil end
    if self.objects_pGDExtensionObjectList == nil then self.objects_pGDExtensionObjectList = nil end
    if self.layers_pGDExtensionObjectList == nil then self.layers_pGDExtensionObjectList = nil end
    if self.width_pGDExtensionObjectList == nil then self.width_pGDExtensionObjectList = 0 end
    if self.height_pGDExtensionObjectList == nil then self.height_pGDExtensionObjectList = 0 end
    if self.scale_pGDExtensionObjectList == nil then self.scale_pGDExtensionObjectList = 0.0 end
    if self.instances == nil then self.instances = nil end
    if self.sequence_pGDExtensionObjectList == nil then self.sequence_pGDExtensionObjectList = 0 end
end


function GDExtensionObjectList._jinit(self, layout, name, objects, layers, instances, width, height, scale)
    GDExtensionObjectList._init_fields(self)
        scale = scale + 0.0
        self.layout_f_pGDExtensionObjectList = layout
        self.name_f_pGDExtensionObjectList = name
        self.objects_pGDExtensionObjectList = objects
        self.layers_pGDExtensionObjectList = layers
        self.instances = instances
        self.width_pGDExtensionObjectList = width
        self.height_pGDExtensionObjectList = height
        self.scale_pGDExtensionObjectList = scale
        self.sequence_pGDExtensionObjectList = instances:size()
    return self
end

function GDExtensionObjectList.new(...)
    local self = setmetatable({}, GDExtensionObjectList)
    GDExtensionObjectList._jinit(self, ...)
    return self
end


-- throws Exception
function GDExtensionObjectList:createGrid(state, rows, columns, x, y, rowSpacing, columnSpacing, batch, layer, depth)
        x = x + 0.0
        y = y + 0.0
        rowSpacing = rowSpacing + 0.0
        columnSpacing = columnSpacing + 0.0
        local stepX = (self.width_pGDExtensionObjectList + 0.0) + columnSpacing
        local stepY = (self.height_pGDExtensionObjectList + 0.0) + rowSpacing
        local creation = 0
        for row = 0, rows - 1 do
            for column = 0, columns - 1 do
                local item = self:create(state, java_int((x + (column + 0.0) * stepX)), java_int((y + (row + 0.0) * stepY)), layer)
                state.variables:set(item.gdObject, "RowID", row + 1)
                state.variables:set(item.gdObject, "ColumnID", column + 1)
                state.variables:set(item.gdObject, "CreationID", (function() local java_v = (((creation + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) creation = java_v return java_v end)())
                state.variables:set(item.gdObject, "BatchID", batch)
                if not rawequal(depth, 0) then
                    item.gdObject.zOrder = (((item.gdObject.placementDepthBase + depth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    item:moveDXYZ(0, 0, (((item.gdObject.zOrder - item:getZP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    state:updateDepth(item)
                end
            end
        end
end


-- throws Exception
function GDExtensionObjectList:fill(state, target, rowSpacing, columnSpacing, layer, depth)
        rowSpacing = rowSpacing + 0.0
        columnSpacing = columnSpacing + 0.0
        local stepX = (self.width_pGDExtensionObjectList + 0.0) + columnSpacing
        local stepY = (self.height_pGDExtensionObjectList + 0.0) + rowSpacing
        if stepX <= 0.0 or stepY <= 0.0 then
            return
        end
        local columns = java_int(math.floor((target.width + 0.0) / stepX))
        local rows = java_int(math.floor((target.height + 0.0) / stepY))
        for row = 0, rows - 1 do
            for column = 0, columns - 1 do
                local item = self:create(state, (((target:X() + java_int(((column + 0.0) * stepX))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((target:Y() + java_int(((row + 0.0) * stepY))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), layer)
                item.gdObject.zOrder = (((item.gdObject.placementDepthBase + depth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                item:moveDXYZ(0, 0, (((item.gdObject.zOrder - item:getZP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                state:updateDepth(item)
            end
        end
end


-- throws Exception
function GDExtensionObjectList:create(state, x, y, layer)
        return self:createSized(state, x, y, layer, self.width_pGDExtensionObjectList, self.height_pGDExtensionObjectList, GDObject.NO_SHARED_FRAME)
end


-- throws Exception
function GDExtensionObjectList:createSized(state, x, y, layer, width, height, frame)
        local anyType = self.objects_pGDExtensionObjectList:get(width, height, self.name_f_pGDExtensionObjectList)
        anyType.sharedFrame = frame
        anyType:set("", x, y, state:creationDepth(layer))
        anyType.gdLayerName = layer
        anyType.placementDepthBase = state:layerDepthOffset(layer)
        local instance = self.layers_pGDExtensionObjectList:create(self.layout_f_pGDExtensionObjectList, require("allbinary_java").to_string(self.name_f_pGDExtensionObjectList) .. "_extension_" .. require("allbinary_java").to_string((function() local java_v = self.sequence_pGDExtensionObjectList self.sequence_pGDExtensionObjectList = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)()), anyType, self.scale_pGDExtensionObjectList, self.scale_pGDExtensionObjectList, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
        instance:setAllBinaryGameLayerManager(state.layerManager)
        instance:updateGDObject(0)
        self.instances:add(instance)
        state.layerManager:insert(instance)
        return instance
end

return GDExtensionObjectList

