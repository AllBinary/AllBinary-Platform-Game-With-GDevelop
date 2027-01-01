--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDDungeonGenerator = {}
JR.loaded["org.allbinary.game.canvas.GDDungeonGenerator"] = GDDungeonGenerator

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Integer = JR.java_lazy("java.lang.Integer")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local IllegalArgumentException = JR.java_lazy("java.lang.IllegalArgumentException")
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
        if width < 3 or height < 3 or width > luau_idiv(GDDungeonGenerator.MAX_CELLS, height) then
            error(require("java.lang.IllegalArgumentException").new("Invalid dungeon grid"), 0)
        end
        self.width = width
        self.height = height
        self.tiles = java_typed_array("I", java_new_array(0, luau_imul(width, height)))
        self.random_pGDDungeonGenerator = random
    return self
end

function GDDungeonGenerator.new(...)
    local self = setmetatable({}, GDDungeonGenerator)
    GDDungeonGenerator._jinit(self, ...)
    return self
end


function GDDungeonGenerator:range(min, max)
        return (((min + self.random_pGDDungeonGenerator:nextInt(math.max(1, (((max - min + 1) + 2147483648) % 4294967296 - 2147483648)))) + 2147483648) % 4294967296 - 2147483648)
end


function GDDungeonGenerator:free(x, y, w, h)
        for row = (((y - 1) + 2147483648) % 4294967296 - 2147483648), (((y + h) + 2147483648) % 4294967296 - 2147483648) do
            for col = (((x - 1) + 2147483648) % 4294967296 - 2147483648), (((x + w) + 2147483648) % 4294967296 - 2147483648) do
                if self.tiles[luau_imul(row, self.width) + col + 1] ~= 0 then
                    return false
                end
            end
        end
        return true
end


function GDDungeonGenerator:rooms(count, minW, maxW, minH, maxH, attempts, thickness, loop, extra)
        if minW > (((self.width - 2) + 2147483648) % 4294967296 - 2147483648) or minH > (((self.height - 2) + 2147483648) % 4294967296 - 2147483648) then
            return
        end
        do
            local attempt = 0
            while attempt < attempts and self.rooms_f:size() < count do
            local w = self:range(math.max(1, minW), math.min((((self.width - 2) + 2147483648) % 4294967296 - 2147483648), maxW))
            local h = self:range(math.max(1, minH), math.min((((self.height - 2) + 2147483648) % 4294967296 - 2147483648), maxH))
            local x = self:range(1, (((self.width - w - 1) + 2147483648) % 4294967296 - 2147483648))
            local y = self:range(1, (((self.height - h - 1) + 2147483648) % 4294967296 - 2147483648))
            if not (self:free(x, y, w, h)) then
                attempt = (((attempt + (1)) + 2147483648) % 4294967296 - 2147483648); continue
            end
            self.rooms_f:add({jt = "I", x, y, w, h})
            for row = y, (((y + h) + 2147483648) % 4294967296 - 2147483648) - 1 do
                for col = x, (((x + w) + 2147483648) % 4294967296 - 2147483648) - 1 do
                    self.tiles[luau_imul(row, self.width) + col + 1] = self.rooms_f:size()
                end
            end
            attempt = (((attempt + (1)) + 2147483648) % 4294967296 - 2147483648)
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
            self:join((((size - 1) + 2147483648) % 4294967296 - 2147483648), 0, thickness)
        end
        for i = 0, extra - 1 do
            local start = self.random_pGDDungeonGenerator:nextInt(size)
            self:join(start, luau_irem(((((start + self:range(1, (((size - 1) + 2147483648) % 4294967296 - 2147483648))) + 2147483648) % 4294967296 - 2147483648)), size), thickness)
        end
end


