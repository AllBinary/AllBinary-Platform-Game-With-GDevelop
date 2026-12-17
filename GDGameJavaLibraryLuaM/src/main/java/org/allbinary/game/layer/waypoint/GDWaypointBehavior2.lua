-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint

local GDWaypointBehavior2 = {}
package.loaded["org.allbinary.game.layer.waypoint.GDWaypointBehavior2"] = GDWaypointBehavior2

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

local AllBinaryTiledLayer = java_lazy("org.allbinary.game.layer.AllBinaryTiledLayer")
local PathFindingLayerInterface = java_lazy("org.allbinary.game.layer.PathFindingLayerInterface")
local SteeringVisitor = require("org.allbinary.game.layer.SteeringVisitor")
local WaypointPathRunnable = java_lazy("org.allbinary.game.layer.WaypointPathRunnable")
local WaypointPathRunnableBase = java_lazy("org.allbinary.game.layer.WaypointPathRunnableBase")
local CollidableDestroyableDamageableLayer = java_lazy("org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer")
local UnitWaypointStrings = java_lazy("org.allbinary.game.layer.unit.UnitWaypointStrings")
local TrackingEventHandler = java_lazy("org.allbinary.game.tracking.TrackingEventHandler")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local AllBinaryLayerManager = java_lazy("org.allbinary.layer.AllBinaryLayerManager")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local LayerDistanceUtil = java_lazy("org.allbinary.math.LayerDistanceUtil")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local GeographicMapCompositeInterface = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface")
local SimpleGeographicMapCellPositionFactory = java_lazy("org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory")
local PathFindingThreadPool = java_lazy("org.allbinary.thread.PathFindingThreadPool")
local ThreadPool = java_lazy("org.allbinary.thread.ThreadPool")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local BasicArrayListUtil = java_lazy("org.allbinary.util.BasicArrayListUtil")
local GDWaypointBehavior = require("org.allbinary.game.layer.waypoint.GDWaypointBehavior")
local WaypointBase = java_lazy("org.allbinary.game.layer.waypoint.WaypointBase")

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

-- class table GDWaypointBehavior2 is declared before the requires
GDWaypointBehavior2.__index = GDWaypointBehavior2
GDWaypointBehavior2.className = "GDWaypointBehavior2"
GDWaypointBehavior2.javaClassName = "org.allbinary.game.layer.waypoint.GDWaypointBehavior2"
setmetatable(GDWaypointBehavior2, {__index = GDWaypointBehavior})
local BuildingSteeringVisitor = {}
    BuildingSteeringVisitor.__index = BuildingSteeringVisitor
    BuildingSteeringVisitor.className = "BuildingSteeringVisitor"
    BuildingSteeringVisitor.javaClassName = "org.allbinary.game.layer.waypoint.GDWaypointBehavior2$BuildingSteeringVisitor"
    setmetatable(BuildingSteeringVisitor, {__index = SteeringVisitor})
    GDWaypointBehavior2.BuildingSteeringVisitor = BuildingSteeringVisitor

    function BuildingSteeringVisitor:_init_fields()
        self.positionList_pBuildingSteeringVisitor = BasicArrayListD.new()
    end

    function BuildingSteeringVisitor._jinit(self)
        java_super_init(SteeringVisitor, self)
        BuildingSteeringVisitor._init_fields(self)
        return self
    end

    function BuildingSteeringVisitor.new()
        return BuildingSteeringVisitor._jinit(setmetatable({}, BuildingSteeringVisitor))
    end
    function BuildingSteeringVisitor.newEnclosed(outer)
        return BuildingSteeringVisitor._jinit(setmetatable({__javaOuter = outer}, BuildingSteeringVisitor))
    end
    

    function BuildingSteeringVisitor:visit(anyType)
            local try_ok, try_error, try_value = pcall(function()
                if self:getList():size() > 0 then
                    local allbinaryLayer = self:getList():get(0)
                    local cellPosition = self:getPositionList():get(0)
                    local clear = self.__javaOuter:buildingChase(allbinaryLayer, cellPosition)
                    if clear then
                        self:getList():clear()
                        self.positionList_pBuildingSteeringVisitor:clear()
                        do return "__jreturn", NullUtil.getInstance().NULL_OBJECT end
                    end
                    do return "__jreturn", false end
                end
                do return "__jreturn", NullUtil.getInstance().NULL_OBJECT end
            end)
            if not try_ok then
                local e = try_error
                if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                local commonStrings = CommonStrings.getInstance()
                local logUtil = LogUtil.getInstance()
                logUtil:put(commonStrings.EXCEPTION, self, "visit", e)
                return NullUtil.getInstance().NULL_OBJECT
            end
            if try_ok and try_error == "__jreturn" then return try_value end
    end
    java_overload(BuildingSteeringVisitor, "visit", 1, nil, "ClassOrInterfaceType:Any")
    

    function BuildingSteeringVisitor:getPositionList()
            return self.positionList_pBuildingSteeringVisitor
    end
    java_overload(BuildingSteeringVisitor, "getPositionList", 0, nil, "")


