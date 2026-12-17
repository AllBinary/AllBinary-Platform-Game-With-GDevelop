-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint

local GDWaypointBehavior = {}
package.loaded["org.allbinary.game.layer.waypoint.GDWaypointBehavior"] = GDWaypointBehavior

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

local PrimaryWaypointHelper = java_lazy("org.allbinary.game.input.form.PrimaryWaypointHelper")
local PathFindingLayerInterface = java_lazy("org.allbinary.game.layer.PathFindingLayerInterface")
local RTSLayerEvent = java_lazy("org.allbinary.game.layer.RTSLayerEvent")
local SensorAction = java_lazy("org.allbinary.game.layer.SensorAction")
local SensorActionFactory = java_lazy("org.allbinary.game.layer.SensorActionFactory")
local WaypointBehaviorBase = require("org.allbinary.game.layer.WaypointBehaviorBase")
local CollidableDestroyableDamageableLayer = java_lazy("org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer")
local UnitWaypointStrings = java_lazy("org.allbinary.game.layer.unit.UnitWaypointStrings")
local WaypointEventListenerInterface = java_lazy("org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local ForcedLogUtil = java_lazy("org.allbinary.logic.communication.log.ForcedLogUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local AllBinaryEventObject = java_lazy("org.allbinary.logic.util.event.AllBinaryEventObject")
local EventStrings = java_lazy("org.allbinary.logic.util.event.EventStrings")
local GeographicMapCellHistory = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellHistory")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local SimpleGeographicMapCellPositionFactory = java_lazy("org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local BasicArrayListUtil = java_lazy("org.allbinary.util.BasicArrayListUtil")
local ImmutableBasicArrayList = java_lazy("org.allbinary.util.ImmutableBasicArrayList")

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

-- class table GDWaypointBehavior is declared before the requires
GDWaypointBehavior.__index = GDWaypointBehavior
GDWaypointBehavior.className = "GDWaypointBehavior"
GDWaypointBehavior.javaClassName = "org.allbinary.game.layer.waypoint.GDWaypointBehavior"
setmetatable(GDWaypointBehavior, {__index = WaypointBehaviorBase})
GDWaypointBehavior.java_implements = " WaypointEventListenerInterface "
GDWaypointBehavior.java_interfaces = function() return {WaypointEventListenerInterface} end

function GDWaypointBehavior:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.unitWaypointStrings_pGDWaypointBehavior = UnitWaypointStrings.getInstance()
    self.longWeaponRange_pGDWaypointBehavior = 0
    self.sensorAction_pGDWaypointBehavior = SensorActionFactory.getInstance().ATTACK
    if self.completeTimeDelayHelper_pGDWaypointBehavior == nil then self.completeTimeDelayHelper_pGDWaypointBehavior = nil end
    if self.currentGeographicMapCellHistoryP == nil then self.currentGeographicMapCellHistoryP = nil end
    self.lastPathGeographicMapCellPosition_pGDWaypointBehavior = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    self.currentPathGeographicMapCellPosition_pGDWaypointBehavior = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    if self.FAKE_WAYPOINT_LAYER_pGDWaypointBehavior == nil then self.FAKE_WAYPOINT_LAYER_pGDWaypointBehavior = nil end
    if self.targetListP == nil then self.targetListP = nil end
    self.moving_pGDWaypointBehavior = false
    self.movingFromStopped_pGDWaypointBehavior = false
    self.waypointPathsListP = BasicArrayListUtil.getInstance():getImmutableInstance()
    if self.possibleTargetList_pGDWaypointBehavior == nil then self.possibleTargetList_pGDWaypointBehavior = nil end
    self.currentTargetDistance_pGDWaypointBehavior = require("java.lang.Integer").MAX_VALUE
    self.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer.getNullInstance()
    self.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    if self.trackingWaypoint_pGDWaypointBehavior == nil then self.trackingWaypoint_pGDWaypointBehavior = false end
    if self.associatedAdvancedRTSGameLayer == nil then self.associatedAdvancedRTSGameLayer = nil end
    self.repeatedToLong_pGDWaypointBehavior = TimeDelayHelper.new(22000)
end


function GDWaypointBehavior._jinit(self, associatedAdvancedRTSGameLayer, fakeWaypoint)
    java_super_init(WaypointBehaviorBase, self)
    GDWaypointBehavior._init_fields(self)
        self.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
        self.completeTimeDelayHelper_pGDWaypointBehavior = TimeDelayHelper.new(30000)
        self.targetListP = BasicArrayListD.new()
        self.possibleTargetList_pGDWaypointBehavior = BasicArrayListD.new()
        self:setWaypointPathsList(GDWaypointBehavior.DEFAULT)
        self.currentGeographicMapCellHistoryP = GeographicMapCellHistory.new()
        self.FAKE_WAYPOINT_LAYER_pGDWaypointBehavior = fakeWaypoint
    return self
end

function GDWaypointBehavior.new(...)
    local self = setmetatable({}, GDWaypointBehavior)
    GDWaypointBehavior._jinit(self, ...)
    return self
end


function GDWaypointBehavior:initRange(weaponRange)
        self.longWeaponRange_pGDWaypointBehavior = java_idiv(weaponRange, 2)
end
java_overload(GDWaypointBehavior, "initRange", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GDWaypointBehavior:onEvent(eventObject)
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
end
java_overload(GDWaypointBehavior, "onEvent", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryEventObject")) end, "ClassOrInterfaceType:AllBinaryEventObject")


-- throws Exception
function GDWaypointBehavior:onWaypointEvent(event)
        local advancedRTSGameLayer = event:getRtsLayer()
        self.associatedAdvancedRTSGameLayer:getWaypointLogHelper():onWaypointEvent(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        if self.associatedAdvancedRTSGameLayer:isSelected() then
            self:addWaypointFromUser(advancedRTSGameLayer)
        elseif advancedRTSGameLayer:shouldAddWaypointFromBuilding() then
            self:addWaypointFromBuilding(advancedRTSGameLayer)
        end
end
java_overload(GDWaypointBehavior, "onWaypointEvent", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "RTSLayerEvent")) end, "ClassOrInterfaceType:RTSLayerEvent")


-- throws Exception
function GDWaypointBehavior:addWaypointFromUser(advancedRTSGameLayer)
end
java_overload(GDWaypointBehavior, "addWaypointFromUser", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "PathFindingLayerInterface")) end, "ClassOrInterfaceType:PathFindingLayerInterface")


