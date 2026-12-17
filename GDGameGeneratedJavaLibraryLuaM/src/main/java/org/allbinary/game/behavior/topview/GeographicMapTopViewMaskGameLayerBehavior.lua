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
-- package org.allbinary.game.behavior.topview

local GeographicMapTopViewMaskGameLayerBehavior = {}
package.loaded["org.allbinary.game.behavior.topview.GeographicMapTopViewMaskGameLayerBehavior"] = GeographicMapTopViewMaskGameLayerBehavior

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

local MultiGeographicMapBehavior = java_lazy("org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior")
local AllBinaryTiledLayer = java_lazy("org.allbinary.game.layer.AllBinaryTiledLayer")
local GDCustomGameLayer = java_lazy("org.allbinary.game.layer.GDCustomGameLayer")
local GravityUtil = java_lazy("org.allbinary.game.physics.acceleration.GravityUtil")
local VelocityProperties = java_lazy("org.allbinary.game.physics.velocity.VelocityProperties")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local GeographicMapCellType = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellType")
local SimpleGeographicMapCellPositionFactory = java_lazy("org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local ViewPositionBase = java_lazy("org.allbinary.view.ViewPositionBase")
local GeographicMapTopViewLayerBehavior = require("org.allbinary.game.behavior.topview.GeographicMapTopViewLayerBehavior")
local TopViewCharacterInterface = java_lazy("org.allbinary.game.behavior.topview.TopViewCharacterInterface")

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

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
end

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

-- class table GeographicMapTopViewMaskGameLayerBehavior is declared before the requires
GeographicMapTopViewMaskGameLayerBehavior.__index = GeographicMapTopViewMaskGameLayerBehavior
GeographicMapTopViewMaskGameLayerBehavior.className = "GeographicMapTopViewMaskGameLayerBehavior"
GeographicMapTopViewMaskGameLayerBehavior.javaClassName = "org.allbinary.game.behavior.topview.GeographicMapTopViewMaskGameLayerBehavior"
setmetatable(GeographicMapTopViewMaskGameLayerBehavior, {__index = GeographicMapTopViewLayerBehavior})

function GeographicMapTopViewMaskGameLayerBehavior:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.gravityUtil_pGeographicMapTopViewMaskGameLayerBehavior = GravityUtil.getInstance()
    self.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior = MultiGeographicMapBehavior.new()
    self.unsafeGeographicMapCellPositionList = BasicArrayListD.new()
    self.unsafePossibleGeographicMapCellPositionList = BasicArrayListD.new()
    if self.autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior == nil then self.autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior = false end
end


function GeographicMapTopViewMaskGameLayerBehavior._jinit(self, maxGravityActionIndex, autoStepBlocks, offsetY)
    java_super_init(GeographicMapTopViewLayerBehavior, self, maxGravityActionIndex)
    GeographicMapTopViewMaskGameLayerBehavior._init_fields(self)
        -- super(...) made self above
        self.autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior = autoStepBlocks
    return self
end

function GeographicMapTopViewMaskGameLayerBehavior.new(...)
    local self = setmetatable({}, GeographicMapTopViewMaskGameLayerBehavior)
    GeographicMapTopViewMaskGameLayerBehavior._jinit(self, ...)
    return self
end


-- throws Exception
function GeographicMapTopViewMaskGameLayerBehavior:gravity(velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
        if not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) then
            self.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior:getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
            local hasSolidBlock = self:hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if not (hasSolidBlock) then
                self.gravityUtil_pGeographicMapTopViewMaskGameLayerBehavior:process(velocityProperties, self.gravityUtil_pGeographicMapTopViewMaskGameLayerBehavior.GAME_GRAVITY_VELOCITY)
                velocityProperties:limitXYToForwardAndReverseMaxVelocity()
                self:gravity()
            else
            end
        end
end
java_overload(GeographicMapTopViewMaskGameLayerBehavior, "gravity", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or java_is(java_a1, "VelocityProperties")) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and java_a3.jt == nil and (java_a3[1] == nil or type(java_a3[1]) == "table"))) and (java_a4 == nil or java_is(java_a4, "GeographicMapCellPosition")) end, "ClassOrInterfaceType:VelocityProperties,ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:GeographicMapCellPosition")