function GDWaypointBehavior2:_init_fields()
    self.unitWaypointStrings_pGDWaypointBehavior2 = UnitWaypointStrings.getInstance()
    self.layerDistanceUtil_pGDWaypointBehavior2 = LayerDistanceUtil.getInstance()
    self.pathFindingThreadPool_pGDWaypointBehavior2 = PathFindingThreadPool.getInstance()
    self.targetWithoutSensors_pGDWaypointBehavior2 = true
    self.sensorRange_pGDWaypointBehavior2 = 0
    self.closeRange_pGDWaypointBehavior2 = 0
    if self.progressTimeDelayHelper_pGDWaypointBehavior2 == nil then self.progressTimeDelayHelper_pGDWaypointBehavior2 = nil end
    self.nextUnvisitedPathGeographicMapCellPositionP = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    self.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2 = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    if self.wanderPathsList_pGDWaypointBehavior2 == nil then self.wanderPathsList_pGDWaypointBehavior2 = nil end
    if self.waypointPathRunnable_pGDWaypointBehavior2 == nil then self.waypointPathRunnable_pGDWaypointBehavior2 = nil end
    if self.waitingOnTargetPath_pGDWaypointBehavior2 == nil then self.waitingOnTargetPath_pGDWaypointBehavior2 = false end
    if self.waitingOnWaypointPath_pGDWaypointBehavior2 == nil then self.waitingOnWaypointPath_pGDWaypointBehavior2 = false end
    self.targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2 = CollidableDestroyableDamageableLayer.getNullInstance()
    self.buildingSteeringVisitor_pGDWaypointBehavior2 = BuildingSteeringVisitor.newEnclosed(self)
end


function GDWaypointBehavior2._jinit(self, ownerAdvancedRTSGameLayer, fakeWaypoint)
    java_super_init(GDWaypointBehavior, self, ownerAdvancedRTSGameLayer, fakeWaypoint)
    GDWaypointBehavior2._init_fields(self)
        -- super(...) made self above
        self.progressTimeDelayHelper_pGDWaypointBehavior2 = TimeDelayHelper.new(5000)
        self.wanderPathsList_pGDWaypointBehavior2 = BasicArrayListD.new()
        self.waypointPathRunnable_pGDWaypointBehavior2 = WaypointPathRunnable.new()
    return self
end

function GDWaypointBehavior2.new(...)
    local self = setmetatable({}, GDWaypointBehavior2)
    GDWaypointBehavior2._jinit(self, ...)
    return self
end


function GDWaypointBehavior2:initRange(weaponRange)
        java_super(GDWaypointBehavior, "initRange", 1)(self, weaponRange)
        self.closeRange_pGDWaypointBehavior2 = weaponRange
        self.sensorRange_pGDWaypointBehavior2 = weaponRange * 4
        self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():initRange(self.associatedAdvancedRTSGameLayer, self.closeRange_pGDWaypointBehavior2, self.sensorRange_pGDWaypointBehavior2)
end
java_overload(GDWaypointBehavior2, "initRange", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GDWaypointBehavior2:isRunning()
        if self.waypointPathRunnable_pGDWaypointBehavior2:isRunning() then
            return true
        else
            return false
        end
end
java_overload(GDWaypointBehavior2, "isRunning", 0, nil, "")


-- throws Exception
function GDWaypointBehavior2:processTick(allBinaryLayerManager)
        if rawequal(self.waypointPathsListP, GDWaypointBehavior.DEFAULT) then
            return
        end
        if not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) and self:getCurrentGeographicMapCellHistory():getTotalVisited() > self:getCurrentGeographicMapCellHistory():getTotalNotVisited() then
            self:updatePathOnTargetMove(self.unitWaypointStrings_pGDWaypointBehavior2.VISITED_MOST_OF_THE_PATH)
        end
        if self.waypointPathRunnable_pGDWaypointBehavior2:isRunning() then
            if not rawequal(self.waypointPathsListP, GDWaypointBehavior2.runningWaypointPathList) then
                self.waypointPathRunnable_pGDWaypointBehavior2:setRunning(false)
                if self.waitingOnTargetPath_pGDWaypointBehavior2 then
                    self:setTargetPath()
                elseif self.waitingOnWaypointPath_pGDWaypointBehavior2 then
                    self:setWaypointPath(self.waypointPathRunnable_pGDWaypointBehavior2:getTargetLayer())
                else
                    error(require("java.lang.Exception").new("Should not happen"), 0)
                end
            else
                self:updatePathOnTargetMove(self.unitWaypointStrings_pGDWaypointBehavior2.RETURNING_AS_WAYPOINT_PATH_LIST)
                return
            end
        end
        self:processTargetList()
        if not (self.waypointPathRunnable_pGDWaypointBehavior2:isRunning()) then
            self:processWaypoint()
        else
            return
        end
        if not (self.waypointPathRunnable_pGDWaypointBehavior2:isRunning()) then
            self:processTargeting()
        else
            return
        end
        if not (self.waypointPathRunnable_pGDWaypointBehavior2:isRunning()) then
            self:teleportIfNoProgress()
        else
            return
        end