-- throws Exception
function GDWaypointBehavior:addWaypointFromBuilding(advancedRTSGameLayer)
        if rawequal(advancedRTSGameLayer, PrimaryWaypointHelper.getInstance():getWaypointLayer()) or rawequal(advancedRTSGameLayer:getParentLayer(), self.associatedAdvancedRTSGameLayer:getParentLayer()) then
            if not (self.targetListP:contains(advancedRTSGameLayer)) then
                self.associatedAdvancedRTSGameLayer:getWaypointLogHelper():addWaypointFromBuilding(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
                if advancedRTSGameLayer:isDestroyed() then
                    error(require("java.lang.Exception").new(require("allbinary_java").to_string("Trying to add a dead: ") .. require("allbinary_java").to_string(advancedRTSGameLayer)), 0)
                end
                self.targetListP:add(advancedRTSGameLayer)
                self.associatedAdvancedRTSGameLayer:getWaypointLogHelper():addWaypointFromBuildingList(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, self.targetListP)
            end
        end
end
java_overload(GDWaypointBehavior, "addWaypointFromBuilding", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "PathFindingLayerInterface")) end, "ClassOrInterfaceType:PathFindingLayerInterface")


function GDWaypointBehavior:isWaypointListEmptyOrOnlyTargets()
        return false
end
java_overload(GDWaypointBehavior, "isWaypointListEmptyOrOnlyTargets", 0, nil, "")


-- throws Exception
function GDWaypointBehavior:insertWaypoint(index, rtsLayer)
        if self:canInsertWaypoint(index, rtsLayer) then
            self.associatedAdvancedRTSGameLayer:getWaypointLogHelper():insertWaypoint(self.associatedAdvancedRTSGameLayer, index, rtsLayer, self:getName())
            if rtsLayer:isDestroyed() then
                error(require("java.lang.Exception").new(require("allbinary_java").to_string("Trying to add a dead: ") .. require("allbinary_java").to_string(rtsLayer)), 0)
            end
            self.targetListP:addAt(index, rtsLayer)
            self.associatedAdvancedRTSGameLayer:getWaypointLogHelper():insertWaypointList(self.associatedAdvancedRTSGameLayer, index, rtsLayer, self:getName(), self.targetListP)
            return true
        end
        return false