function GDDungeonGenerator:join(from, to, thickness)
        local a = self.rooms_f:get(from)
        local b = self.rooms_f:get(to)
        local x = (((a[1] + luau_idiv(a[3], 2)) + 2147483648) % 4294967296 - 2147483648)
        local y = (((a[2] + luau_idiv(a[4], 2)) + 2147483648) % 4294967296 - 2147483648)
        local targetX = (((b[1] + luau_idiv(b[3], 2)) + 2147483648) % 4294967296 - 2147483648)
        local targetY = (((b[2] + luau_idiv(b[4], 2)) + 2147483648) % 4294967296 - 2147483648)
        local horizontal = self.random_pGDDungeonGenerator:nextBoolean()
        local size = math.max(1, math.min(thickness, math.min(self.width, self.height)))
        while x ~= targetX or y ~= targetY do
            if x ~= targetX and (horizontal or y == targetY) then
                x = (((x + ((function() if x < targetX then return 1 else return -(1) end end)())) + 2147483648) % 4294967296 - 2147483648)
            else
                y = (((y + ((function() if y < targetY then return 1 else return -(1) end end)())) + 2147483648) % 4294967296 - 2147483648)
            end
            do
                local row = math.max(1, (((y - luau_idiv(size, 2)) + 2147483648) % 4294967296 - 2147483648))
                while row < math.min((((self.height - 1) + 2147483648) % 4294967296 - 2147483648), (((y + luau_idiv(((((size + 1) + 2147483648) % 4294967296 - 2147483648)), 2)) + 2147483648) % 4294967296 - 2147483648)) do
                do
                    local col = math.max(1, (((x - luau_idiv(size, 2)) + 2147483648) % 4294967296 - 2147483648))
                    while col < math.min((((self.width - 1) + 2147483648) % 4294967296 - 2147483648), (((x + luau_idiv(((((size + 1) + 2147483648) % 4294967296 - 2147483648)), 2)) + 2147483648) % 4294967296 - 2147483648)) do
                    local cell = (((luau_imul(row, self.width) + col) + 2147483648) % 4294967296 - 2147483648)
                    if self.tiles[cell + 1] == 0 then
                        self.tiles[cell + 1] = GDDungeonGenerator.CORRIDOR
                    end
                    col = col + (1)
                    end
                end
                row = row + (1)
                end
            end
            self.steps = (((self.steps + (1)) + 2147483648) % 4294967296 - 2147483648)
        end
end