end
java_overload(GDWaypointBehavior2, "processTick", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) end, "ClassOrInterfaceType:AllBinaryLayerManager")


-- throws Exception
function GDWaypointBehavior2:onEnemyMovement(layerInterface)
        local anotherTargetDistance = self.layerDistanceUtil_pGDWaypointBehavior2:getDistance(self.associatedAdvancedRTSGameLayer, layerInterface)
        if rawequal(layerInterface, self.currentTargetLayerInterfaceP) then
            self:setCurrentTargetDistance(anotherTargetDistance)
        else
            self:processPossibleTarget(layerInterface, anotherTargetDistance)
        end
end
java_overload(GDWaypointBehavior2, "onEnemyMovement", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "PathFindingLayerInterface")) end, "ClassOrInterfaceType:PathFindingLayerInterface")


-- throws Exception
function GDWaypointBehavior2:processPossibleTarget(layerInterface, anotherTargetDistance)
        local isShorterThanCurrentTargetDistance = self:getCurrentTargetDistance() > anotherTargetDistance
        local isCurrentTargetDestroyed = not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) and self.currentTargetLayerInterfaceP:isDestroyed()
        self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():processPossibleTarget(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if self:isWaypointListEmptyOrOnlyTargets() and self:isInSensorRange(layerInterface, anotherTargetDistance) and (isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed) then
            self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():processSetTarget(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
            self:setTargetWithDistance(layerInterface, anotherTargetDistance)
        elseif self:isCloseRange(layerInterface, anotherTargetDistance) and (isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed) then
            self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():processPossibleTargetCloser(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
            self:setTargetWithDistance(layerInterface, anotherTargetDistance)
        end
end
java_overload(GDWaypointBehavior2, "processPossibleTarget", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "PathFindingLayerInterface")) and type(java_a2) == "number" end, "ClassOrInterfaceType:PathFindingLayerInterface,INT:")


-- throws Exception
function GDWaypointBehavior2:teleportIfNoProgress()
        if self:isTrackingWaypoint() then
            if self.progressTimeDelayHelper_pGDWaypointBehavior2:isTimeTNT() and not rawequal(self.nextUnvisitedPathGeographicMapCellPositionP, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) then
                self.associatedAdvancedRTSGameLayer:teleportTo(self.nextUnvisitedPathGeographicMapCellPositionP)
            end
            if self:getCompleteTimeDelayHelper():isTimeTNT() then
                local geographicMapCellPosition = self.currentGeographicMapCellHistoryP:getTracked():get(self.currentGeographicMapCellHistoryP:getSize() - 1)
                self.associatedAdvancedRTSGameLayer:teleportTo(geographicMapCellPosition)
            end
        end
end
java_overload(GDWaypointBehavior2, "teleportIfNoProgress", 0, nil, "")


-- throws Exception
function GDWaypointBehavior2:updatePathOnTargetMove(reason)
        local currentTargetLayerInterface = self.currentTargetLayerInterfaceP
        if not rawequal(currentTargetLayerInterface, CollidableDestroyableDamageableLayer.getNullInstance()) then
            local geographicMapCellPosition = (currentTargetLayerInterface):getCurrentGeographicMapCellPosition()
            if rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) then
                return
            end
            if not rawequal(self.currentTargetGeographicMapCellPosition, geographicMapCellPosition) then
                self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():targetMovedSoRetarget(self.associatedAdvancedRTSGameLayer)
                self:setWaypointPathsList(GDWaypointBehavior.DEFAULT)
                self:setTarget(currentTargetLayerInterface)
            else
            end
        else
            error(require("java.lang.RuntimeException").new(), 0)
        end