end
java_overload(GDWaypointBehavior, "insertWaypoint", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and (java_a2 == nil or java_is(java_a2, "CollidableDestroyableDamageableLayer")) end, "INT:,ClassOrInterfaceType:CollidableDestroyableDamageableLayer")


function GDWaypointBehavior:move()
        if self:isMoving() then
            self:setMovingFromStopped(false)
        else
            self:setMovingFromStopped(true)
        end
        self:setMoving(false)
end
java_overload(GDWaypointBehavior, "move", 0, nil, "")


-- throws Exception
function GDWaypointBehavior:setRandomGeographicMapCellHistory(pathsList)
        if rawequal(pathsList, BasicArrayListUtil.getInstance():getImmutableInstance()) then
            self.associatedAdvancedRTSGameLayer:getWaypointLogHelper():setRandomGeographicMapCellHistory(self.associatedAdvancedRTSGameLayer)
            return
        end
        local size = pathsList:size()
        self.associatedAdvancedRTSGameLayer:getWaypointLogHelper():setRandomGeographicMapCellHistoryList(self.associatedAdvancedRTSGameLayer, pathsList)
        if size > 0 then
            local geographicMapCellPositionBasicArrayList = BasicArrayListUtil.getInstance():getRandom(pathsList)
            self:setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
        end
end
java_overload(GDWaypointBehavior, "setRandomGeographicMapCellHistory", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "BasicArrayList")) end, "ClassOrInterfaceType:BasicArrayList")


-- throws Exception
function GDWaypointBehavior:setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
        self.lastPathGeographicMapCellPosition_pGDWaypointBehavior = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        if self.associatedAdvancedRTSGameLayer:isShowMoreCaptionStates() then
            self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper():update(self.unitWaypointStrings_pGDWaypointBehavior.PATHING, BasicColorFactory.getInstance().GREEN)
        end
        self.currentGeographicMapCellHistoryP:init()
        self.associatedAdvancedRTSGameLayer:init(self.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
        self:setTrackingWaypoint(true)
        self:getCompleteTimeDelayHelper():setStartTimeTNT()
end
java_overload(GDWaypointBehavior, "setGeographicMapCellHistoryPath", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "BasicArrayList")) end, "ClassOrInterfaceType:BasicArrayList")


function GDWaypointBehavior:canInsertWaypoint(index, rtsLayer)
        if self.targetListP:size() > 4 then
        elseif self.targetListP:contains(rtsLayer) then
        else
            return true
        end
        return false
end
java_overload(GDWaypointBehavior, "canInsertWaypoint", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and (java_a2 == nil or java_is(java_a2, "CollidableDestroyableDamageableLayer")) end, "INT:,ClassOrInterfaceType:CollidableDestroyableDamageableLayer")


-- throws Exception
function GDWaypointBehavior:addBuildingChase(allbinaryLayer, cellPosition)
end
java_overload(GDWaypointBehavior, "addBuildingChase", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayer")) and (java_a2 == nil or java_is(java_a2, "GeographicMapCellPosition")) end, "ClassOrInterfaceType:AllBinaryLayer,ClassOrInterfaceType:GeographicMapCellPosition")


-- throws Exception
function GDWaypointBehavior:moveAwayFromBuilding(buildingLayer)
        local geographicMapCellPosition = self.associatedAdvancedRTSGameLayer:getCurrentGeographicMapCellPosition()
        if rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) then
            return
        end
        local list = buildingLayer:getGeographicMapCellPositionArea():getOccupyingGeographicMapCellPositionList()
        if list:contains(geographicMapCellPosition) then
            if self:insertWaypoint(0, self.FAKE_WAYPOINT_LAYER_pGDWaypointBehavior) then
                self.associatedAdvancedRTSGameLayer:getWaypointLogHelper():moveAwayFromBuilding(self.associatedAdvancedRTSGameLayer)
                self:setCurrentTargetLayerInterface(self.FAKE_WAYPOINT_LAYER_pGDWaypointBehavior)
                local pathsList = buildingLayer:getMoveOutOfBuildAreaPath(geographicMapCellPosition)
                self.associatedAdvancedRTSGameLayer:setClosestGeographicMapCellHistory(pathsList)
            end
        end
