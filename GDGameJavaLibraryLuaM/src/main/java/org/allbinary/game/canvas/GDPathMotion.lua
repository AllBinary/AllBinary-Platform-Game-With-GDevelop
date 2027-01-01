-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPathMotion = {}
package.loaded["org.allbinary.game.canvas.GDPathMotion"] = GDPathMotion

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

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local ArrayList = java_lazy("java.util.ArrayList")
local Collections = java_lazy("java.util.Collections")
local PriorityQueue = java_lazy("java.util.PriorityQueue")
local WeakHashMap = java_lazy("java.util.WeakHashMap")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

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

-- Cell paths with rectangular obstacle costs, in layer coordinates. 
-- class table GDPathMotion is declared before the requires
GDPathMotion.__index = GDPathMotion
GDPathMotion.className = "GDPathMotion"
GDPathMotion.javaClassName = "org.allbinary.game.canvas.GDPathMotion"
-- Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
    -- Java interface
    local Navigation = {}
    Navigation.__index = Navigation
    Navigation.className = "Navigation"
    Navigation.javaClassName = "org.allbinary.game.canvas.GDPathMotion$Navigation"
    GDPathMotion.Navigation = Navigation
    

    function Navigation:findPath(startX, startY, endX, endY)
        error("abstract method findPath")
    end

-- Java interface
    local NavigationFactory = {}
    NavigationFactory.__index = NavigationFactory
    NavigationFactory.className = "NavigationFactory"
    NavigationFactory.javaClassName = "org.allbinary.game.canvas.GDPathMotion$NavigationFactory"
    GDPathMotion.NavigationFactory = NavigationFactory
    

    function NavigationFactory:bake(cells, columns, rows)
        error("abstract method bake")
    end

-- No mesh provider: the cells are searched here. 
    local GridNavigation = {}
    GridNavigation.__index = GridNavigation
    GridNavigation.className = "GridNavigation"
    GridNavigation.javaClassName = "org.allbinary.game.canvas.GDPathMotion$GridNavigation"
    GridNavigation.java_implements = " Navigation "
    GridNavigation.java_interfaces = function() return {Navigation} end
    GDPathMotion.GridNavigation = GridNavigation

    function GridNavigation._jinit(self)
        return self
    end

    function GridNavigation.new()
        return GridNavigation._jinit(setmetatable({}, GridNavigation))
    end
    

    function GridNavigation:findPath(startX, startY, endX, endY)
            startX = startX + 0.0
            startY = startY + 0.0
            endX = endX + 0.0
            endY = endY + 0.0
            return java_typed_array("F", java_new_array(0.0, 0))
    end

local GridNavigationFactory = {}
    GridNavigationFactory.__index = GridNavigationFactory
    GridNavigationFactory.className = "GridNavigationFactory"
    GridNavigationFactory.javaClassName = "org.allbinary.game.canvas.GDPathMotion$GridNavigationFactory"
    GridNavigationFactory.java_implements = " NavigationFactory "
    GridNavigationFactory.java_interfaces = function() return {NavigationFactory} end
    GDPathMotion.GridNavigationFactory = GridNavigationFactory

    function GridNavigationFactory._jinit(self)
        return self
    end

    function GridNavigationFactory.new()
        return GridNavigationFactory._jinit(setmetatable({}, GridNavigationFactory))
    end
    

    function GridNavigationFactory:bake(cells, columns, rows)
            return GDPathMotion.GRID
    end

local Obstacle = {}
    Obstacle.__index = Obstacle
    Obstacle.className = "Obstacle"
    Obstacle.javaClassName = "org.allbinary.game.canvas.GDPathMotion$Obstacle"
    GDPathMotion.Obstacle = Obstacle

    function Obstacle:_init_fields()
        if self.objects == nil then self.objects = nil end
        if self.cost_f == nil then self.cost_f = 0.0 end
    end
    

    function Obstacle._jinit(self, objects, cost)
        Obstacle._init_fields(self)
            cost = cost + 0.0
            self.objects = objects
            self.cost_f = cost
        return self
    end

    function Obstacle.new(...)
        local self = setmetatable({}, Obstacle)
        Obstacle._jinit(self, ...)
        return self
    end