-- throws Exception
function GeographicMapTopViewMaskGameLayerBehavior:get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y)
        local customGameLayer = layer
        local frame = customGameLayer:getIndexedAnimationInterface():getFrame()
        local maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation + 1][frame + 1]
        local maskPoint = maskRectangle:getPoint()
        local viewPosition = customGameLayer:getViewPosition()
        local viewX = viewPosition:getX()
        local viewY = viewPosition:getY()
        local xCellPosition = viewX + maskPoint:getX() + -(x)
        local yCellPosition = viewY + maskPoint:getY() + -(y)
        local x2CellPosition = viewX + maskPoint:getX() + -(x) + maskRectangle:getWidth()
        local y2CellPosition = viewY + maskPoint:getY() + -(y) + maskRectangle:getHeight()
        return geographicMapInterfaceArray[1]:getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList)
end
java_overload(GeographicMapTopViewMaskGameLayerBehavior, "get", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and (java_a2 == nil or java_is(java_a2, "BasicArrayList")) and (java_a3 == nil or java_is(java_a3, "AllBinaryLayer")) and type(java_a4) == "number" and type(java_a5) == "number" end, "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:AllBinaryLayer,INT:,INT:")


-- throws Exception
function GeographicMapTopViewMaskGameLayerBehavior:getLeftPosition(geographicMapInterfaceArray, layer)
        local customGameLayer = layer
        local frame = customGameLayer:getIndexedAnimationInterface():getFrame()
        local maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation + 1][frame + 1]
        local maskPoint = maskRectangle:getPoint()
        local viewPosition = customGameLayer:getViewPosition()
        local viewX = viewPosition:getX()
        local viewY = viewPosition:getY()
        local xCellPosition = viewX + maskPoint:getX()
        local yCellPosition = viewY + maskPoint:getY() + maskRectangle:getHeight()
        return geographicMapInterfaceArray[1]:getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
end
java_overload(GeographicMapTopViewMaskGameLayerBehavior, "getLeftPosition", 2, function(java_a1, java_a2) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and (java_a2 == nil or java_is(java_a2, "AllBinaryLayer")) end, "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ClassOrInterfaceType:AllBinaryLayer")


-- throws Exception
function GeographicMapTopViewMaskGameLayerBehavior:getRightPosition(geographicMapInterfaceArray, layer)
        local customGameLayer = layer
        local frame = customGameLayer:getIndexedAnimationInterface():getFrame()
        local maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation + 1][frame + 1]
        local maskPoint = maskRectangle:getPoint()
        local viewPosition = customGameLayer:getViewPosition()
        local viewX = viewPosition:getX()
        local viewY = viewPosition:getY()
        local xCellPosition = viewX + maskPoint:getX() + maskRectangle:getWidth()
        local yCellPosition = viewY + maskPoint:getY() + maskRectangle:getHeight()
        return geographicMapInterfaceArray[1]:getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
end
java_overload(GeographicMapTopViewMaskGameLayerBehavior, "getRightPosition", 2, function(java_a1, java_a2) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and (java_a2 == nil or java_is(java_a2, "AllBinaryLayer")) end, "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ClassOrInterfaceType:AllBinaryLayer")


-- throws Exception
function GeographicMapTopViewMaskGameLayerBehavior:getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        local geographicMapCellPositionList = self.unsafeGeographicMapCellPositionList
        self:get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y)
        local geographicMapCellPosition = self:getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer)
        if rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) then
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        else
        end
        return geographicMapCellPosition
end
java_overload(GeographicMapTopViewMaskGameLayerBehavior, "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation", 6, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) and (java_a3 == nil or java_is(java_a3, "VelocityProperties")) and (java_a4 == nil or java_is(java_a4, "AllBinaryLayer")) and type(java_a5) == "number" and type(java_a6) == "number" end, "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:VelocityProperties,ClassOrInterfaceType:AllBinaryLayer,INT:,INT:")