end
java_overload(GDWaypointBehavior, "moveAwayFromBuilding", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "PathFindingLayerInterface")) end, "ClassOrInterfaceType:PathFindingLayerInterface")


function GDWaypointBehavior:needToMove()
        self.associatedAdvancedRTSGameLayer:getWaypointLogHelper():needToMove(self.associatedAdvancedRTSGameLayer, self)
        if self:isTrackingWaypoint() or rawequal(self.sensorAction_pGDWaypointBehavior, SensorActionFactory.getInstance().EVADE) or (not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) and self:getCurrentTargetDistance() >= self.longWeaponRange_pGDWaypointBehavior + self.currentTargetLayerInterfaceP:getHalfHeight()) then
            self.repeatedToLong_pGDWaypointBehavior:setStartTimeTNT()
            return true
        end
        if self.repeatedToLong_pGDWaypointBehavior:isTimeTNT() then
            local message = require("allbinary_java").to_string("Repeating too long: ") .. require("allbinary_java").to_string(self:getMovementLogicAsString())
            ForcedLogUtil.log(message, self.associatedAdvancedRTSGameLayer)
        end
        return false
end
java_overload(GDWaypointBehavior, "needToMove", 0, nil, "")


function GDWaypointBehavior:getMovementLogicAsString()
        local stringBuffer = StringMaker.new()
        stringBuffer:append("isTrackingWaypoint: ")
        stringBuffer:appendboolean(self:isTrackingWaypoint())
        stringBuffer:append(" sensorAction: ")
        stringBuffer:append(self.sensorAction_pGDWaypointBehavior.name_f)
        stringBuffer:append(" getCurrentTargetLayerInterface: ")
        stringBuffer:append(StringUtil.getInstance():toString(self.currentTargetLayerInterfaceP))
        if not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) then
            stringBuffer:append(" Target Range: ")
            stringBuffer:appendint(self:getCurrentTargetDistance())
            stringBuffer:append(" >= ")
            stringBuffer:appendint(java_int(self.longWeaponRange_pGDWaypointBehavior + self.currentTargetLayerInterfaceP:getHalfHeight()))
        end
        return tostring(stringBuffer)
end
java_overload(GDWaypointBehavior, "getMovementLogicAsString", 0, nil, "")


function GDWaypointBehavior:isMovingFromStopped()
        return self.movingFromStopped_pGDWaypointBehavior
end
java_overload(GDWaypointBehavior, "isMovingFromStopped", 0, nil, "")


function GDWaypointBehavior:setMovingFromStopped(movingFromStopped)
        self.movingFromStopped_pGDWaypointBehavior = movingFromStopped
end
java_overload(GDWaypointBehavior, "setMovingFromStopped", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


function GDWaypointBehavior:setWaypointPathsList(waypointPathsList)
        self.waypointPathsListP = waypointPathsList
end
java_overload(GDWaypointBehavior, "setWaypointPathsList", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "BasicArrayList")) end, "ClassOrInterfaceType:BasicArrayList")


function GDWaypointBehavior:getWaypointPathsList()
        return self.waypointPathsListP
end
java_overload(GDWaypointBehavior, "getWaypointPathsList", 0, nil, "")


function GDWaypointBehavior:isMoving()
        return self.moving_pGDWaypointBehavior
end
java_overload(GDWaypointBehavior, "isMoving", 0, nil, "")


function GDWaypointBehavior:setMoving(moving)
        self.moving_pGDWaypointBehavior = moving
