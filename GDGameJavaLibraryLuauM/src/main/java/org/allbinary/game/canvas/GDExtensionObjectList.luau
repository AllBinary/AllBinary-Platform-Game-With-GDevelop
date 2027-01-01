--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDExtensionObjectList = {}
JR.loaded["org.allbinary.game.canvas.GDExtensionObjectList"] = GDExtensionObjectList

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDObjectFactory = java_lazy("org.allbinary.game.layout.GDObjectFactory")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

local function java_idiv(a, b)
    local q = a / b
    if q < 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_int(value)
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value < 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

local luau_idiv, luau_ldiv, luau_irem, luau_imul = JR.idiv, JR.ldiv, JR.irem, JR.imul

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
        local stepX = (self.width_pGDExtensionObjectList + 0.0) + columnSpacing
        local stepY = (self.height_pGDExtensionObjectList + 0.0) + rowSpacing
        local creation = 0
        for row = 0, rows - 1 do
            for column = 0, columns - 1 do
                local item = self:create(state, JR.d2i((x + (column + 0.0) * stepX)), JR.d2i((y + (row + 0.0) * stepY)), layer)
                state.variables:set(item.gdObject, "RowID", row + 1)
                state.variables:set(item.gdObject, "ColumnID", column + 1)
                state.variables:set(item.gdObject, "CreationID", (function() local java_v = (((creation + (1)) + 2147483648) % 4294967296 - 2147483648) creation = java_v return java_v end)())
                state.variables:set(item.gdObject, "BatchID", batch)
                if depth ~= 0 then
                    item.gdObject.zOrder = (((item.gdObject.placementDepthBase + depth) + 2147483648) % 4294967296 - 2147483648)
                    item:moveDXYZ(0, 0, (((item.gdObject.zOrder - item:getZP()) + 2147483648) % 4294967296 - 2147483648))
                    state:updateDepth(item)
                end
            end
        end
end


-- throws Exception
function GDExtensionObjectList:fill(state, target, rowSpacing, columnSpacing, layer, depth)
        local stepX = (self.width_pGDExtensionObjectList + 0.0) + columnSpacing
        local stepY = (self.height_pGDExtensionObjectList + 0.0) + rowSpacing
        if stepX <= 0.0 or stepY <= 0.0 then
            return
        end
        local columns = JR.d2i(math.floor((target.width + 0.0) / stepX))
        local rows = JR.d2i(math.floor((target.height + 0.0) / stepY))
        for row = 0, rows - 1 do
            for column = 0, columns - 1 do
                local item = self:create(state, (((target:X() + JR.d2i(((column + 0.0) * stepX))) + 2147483648) % 4294967296 - 2147483648), (((target:Y() + JR.d2i(((row + 0.0) * stepY))) + 2147483648) % 4294967296 - 2147483648), layer)
                item.gdObject.zOrder = (((item.gdObject.placementDepthBase + depth) + 2147483648) % 4294967296 - 2147483648)
                item:moveDXYZ(0, 0, (((item.gdObject.zOrder - item:getZP()) + 2147483648) % 4294967296 - 2147483648))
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
        local instance = self.layers_pGDExtensionObjectList:create(self.layout_f_pGDExtensionObjectList, JR.to_string(self.name_f_pGDExtensionObjectList) .. "_extension_" .. tostring((function() local java_v = self.sequence_pGDExtensionObjectList self.sequence_pGDExtensionObjectList = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() + 0), anyType, self.scale_pGDExtensionObjectList, self.scale_pGDExtensionObjectList, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
        instance:setAllBinaryGameLayerManager(state.layerManager)
        instance:updateGDObject(0)
        self.instances:add(instance)
        state.layerManager:insert(instance)
        return instance
end

return GDExtensionObjectList