-- throws Exception
function GeographicMapTopViewMaskGameLayerBehavior:getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer)
        self.unsafePossibleGeographicMapCellPositionList:clear()
        if geographicMapCellPositionList:size() > 0 then
            local size = geographicMapCellPositionList:size()
            for index = 0, size - 1 do
                local possibleStepGeographicMapCellPosition = geographicMapCellPositionList:get(index)
                local tiledLayer = geographicMapInterfaceArray[1]:getAllBinaryTiledLayer()
                if possibleStepGeographicMapCellPosition:getColumn() > 0 and possibleStepGeographicMapCellPosition:getRow() > 0 and possibleStepGeographicMapCellPosition:getColumn() < tiledLayer:getColumns() and possibleStepGeographicMapCellPosition:getRow() < tiledLayer:getRows() then
                    self.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior:getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
                    local hasSolidBlock = self:hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
                    local hasOffMap = self:isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray)
                    if hasSolidBlock or hasOffMap then
                        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    else
                        self.unsafePossibleGeographicMapCellPositionList:add(possibleStepGeographicMapCellPosition)
                    end
                end
            end
            if self.unsafePossibleGeographicMapCellPositionList:size() > 0 then
                return self.unsafePossibleGeographicMapCellPositionList:get(0)
            end
        else
        end
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
end
java_overload(GeographicMapTopViewMaskGameLayerBehavior, "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) and (java_a3 == nil or java_is(java_a3, "BasicArrayList")) and (java_a4 == nil or java_is(java_a4, "VelocityProperties")) and (java_a5 == nil or java_is(java_a5, "AllBinaryLayer")) end, "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:VelocityProperties,ClassOrInterfaceType:AllBinaryLayer")


-- throws Exception
function GeographicMapTopViewMaskGameLayerBehavior:moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) then
            local topViewCharacterInterface = (layer)
            topViewCharacterInterface:terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        else
        end
end
java_overload(GeographicMapTopViewMaskGameLayerBehavior, "moveAndLand", 7, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6, java_a7) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) and (java_a3 == nil or java_is(java_a3, "GeographicMapCellPosition")) and (java_a4 == nil or java_is(java_a4, "VelocityProperties")) and (java_a5 == nil or java_is(java_a5, "AllBinaryLayer")) and type(java_a6) == "number" and type(java_a7) == "number" end, "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:VelocityProperties,ClassOrInterfaceType:AllBinaryLayer,INT:,INT:")


-- throws Exception
function GeographicMapTopViewMaskGameLayerBehavior:move(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        local geographicMapCellPosition = self:getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        self:moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) then
            return false
        else
            return true
        end
end
java_overload(GeographicMapTopViewMaskGameLayerBehavior, "move", 6, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) and (java_a3 == nil or java_is(java_a3, "VelocityProperties")) and (java_a4 == nil or java_is(java_a4, "AllBinaryLayer")) and type(java_a5) == "number" and type(java_a6) == "number" end, "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:VelocityProperties,ClassOrInterfaceType:AllBinaryLayer,INT:,INT:")


-- throws Exception
function GeographicMapTopViewMaskGameLayerBehavior:left(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer)
        local geographicMapCellPosition = self:getLeftPosition(geographicMapInterfaceArray, layer)
        if not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) then
            local possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[1]:getGeographicMapCellPositionFactory():getAt(geographicMapCellPosition:getColumn(), geographicMapCellPosition:getRow() - 1)
            self.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior:getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            local hasSolidBlock = self:hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            local topViewCharacterInterface = (layer)
            if hasSolidBlock then
                if self.autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior then
                    topViewCharacterInterface:leftp()
                else
                    velocityProperties:getVelocityXBasicDecimalP():setint(0)
                end
            else
                topViewCharacterInterface:leftp()
            end
        end
end
java_overload(GeographicMapTopViewMaskGameLayerBehavior, "left", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) and (java_a3 == nil or java_is(java_a3, "VelocityProperties")) and (java_a4 == nil or java_is(java_a4, "AllBinaryLayer")) end, "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:VelocityProperties,ClassOrInterfaceType:AllBinaryLayer")


-- throws Exception
function GeographicMapTopViewMaskGameLayerBehavior:right(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer)
        local geographicMapCellPosition = self:getRightPosition(geographicMapInterfaceArray, layer)
        if not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) then
            local possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[1]:getGeographicMapCellPositionFactory():getAt(geographicMapCellPosition:getColumn(), geographicMapCellPosition:getRow() - 1)
            self.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior:getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            local hasSolidBlock = self:hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            local topViewCharacterInterface = (layer)
            if hasSolidBlock then
                if self.autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior then
                    topViewCharacterInterface:rightp()
                else
                    velocityProperties:getVelocityXBasicDecimalP():setint(0)
                end
            else
                topViewCharacterInterface:rightp()
            end
        end
end
java_overload(GeographicMapTopViewMaskGameLayerBehavior, "right", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) and (java_a3 == nil or java_is(java_a3, "VelocityProperties")) and (java_a4 == nil or java_is(java_a4, "AllBinaryLayer")) end, "ArrayType:[ClassOrInterfaceType:BasicGeographicMap,ArrayType:[ClassOrInterfaceType:GeographicMapCellType,ClassOrInterfaceType:VelocityProperties,ClassOrInterfaceType:AllBinaryLayer")

return GeographicMapTopViewMaskGameLayerBehavior