local Node = {}
    Node.__index = Node
    Node.className = "Node"
    Node.javaClassName = "org.allbinary.game.canvas.GDPathMotion$Node"
    Node.java_implements = " Comparable "
    Node.java_interfaces = function() return {nil} end
    GDPathMotion.Node = Node

    function Node:_init_fields()
        if self.id == nil then self.id = 0 end
        if self.score == nil then self.score = 0.0 end
    end
    

    function Node._jinit(self, id, score)
        Node._init_fields(self)
            score = score + 0.0
            self.id = id
            self.score = score
        return self
    end

    function Node.new(...)
        local self = setmetatable({}, Node)
        Node._jinit(self, ...)
        return self
    end
    

    function Node:compareTo(other)
            return require("java.lang.Double").compare(self.score, other.score)
    end

local Route = {}
    Route.__index = Route
    Route.className = "Route"
    Route.javaClassName = "org.allbinary.game.canvas.GDPathMotion$Route"
    GDPathMotion.Route = Route

    function Route:_init_fields()
        self.points = ArrayList.new()
        if self.x == nil then self.x = 0.0 end
        if self.y == nil then self.y = 0.0 end
        if self.speed_f == nil then self.speed_f = 0.0 end
        if self.angle == nil then self.angle = 0.0 end
        if self.heading == nil then self.heading = 0.0 end
        if self.targetX == nil then self.targetX = 0 end
        if self.targetY == nil then self.targetY = 0 end
        if self.next_f == nil then self.next_f = 0 end
        self.pending = true
        if self.failedRefresh == nil then self.failedRefresh = false end
    end
    

    function Route._jinit(self, anyType, x, y)
        Route._init_fields(self)
            self.x = (anyType:X() + 0.0)
            self.y = (anyType:Y() + 0.0)
            self.angle = (anyType:Angle() + 0.0)
            self.targetX = x
            self.targetY = y
        return self
    end

    function Route.new(...)
        local self = setmetatable({}, Route)
        Route._jinit(self, ...)
        return self
    end


function GDPathMotion:_init_fields()
    self.provider_pGDPathMotion = GDPathMotion.GRID
    self.obstacles_f_pGDPathMotion = ArrayList.new()
    self.speedLimits_pGDPathMotion = WeakHashMap.new()
    self.grids_pGDPathMotion = WeakHashMap.new()
    self.routes_pGDPathMotion = WeakHashMap.new()
    self.navigationCells_pGDPathMotion = ""
    if self.originX_pGDPathMotion == nil then self.originX_pGDPathMotion = 0 end
    if self.originY_pGDPathMotion == nil then self.originY_pGDPathMotion = 0 end
    if self.columns_pGDPathMotion == nil then self.columns_pGDPathMotion = 0 end
    if self.rows_pGDPathMotion == nil then self.rows_pGDPathMotion = 0 end
    if self.cellWidth_pGDPathMotion == nil then self.cellWidth_pGDPathMotion = 0 end
    if self.cellHeight_pGDPathMotion == nil then self.cellHeight_pGDPathMotion = 0 end
    self.navigationObstacles_pGDPathMotion = ""
end

function GDPathMotion._jinit(self)
    GDPathMotion._init_fields(self)
    return self
end

function GDPathMotion.new()
    return GDPathMotion._jinit(setmetatable({}, GDPathMotion))
end


function GDPathMotion.registerNavigation(factory)
        GDPathMotion.factory = factory
end


function GDPathMotion:movingAround(layer, angle, tolerance)
        angle = angle + 0.0
        tolerance = tolerance + 0.0
        local route = self.routes_pGDPathMotion:get(layer)
        return not rawequal(route, nil) and route.speed_f > 0.0 and math.abs(require("java.lang.Math").IEEEremainder(route.heading - angle, 360)) <= tolerance
end


function GDPathMotion:speed(layer)
        local route = self.routes_pGDPathMotion:get(layer)
        return (function() if rawequal(route, nil) then return 0.0 else return route.speed_f end end)()
end


function GDPathMotion:found(layer)
        local route = self.routes_pGDPathMotion:get(layer)
        return not rawequal(route, nil) and not (route.pending) and not (route.failedRefresh) and not (route.points:isEmpty())
end


