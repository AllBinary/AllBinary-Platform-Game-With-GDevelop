--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDCurvePath = {}
JR.loaded["org.allbinary.game.canvas.GDCurvePath"] = GDCurvePath

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Double = JR.java_lazy("java.lang.Double")
local Character = JR.java_lazy("java.lang.Character")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local IllegalArgumentException = JR.java_lazy("java.lang.IllegalArgumentException")
local ArrayList = java_lazy("java.util.ArrayList")
local HashMap = java_lazy("java.util.HashMap")
local WeakHashMap = java_lazy("java.util.WeakHashMap")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local Track, Motion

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

-- Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
-- class table GDCurvePath is declared before the requires
GDCurvePath.__index = GDCurvePath
GDCurvePath.className = "GDCurvePath"
GDCurvePath.javaClassName = "org.allbinary.game.canvas.GDCurvePath"
Track = {}
    Track.__index = Track
    Track.className = "Track"
    Track.javaClassName = "org.allbinary.game.canvas.GDCurvePath$Track"
    GDCurvePath.Track = Track

    function Track:_init_fields()
        self.points = ArrayList.new()
        if self.length == nil then self.length = 0.0 end
        if self.x == nil then self.x = 0.0 end
        if self.y == nil then self.y = 0.0 end
        if self.cx == nil then self.cx = 0.0 end
        if self.cy == nil then self.cy = 0.0 end
    end

    function Track._jinit(self)
        Track._init_fields(self)
        return self
    end

    function Track.new()
        return Track._jinit(setmetatable({}, Track))
    end
    

    function Track:add(x, y)
            if not (self.points:isEmpty()) then
                self.length = self.length + (require("java.lang.Math").hypot(x - self.x, y - self.y))
            end
            self.x = x
            self.y = y
            self.points:add({jt = "D", x, y, self.length})
    end
    

    function Track:cubic(a, b, c, d, e, f)
            local startX = self.x
            local startY = self.y
            for i = 1, 48 do
                local t = (i + 0.0) / 48.0
                local u = 1.0 - t
                self:add(u * u * u * startX + 3.0 * u * u * t * a + 3.0 * u * t * t * c + t * t * t * e, u * u * u * startY + 3.0 * u * u * t * b + 3.0 * u * t * t * d + t * t * t * f)
            end
            self.cx = c
            self.cy = d
    end
    

    function Track:parse(svg)
            local index = 0
            local mode = "M"
            local values = java_typed_array("D", java_new_array(0.0, 6))
            local count = 0
            while index < #svg do
                local first = string.sub(svg, (index) + 1, (index) + 1)
                if (string.match(first, "^%s$") ~= nil) or first == "," then
                    index = (((index + (1)) + 2147483648) % 4294967296 - 2147483648)
                    continue
                end
                if (string.match(first, "^%a$") ~= nil) then
                    mode = first
                    index = (((index + (1)) + 2147483648) % 4294967296 - 2147483648)
                    if mode == "z" or mode == "Z" then
                        self:add(self.points:get(0)[1], self.points:get(0)[2])
                    end
                    continue
                end
                local start = index
                if first == "-" or first == "+" then
                    index = (((index + (1)) + 2147483648) % 4294967296 - 2147483648)
                end
                while index < #svg and (string.match(string.sub(svg, (index) + 1, (index) + 1), "^%d$") ~= nil) do
                    index = (((index + (1)) + 2147483648) % 4294967296 - 2147483648)
                end
                if index < #svg and string.sub(svg, (index) + 1, (index) + 1) == "." then
                    index = (((index + (1)) + 2147483648) % 4294967296 - 2147483648)
                    while index < #svg and (string.match(string.sub(svg, (index) + 1, (index) + 1), "^%d$") ~= nil) do
                        index = (((index + (1)) + 2147483648) % 4294967296 - 2147483648)
                    end
                end
                local base = (function() if require("java.lang.Character").isLowerCase(mode) then return ((function() if (math.fmod(count, 2) + 0) == 0 then return self.x else return self.y end end)()) else return 0 end end)()
                do local java_a, java_i = values, (function() local java_v = count count = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() java_a[java_i + 1] = base + tonumber(string.sub(svg, (start) + 1, index)) end
                do
                    local switch_value = string.upper(mode)
                    if switch_value == "M" or switch_value == "L" then
                        if count == 2 then
                            self:add(values[1], values[2])
                            count = 0
                        end
                        
                    elseif switch_value == "C" then
                        if count == 6 then
                            self:cubic(values[1], values[2], values[3], values[4], values[5], values[6])
                            count = 0
                        end
                        
                    elseif switch_value == "S" then
                        if count == 4 then
                            self:cubic(2.0 * self.x - self.cx, 2.0 * self.y - self.cy, values[1], values[2], values[3], values[4])
                            count = 0
                        end
                        
                    else
                        error(require("java.lang.IllegalArgumentException").new("Unsupported SVG command " .. tostring(mode)), 0)
                    end
                end
            end
            if count ~= 0 or self.length == 0.0 then
                error(require("java.lang.IllegalArgumentException").new("Incomplete SVG path"), 0)
            end
    end

Motion = {}
    Motion.__index = Motion
    Motion.className = "Motion"
    Motion.javaClassName = "org.allbinary.game.canvas.GDCurvePath$Motion"
    GDCurvePath.Motion = Motion

    function Motion:_init_fields()
        if self.track == nil then self.track = nil end
        if self.x == nil then self.x = 0.0 end
        if self.y == nil then self.y = 0.0 end
        if self.repeat_ == nil then self.repeat_ = false end
        if self.speed_f == nil then self.speed_f = 0.0 end
        if self.target == nil then self.target = 0.0 end
        if self.acceleration == nil then self.acceleration = 0.0 end
        if self.offset == nil then self.offset = 0.0 end
        if self.angle_f == nil then self.angle_f = 0.0 end
    end
    

    function Motion._jinit(self, track, layer, repeat_)
        Motion._init_fields(self)
            self.track = track
            self.x = layer:getXP() - track.points:get(0)[1]
            self.y = layer:getYP() - track.points:get(0)[2]
            self.repeat_ = repeat_
        return self
    end

    function Motion.new(...)
        local self = setmetatable({}, Motion)
        Motion._jinit(self, ...)
        return self
    end


function GDCurvePath:_init_fields()
    self.paths_pGDCurvePath = HashMap.new()
    self.motions_pGDCurvePath = WeakHashMap.new()
end

function GDCurvePath._jinit(self)
    GDCurvePath._init_fields(self)
    return self
end

function GDCurvePath.new()
    return GDCurvePath._jinit(setmetatable({}, GDCurvePath))
end


function GDCurvePath:create(name, svg)
        local track = Track.new()
        track:parse(svg)
        self.paths_pGDCurvePath:put(name, track)
end


function GDCurvePath:endpoint(name, horizontal)
        if not (self.paths_pGDCurvePath:containsKey(name)) then
            return 0.0
        end
        local track = self.paths_pGDCurvePath:get(name)
        return (function() if horizontal then return track.x else return track.y end end)()
end


function GDCurvePath:scale(name, x, y)
        local result = Track.new()
        for java_i_N70114, point in JR.each(self.paths_pGDCurvePath:get(name).points) do
            result:add(x * point[1], y * point[2])
        end
        self.paths_pGDCurvePath:put(name, result)
end


function GDCurvePath:assign(owner, name, repeat_)
        self.motions_pGDCurvePath:put(owner, Motion.new(self.paths_pGDCurvePath:get(name), owner, repeat_))
end


function GDCurvePath:position(owner, offset)
        if self.motions_pGDCurvePath:containsKey(owner) then
            do local java_o = self.motions_pGDCurvePath:get(owner) java_o.offset = offset end
        end
end


function GDCurvePath:accelerate(owner, target, amount)
        if not (self.motions_pGDCurvePath:containsKey(owner)) then
            return
        end
        local motion = self.motions_pGDCurvePath:get(owner)
        motion.target = target
        motion.acceleration = math.abs(amount)
end


function GDCurvePath:speed(owner)
        return (function() if self.motions_pGDCurvePath:containsKey(owner) then return self.motions_pGDCurvePath:get(owner).speed_f else return 0 end end)()
end


function GDCurvePath:angle(owner)
        return (function() if self.motions_pGDCurvePath:containsKey(owner) then return self.motions_pGDCurvePath:get(owner).angle_f else return 0 end end)()
end


-- throws Exception
function GDCurvePath:step(layer, delta)
        if not (self.motions_pGDCurvePath:containsKey(layer)) then
            return
        end
        local motion = self.motions_pGDCurvePath:get(layer)
        local change = motion.acceleration * (delta + 0.0) / 1000.0
        motion.speed_f = JR.add(motion.speed_f, (math.max(-(change), math.min(change, motion.target - motion.speed_f))))
        local track = motion.track
        motion.offset = motion.offset + (motion.speed_f * (delta + 0.0) / 1000.0)
        if motion.repeat_ then
            motion.offset = motion.offset - (math.floor(motion.offset / (track.length + 0.0)) * (track.length + 0.0))
        else
            motion.offset = math.max(0, math.min(track.length, motion.offset))
        end
        local high = track.points:size() - 1
        local low = 0
        while (((high - low) + 2147483648) % 4294967296 - 2147483648) > 1 do
            local middle = luau_idiv(((((high + low) + 2147483648) % 4294967296 - 2147483648)), 2)
            if track.points:get(middle)[3] < motion.offset then
                low = middle
            else
                high = middle
            end
        end
        local a = track.points:get(low)
        local b = track.points:get(high)
        local t = (motion.offset - a[3]) / math.max(0.000001, b[3] - a[3])
        motion.angle_f = math.deg(math.atan(b[2] - a[2], b[1] - a[1])) + (((function() if motion.speed_f < 0.0 then return 180 else return 0 end end)()) + 0.0)
        if motion.angle_f < 0.0 then
            motion.angle_f = motion.angle_f + (360)
        end
        layer.gdObject:setX(JR.toint(math.floor(motion.x + a[1] + (b[1] - a[1]) * t + 0.5)))
        layer.gdObject:setY(JR.toint(math.floor(motion.y + a[2] + (b[2] - a[2]) * t + 0.5)))
        layer:updatePosition()
end

return GDCurvePath