end
java_overload(GDWaypointBehavior2, "updatePathOnTargetMove", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")


-- throws Exception
function GDWaypointBehavior2:setTarget(layerInterface)
        local anotherTargetDistance = self.layerDistanceUtil_pGDWaypointBehavior2:getDistance(self.associatedAdvancedRTSGameLayer, layerInterface)
        self:setTargetWithDistance(layerInterface, anotherTargetDistance)
end
java_overload(GDWaypointBehavior2, "setTarget", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "PathFindingLayerInterface")) end, "ClassOrInterfaceType:PathFindingLayerInterface")


-- throws Exception
function GDWaypointBehavior2:setTargetWithDistance(layerInterface, anotherTargetDistance)
        self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():setTarget(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
        self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper():update(self.unitWaypointStrings_pGDWaypointBehavior2.TARGET, BasicColorFactory.getInstance().GREEN)
        self.associatedAdvancedRTSGameLayer:setLoad(0)
        self:setCurrentTargetDistance(anotherTargetDistance)
        self:setCurrentTargetLayerInterface(layerInterface)
        self:setTrackingWaypoint(false)
        self.targetListP:clear()
        if not (self:isCloseRange(layerInterface, anotherTargetDistance)) and self:canInsertWaypoint(0, self.currentTargetLayerInterfaceP) then
            local geographicMapCellPosition = self.associatedAdvancedRTSGameLayer:getCurrentGeographicMapCellPosition()
            if rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) then
                return
            end
            local pathFindingLayerInterface = (self.currentTargetLayerInterfaceP)
            local waypoint = pathFindingLayerInterface:getWaypointBehavior():getWaypoint()
            local list = waypoint:getPathsListFromCacheOnly(geographicMapCellPosition)
            self:setWaypointPathsList(list)
            if rawequal(self.waypointPathsListP, BasicArrayListUtil.getInstance():getImmutableInstance()) then
                self.targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2 = self.currentTargetLayerInterfaceP
            elseif not rawequal(self.waypointPathsListP:size(), 0) then
                self:setTargetPath()
            end
        end
end
java_overload(GDWaypointBehavior2, "setTargetWithDistance", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "PathFindingLayerInterface")) and type(java_a2) == "number" end, "ClassOrInterfaceType:PathFindingLayerInterface,INT:")


-- throws Exception
function GDWaypointBehavior2:setTargetPath()
        if not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) then
            if self.currentTargetLayerInterfaceP:isDestroyed() then
                self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():setTargetPath(self.associatedAdvancedRTSGameLayer)
                self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper():update(self.unitWaypointStrings_pGDWaypointBehavior2.KILL, BasicColorFactory.getInstance().ORANGE)
                self:clearTarget()
                return
            end
            if rawequal(self.currentTargetLayerInterfaceP, self.waypointPathRunnable_pGDWaypointBehavior2:getTargetLayer()) then
                self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():setTargetPathIgnoreNewPath(self.associatedAdvancedRTSGameLayer, self)
                self:insertWaypoint(0, self.currentTargetLayerInterfaceP)
                self:setRandomGeographicMapCellHistory(self.waypointPathsListP)
            end
        end
end
java_overload(GDWaypointBehavior2, "setTargetPath", 0, nil, "")


-- throws Exception
function GDWaypointBehavior2:setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
        self:setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        self:setNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        java_super(GDWaypointBehavior, "setGeographicMapCellHistoryPath", 1)(self, geographicMapCellPositionBasicArrayList)
end
java_overload(GDWaypointBehavior2, "setGeographicMapCellHistoryPath", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "BasicArrayList")) end, "ClassOrInterfaceType:BasicArrayList")