end
java_overload(GDWaypointBehavior, "setMoving", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


function GDWaypointBehavior:isTrackingWaypoint()
        return self.trackingWaypoint_pGDWaypointBehavior
end
java_overload(GDWaypointBehavior, "isTrackingWaypoint", 0, nil, "")


function GDWaypointBehavior:getPossibleTargetList()
        return self.possibleTargetList_pGDWaypointBehavior
end
java_overload(GDWaypointBehavior, "getPossibleTargetList", 0, nil, "")


function GDWaypointBehavior:setLastPathGeographicMapCellPosition(lastPathGeographicMapCellPosition)
        self.lastPathGeographicMapCellPosition_pGDWaypointBehavior = lastPathGeographicMapCellPosition
end
java_overload(GDWaypointBehavior, "setLastPathGeographicMapCellPosition", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GeographicMapCellPosition")) end, "ClassOrInterfaceType:GeographicMapCellPosition")


function GDWaypointBehavior:getLastPathGeographicMapCellPosition()
        return self.lastPathGeographicMapCellPosition_pGDWaypointBehavior
end
java_overload(GDWaypointBehavior, "getLastPathGeographicMapCellPosition", 0, nil, "")


function GDWaypointBehavior:setCurrentPathGeographicMapCellPosition(currentPathGeographicMapCellPosition)
        self.associatedAdvancedRTSGameLayer:getWaypointLogHelper():setCurrentPathGeographicMapCellPosition(self.associatedAdvancedRTSGameLayer, self.currentPathGeographicMapCellPosition_pGDWaypointBehavior, currentPathGeographicMapCellPosition)
        self.currentPathGeographicMapCellPosition_pGDWaypointBehavior = currentPathGeographicMapCellPosition
end
java_overload(GDWaypointBehavior, "setCurrentPathGeographicMapCellPosition", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GeographicMapCellPosition")) end, "ClassOrInterfaceType:GeographicMapCellPosition")


function GDWaypointBehavior:getCurrentPathGeographicMapCellPosition()
        return self.currentPathGeographicMapCellPosition_pGDWaypointBehavior
end
java_overload(GDWaypointBehavior, "getCurrentPathGeographicMapCellPosition", 0, nil, "")


function GDWaypointBehavior:setSensorAction(sensorAction)
        self.sensorAction_pGDWaypointBehavior = sensorAction
end
java_overload(GDWaypointBehavior, "setSensorAction", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "SensorAction")) end, "ClassOrInterfaceType:SensorAction")


function GDWaypointBehavior:getSensorAction()
        return self.sensorAction_pGDWaypointBehavior
end
java_overload(GDWaypointBehavior, "getSensorAction", 0, nil, "")


function GDWaypointBehavior:getTargetList()
        return self.targetListP
end
java_overload(GDWaypointBehavior, "getTargetList", 0, nil, "")


-- throws Exception
function GDWaypointBehavior:setCurrentTargetLayerInterface(currentTargetLayerInterface)
        self.currentTargetLayerInterfaceP = currentTargetLayerInterface
        if not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) then
            self.currentTargetGeographicMapCellPosition = (self.currentTargetLayerInterfaceP):getCurrentGeographicMapCellPosition()
        else
            self.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        end
end
java_overload(GDWaypointBehavior, "setCurrentTargetLayerInterface", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "CollidableDestroyableDamageableLayer")) end, "ClassOrInterfaceType:CollidableDestroyableDamageableLayer")


function GDWaypointBehavior:getCurrentTargetLayerInterface()
        return self.currentTargetLayerInterfaceP
end
java_overload(GDWaypointBehavior, "getCurrentTargetLayerInterface", 0, nil, "")


function GDWaypointBehavior:setCurrentTargetDistance(currentTargetDistance)
        self.currentTargetDistance_pGDWaypointBehavior = currentTargetDistance
end
java_overload(GDWaypointBehavior, "setCurrentTargetDistance", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GDWaypointBehavior:getCurrentTargetDistance()
        return self.currentTargetDistance_pGDWaypointBehavior
end
java_overload(GDWaypointBehavior, "getCurrentTargetDistance", 0, nil, "")


function GDWaypointBehavior:getCompleteTimeDelayHelper()
        return self.completeTimeDelayHelper_pGDWaypointBehavior
end
java_overload(GDWaypointBehavior, "getCompleteTimeDelayHelper", 0, nil, "")


function GDWaypointBehavior:getCurrentGeographicMapCellHistory()
        return self.currentGeographicMapCellHistoryP
end
java_overload(GDWaypointBehavior, "getCurrentGeographicMapCellHistory", 0, nil, "")


function GDWaypointBehavior:setTrackingWaypoint(trackingWaypoint)
        self.trackingWaypoint_pGDWaypointBehavior = trackingWaypoint
end
java_overload(GDWaypointBehavior, "setTrackingWaypoint", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")

GDWaypointBehavior.DEFAULT = ImmutableBasicArrayList.new("DefaultAndImmutable", 0)

return GDWaypointBehavior

