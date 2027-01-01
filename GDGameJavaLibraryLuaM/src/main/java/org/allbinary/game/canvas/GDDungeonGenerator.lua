-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDDungeonGenerator = {}
package.loaded["org.allbinary.game.canvas.GDDungeonGenerator"] = GDDungeonGenerator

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
local HashMap = java_lazy("java.util.HashMap")
local Random = java_lazy("java.util.Random")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDExtensionObjectList = java_lazy("org.allbinary.game.canvas.GDExtensionObjectList")
local GDInstruction = java_lazy("org.allbinary.game.canvas.GDInstruction")
local GDInstructionOperands = java_lazy("org.allbinary.game.canvas.GDInstructionOperands")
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

-- Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
-- class table GDDungeonGenerator is declared before the requires
GDDungeonGenerator.__index = GDDungeonGenerator
GDDungeonGenerator.className = "GDDungeonGenerator"
GDDungeonGenerator.javaClassName = "org.allbinary.game.canvas.GDDungeonGenerator"

function GDDungeonGenerator:_init_fields()
    if self.random_pGDDungeonGenerator == nil then self.random_pGDDungeonGenerator = nil end
    if self.width == nil then self.width = 0 end
    if self.height == nil then self.height = 0 end
    if self.tiles == nil then self.tiles = nil end
    self.rooms_f = ArrayList.new()
    if self.steps == nil then self.steps = 0 end
    if self.restarts == nil then self.restarts = 0 end
end