-- throws Exception
function GDWaypointBehavior2:processWaypoint()
        local size = self.targetListP:size()
        if size > 0 then
            local targetLayer = self.targetListP:get(0)
            self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():processWaypoint(self.associatedAdvancedRTSGameLayer, self, targetLayer, size)
            if targetLayer:isDestroyed() then
                self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper():update(self.unitWaypointStrings_pGDWaypointBehavior2.WAYPOINT_DESTROYED_SHORT, BasicColorFactory.getInstance().YELLOW)
                self:removeWaypoint(targetLayer, self.unitWaypointStrings_pGDWaypointBehavior2.WAYPOINT_DESTROYED)
            else
                local geographicMapCellPosition = self.associatedAdvancedRTSGameLayer:getCurrentGeographicMapCellPosition()
                if rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) then
                    return
                end
                if self:isTrackingWaypoint() then
                    self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():processWaypointTracked(self.associatedAdvancedRTSGameLayer, self)
                    if self:visitIfAtMidPoint(geographicMapCellPosition) then
                        self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():processWaypointTrackedVisit(self.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
                    end
                    if self.currentGeographicMapCellHistoryP:isAllVisited2() and not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) then
                        local oldWaypointLayer = self.currentTargetLayerInterfaceP
                        oldWaypointLayer:getWaypointBehavior():getWaypoint():visit(self.associatedAdvancedRTSGameLayer)
                        self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper():update(self.unitWaypointStrings_pGDWaypointBehavior2.ALL_VISITED_SHORT, BasicColorFactory.getInstance().GREEN)
                        self:updatePathOnTargetMove(self.unitWaypointStrings_pGDWaypointBehavior2._ALL_VISITED_SHORT)
                    end
                elseif rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) or self.waypointOverridesAttacking then
                    local list = targetLayer:getWaypointBehavior():getWaypoint():getPathsListFromCacheOnly(geographicMapCellPosition)
                    self:setWaypointPathsList(list)
                    if rawequal(self.waypointPathsListP, BasicArrayListUtil.getInstance():getImmutableInstance()) then
                        self.waitingOnWaypointPath_pGDWaypointBehavior2 = true
                        self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper():update(self.unitWaypointStrings_pGDWaypointBehavior2.THINKING, BasicColorFactory.getInstance().GREEN)
                        self:runWaypointPathTask(targetLayer)
                        return
                    end
                    self:setWaypointPath(targetLayer)
                end
            end
        end
end
java_overload(GDWaypointBehavior2, "processWaypoint", 0, nil, "")


-- throws Exception
function GDWaypointBehavior2:wander()
        if self.currentGeographicMapCellHistoryP:isAllVisited2() then
            self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():wander(self.associatedAdvancedRTSGameLayer)
            self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper():update(self.unitWaypointStrings_pGDWaypointBehavior2.WANDERING, BasicColorFactory.getInstance().RED)
            self.wanderPathsList_pGDWaypointBehavior2:clear()
            self.wanderPathsList_pGDWaypointBehavior2:add(self.associatedAdvancedRTSGameLayer:getSurroundingGeographicMapCellPositionList())
            self:setRandomGeographicMapCellHistory(self.wanderPathsList_pGDWaypointBehavior2)
        end
        self:visitIfAtMidPoint(self:getCurrentPathGeographicMapCellPosition())
        self:updateCurrentPathGeographicMapCellPosition()
        self.associatedAdvancedRTSGameLayer:trackTo(self.unitWaypointStrings_pGDWaypointBehavior2.NEXT_PATH_NODE)
end
java_overload(GDWaypointBehavior2, "wander", 0, nil, "")


function GDWaypointBehavior2:visitIfAtMidPoint(geographicMapCellPosition)
        local unitLayer = self.associatedAdvancedRTSGameLayer
        if not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) and rawequal(self.nextUnvisitedPathGeographicMapCellPositionP, geographicMapCellPosition) then
            local point = geographicMapCellPosition:getMidPoint()
            local afterNextPoint = self.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2:getMidPoint()
            local beyondMidPoint = true
            if rawequal(geographicMapCellPosition:getColumn(), self.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2:getColumn()) then
            elseif point:getX() < afterNextPoint:getX() then
                if unitLayer:getXP() + unitLayer:getHalfWidth() < point:getX() then
                    beyondMidPoint = false
                end
            else
                if unitLayer:getXP() + unitLayer:getHalfWidth() > point:getX() then
                    beyondMidPoint = false
                end
            end
            if rawequal(geographicMapCellPosition:getRow(), self.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2:getRow()) then
            elseif point:getY() < afterNextPoint:getY() then
                if unitLayer:getYP() + unitLayer:getHalfHeight() < point:getY() then
                    beyondMidPoint = false
                end
            else
                if unitLayer:getYP() + unitLayer:getHalfHeight() > point:getY() then
                    beyondMidPoint = false
                end
            end
            if beyondMidPoint then
                return self.currentGeographicMapCellHistoryP:visit(geographicMapCellPosition)
            end
        end
        return false
