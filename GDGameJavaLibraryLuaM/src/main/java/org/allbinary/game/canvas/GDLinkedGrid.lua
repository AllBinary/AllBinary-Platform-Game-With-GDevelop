-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDLinkedGrid = {}
package.loaded["org.allbinary.game.canvas.GDLinkedGrid"] = GDLinkedGrid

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

local ArrayList = java_lazy("java.util.ArrayList")
local IdentityHashMap = java_lazy("java.util.IdentityHashMap")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDInstanceSelection = java_lazy("org.allbinary.game.canvas.GDInstanceSelection")
local GDInstruction = java_lazy("org.allbinary.game.canvas.GDInstruction")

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

-- LinkTools searches expand from the targets through the caller's eligible objects. 
-- class table GDLinkedGrid is declared before the requires
GDLinkedGrid.__index = GDLinkedGrid
GDLinkedGrid.className = "GDLinkedGrid"
GDLinkedGrid.javaClassName = "org.allbinary.game.canvas.GDLinkedGrid"
local Node = {}
    Node.__index = Node
    Node.className = "Node"
    Node.javaClassName = "org.allbinary.game.canvas.GDLinkedGrid$Node"
    GDLinkedGrid.Node = Node

    function Node:_init_fields()
        if self.layer == nil then self.layer = nil end
        if self.cost == nil then self.cost = 0.0 end
        if self.depth == nil then self.depth = 0 end
    end
    

    function Node._jinit(self, layer, cost, depth)
        Node._init_fields(self)
            cost = cost + 0.0
            self.layer = layer
            self.cost = cost
            self.depth = depth
        return self
    end

    function Node.new(...)
        local self = setmetatable({}, Node)
        Node._jinit(self, ...)
        return self
    end