function GDDungeonGenerator._jinit(self, width, height, random)
    GDDungeonGenerator._init_fields(self)
        if width < 3 or height < 3 or width > java_idiv(GDDungeonGenerator.MAX_CELLS, height) then
            error(require("java.lang.IllegalArgumentException").new("Invalid dungeon grid"), 0)
        end
        self.width = width
        self.height = height
        self.tiles = java_typed_array("I", java_new_array(0, (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        self.random_pGDDungeonGenerator = random
    return self
end

function GDDungeonGenerator.new(...)
    local self = setmetatable({}, GDDungeonGenerator)
    GDDungeonGenerator._jinit(self, ...)
    return self
end


function GDDungeonGenerator:range(min, max)
        return (((min + self.random_pGDDungeonGenerator:nextInt(math.max(1, (((max - min + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDDungeonGenerator:free(x, y, w, h)
        for row = (((y - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + h) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) do
            for col = (((x - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((x + w) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) do
                if not rawequal(self.tiles[row * self.width + col + 1], 0) then
                    return false
                end
            end
        end
        return true
end


function GDDungeonGenerator:rooms(count, minW, maxW, minH, maxH, attempts, thickness, loop, extra)
        if minW > (((self.width - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) or minH > (((self.height - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
            return
        end
        do
            local attempt = 0
            while attempt < attempts and self.rooms_f:size() < count do
            do
            local w = self:range(math.max(1, minW), math.min((((self.width - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), maxW))
            local h = self:range(math.max(1, minH), math.min((((self.height - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), maxH))
            local x = self:range(1, (((self.width - w - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local y = self:range(1, (((self.height - h - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            if not (self:free(x, y, w, h)) then
                goto continue_N67023
            end
            self.rooms_f:add({jt = "I", x, y, w, h})
            for row = y, (((y + h) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - 1 do
                for col = x, (((x + w) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - 1 do
                    self.tiles[row * self.width + col + 1] = self.rooms_f:size()
                end
            end
            end
            ::continue_N67023::
            attempt = (((attempt + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        local size = self.rooms_f:size()
        if size < 2 then
            return
        end
        for i = 1, size - 1 do
            self:join(i - 1, i, thickness)
        end
        if loop and size > 2 then
            self:join(size - 1, 0, thickness)
        end
        for i = 0, extra - 1 do
            local start = self.random_pGDDungeonGenerator:nextInt(size)
            self:join(start, java_irem(((((start + self:range(1, size - 1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), size), thickness)
        end
end


function GDDungeonGenerator:join(from, to, thickness)
        local a = self.rooms_f:get(from)
        local b = self.rooms_f:get(to)
        local x = (((a[1] + java_idiv(a[3], 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local y = (((a[2] + java_idiv(a[4], 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local targetX = (((b[1] + java_idiv(b[3], 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local targetY = (((b[2] + java_idiv(b[4], 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local horizontal = self.random_pGDDungeonGenerator:nextBoolean()
        local size = math.max(1, math.min(thickness, math.min(self.width, self.height)))
        while not rawequal(x, targetX) or not rawequal(y, targetY) do
            if not rawequal(x, targetX) and (horizontal or rawequal(y, targetY)) then
                x = (((x + ((function() if x < targetX then return 1 else return -(1) end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            else
                y = (((y + ((function() if y < targetY then return 1 else return -(1) end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
            for row = math.max(1, (((y - java_idiv(size, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), math.min((((self.height - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + java_idiv(((((size + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) - 1 do
                for col = math.max(1, (((x - java_idiv(size, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), math.min((((self.width - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((x + java_idiv(((((size + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) - 1 do
                    local cell = (((row * self.width + col) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    if rawequal(self.tiles[cell + 1], 0) then
                        self.tiles[cell + 1] = GDDungeonGenerator.CORRIDOR
                    end
                end
            end
            self.steps = (((self.steps + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
end


function GDDungeonGenerator:cave(fraction, brush, border)
        fraction = fraction + 0.0
        local margin = math.max(1, border)
        if margin > java_idiv(((((math.min(self.width, self.height) - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2) then
            return
        end
        local target = math.min(((((self.width - 2 * margin) * (self.height - 2 * margin)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_round_l(java_fmin(1, fraction) * ((self.tiles.n or #self.tiles) + 0.0))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        local frontier = java_typed_array("I", java_new_array(0, (self.tiles.n or #self.tiles)))
        local queued = java_new_array(false, (self.tiles.n or #self.tiles))
        local center = (((java_idiv(self.height, 2) * self.width + java_idiv(self.width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local head = center
        frontier[1] = head
        queued[head + 1] = true
        local active = 1
        local carved = 0
        local retraced = 0
        local directions = {jt = "I", 1, -(1), self.width, (((-(self.width)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)}
        local size = math.max(1, math.min(brush, math.min(self.width, self.height)))
        while carved < target and active > 0 do
            do
            if retraced >= (((size * 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
                local index = self.random_pGDDungeonGenerator:nextInt(active)
                head = frontier[index + 1]
                do local java_a, java_i = frontier, index java_a[java_i + 1] = frontier[(function() local java_v = (((active - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) active = java_v return java_v end)() + 1] end
                if not rawequal(self.tiles[head + 1], 0) then
                    goto continue_N71144
                end
                self.restarts = (((self.restarts + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
            local previous = carved
            local x = java_irem(head, self.width)
            local y = java_idiv(head, self.width)
            for row = math.max(margin, (((y - java_idiv(size, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), math.min((((self.height - margin) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + java_idiv(((((size + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) - 1 do
                for col = math.max(margin, (((x - java_idiv(size, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), math.min((((self.width - margin) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((x + java_idiv(((((size + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) - 1 do
                    do
                    local cell = (((row * self.width + col) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    if not rawequal(self.tiles[cell + 1], 0) then
                        goto continue_N71568
                    end
                    self.tiles[cell + 1] = GDDungeonGenerator.FLOOR
                    carved = (((carved + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    for java_i_N71754, delta in require("allbinary_java").each(directions) do
                        local next = (((cell + delta) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        local nx = java_irem(next, self.width)
                        local ny = java_idiv(next, self.width)
                        if not (queued[next + 1]) and rawequal(self.tiles[next + 1], 0) and nx >= margin and nx < (((self.width - margin) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and ny >= margin and ny < (((self.height - margin) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
                            do local java_a, java_i = frontier, (function() local java_v = active active = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() java_a[java_i + 1] = next end
                            queued[next + 1] = true
                        end
                    end
                    end
                    ::continue_N71568::
                end
            end
            self.steps = (((self.steps + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            retraced = (function() if rawequal(previous, carved) then return (((retraced + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return 0 end end)()
            local next = (((head + directions[self.random_pGDDungeonGenerator:nextInt(4) + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if java_irem(next, self.width) < margin or java_irem(next, self.width) >= (((self.width - margin) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) or java_idiv(next, self.width) < margin or java_idiv(next, self.width) >= (((self.height - margin) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
                head = center
                self.restarts = (((self.restarts + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            else
                head = next
            end
            end
            ::continue_N71144::
        end
end


function GDDungeonGenerator:neighbors(cell)
        local count = 0
        for dy = -(1), 1 do
            for dx = -(1), 1 do
                do
                local x = (((java_irem(cell, self.width) + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local y = (((java_idiv(cell, self.width) + dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                if (rawequal(dx, 0) and rawequal(dy, 0)) or x < 0 or y < 0 or x >= self.width or y >= self.height then
                    goto continue_N73249
                end
                local adjacent = self.tiles[y * self.width + x + 1]
                if not rawequal(adjacent, 0) then
                    count = (((count + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
                end
                ::continue_N73249::
            end
        end
        return count
end


function GDDungeonGenerator:entrance(cell)
        return rawequal(self.tiles[cell + 1], GDDungeonGenerator.CORRIDOR) and (self.tiles[cell - 1 + 1] > 0 or self.tiles[cell + 1 + 1] > 0 or self.tiles[cell - self.width + 1] > 0 or self.tiles[cell + self.width + 1] > 0)
end


function GDDungeonGenerator.enabled(value)
        return (string.lower(("yes")) == string.lower(value)) or (string.lower(("true")) == string.lower(value)) or (("1") == value)
end


-- throws Exception
function GDDungeonGenerator.generate(call, cave, objects, images)
        local tile = java_int(call:n(1))
        local width = java_int(call:n(2))
        local height = java_int(call:n(3))
        if tile <= 0 or width < 3 or height < 3 or width > java_idiv(GDDungeonGenerator.MAX_CELLS, height) or tile > java_idiv(require("java.lang.Integer").MAX_VALUE, math.max(width, height)) then
            return false
        end
        local map = GDDungeonGenerator.new(width, height, call.state.instanceRandom)
        local layer = GDInstructionOperands.unquote(call:p((function() if cave then return 6 else return 8 end end)()))
        local clear = GDDungeonGenerator.enabled(call:p((function() if cave then return 11 else return 19 end end)()))
        local floor = call:p(5)
        local wall = call:p((function() if cave then return 12 else return 20 end end)())
        if not (objects:containsKey(floor)) or (not (cave) and not (objects:containsKey(call:p(6)))) then
            return false
        end
        if cave then
            map:cave(call:n(8), java_int(call:n(9)), java_int(call:n(10)))
        else
            map:rooms(java_int(call:n(7)), java_int(call:n(9)), java_int(call:n(10)), java_int(call:n(11)), java_int(call:n(12)), java_int(call:n(15)), java_int(call:n(17)), GDDungeonGenerator.enabled(call:p(16)), java_int(call:n(18)))
        end
        call.variables:set(call.scene, "__DungeonGenerator.StepsTaken", map.steps)
        call.variables:set(call.scene, "__DungeonGenerator.WalkerRestarts", map.restarts)
        local state = call.state
        if state.dungeonLayers:add(layer) then
            state:centerWorldView(layer, java_idiv(((((width * tile - call.util:SceneWindowWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2), java_idiv(((((height * tile - call.util:SceneWindowHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2))
            local preview = call:numericVariable(call.scene, "ZoomTarget")
            if preview > 0.0 then
                state:setCameraZoom(layer, preview)
            end
        end
        for i = 0, map.rooms_f:size() - 1 do
            local bounds = map.rooms_f:get(i)
            local room = GDDungeonGenerator.place(state, objects:get(floor), images:get(floor), layer, (((tile * bounds[1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((tile * bounds[2]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((tile * bounds[3]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((tile * bounds[4]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            state.variables:set(room.gdObject, "__DungeonGenerator.RoomID", i + 1)
            state.variables:set(room.gdObject, "__DungeonGenerator.RoomWidth", bounds[3])
            state.variables:set(room.gdObject, "__DungeonGenerator.RoomHeight", bounds[4])
            state.variables:set(room.gdObject, "__DungeonGenerator.Visited", true)
        end
        for cell = 0, (map.tiles.n or #map.tiles) - 1 do
            do
            local kind = map.tiles[cell + 1]
            if kind > 0 then
                goto continue_N76831
            end
            local name = nil
            if rawequal(kind, GDDungeonGenerator.FLOOR) then
                name = floor
            elseif rawequal(kind, GDDungeonGenerator.CORRIDOR) then
                name = call:p(6)
            elseif objects:containsKey(wall) and not rawequal(map:neighbors(cell), 0) then
                name = wall
            elseif not (clear) and objects:containsKey(call:p(4)) then
                name = call:p(4)
            else
                goto continue_N76831
            end
            local item = GDDungeonGenerator.place(state, objects:get(name), images:get(name), layer, (((tile * (java_irem(cell, width))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((tile * (java_idiv(cell, width))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), tile, tile)
            if rawequal(kind, GDDungeonGenerator.CORRIDOR) then
                state.variables:set(item.gdObject, "__DungeonGenerator.IsRoomEntrance", (function() if map:entrance(cell) then return 1 else return 0 end end)())
            elseif rawequal(kind, GDDungeonGenerator.FLOOR) and GDDungeonGenerator.enabled(call:p(13)) then
                state.variables:set(item.gdObject, "__DungeonGenerator.Neighbors", map:neighbors(cell))
            end
            end
            ::continue_N76831::
        end
        return true
end


-- throws Exception
function GDDungeonGenerator.place(state, factory, image, layer, x, y, width, height)
        local item = factory:createSized(state, x, y, layer, width, height, (function() if (#image == 0) then return GDObject.NO_SHARED_FRAME else return state:worldImage(image) end end)())
        item:setTextGeometry(width, height)
        item.viewZoom = state:cameraZoom(layer)
        item.viewOriginX = state:cameraLeft(layer)
        item.viewOriginY = state:cameraTop(layer)
        return item
end

GDDungeonGenerator.CORRIDOR = -(1)
GDDungeonGenerator.FLOOR = -(2)
GDDungeonGenerator.MAX_CELLS = 65536

return GDDungeonGenerator