end
java_overload(GDWaypointBehavior2, "visitIfAtMidPoint", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GeographicMapCellPosition")) end, "ClassOrInterfaceType:GeographicMapCellPosition")


-- throws Exception
function GDWaypointBehavior2:processTargetList()
        for index = self:getPossibleTargetList():size() - 1, 0, -1 do
            local layerInterface = self:getPossibleTargetList():get(index)
            if layerInterface:isDestroyed() then
                self:getPossibleTargetList():remove(layerInterface)
            else
                self:onEnemyMovement(layerInterface)
            end
        end
        if not rawequal(self.targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2, CollidableDestroyableDamageableLayer.getNullInstance()) then
            self.waitingOnTargetPath_pGDWaypointBehavior2 = true
            self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper():update(self.unitWaypointStrings_pGDWaypointBehavior2.THINKING_ABOUT_TARGET, BasicColorFactory.getInstance().GREEN)
            self:runWaypointPathTask(self.currentTargetLayerInterfaceP)
            self.targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2 = CollidableDestroyableDamageableLayer.getNullInstance()
        end
        self:getPossibleTargetList():clear()
end
java_overload(GDWaypointBehavior2, "processTargetList", 0, nil, "")


-- throws Exception
function GDWaypointBehavior2:processTargeting()
        if not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) and (self:isInSensorRange(self.currentTargetLayerInterfaceP, self:getCurrentTargetDistance()) or self:isTrackingWaypoint() or self.targetWithoutSensors_pGDWaypointBehavior2) then
            if self.currentTargetLayerInterfaceP:isDestroyed() then
                self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():targetDestroyed(self.associatedAdvancedRTSGameLayer)
                self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper():update(self.unitWaypointStrings_pGDWaypointBehavior2.KILL, BasicColorFactory.getInstance().ORANGE)
                self:clearTarget()
                return
            end
            local dx = 0
            local dy = 0
            local associatedAdvancedRTSGameLayer2 = self.associatedAdvancedRTSGameLayer
            if self:isTrackingWaypoint() then
                self:updateCurrentPathGeographicMapCellPosition()
                local point = self.nextUnvisitedPathGeographicMapCellPositionP:getMidPoint()
                local geographicMapCompositeInterface = associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP
                local geographicMapInterface = geographicMapCompositeInterface:getGeographicMapInterface()[1]
                local tiledLayer = geographicMapInterface:getAllBinaryTiledLayer()
                dx = associatedAdvancedRTSGameLayer2:getXP() + associatedAdvancedRTSGameLayer2:getHalfWidth() - point:getX() + tiledLayer:getXP()
                dy = associatedAdvancedRTSGameLayer2:getYP() + associatedAdvancedRTSGameLayer2:getHalfHeight() - point:getY() + tiledLayer:getYP()
                self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():processTargeting(self.associatedAdvancedRTSGameLayer, dx, dy)
            else
                self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():processTargetingNonWayPoint(self.associatedAdvancedRTSGameLayer, dx, dy)
                dx = (associatedAdvancedRTSGameLayer2:getXP() + associatedAdvancedRTSGameLayer2:getHalfWidth()) - (self.currentTargetLayerInterfaceP:getXP() + self.currentTargetLayerInterfaceP:getHalfWidth())
                dy = (associatedAdvancedRTSGameLayer2:getYP() + associatedAdvancedRTSGameLayer2:getHalfHeight()) - (self.currentTargetLayerInterfaceP:getYP() + self.currentTargetLayerInterfaceP:getHalfHeight())
            end
            self.associatedAdvancedRTSGameLayer:trackToDXY(dx, dy)
        else
            if self.associatedAdvancedRTSGameLayer:isShowMoreCaptionStates() then
                self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper():update(self.unitWaypointStrings_pGDWaypointBehavior2.STOP, BasicColorFactory.getInstance().YELLOW)
            end
            self.associatedAdvancedRTSGameLayer:allStop()
        end
end
java_overload(GDWaypointBehavior2, "processTargeting", 0, nil, "")


-- throws Exception
function GDWaypointBehavior2:updateCurrentPathGeographicMapCellPosition()
        self:setLastPathGeographicMapCellPosition(self:getCurrentPathGeographicMapCellPosition())
        self:setCurrentPathGeographicMapCellPosition(self.associatedAdvancedRTSGameLayer:getCurrentGeographicMapCellPosition())
        self:setNextUnvisitedPathGeographicMapCellPosition(self.currentGeographicMapCellHistoryP:getFirstUnvisited())
        self.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2 = self.currentGeographicMapCellHistoryP:getAfterIfNotLast(self.nextUnvisitedPathGeographicMapCellPositionP)
        if not rawequal(self:getCurrentPathGeographicMapCellPosition(), self.nextUnvisitedPathGeographicMapCellPositionP) then
            self.progressTimeDelayHelper_pGDWaypointBehavior2:setStartTimeTNT()
        end