local Motion = {}
    Motion.__index = Motion
    Motion.className = "Motion"
    Motion.javaClassName = "org.allbinary.game.canvas.GDLinkedGrid$Motion"
    GDLinkedGrid.Motion = Motion

    function Motion:_init_fields()
        self.path_pMotion = ArrayList.new()
        if self.next_f_pMotion == nil then self.next_f_pMotion = 0 end
        if self.x_pMotion == nil then self.x_pMotion = 0.0 end
        if self.y_pMotion == nil then self.y_pMotion = 0.0 end
        if self.speed_pMotion == nil then self.speed_pMotion = 0.0 end
        if self.atNode == nil then self.atNode = false end
    end

    function Motion._jinit(self)
        Motion._init_fields(self)
        return self
    end

    function Motion.new()
        return Motion._jinit(setmetatable({}, Motion))
    end
    

    function Motion:moving()
            return self.next_f_pMotion < self.path_pMotion:size()
    end
    

    function Motion:arrived()
            return self.atNode and not (self:moving())
    end
    

    -- throws Exception
    function Motion:route(data, actor, terrain, destinations, costClass)
            self.path_pMotion:clear()
            self.next_f_pMotion = 0
            self.atNode = false
            self.speed_pMotion = 0.0
            self.x_pMotion = (actor.gdObject:X() + 0.0)
            self.y_pMotion = (actor.gdObject:Y() + 0.0)
            local toward = IdentityHashMap.new()
            local available = IdentityHashMap.new()
            for java_i_N67199, cell in require("allbinary_java").each(terrain) do
                if not (cell:isDestroyed()) then
                    available:put(cell, true)
                end
            end
            local open = ArrayList.new()
            for java_i_N67386, destination in require("allbinary_java").each(destinations) do
                if not (destination:isDestroyed()) then
                    open:add(Node.new(destination, 0, 0))
                    available:remove(destination)
                end
            end
            local field = "linktools_Cost." .. require("allbinary_java").to_string(costClass)
            while not (open:isEmpty()) and not (toward:containsKey(actor)) do
                local current = open:remove(open:size() - 1)
                local linked = current.layer.linkedGDGameLayerList
                do
                    local i = 0
                    while i < linked:size() do
                    do
                    local adjacent = linked:get(i)
                    if rawequal(adjacent, actor) then
                        toward:put(actor, current.layer)
                        break
                    end
                    if rawequal(available:remove(adjacent), nil) then
                        goto continue_N67747
                    end
                    if not ((#costClass == 0)) and not (data.variables:has(adjacent.gdObject, field)) then
                        goto continue_N67747
                    end
                    local weight = (function() if (#costClass == 0) then return 1 else return data:numericVariable(adjacent.gdObject, field) end end)()
                    toward:put(adjacent, current.layer)
                    GDLinkedGrid.enqueue(open, Node.new(adjacent, current.cost + weight, (((current.depth + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
                    end
                    ::continue_N67747::
                    i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    end
                end
            end
            local step = actor
            while toward:containsKey(step) do
                local destination = toward:get(step)
                if not rawequal(destination.gdObject:X(), step.gdObject:X()) or not rawequal(destination.gdObject:Y(), step.gdObject:Y()) then
                    self.path_pMotion:add({jt = "I", destination.gdObject:X(), destination.gdObject:Y()})
                end
                step = destination
            end
            return self:moving()
    end
    

    -- throws Exception
    function Motion:step(actor, millis, acceleration, maximum, rotate, rotationSpeed, offset)
            acceleration = acceleration + 0.0
            maximum = maximum + 0.0
            rotationSpeed = rotationSpeed + 0.0
            offset = offset + 0.0
            if not (self:moving()) then
                return
            end
            local dt = (millis + 0.0) / 1000.0
            self.speed_pMotion = java_fmin(maximum, self.speed_pMotion + acceleration * dt)
            local target = self.path_pMotion:get(self.next_f_pMotion)
            local dx = (target[1] + 0.0) - self.x_pMotion
            local dy = (target[2] + 0.0) - self.y_pMotion
            local remaining = require("java.lang.Math").hypot(dx, dy)
            local travel = self.speed_pMotion * dt
            self.atNode = remaining <= travel
            if self.atNode then
                self.x_pMotion = (target[1] + 0.0)
                self.y_pMotion = (target[2] + 0.0)
                self.next_f_pMotion = (((self.next_f_pMotion + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                if not (self:moving()) then
                    self.speed_pMotion = 0.0
                end
            else
                self.x_pMotion = self.x_pMotion + (dx * travel / remaining)
                self.y_pMotion = self.y_pMotion + (dy * travel / remaining)
            end
            if rotate then
                local heading = math.deg(math.atan(dy, dx)) + offset
                local angle = (actor.gdObject:Angle() + 0.0)
                local turn = require("java.lang.Math").IEEEremainder(heading - angle, 360)
                local maxTurn = rotationSpeed * dt
                actor.gdObject:setAngle((((java_round_l(angle + java_fmax(-(maxTurn), java_fmin(maxTurn, turn)))) + 0x8000 & 0xFFFF) - 0x8000), actor)
            end
            actor:setPosition((((java_round_l(self.x_pMotion)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_round_l(self.y_pMotion)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), actor:getZP())
            actor:updateGDObject(0)
    end



function GDLinkedGrid._jinit(self)
    return self
end

function GDLinkedGrid.new(...)
    local self = setmetatable({}, GDLinkedGrid)
    GDLinkedGrid._jinit(self, ...)
    return self
end


function GDLinkedGrid.enqueue(open, node)
        local left = 0
        local right = open:size()
        while left < right do
            local middle = java_idiv(((((left + right) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)
            local current = open:get(middle)
            if current.cost < node.cost or (rawequal(current.cost, node.cost) and current.depth < node.depth) then
                right = middle
            else
                left = middle + 1
            end
        end
        open:add(left, node)
end


-- throws Exception
function GDLinkedGrid.pathAction(data, operation)
        data:collect(data:p(0), data.selection)
        local terrain = ArrayList.new()
        local destinations = ArrayList.new()
        if (operation == "MoveTo") then
            data:collect(data:p(2), terrain)
            data:collect(data:p(3), destinations)
        end
        local result = false
        do
            data.selected = 0
            while data.selected < data.selection:size() do
            do
            local actor = data.selection:get(data.selected)
            if actor:isDestroyed() then
                goto continue_N70922
            end
            if (operation == "MoveTo") then
                local motion = Motion.new()
                if motion:route(data, actor, terrain, destinations, data:text(data:p(4))) then
                    data.state.linkMotion:put(actor, motion)
                    result = true
                else
                    data.state.linkMotion:remove(actor)
                end
                goto continue_N70922
            end
            local motion = data.state.linkMotion:get(actor)
            if rawequal(motion, nil) then
                goto continue_N70922
            end
            if (operation == "ForgetPath") then
                data.state.linkMotion:remove(actor)
                result = true
            elseif (operation == "HasReachedNode") and motion.atNode or (operation == "HasReachedDestination") and motion:arrived() or (operation == "IsMoving") and motion:moving() then
                result = true
            end
            end
            ::continue_N70922::
            data.selected = (((data.selected + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return result
end


-- throws Exception
function GDLinkedGrid.reach(data, node, weighted)
        local matches = data.state:picks(node)
        matches:reset()
        local candidates = ArrayList.new()
        data:collectScene(data:p(1), candidates)
        for java_i_N72139, layer in require("allbinary_java").each(candidates) do
            matches:consider(layer)
        end
        data:collect(data:p(1), candidates)
        local available = IdentityHashMap.new()
        for java_i_N72340, layer in require("allbinary_java").each(candidates) do
            if not (layer:isDestroyed()) then
                available:put(layer, true)
            end
        end
        local targets = ArrayList.new()
        data:collect(data:p(2), targets)
        if targets:isEmpty() or available:isEmpty() then
            return false
        end
        local initial = (function() if weighted then return data:text(data:p(3)) else return "" end end)()
        local limit = data:n((function() if weighted then return 4 else return 3 end end)())
        local costClass = data:text(data:p((function() if weighted then return 5 else return 4 end end)()))
        local maxDepth = (function() if weighted then return data:n(6) else return require("java.lang.Integer").MAX_VALUE end end)()
        local skipFirst = weighted and ((string.lower(("yes")) == string.lower(data:p(7))) or (string.lower(("true")) == string.lower(data:p(7))))
        local path = "linktools_Cost." .. require("allbinary_java").to_string(costClass)
        local open = ArrayList.new()
        for java_i_N73209, target in require("allbinary_java").each(targets) do
            do
            if target:isDestroyed() then
                goto continue_N73209
            end
            local start = (function() if (#initial == 0) then return 0 else return data:numericVariable(target.gdObject, initial) end end)()
            data.variables:set(target.gdObject, GDLinkedGrid.DISTANCE, start)
            GDLinkedGrid.enqueue(open, Node.new(target, start, 0))
            end
            ::continue_N73209::
        end
        local found = false
        while not (open:isEmpty()) do
            do
            local current = open:remove(open:size() - 1)
            if (current.depth + 0.0) >= maxDepth then
                goto continue_N73549
            end
            local links = current.layer.linkedGDGameLayerList
            do
                local i = 0
                while i < links:size() do
                do
                local next = links:get(i)
                if not (available:containsKey(next)) then
                    goto continue_N73736
                end
                if not ((#costClass == 0)) and not (data.variables:has(next.gdObject, path)) then
                    goto continue_N73736
                end
                local terrain = (function() if (#costClass == 0) then return 1 else return data:numericVariable(next.gdObject, path) end end)()
                local cost = (function() if rawequal(terrain, 0.0) or weighted then return terrain else return 1 end end)()
                if current.cost + cost > limit then
                    goto continue_N73736
                end
                local sum = (function() if skipFirst and rawequal(current.depth, 0) then return current.cost else return current.cost + cost end end)()
                available:remove(next)
                matches:include(next)
                found = true
                data.variables:set(next.gdObject, GDLinkedGrid.DISTANCE, sum)
                GDLinkedGrid.enqueue(open, Node.new(next, sum, (((current.depth + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
                end
                ::continue_N73736::
                i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
            end
            end
            ::continue_N73549::
        end
        return found
end


-- throws Exception
function GDLinkedGrid.snap(data)
        local width = data:n(2)
        local height = data:n(3)
        if not (width > 0.0 and height > 0.0) then
            return false
        end
        local offsetX = data:n(4)
        local offsetY = data:n(5)
        data:collect(data:p(1), data.selection)
        for java_i_N75105, layer in require("allbinary_java").each(data.selection) do
            do
            if layer:isDestroyed() then
                goto continue_N75105
            end
            local x = ((layer.gdObject:X() + 0.0) - offsetX) / width
            local y = ((layer.gdObject:Y() + 0.0) - offsetY) / height
            local col = java_round_l(2.0 * x)
            local row = java_round_l(2.0 * y)
            if not rawequal(java_fmod((col + row), 2), 0) then
                local dx = x - (col + 0.0) * 0.5
                local dy = y - (row + 0.0) * 0.5
                if math.abs(dx) > math.abs(dy) then
                    col = col + ((function() if dx > 0.0 then return 1 else return -(1) end end)())
                else
                    row = row + ((function() if dy > 0.0 then return 1 else return -(1) end end)())
                end
            end
            layer:setPosition((((java_round_l(offsetX + (col + 0.0) * 0.5 * width)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_round_l(offsetY + (row + 0.0) * 0.5 * height)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), layer:getZP())
            layer:updateGDObject(0)
            end
            ::continue_N75105::
        end
        return true
end


-- throws Exception
function GDLinkedGrid.linkIsometric(data)
        local width = data:n(3)
        local height = data:n(4)
        if not (width > 0.0 and height > 0.0) then
            return false
        end
        local diagonal = (string.lower(("yes")) == string.lower(data:p(5))) or (string.lower(("true")) == string.lower(data:p(5)))
        local neighbors = ArrayList.new()
        data:collect(data:p(1), data.selection)
        data:collect(data:p(2), neighbors)
        for java_i_N76568, source in require("allbinary_java").each(data.selection) do
            do
            if source:isDestroyed() then
                goto continue_N76568
            end
            for java_i_N76606, neighbor in require("allbinary_java").each(neighbors) do
                do
                if rawequal(source, neighbor) or neighbor:isDestroyed() then
                    goto continue_N76606
                end
                local x = ((((math.abs((((source.gdObject:X() - neighbor.gdObject:X()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
                local y = ((((math.abs((((source.gdObject:Y() - neighbor.gdObject:Y()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
                if GDLinkedGrid.inCell(x - width * 0.5, y - height * 0.5, width, height) or (diagonal and (GDLinkedGrid.inCell(x - width, y, width, height) or GDLinkedGrid.inCell(x, y - height, width, height))) then
                    GDInstruction.link(source, neighbor)
                end
                end
                ::continue_N76606::
            end
            end
            ::continue_N76568::
        end
        return true
end


function GDLinkedGrid.inCell(x, y, width, height)
        x = x + 0.0
        y = y + 0.0
        width = width + 0.0
        height = height + 0.0
        return math.abs(x) / width + math.abs(y) / height < 0.5
end

GDLinkedGrid.DISTANCE = "__linkTools.weightSum"

return GDLinkedGrid

