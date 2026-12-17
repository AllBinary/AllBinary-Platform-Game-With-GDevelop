-- 
--Copyright (c) 2006 All Binary 
--All Rights Reserved. 
--Don't Duplicate or Distributed. 
--Trade Secret Information 
--For Internal Use Only 
--Confidential 
--Unpublished 
-- 
--Created By: Travis Berthelot 
--Date: August 6, 2006 
-- 
-- 
--Modified By         When       ? 
--  
-- Generated Code Do Not Modify
-- package org.allbinary.game.map

local GDGeographicMap = {}
package.loaded["org.allbinary.game.map.GDGeographicMap"] = GDGeographicMap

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

local Image = java_lazy("javax.microedition.lcdui.Image")
local TiledLayer = java_lazy("javax.microedition.lcdui.game.TiledLayer")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local AllBinaryJ2METiledLayer = java_lazy("org.allbinary.game.layer.AllBinaryJ2METiledLayer")
local AllBinaryTiledLayer = java_lazy("org.allbinary.game.layer.AllBinaryTiledLayer")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local GeographicMapCellPositionBaseFactory = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory")
local GeographicMapCellTypeFactory = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory")
local SimpleGeographicMapCellPositionFactory = java_lazy("org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory")
local AllBinaryTiledLayerFactoryInterface = java_lazy("org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface")
local CustomMapGeneratorBaseFactory = java_lazy("org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory")
local RaceTrackData = java_lazy("org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData")
local RaceTrackFrictionProperties = java_lazy("org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties")
local RaceTrackGeographicMap = require("org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap")
local RaceTrackInfo = java_lazy("org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local Animation = java_lazy("org.mapeditor.core.Animation")
local Frame = java_lazy("org.mapeditor.core.Frame")
local Tile = java_lazy("org.mapeditor.core.Tile")
local TileLayer = java_lazy("org.mapeditor.core.TileLayer")
local TileSet = java_lazy("org.mapeditor.core.TileSet")
local TiledMap = java_lazy("org.mapeditor.core.TiledMap")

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

local java_super_found = setmetatable({}, {__mode = "k"})
local function java_super(class, name, count)
    local byName = java_super_found[class]
    local byCount = byName and byName[name]
    local found = byCount and byCount[count]
    if found ~= nil then return found end
    local mangled = name .. "_j" .. count
    local current = class
    while type(current) == "table" do
        local method = rawget(current, mangled)
        if method == nil then
            method = rawget(current, name)
            if method ~= nil and method == rawget(current, name .. "__jdispatcher") then method = nil end
        end
        if method ~= nil then found = method break end
        local parent = getmetatable(current)
        local index = parent and parent.__index
        if index == current then index = nil end
        current = index
    end
    if found == nil then return class[name] end
    if byName == nil then byName = {} java_super_found[class] = byName end
    if byCount == nil then byCount = {} byName[name] = byCount end
    byCount[count] = found
    return found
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

-- class table GDGeographicMap is declared before the requires
GDGeographicMap.__index = GDGeographicMap
GDGeographicMap.className = "GDGeographicMap"
GDGeographicMap.javaClassName = "org.allbinary.game.map.GDGeographicMap"
setmetatable(GDGeographicMap, {__index = RaceTrackGeographicMap})

function GDGeographicMap:_init_fields()
    if self.map_pGDGeographicMap == nil then self.map_pGDGeographicMap = nil end
    if self.animationTileIndexArray_pGDGeographicMap == nil then self.animationTileIndexArray_pGDGeographicMap = nil end
    if self.startTimeFrameArray_pGDGeographicMap == nil then self.startTimeFrameArray_pGDGeographicMap = nil end
    if self.currentFrameArray_pGDGeographicMap == nil then self.currentFrameArray_pGDGeographicMap = nil end
    if self.animationArray_pGDGeographicMap == nil then self.animationArray_pGDGeographicMap = nil end
end


function GDGeographicMap._jinit(self, tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory)
    java_super_init(RaceTrackGeographicMap, self, RaceTrackInfo.new(SmallIntegerSingletonFactory.getInstance():getAt(tileLayer:getId()), tostring(SmallIntegerSingletonFactory.getInstance():getAt(tileLayer:getId())), RaceTrackFrictionProperties.new(0, 0), foregroundColor, backgroundColor, 0, 0, 0), RaceTrackData.new(SmallIntegerSingletonFactory.getInstance():getAt(0), map:getTileWidth(), map:getTileHeight(), java_div(map:getTileWidth(), 4), java_div(map:getTileHeight(), 4), cellTypeIdToGeographicMapCellType, tileLayer:getMapArray()), tiledLayerFactoryInterface, SimpleGeographicMapCellPositionFactory.new(), GeographicMapCellPositionBaseFactory.new(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory)
    GDGeographicMap._init_fields(self)
        -- super(...) made self above
        self.map_pGDGeographicMap = map
        local tileList = BasicArrayListD.new()
        self:createAnimationTiles(tileList)
        local size = tileList:size()
        self.animationTileIndexArray_pGDGeographicMap = java_typed_array("I", java_new_array(0, size))
        self.startTimeFrameArray_pGDGeographicMap = java_typed_array("J", java_new_array(0, size))
        self.currentFrameArray_pGDGeographicMap = java_typed_array("I", java_new_array(0, size))
        self.animationArray_pGDGeographicMap = java_new_array(nil, size)
        self:setAnimations(tileList)
    return self
end

function GDGeographicMap.new(...)
    local self = setmetatable({}, GDGeographicMap)
    GDGeographicMap._jinit(self, ...)
    return self
end


function GDGeographicMap:getMap()
        return self.map_pGDGeographicMap
end
java_overload(GDGeographicMap, "getMap", 0, nil, "")


function GDGeographicMap:createAnimationTiles(tileList)
        local tileSetList = self.map_pGDGeographicMap:getTileSets()
        local size = tileSetList:size()
        if size > 0 then
            local tileSet = nil
            local tile = nil
            local animation = nil
            local tileCount = 0
            for index = 0, size - 1 do
                tileSet = tileSetList:get(index)
                tileCount = tileSet:getTilecount()
                for index2 = 0, tileCount - 1 do
                    tile = tileSet:getTile(index2)
                    animation = tile:getAnimation()
                    if not rawequal(animation, Animation.NULL_ANIMATION) then
                        tileList:add(tile)
                    end
                end
            end
        end
end
java_overload(GDGeographicMap, "createAnimationTiles", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "BasicArrayList")) end, "ClassOrInterfaceType:BasicArrayList")