end
java_overload(GDWaypointBehavior2, "updateCurrentPathGeographicMapCellPosition", 0, nil, "")


-- throws Exception
function GDWaypointBehavior2:setWaypointPath(waypointLayer)
        if not rawequal(self.waypointPathsListP:size(), 0) then
            self:setCurrentTargetLayerInterface(waypointLayer)
            self:setCurrentTargetDistance(require("java.lang.Integer").MAX_VALUE)
            self:setRandomGeographicMapCellHistory(self.waypointPathsListP)
        else
            waypointLayer:getWaypointBehavior():getWaypoint():visit(self.associatedAdvancedRTSGameLayer)
            self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper():update(self.unitWaypointStrings_pGDWaypointBehavior2.ALREADY_THERE_SHORT, BasicColorFactory.getInstance().YELLOW)
            self:updatePathOnTargetMove(self.unitWaypointStrings_pGDWaypointBehavior2._ALREADY_THERE_SHORT)
        end
end
java_overload(GDWaypointBehavior2, "setWaypointPath", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "PathFindingLayerInterface")) end, "ClassOrInterfaceType:PathFindingLayerInterface")


-- throws Exception
function GDWaypointBehavior2:runWaypointPathTask(waypointLayer)
        self:setWaypointPathsList(GDWaypointBehavior2.runningWaypointPathList)
        if self.waypointPathRunnable_pGDWaypointBehavior2:isRunning() then
            error(require("java.lang.Exception").new("Should never be running here"), 0)
        end
        self.waypointPathRunnable_pGDWaypointBehavior2:setRunning(true)
        self.waypointPathRunnable_pGDWaypointBehavior2:setUnitLayer(self.associatedAdvancedRTSGameLayer)
        self.waypointPathRunnable_pGDWaypointBehavior2:setTargetLayer(waypointLayer)
        self.pathFindingThreadPool_pGDWaypointBehavior2:runTaskWithPriority(self.waypointPathRunnable_pGDWaypointBehavior2)
end
java_overload(GDWaypointBehavior2, "runWaypointPathTask", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "PathFindingLayerInterface")) end, "ClassOrInterfaceType:PathFindingLayerInterface")


-- throws Exception
function GDWaypointBehavior2:removeWaypoint(waypointLayer, reason)
        self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():removeWaypoint(self.associatedAdvancedRTSGameLayer, self, waypointLayer, reason)
        self.targetListP:remove(waypointLayer)
        self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():removeWaypointList(self.associatedAdvancedRTSGameLayer, self, self.targetListP)
        if rawequal(self.currentTargetLayerInterfaceP, waypointLayer) then
            self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():removeWaypointClear(self.associatedAdvancedRTSGameLayer)
            self:clearTarget()
        end
end
java_overload(GDWaypointBehavior2, "removeWaypoint", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "PathFindingLayerInterface")) and (java_a2 == nil or type(java_a2) == "string") end, "ClassOrInterfaceType:PathFindingLayerInterface,ClassOrInterfaceType:String")


-- throws Exception
function GDWaypointBehavior2:clearTarget()
        self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():clearTarget(self.associatedAdvancedRTSGameLayer)
        self:setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance())
        self:setTrackingWaypoint(false)
        self:setCurrentTargetDistance(require("java.lang.Integer").MAX_VALUE)
        TrackingEventHandler.getInstance():fireEvent(self.associatedAdvancedRTSGameLayer:getTrackingEvent())
end
java_overload(GDWaypointBehavior2, "clearTarget", 0, nil, "")


function GDWaypointBehavior2:isWaypointListEmptyOrOnlyTargets()
        local list = self.targetListP
        if rawequal(list:size(), 0) then
            return true
        end
        for index = list:size() - 1, 0, -1 do
            local layerInterface = list:get(index)
            if layerInterface:isWaypointListEmptyOrOnlyTargets() then
                return false
            end
        end
        return true
end
java_overload(GDWaypointBehavior2, "isWaypointListEmptyOrOnlyTargets", 0, nil, "")


function GDWaypointBehavior2:isCloseRange(layerInterface, targetDistance)
        return targetDistance < self.closeRange_pGDWaypointBehavior2 + layerInterface:getHalfHeight()
end
java_overload(GDWaypointBehavior2, "isCloseRange", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "CollidableDestroyableDamageableLayer")) and type(java_a2) == "number" end, "ClassOrInterfaceType:CollidableDestroyableDamageableLayer,INT:")


function GDWaypointBehavior2:isInSensorRange(layerInterface, targetDistance)
        return targetDistance < self.sensorRange_pGDWaypointBehavior2 + layerInterface:getHalfHeight()