function GDDungeonGenerator:cave(fraction, brush, border)
        local margin = math.max(1, border)
        if margin > luau_ldiv((math.min(self.width, self.height) - 1), 2) then
            return
        end
        local target = math.min(luau_imul((self.width - 2 * margin), (self.height - 2 * margin)), JR.toint(math.floor(math.min(1, fraction) * (self.tiles.n or #self.tiles) + 0.5)))
        local frontier = java_typed_array("I", java_new_array(0, (self.tiles.n or #self.tiles)))
        local queued = java_new_array(false, (self.tiles.n or #self.tiles))
        local center = (((luau_imul(luau_idiv(self.height, 2), self.width) + luau_idiv(self.width, 2)) + 2147483648) % 4294967296 - 2147483648)
        local head = center
        frontier[1] = head
        queued[head + 1] = true
        local active = 1
        local carved = 0
        local retraced = 0
        local directions = {jt = "I", 1, -(1), self.width, (((-(self.width)) + 2147483648) % 4294967296 - 2147483648)}
        local size = math.max(1, math.min(brush, math.min(self.width, self.height)))
        while carved < target and active > 0 do
            if retraced >= (((size * 4) + 2147483648) % 4294967296 - 2147483648) then
                local index = self.random_pGDDungeonGenerator:nextInt(active)
                head = frontier[index + 1]
                do local java_a, java_i = frontier, index java_a[java_i + 1] = frontier[(function() local java_v = (((active - (1)) + 2147483648) % 4294967296 - 2147483648) active = java_v return java_v end)() + 1] end
                if self.tiles[head + 1] ~= 0 then
                    continue
                end
                self.restarts = (((self.restarts + (1)) + 2147483648) % 4294967296 - 2147483648)
            end
            local previous = carved
            local x = luau_irem(head, self.width)
            local y = luau_idiv(head, self.width)
            do
                local row = math.max(margin, (((y - luau_idiv(size, 2)) + 2147483648) % 4294967296 - 2147483648))
                while row < math.min((((self.height - margin) + 2147483648) % 4294967296 - 2147483648), (((y + luau_idiv(((((size + 1) + 2147483648) % 4294967296 - 2147483648)), 2)) + 2147483648) % 4294967296 - 2147483648)) do
                do
                    local col = math.max(margin, (((x - luau_idiv(size, 2)) + 2147483648) % 4294967296 - 2147483648))
                    while col < math.min((((self.width - margin) + 2147483648) % 4294967296 - 2147483648), (((x + luau_idiv(((((size + 1) + 2147483648) % 4294967296 - 2147483648)), 2)) + 2147483648) % 4294967296 - 2147483648)) do
                    local cell = (((luau_imul(row, self.width) + col) + 2147483648) % 4294967296 - 2147483648)
                    if self.tiles[cell + 1] ~= 0 then
                        col = col + (1); continue
                    end
                    self.tiles[cell + 1] = GDDungeonGenerator.FLOOR
                    carved = (((carved + (1)) + 2147483648) % 4294967296 - 2147483648)
                    for java_i_N71754, delta in JR.each(directions) do
                        local next = (((cell + delta) + 2147483648) % 4294967296 - 2147483648)
                        local nx = luau_irem(next, self.width)
                        local ny = luau_idiv(next, self.width)
                        if not (queued[next + 1]) and self.tiles[next + 1] == 0 and nx >= margin and nx < (((self.width - margin) + 2147483648) % 4294967296 - 2147483648) and ny >= margin and ny < (((self.height - margin) + 2147483648) % 4294967296 - 2147483648) then
                            do local java_a, java_i = frontier, (function() local java_v = active active = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() java_a[java_i + 1] = next end
                            queued[next + 1] = true
                        end
                    end
                    col = col + (1)
                    end
                end
                row = row + (1)
                end
            end
            self.steps = (((self.steps + (1)) + 2147483648) % 4294967296 - 2147483648)
            retraced = (function() if previous == carved then return (((retraced + 1) + 2147483648) % 4294967296 - 2147483648) else return 0 end end)()
            local next = (((head + directions[self.random_pGDDungeonGenerator:nextInt(4) + 1]) + 2147483648) % 4294967296 - 2147483648)
            if luau_irem(next, self.width) < margin or luau_irem(next, self.width) >= (((self.width - margin) + 2147483648) % 4294967296 - 2147483648) or luau_idiv(next, self.width) < margin or luau_idiv(next, self.width) >= (((self.height - margin) + 2147483648) % 4294967296 - 2147483648) then
                head = center
                self.restarts = (((self.restarts + (1)) + 2147483648) % 4294967296 - 2147483648)
            else
                head = next
            end
        end
end


function GDDungeonGenerator:neighbors(cell)
        local count = 0
        for dy = -(1), 1 do
            for dx = -(1), 1 do
                local x = (((luau_irem(cell, self.width) + dx) + 2147483648) % 4294967296 - 2147483648)
                local y = (((luau_idiv(cell, self.width) + dy) + 2147483648) % 4294967296 - 2147483648)
                if (dx == 0 and dy == 0) or x < 0 or y < 0 or x >= self.width or y >= self.height then
                    continue
                end
                local adjacent = self.tiles[luau_imul(y, self.width) + x + 1]
                if adjacent ~= 0 then
                    count = (((count + (1)) + 2147483648) % 4294967296 - 2147483648)
                end
            end
        end
        return count
end


function GDDungeonGenerator:entrance(cell)
        return self.tiles[cell + 1] == GDDungeonGenerator.CORRIDOR and (self.tiles[cell - 1 + 1] > 0 or self.tiles[cell + 1 + 1] > 0 or self.tiles[cell - self.width + 1] > 0 or self.tiles[cell + self.width + 1] > 0)
end


function GDDungeonGenerator.enabled(value)
        return (string.lower(("yes")) == string.lower(value)) or (string.lower(("true")) == string.lower(value)) or (("1") == value)
end


-- throws Exception
function GDDungeonGenerator.generate(call, cave, objects, images)
        local tile = JR.d2i(call:n(1))
        local width = JR.d2i(call:n(2))
        local height = JR.d2i(call:n(3))
        if tile <= 0 or width < 3 or height < 3 or width > luau_idiv(GDDungeonGenerator.MAX_CELLS, height) or tile > luau_ldiv(require("java.lang.Integer").MAX_VALUE, math.max(width, height)) then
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
            map:cave(call:n(8), JR.d2i(call:n(9)), JR.d2i(call:n(10)))
        else
            map:rooms(JR.d2i(call:n(7)), JR.d2i(call:n(9)), JR.d2i(call:n(10)), JR.d2i(call:n(11)), JR.d2i(call:n(12)), JR.d2i(call:n(15)), JR.d2i(call:n(17)), GDDungeonGenerator.enabled(call:p(16)), JR.d2i(call:n(18)))
        end
        call.variables:set(call.scene, "__DungeonGenerator.StepsTaken", map.steps)
        call.variables:set(call.scene, "__DungeonGenerator.WalkerRestarts", map.restarts)
        local state = call.state
        if state.dungeonLayers:add(layer) then
            state:centerWorldView(layer, luau_idiv(((((luau_imul(width, tile) - call.util:SceneWindowWidth()) + 2147483648) % 4294967296 - 2147483648)), 2), luau_idiv(((((luau_imul(height, tile) - call.util:SceneWindowHeight()) + 2147483648) % 4294967296 - 2147483648)), 2))
            local preview = call:numericVariable(call.scene, "ZoomTarget")
            if preview > 0.0 then
                state:setCameraZoom(layer, preview)
            end
        end
        do
            local i = 0
            while i < map.rooms_f:size() do
            local bounds = map.rooms_f:get(i)
            local room = GDDungeonGenerator.place(state, objects:get(floor), images:get(floor), layer, luau_imul(tile, bounds[1]), luau_imul(tile, bounds[2]), luau_imul(tile, bounds[3]), luau_imul(tile, bounds[4]))
            state.variables:set(room.gdObject, "__DungeonGenerator.RoomID", i + 1)
            state.variables:set(room.gdObject, "__DungeonGenerator.RoomWidth", bounds[3])
            state.variables:set(room.gdObject, "__DungeonGenerator.RoomHeight", bounds[4])
            state.variables:set(room.gdObject, "__DungeonGenerator.Visited", true)
            i = i + (1)
            end
        end
        for cell = 0, (map.tiles.n or #map.tiles) - 1 do
            local kind = map.tiles[cell + 1]
            if kind > 0 then
                continue
            end
            local name = nil
            if kind == GDDungeonGenerator.FLOOR then
                name = floor
            elseif kind == GDDungeonGenerator.CORRIDOR then
                name = call:p(6)
            elseif objects:containsKey(wall) and map:neighbors(cell) ~= 0 then
                name = wall
            elseif not (clear) and objects:containsKey(call:p(4)) then
                name = call:p(4)
            else
                continue
            end
            local item = GDDungeonGenerator.place(state, objects:get(name), images:get(name), layer, luau_imul(tile, (luau_irem(cell, width))), luau_imul(tile, (luau_idiv(cell, width))), tile, tile)
            if kind == GDDungeonGenerator.CORRIDOR then
                state.variables:set(item.gdObject, "__DungeonGenerator.IsRoomEntrance", (function() if map:entrance(cell) then return 1 else return 0 end end)())
            elseif kind == GDDungeonGenerator.FLOOR and GDDungeonGenerator.enabled(call:p(13)) then
                state.variables:set(item.gdObject, "__DungeonGenerator.Neighbors", map:neighbors(cell))
            end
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