function GDGeographicMap:setAnimations(tileList)
        local features = Features.getInstance()
        local openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if features:isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features:isFeature(openGLFeatureFactory.OPENGL_3D) then
            return
        end
        local size = tileList:size()
        local animationTileIndex = 0
        local CREATING_ANIMATION_TILE = "Creating AnimationTile: "
        local tile = nil
        local animation = nil
        local allBinaryJ2METiledLayer = self:getAllBinaryTiledLayer()
        local tiledLayer = allBinaryJ2METiledLayer:getTiledLayer()
        for index = 0, size - 1 do
            tile = tileList:get(index)
            animationTileIndex = tiledLayer:createAnimatedTile(tile:getId())
            self.logUtil:putF(require("allbinary_java").to_string(CREATING_ANIMATION_TILE) .. require("allbinary_java").to_string(animationTileIndex), self, self.commonStrings.PROCESS)
            animation = tile:getAnimation()
            self.animationArray_pGDGeographicMap[index + 1] = animation
            self.animationTileIndexArray_pGDGeographicMap[index + 1] = animationTileIndex
            allBinaryJ2METiledLayer:updateCells((self.map_pGDGeographicMap:getLayer(0)):getMapArray(), (animation:getFrame():get(0)):getTileid(), animationTileIndex)
        end
end
java_overload(GDGeographicMap, "setAnimations", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "BasicArrayList")) end, "ClassOrInterfaceType:BasicArrayList")


function GDGeographicMap:update()
        local features = Features.getInstance()
        local openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if features:isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features:isFeature(openGLFeatureFactory.OPENGL_3D) then
            return
        end
        local startTime = GameTickTimeDelayHelperFactory.getInstance().startTime
        local size = (self.animationArray_pGDGeographicMap.n or #self.animationArray_pGDGeographicMap)
        local animation = nil
        local frame = nil
        local tiledLayer = (self:getAllBinaryTiledLayer()):getTiledLayer()
        for index = 0, size - 1 do
            animation = self.animationArray_pGDGeographicMap[index + 1]
            frame = animation:getFrame():get(self.currentFrameArray_pGDGeographicMap[index + 1])
            if startTime - self.startTimeFrameArray_pGDGeographicMap[index + 1] > frame:getDuration() then
                self.startTimeFrameArray_pGDGeographicMap[index + 1] = startTime
                tiledLayer:setAnimatedTile(self.animationTileIndexArray_pGDGeographicMap[index + 1], frame:getTileid())
                if self.currentFrameArray_pGDGeographicMap[index + 1] + 1 < animation:getFrame():size() then
                    self.currentFrameArray_pGDGeographicMap[index + 1] = self.currentFrameArray_pGDGeographicMap[index + 1] + 1
                else
                    self.currentFrameArray_pGDGeographicMap[index + 1] = 0
                end
            end
        end
end
java_overload(GDGeographicMap, "update", 0, nil, "")


function GDGeographicMap:reset()
        local allBinaryTiledLayer = self:getAllBinaryTiledLayer()
        local lastHeight = GameTickDisplayInfoSingleton.getInstance():getLastHeight()
        local y = -(lastHeight) + allBinaryTiledLayer:getHeight()
        allBinaryTiledLayer:setPosition(0, -(y), allBinaryTiledLayer:getZP())
end
java_overload(GDGeographicMap, "reset", 0, nil, "")


-- throws Exception
function GDGeographicMap:getCellPositionAtXY(x, y)
        local allBinaryTiledLayer = self:getAllBinaryTiledLayer()
        return java_super(RaceTrackGeographicMap, "getCellPositionAtXY", 2)(self, x + allBinaryTiledLayer:getXP(), y + allBinaryTiledLayer:getYP())
end
java_overload(GDGeographicMap, "getCellPositionAtXY", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function GDGeographicMap:getCellPositionAtXYNoThrow(x, y)
        local allBinaryTiledLayer = self:getAllBinaryTiledLayer()
        return java_super(RaceTrackGeographicMap, "getCellPositionAtXYNoThrow", 2)(self, x + allBinaryTiledLayer:getXP(), y + allBinaryTiledLayer:getYP())
end
java_overload(GDGeographicMap, "getCellPositionAtXYNoThrow", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")

return GDGeographicMap