end
java_overload(GDWaypointBehavior2, "isInSensorRange", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "CollidableDestroyableDamageableLayer")) and type(java_a2) == "number" end, "ClassOrInterfaceType:CollidableDestroyableDamageableLayer,INT:")


function GDWaypointBehavior2:getCurrentTargetingStateString()
        local stringBuffer = StringMaker.new()
        if not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) then
            stringBuffer:append(GDWaypointBehavior2.TARGET_LAYER)
            stringBuffer:append(CommonSeps.getInstance().SPACE)
            stringBuffer:append(self.currentTargetLayerInterfaceP:getName())
            stringBuffer:append(" with")
            stringBuffer:append(CommonSeps.getInstance().SPACE)
            stringBuffer:append(GDWaypointBehavior2.TARGET_DISTANCE)
            stringBuffer:append(CommonSeps.getInstance().SPACE)
            stringBuffer:appendint(java_int(self:getCurrentTargetDistance()))
        end
        return tostring(stringBuffer)
end
java_overload(GDWaypointBehavior2, "getCurrentTargetingStateString", 0, nil, "")


-- throws Exception
function GDWaypointBehavior2:addWaypointFromUser(advancedRTSGameLayer)
        if advancedRTSGameLayer:isDestroyed() then
            error(require("java.lang.Exception").new(require("allbinary_java").to_string("Trying to add a dead: ") .. require("allbinary_java").to_string(advancedRTSGameLayer)), 0)
        end
        self.associatedAdvancedRTSGameLayer:getWaypoint2LogHelper():addWaypointFromUser(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        self.targetListP:clear()
        self.targetListP:add(advancedRTSGameLayer)
        self:clearTarget()
end
java_overload(GDWaypointBehavior2, "addWaypointFromUser", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "PathFindingLayerInterface")) end, "ClassOrInterfaceType:PathFindingLayerInterface")


-- throws Exception
function GDWaypointBehavior2:addBuildingChase(allbinaryLayer, cellPosition)
        if not (self.buildingSteeringVisitor_pGDWaypointBehavior2:getList():contains(allbinaryLayer)) then
            self.buildingSteeringVisitor_pGDWaypointBehavior2:getList():add(allbinaryLayer)
            self.buildingSteeringVisitor_pGDWaypointBehavior2:getPositionList():add(cellPosition)
        end
        if not (self:getSteeringVisitorList():contains(self.buildingSteeringVisitor_pGDWaypointBehavior2)) then
            self:getSteeringVisitorList():add(self.buildingSteeringVisitor_pGDWaypointBehavior2)
        end
end
java_overload(GDWaypointBehavior2, "addBuildingChase", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayer")) and (java_a2 == nil or java_is(java_a2, "GeographicMapCellPosition")) end, "ClassOrInterfaceType:AllBinaryLayer,ClassOrInterfaceType:GeographicMapCellPosition")


-- throws Exception
function GDWaypointBehavior2:buildingChase(allbinaryLayer, cellPosition)
        return self.associatedAdvancedRTSGameLayer:buildingChase(allbinaryLayer, cellPosition)
end
java_overload(GDWaypointBehavior2, "buildingChase", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayer")) and (java_a2 == nil or java_is(java_a2, "GeographicMapCellPosition")) end, "ClassOrInterfaceType:AllBinaryLayer,ClassOrInterfaceType:GeographicMapCellPosition")


function GDWaypointBehavior2:getNextUnvisitedPathGeographicMapCellPosition()
        return self.nextUnvisitedPathGeographicMapCellPositionP
end
java_overload(GDWaypointBehavior2, "getNextUnvisitedPathGeographicMapCellPosition", 0, nil, "")


function GDWaypointBehavior2:setNextUnvisitedPathGeographicMapCellPosition(nextUnvisitedPathGeographicMapCellPosition)
        self.associatedAdvancedRTSGameLayer:getWaypointLogHelper():setNextUnvisitedPathGeographicMapCellPosition(self.associatedAdvancedRTSGameLayer, self.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition)
        self.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition
end
java_overload(GDWaypointBehavior2, "setNextUnvisitedPathGeographicMapCellPosition", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GeographicMapCellPosition")) end, "ClassOrInterfaceType:GeographicMapCellPosition")

GDWaypointBehavior2.TARGET_DISTANCE = "Target Distance"
GDWaypointBehavior2.TARGET_LAYER = "Target Layer"
GDWaypointBehavior2.runningWaypointPathList = BasicArrayListD.new()

return GDWaypointBehavior2