function GDPathMotion:paint(layer, graphics, x, y)
        local route = self.routes_pGDPathMotion:get(layer)
        if rawequal(route, nil) or route.pending then
            return
        end
        local previous = graphics:getColor()
        graphics:setColor(0x4a4a4a)
        local startX = (((x + java_idiv(layer.gdObject.width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local startY = (((y + java_idiv(layer.gdObject.height, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        for index = route.next_f, route.points:size() - 1 do
            local node = route.points:get(index)
            local nextX = (((x + node[1] - layer.gdObject:X() + java_idiv(layer.gdObject.width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local nextY = (((y + node[2] - layer.gdObject:Y() + java_idiv(layer.gdObject.height, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            graphics:drawLine(startX, startY, nextX, nextY)
            graphics:drawLine(startX, (((startY + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), nextX, (((nextY + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            startX = nextX
            startY = nextY
        end
        graphics:setColor(previous)
end


function GDPathMotion:limit(layer)
        return (self.speedLimits_pGDPathMotion:getOrDefault(layer, 0.0) + 0.0)
end


function GDPathMotion:setSpeedLimit(layer, limit)
        limit = limit + 0.0
        self.speedLimits_pGDPathMotion:put(layer, java_fmax(0, limit))
end


function GDPathMotion:containsObstacle(obstacle)
        return not ((#self.navigationCells_pGDPathMotion == 0)) and (string.find(self.navigationObstacles_pGDPathMotion, "|" .. require("allbinary_java").to_string(obstacle.gdObject.name_f) .. "|", 1, true) ~= nil)
end


-- throws Exception
function GDPathMotion:traversable(x, y)
        return self:cost(x, y, 0, 0) > 0.0
end


function GDPathMotion:setNavigation(cells, x, y, width, height, cellWidth, cellHeight, obstacles)
        if rawequal(self.columns_pGDPathMotion, width) and rawequal(self.rows_pGDPathMotion, height) and rawequal(self.originX_pGDPathMotion, x) and rawequal(self.originY_pGDPathMotion, y) and rawequal(self.cellWidth_pGDPathMotion, cellWidth) and rawequal(self.cellHeight_pGDPathMotion, cellHeight) and (self.navigationCells_pGDPathMotion == cells) and (self.navigationObstacles_pGDPathMotion == obstacles) then
            return
        end
        if not rawequal(#cells, (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) or cellWidth < 1 or cellHeight < 1 then
            error(require("java.lang.IllegalArgumentException").new("Invalid scene navigation dimensions"), 0)
        end
        self.provider_pGDPathMotion = GDPathMotion.factory:bake(cells, width, height)
        self.navigationCells_pGDPathMotion = cells
        self.navigationObstacles_pGDPathMotion = obstacles
        self.originX_pGDPathMotion = x
        self.originY_pGDPathMotion = y
        self.columns_pGDPathMotion = width
        self.rows_pGDPathMotion = height
        self.cellWidth_pGDPathMotion = cellWidth
        self.cellHeight_pGDPathMotion = cellHeight
end


function GDPathMotion:distanceSquared(layer)
        local route = self.routes_pGDPathMotion:get(layer)
        if rawequal(route, nil) then
            return 0
        end
        local dx = ((((layer.gdObject:X() - route.targetX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
        local dy = ((((layer.gdObject:Y() - route.targetY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
        return java_int((dx * dx + dy * dy))
end


function GDPathMotion:moving(layer)
        return self:found(layer) and self:speed(layer) > 0.0
end


function GDPathMotion:reached(layer)
        return not (self.routes_pGDPathMotion:containsKey(layer))
end


-- throws Exception
function GDPathMotion:stepNavigation(layer, state, behavior, elapsed, speed, acceleration, rotate, rotation, offset, prefix, directions, directionOffset)
        speed = speed + 0.0
        acceleration = acceleration + 0.0
        rotation = rotation + 0.0
        offset = offset + 0.0
        directionOffset = directionOffset + 0.0
        if not (state:enabled(layer, behavior)) then
            self.routes_pGDPathMotion:remove(layer)
            return
        end
        local width = math.max(1, self.cellWidth_pGDPathMotion)
        local height = math.max(1, self.cellHeight_pGDPathMotion)
        self:step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, self.originX_pGDPathMotion, self.originY_pGDPathMotion)
        if not (self:moving(layer)) or directions <= 0 or (#prefix == 0) then
            return
        end
        local route = self.routes_pGDPathMotion:get(layer)
        local angle = route.heading - directionOffset
        local direction = require("java.lang.Math").floorMod((((java_round_l(angle * (directions + 0.0) / 360.0)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), directions)
        local animation = layer.gdObject:getAnimation(require("allbinary_java").to_string(prefix) .. require("allbinary_java").to_string(direction))
        if layer.gdObject:setAnimation(animation) then
            layer:resetAnimation()
        end
end


function GDPathMotion:clear()
        self.provider_pGDPathMotion = GDPathMotion.GRID
        self.navigationCells_pGDPathMotion = ""
        self.obstacles_f_pGDPathMotion:clear()
        self.speedLimits_pGDPathMotion:clear()
        self.grids_pGDPathMotion:clear()
        self.routes_pGDPathMotion:clear()
end


function GDPathMotion:beginFrame()
        self.obstacles_f_pGDPathMotion:clear()
end


function GDPathMotion:obstacles(objects, blocked, cost)
        cost = cost + 0.0
        self.obstacles_f_pGDPathMotion:add(Obstacle.new(objects, (function() if blocked then return -(1) else return java_fmax(1, cost) end end)()))
end


-- throws Exception
function GDPathMotion:destination(layer, x, y)
        local previous = self.routes_pGDPathMotion:get(layer)
        if not rawequal(previous, nil) and rawequal(previous.targetX, x) and rawequal(previous.targetY, y) then
            previous.failedRefresh = false
            return
        end
        local route = Route.new(layer.gdObject, x, y)
        if not rawequal(previous, nil) and rawequal(java_round_l(previous.x), layer.gdObject:X()) and rawequal(java_round_l(previous.y), layer.gdObject:Y()) then
            route.x = previous.x
            route.y = previous.y
            route.speed_f = previous.speed_f
            route.angle = previous.angle
            route.heading = previous.heading
        end
        self.routes_pGDPathMotion:put(layer, route)
        local grid = self.grids_pGDPathMotion:get(layer)
        if not rawequal(grid, nil) then
            self:plan(route, layer, grid[1], grid[2], not rawequal(grid[3], 0), grid[4], grid[5], grid[6])
            if route.points:isEmpty() and not rawequal(previous, nil) and previous.next_f < previous.points:size() and rawequal(java_round_l(previous.x), layer.gdObject:X()) and rawequal(java_round_l(previous.y), layer.gdObject:Y()) then
                previous.failedRefresh = true
                self.routes_pGDPathMotion:put(layer, previous)
            end
        end
end


-- throws Exception
function GDPathMotion:cellCost(costs, index, x, y, borderX, borderY)
        if rawequal(costs[index + 1], 0.0) then
            costs[index + 1] = self:cost(x, y, borderX, borderY)
        end
        return costs[index + 1]
end


-- throws Exception
function GDPathMotion:cost(x, y, borderX, borderY)
        if not ((#self.navigationCells_pGDPathMotion == 0)) then
            local col = require("java.lang.Math").floorDiv((((x - self.originX_pGDPathMotion) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.cellWidth_pGDPathMotion)
            local row = require("java.lang.Math").floorDiv((((y - self.originY_pGDPathMotion) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.cellHeight_pGDPathMotion)
            if col < 0 or row < 0 or col >= self.columns_pGDPathMotion or row >= self.rows_pGDPathMotion then
                return (-(1) + 0.0)
            end
            return ((function() if rawequal(string.sub(self.navigationCells_pGDPathMotion, ((((row * self.columns_pGDPathMotion + col) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, ((((row * self.columns_pGDPathMotion + col) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1), "1") then return -(1) else return 1 end end)() + 0.0)
        end
        local rate = 1.0
        for java_i_N75474, set in require("allbinary_java").each(self.obstacles_f_pGDPathMotion) do
            for i = 0, set.objects:size() - 1 do
                do
                local obstacle = set.objects:get(i)
                if obstacle:isDestroyed() then
                    goto continue_N75482
                end
                local obj = obstacle.gdObject
                if x >= (((obj:X() - borderX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and x < (((obj:X() + obj.width + borderX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and y >= (((obj:Y() - borderY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and y < (((obj:Y() + obj.height + borderY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
                    if set.cost_f < 0.0 then
                        return (-(1) + 0.0)
                    end
                    rate = java_fmax(rate, set.cost_f)
                end
                end
                ::continue_N75482::
            end
        end
        return rate
end


-- throws Exception
function GDPathMotion:plan(route, layer, width, height, diagonal, border, offsetX, offsetY)
        route.pending = false
        local obj = layer.gdObject
        if not rawequal(self.provider_pGDPathMotion, GDPathMotion.GRID) then
            self:findRoute(obj:X(), obj:Y(), route.targetX, route.targetY, route.points)
            return
        end
        local halfWidth = (function() if layer:hasPathOrigin() or not ((#self.navigationCells_pGDPathMotion == 0)) then return 0 else return java_idiv(obj.width, 2) end end)()
        local halfHeight = (function() if layer:hasPathOrigin() or not ((#self.navigationCells_pGDPathMotion == 0)) then return 0 else return java_idiv(obj.height, 2) end end)()
        local borderX = (((halfWidth + border) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local borderY = (((halfHeight + border) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local sx = require("java.lang.Math").floorDiv((((obj:X() + halfWidth - offsetX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), width)
        local sy = require("java.lang.Math").floorDiv((((obj:Y() + halfHeight - offsetY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), height)
        local tx = require("java.lang.Math").floorDiv((((route.targetX + halfWidth - offsetX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), width)
        local ty = require("java.lang.Math").floorDiv((((route.targetY + halfHeight - offsetY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), height)
        if (not rawequal(sx, tx) or not rawequal(sy, ty)) and self:cost((((offsetX + tx * width + java_idiv(width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((offsetY + ty * height + java_idiv(height, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), borderX, borderY) < 0.0 then
            return
        end
        local left = (((math.min(sx, tx) - 32) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local top = (((math.min(sy, ty) - 32) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local cols = ((((((math.abs((((tx - sx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 65) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local rows = ((((((math.abs((((ty - sy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 65) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if cols < 1 or rows < 1 or cols * rows > 1000000 then
            return
        end
        local size = (((cols * rows) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local start = ((((sy - top) * cols + sx - left) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local end_ = ((((ty - top) * cols + tx - left) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local distances = java_typed_array("D", java_new_array(0.0, size))
        local costs = java_typed_array("D", java_new_array(0.0, size))
        local parent = java_typed_array("I", java_new_array(0, size))
        local visited = java_new_array(false, size)
        local queue = PriorityQueue.new()
        queue:add(Node.new(start, 0))
        while not (queue:isEmpty()) do
            do
            local id = queue:remove().id
            if visited[id + 1] then
                goto continue_N78398
            end
            visited[id + 1] = true
            if rawequal(id, end_) then
                break
            end
            local x = java_irem(id, cols)
            local y = java_idiv(id, cols)
            for dy = -(1), 1 do
                for dx = -(1), 1 do
                    do
                    if (not (diagonal) and not rawequal(dx * dy, 0)) or (((x + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < 0 or (((x + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= cols or (((y + dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < 0 or (((y + dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= rows then
                        goto continue_N78672
                    end
                    local next = (((id + dx + dy * cols) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    if visited[next + 1] then
                        goto continue_N78672
                    end
                    local px = (((offsetX + (x + dx + left) * width + java_idiv(width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    local py = (((offsetY + (y + dy + top) * height + java_idiv(height, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    local cost = self:cellCost(costs, next, px, py, borderX, borderY)
                    if cost < 0.0 or (not rawequal(dx * dy, 0) and (self:cellCost(costs, (((next - dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((px - dx * width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), py, borderX, borderY) < 0.0 or self:cellCost(costs, (((next - dy * cols) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), px, (((py - dy * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), borderX, borderY) < 0.0)) then
                        goto continue_N78672
                    end
                    local d = distances[id + 1] + require("java.lang.Math").hypot((((dx * width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((dy * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) * cost
                    if not rawequal(distances[next + 1], 0.0) and distances[next + 1] <= d then
                        goto continue_N78672
                    end
                    distances[next + 1] = d
                    parent[next + 1] = id
                    queue:add(Node.new(next, d + require("java.lang.Math").hypot(((((tx - x - dx - left) * width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), ((((ty - y - dy - top) * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))))
                    end
                    ::continue_N78672::
                end
            end
            end
            ::continue_N78398::
        end
        if not (visited[end_ + 1]) then
            return
        end
        route.points:add({jt = "I", route.targetX, route.targetY})
        if not rawequal(end_, start) then
            do
                local v = parent[end_ + 1]
                while not rawequal(v, start) do
                route.points:add({jt = "I", (((offsetX + (java_irem(v, cols) + left) * width + java_idiv(width, 2) - halfWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((offsetY + (java_idiv(v, cols) + top) * height + java_idiv(height, 2) - halfHeight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)})
                v = parent[v + 1]
                end
            end
        end
        Collections.reverse(route.points)
end


-- throws Exception
function GDPathMotion:findRoute(x, y, tx, ty, points)
        if not (self:traversable(x, y)) or not (self:traversable(tx, ty)) then
            return
        end
        local path = self.provider_pGDPathMotion:findPath(require("java.lang.Math").floorDiv((((x - self.originX_pGDPathMotion) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.cellWidth_pGDPathMotion) + 0.5, require("java.lang.Math").floorDiv((((y - self.originY_pGDPathMotion) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.cellHeight_pGDPathMotion) + 0.5, require("java.lang.Math").floorDiv((((tx - self.originX_pGDPathMotion) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.cellWidth_pGDPathMotion) + 0.5, require("java.lang.Math").floorDiv((((ty - self.originY_pGDPathMotion) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.cellHeight_pGDPathMotion) + 0.5)
        if rawequal((path.n or #path), 0) then
            return
        end
        for i = 3, (path.n or #path) - 3 - 1, 3 do
            points:add({jt = "I", (((self.originX_pGDPathMotion + java_round_i(path[i + 1] * (self.cellWidth_pGDPathMotion + 0.0))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.originY_pGDPathMotion + java_round_i(path[i + 1 + 1] * (self.cellHeight_pGDPathMotion + 0.0))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)})
        end
        points:add({jt = "I", tx, ty})
end


-- throws Exception
function GDPathMotion:step(layer, milliseconds, cellWidth, cellHeight, diagonal, speed, acceleration, rotate, rotationSpeed, offset, border, offsetX, offsetY)
        speed = speed + 0.0
        acceleration = acceleration + 0.0
        rotationSpeed = rotationSpeed + 0.0
        offset = offset + 0.0
        local route = self.routes_pGDPathMotion:get(layer)
        if not (self.grids_pGDPathMotion:containsKey(layer)) then
            self.grids_pGDPathMotion:put(layer, {jt = "I", math.max(1, cellWidth), math.max(1, cellHeight), (function() if diagonal then return 1 else return 0 end end)(), border, offsetX, offsetY})
        end
        if rawequal(route, nil) or milliseconds <= 0 then
            return
        end
        local obj = layer.gdObject
        if route.pending then
            self:plan(route, layer, math.max(1, cellWidth), math.max(1, cellHeight), diagonal, border, offsetX, offsetY)
        end
        local seconds = (milliseconds + 0.0) * 0.001
        local limitSpeed = (self.speedLimits_pGDPathMotion:getOrDefault(layer, speed) + 0.0)
        route.speed_f = (function() if acceleration > 0.0 then return java_fmin(limitSpeed, route.speed_f + acceleration * seconds) else return limitSpeed end end)()
        local remaining = route.speed_f * seconds
        while route.next_f < route.points:size() and remaining > 0.0 do
            local point = route.points:get(route.next_f)
            local dx = (point[1] + 0.0) - route.x
            local dy = (point[2] + 0.0) - route.y
            local distance = require("java.lang.Math").hypot(dx, dy)
            if distance > 0.0 then
                route.heading = math.deg(math.atan(dy, dx))
            end
            if rotate and distance > 0.0 then
                local turn = require("java.lang.Math").IEEEremainder(route.heading + offset - route.angle, 360)
                local limit = rotationSpeed * seconds
                route.angle = route.angle + (java_fmax(-(limit), java_fmin(turn, limit)))
                obj:setAngle((((java_round_l(route.angle)) + 0x8000 & 0xFFFF) - 0x8000), layer)
            end
            if distance <= remaining then
                route.x = (point[1] + 0.0)
                route.y = (point[2] + 0.0)
                remaining = remaining - (distance)
                route.next_f = (((route.next_f + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            else
                route.x = route.x + (dx * remaining / distance)
                route.y = route.y + (dy * remaining / distance)
                break
            end
        end
        if not (route.points:isEmpty()) then
            obj:setX((((java_round_l(route.x)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            obj:setY((((java_round_l(route.y)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            layer:updatePosition()
        end
        if route.next_f >= route.points:size() then
            self.routes_pGDPathMotion:remove(layer)
        end
end

GDPathMotion.GRID = GridNavigation.new()
GDPathMotion.factory = GridNavigationFactory.new()
GDPathMotion.EMPTY = GDPathMotion.new()

return GDPathMotion

