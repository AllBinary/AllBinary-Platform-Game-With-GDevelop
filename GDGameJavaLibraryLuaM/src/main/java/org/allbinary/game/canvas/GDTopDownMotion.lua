-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDTopDownMotion = {}
package.loaded["org.allbinary.game.canvas.GDTopDownMotion"] = GDTopDownMotion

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
local WeakHashMap = java_lazy("java.util.WeakHashMap")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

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

-- Top-down controls integrated in seconds, retaining subpixel motion between frames. 
-- class table GDTopDownMotion is declared before the requires
GDTopDownMotion.__index = GDTopDownMotion
GDTopDownMotion.className = "GDTopDownMotion"
GDTopDownMotion.javaClassName = "org.allbinary.game.canvas.GDTopDownMotion"
local Motion = {}
    Motion.__index = Motion
    Motion.className = "Motion"
    Motion.javaClassName = "org.allbinary.game.canvas.GDTopDownMotion$Motion"
    GDTopDownMotion.Motion = Motion

    function Motion:_init_fields()
        if self.vx == nil then self.vx = 0.0 end
        if self.vy == nil then self.vy = 0.0 end
        if self.remainderX == nil then self.remainderX = 0.0 end
        if self.remainderY == nil then self.remainderY = 0.0 end
        if self.remainderAngle == nil then self.remainderAngle = 0.0 end
        if self.movementAngle == nil then self.movementAngle = 0.0 end
        self.speedSetting = (-(1) + 0.0)
        self.decelerationSetting = (-(1) + 0.0)
        self.defaultControls = -(1)
        if self.controls == nil then self.controls = 0 end
        if self.cellSize == nil then self.cellSize = 0 end
        if self.offsetX == nil then self.offsetX = 0 end
        if self.offsetY == nil then self.offsetY = 0 end
        if self.brakingX == nil then self.brakingX = false end
        if self.brakingY == nil then self.brakingY = false end
        if self.pixelIsometric == nil then self.pixelIsometric = false end
        if self.navigationCollision == nil then self.navigationCollision = false end
        if self.targetX == nil then self.targetX = 0 end
        if self.targetY == nil then self.targetY = 0 end
        self.barriers = ArrayList.new()
    end

    function Motion._jinit(self)
        Motion._init_fields(self)
        return self
    end

    function Motion.new()
        return Motion._jinit(setmetatable({}, Motion))
    end


function GDTopDownMotion:_init_fields()
    self.motions_pGDTopDownMotion = WeakHashMap.new()
    self.bounds_pGDTopDownMotion = HashMap.new()
end

function GDTopDownMotion._jinit(self)
    GDTopDownMotion._init_fields(self)
    return self
end

function GDTopDownMotion.new()
    return GDTopDownMotion._jinit(setmetatable({}, GDTopDownMotion))
end


function GDTopDownMotion:reset()
        self.motions_pGDTopDownMotion:clear()
        self.bounds_pGDTopDownMotion:clear()
end


function GDTopDownMotion:grid(layer, cellSize, offsetX, offsetY)
        local motion = self:motion(layer)
        motion.cellSize = cellSize
        motion.offsetX = offsetX
        motion.offsetY = offsetY
end


function GDTopDownMotion:usesGrid(layer)
        return self.motions_pGDTopDownMotion:containsKey(layer) and self.motions_pGDTopDownMotion:get(layer).cellSize > 0
end


function GDTopDownMotion:velocity(layer, horizontal)
        local motion = self:motion(layer)
        return (function() if horizontal then return motion.vx else return motion.vy end end)()
end


function GDTopDownMotion:angle(layer)
        return self:motion(layer).movementAngle
end


function GDTopDownMotion.stoppingCell(position, speed, deceleration, cellSize, offset)
        speed = speed + 0.0
        deceleration = deceleration + 0.0
        local distance = (function() if deceleration > 0.0 then return speed * math.abs(speed) / (2.0 * deceleration) else return 0 end end)()
        local index = (((((position - offset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) + distance) / (cellSize + 0.0)
        return (((offset + cellSize * java_int(((function() if speed < 0.0 then return math.floor(index) else return math.ceil(index) end end)()))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDTopDownMotion.arrivalVelocity(distance, limit, deceleration, dt)
        limit = limit + 0.0
        deceleration = deceleration + 0.0
        dt = dt + 0.0
        if dt <= 0.0 then
            return 0.0
        end
        local speed = (function() if deceleration > 0.0 then return java_fmin(limit, math.sqrt(2.0 * deceleration * ((((math.abs(distance)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0))) else return limit end end)()
        return require("java.lang.Math").copySign(java_fmin(speed, ((((math.abs(distance)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) / dt), distance)
end


-- throws Exception
function GDTopDownMotion:animateDirection(layer, prefix, directions, offset)
        offset = offset + 0.0
        local body = self:motion(layer)
        if directions < 1 or not (self:moving(layer)) then
            return
        end
        local degrees = math.deg(math.atan(body.vy, body.vx)) - offset
        local heading = require("java.lang.Math").floorMod((((java_round_l(degrees * (directions + 0.0) / 360.0)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), directions)
        local animation = layer.gdObject:getAnimation(require("allbinary_java").to_string(prefix) .. require("allbinary_java").to_string(heading))
        if layer.gdObject:setAnimation(animation) then
            layer:resetAnimation()
        end
end


function GDTopDownMotion:active(layer, state, behavior)
        if state:enabled(layer, behavior) then
            return true
        end
        local body = self:motion(layer)
        body.controls = 0
        body.vx = 0.0
        body.vy = 0.0
        body.remainderX = 0.0
        body.remainderY = 0.0
        body.brakingX = false
        body.brakingY = false
        body.barriers:clear()
        return false
end


function GDTopDownMotion:usePixelIsometry(layer)
        do local java_o = self:motion(layer) java_o.pixelIsometric = true end
end


function GDTopDownMotion:needsBounds()
        return self.bounds_pGDTopDownMotion:isEmpty()
end


function GDTopDownMotion:registerBounds(name, animation, originX, originY, polygons)
        originX = originX + 0.0
        originY = originY + 0.0
        local rectangles = ArrayList.new()
        for java_i_N69139, points in require("allbinary_java").each(polygons) do
            do
            if (points.n or #points) < 6 then
                goto continue_N69139
            end
            local left = points[1]
            local right = left
            local top = points[2]
            local bottom = top
            for i = 2, (points.n or #points) - 1, 2 do
                left = java_fmin(left, points[i + 1])
                right = java_fmax(right, points[i + 1])
                top = java_fmin(top, points[i + 1 + 1])
                bottom = java_fmax(bottom, points[i + 1 + 1])
            end
            if right > left and bottom > top then
                rectangles:add({jt = "I", java_int(math.floor(left - originX)), java_int(math.floor(top - originY)), java_int(math.ceil(right - originX)), java_int(math.ceil(bottom - originY))})
            end
            end
            ::continue_N69139::
        end
        self.bounds_pGDTopDownMotion:put(require("allbinary_java").to_string(name) .. "/" .. require("allbinary_java").to_string(animation), rectangles:toArray(java_new_array(nil, 0)))
end


function GDTopDownMotion:motion(layer)
        if not (self.motions_pGDTopDownMotion:containsKey(layer)) then
            self.motions_pGDTopDownMotion:put(layer, Motion.new())
        end
        return self.motions_pGDTopDownMotion:get(layer)
end


function GDTopDownMotion:movingAround(layer, center, tolerance)
        center = center + 0.0
        tolerance = tolerance + 0.0
        if not (self:moving(layer)) then
            return false
        end
        local body = self:motion(layer)
        local delta = math.deg(math.atan(body.vy, body.vx)) - center
        return math.abs(require("java.lang.Math").IEEEremainder(delta, 360.0)) <= tolerance
end


function GDTopDownMotion:moving(layer)
        local body = self.motions_pGDTopDownMotion:get(layer)
        return not rawequal(body, nil) and (not rawequal(body.vx, 0.0) or not rawequal(body.vy, 0.0))
end


function GDTopDownMotion:remappedControls(layer, state, behavior, up, left, down, right)
        if not (state:enabled(layer, behavior)) then
            return
        end
        if not ((#up == 0)) and state:held(up) then
            self:control(layer, "Up")
        end
        if not (left:isEmpty()) and state:held(left) then
            self:control(layer, "Left")
        end
        if not ((#down == 0)) and state:held(down) then
            self:control(layer, "Down")
        end
        if not (right:isEmpty()) and state:held(right) then
            self:control(layer, "Right")
        end
end


function GDTopDownMotion:control(layer, name)
        local body = self:motion(layer)
        if (string.lower(("Left")) == string.lower(name)) then
            body.controls = body.controls | (1)
        end
        if (string.lower(("Right")) == string.lower(name)) then
            body.controls = body.controls | (2)
        end
        if (string.lower(("Up")) == string.lower(name)) then
            body.controls = body.controls | (4)
        end
        if (string.lower(("Down")) == string.lower(name)) then
            body.controls = body.controls | (8)
        end
end


function GDTopDownMotion:useNavigationCollision(layer)
        do local java_o = self:motion(layer) java_o.navigationCollision = true end
end


function GDTopDownMotion:separate(layer, obstacle)
        local body = self:motion(layer)
        if not (body.barriers:contains(obstacle)) then
            body.barriers:add(obstacle)
        end
        self:pushOut(layer, obstacle, body)
end


function GDTopDownMotion:pushOut(layer, obstacle, body)
        local surfaces = obstacle.tileSurfaces
        if not rawequal(surfaces, GDGameLayer.NO_TILE_SURFACES) then
            for i = 0, (surfaces.n or #surfaces) - 1, 4 do
                self:separateRectangle(layer, body, (((obstacle:getXP() + surfaces[i + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((obstacle:getYP() + surfaces[i + 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((obstacle:getXP() + surfaces[i + 2 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((obstacle:getYP() + surfaces[i + 3 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
            return
        end
        local key = require("allbinary_java").to_string(obstacle.gdObject.name_f) .. "/" .. require("allbinary_java").to_string(obstacle.gdObject.animation)
        if self.bounds_pGDTopDownMotion:containsKey(key) then
            for java_i_N73056, rectangle in require("allbinary_java").each(self.bounds_pGDTopDownMotion:get(key)) do
                self:separateRectangle(layer, body, (((obstacle:getXP() + rectangle[1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((obstacle:getYP() + rectangle[2]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((obstacle:getXP() + rectangle[3]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((obstacle:getYP() + rectangle[4]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
        else
            self:separateRectangle(layer, body, obstacle:getXP(), obstacle:getYP(), (((obstacle:getXP() + obstacle.gdObject.width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((obstacle:getYP() + obstacle.gdObject.height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        end
end


function GDTopDownMotion:separateRectangle(layer, body, minX, minY, maxX, maxY)
        local x = layer:getXP()
        local y = layer:getYP()
        local key = require("allbinary_java").to_string(layer.gdObject.name_f) .. "/" .. require("allbinary_java").to_string(layer.gdObject.animation)
        local shapes = self.bounds_pGDTopDownMotion:get(key)
        if not rawequal(shapes, nil) then
            for java_i_N73878, shape in require("allbinary_java").each(shapes) do
                self:resolveOverlap(layer, body, (((layer:getXP() + shape[3] - minX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((maxX - layer:getXP() - shape[1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((layer:getYP() + shape[4] - minY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((maxY - layer:getYP() - shape[2]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
        else
            self:resolveOverlap(layer, body, (((x + layer.gdObject.width - minX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((maxX - x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + layer.gdObject.height - minY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((maxY - y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        end
end


function GDTopDownMotion:resolveOverlap(layer, body, left, right, top, bottom)
        local x = layer:getXP()
        local y = layer:getYP()
        if left <= 0 or right <= 0 or top <= 0 or bottom <= 0 then
            return
        end
        if math.min(left, right) < math.min(top, bottom) then
            layer:setPosition((((x + ((function() if left < right then return (((-(left)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return right end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), y, layer:getZP())
            body.vx = 0.0
            body.remainderX = 0.0
        else
            layer:setPosition(x, (((y + ((function() if top < bottom then return (((-(top)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return bottom end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), layer:getZP())
            body.vy = 0.0
            body.remainderY = 0.0
        end
        layer:updateGDObject(0)
end


function GDTopDownMotion:ignoreDefaultControls(layer, ignore)
        do local java_o = self:motion(layer) java_o.defaultControls = (function() if ignore then return 0 else return 1 end end)() end
end


function GDTopDownMotion:setting(layer, speed, initial)
        initial = initial + 0.0
        local motion = self:motion(layer)
        local setting = (function() if speed then return motion.speedSetting else return motion.decelerationSetting end end)()
        return (function() if setting < 0.0 then return initial else return setting end end)()
end


function GDTopDownMotion:configure(layer, speed, value)
        value = value + 0.0
        if speed then
            do local java_o = self:motion(layer) java_o.speedSetting = java_fmax(0, value) end
        else
            do local java_o = self:motion(layer) java_o.decelerationSetting = java_fmax(0, value) end
        end
end


-- throws Exception
function GDTopDownMotion:step(layer, state, elapsed, initialControls, diagonals, defaultSpeed, acceleration, defaultDeceleration, rotate, turnRate, offset, movementOffset)
        defaultSpeed = defaultSpeed + 0.0
        acceleration = acceleration + 0.0
        defaultDeceleration = defaultDeceleration + 0.0
        turnRate = turnRate + 0.0
        offset = offset + 0.0
        movementOffset = movementOffset + 0.0
        local body = self:motion(layer)
        local speed = (function() if body.speedSetting < 0.0 then return defaultSpeed else return body.speedSetting end end)()
        local defaults = (function() if body.defaultControls < 0 then return initialControls else return rawequal(body.defaultControls, 1) end end)()
        local deceleration = (function() if body.decelerationSetting < 0.0 then return defaultDeceleration else return body.decelerationSetting end end)()
        local dt = (math.max(0, elapsed) + 0.0) * 0.001
        local keys = body.controls
        body.controls = 0
        local x = ((function() if not rawequal((keys & 2), 0) or defaults and state:held("Right") then return 1 else return 0 end end)()) - ((function() if not rawequal((keys & 1), 0) or defaults and state:held("Left") then return 1 else return 0 end end)())
        local y = (function() if not (diagonals) and not rawequal(x, 0) then return 0 else return ((function() if not rawequal((keys & 8), 0) or defaults and state:held("Down") then return 1 else return 0 end end)()) - ((function() if not rawequal((keys & 4), 0) or defaults and state:held("Up") then return 1 else return 0 end end)()) end end)()
        local grid = body.cellSize > 0 and rawequal(movementOffset, 0.0)
        local brakeX = grid and rawequal(x, 0) and math.abs(body.vx) > 0.00001
        local brakeY = grid and rawequal(y, 0) and math.abs(body.vy) > 0.00001
        if brakeX and not (body.brakingX) then
            body.targetX = GDTopDownMotion.stoppingCell(layer:getXP(), body.vx, deceleration, body.cellSize, body.offsetX)
        end
        if brakeY and not (body.brakingY) then
            body.targetY = GDTopDownMotion.stoppingCell(layer:getYP(), body.vy, deceleration, body.cellSize, body.offsetY)
        end
        body.brakingX = brakeX
        body.brakingY = brakeY
        local active = not rawequal(x, 0) or not rawequal(y, 0)
        local heading = math.atan(y, x) + math.rad(movementOffset)
        local goalX = (function() if active then return speed * math.cos(heading) else return 0 end end)()
        local goalY = (function() if active then return speed * math.sin(heading) else return 0 end end)()
        local difference = require("java.lang.Math").hypot(goalX - body.vx, goalY - body.vy)
        local limit = dt * ((function() if active then return acceleration else return deceleration end end)())
        if difference <= limit then
            body.vx = goalX
            body.vy = goalY
        else
            body.vx = body.vx + ((goalX - body.vx) * limit / difference)
            body.vy = body.vy + ((goalY - body.vy) * limit / difference)
        end
        if brakeX then
            body.vx = GDTopDownMotion.arrivalVelocity((((body.targetX - layer:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), speed, deceleration, dt)
            if not (diagonals) then
                body.vy = 0.0
            end
        end
        if brakeY then
            body.vy = GDTopDownMotion.arrivalVelocity((((body.targetY - layer:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), speed, deceleration, dt)
            if not (diagonals) then
                body.vx = 0.0
            end
        end
        if not (self:moving(layer)) then
            body.barriers:clear()
            return
        end
        body.movementAngle = math.deg(math.atan(body.vy, body.vx))
        if body.pixelIsometric then
            local projected = math.sqrt(0.5) * dt
            body.remainderX = body.remainderX + ((body.vx - body.vy) * projected)
            body.remainderY = body.remainderY + ((body.vx + body.vy) * projected * 0.5)
        else
            body.remainderX = body.remainderX + (body.vx * dt)
            body.remainderY = body.remainderY + (body.vy * dt)
        end
        local dx = java_int(body.remainderX)
        local dy = java_int(body.remainderY)
        body.remainderX = body.remainderX - (dx)
        body.remainderY = body.remainderY - (dy)
        if rotate then
            local diff = require("java.lang.Math").IEEEremainder(math.deg(math.atan(body.vy, body.vx)) + offset - (layer.gdObject:Angle() + 0.0), 360)
            body.remainderAngle = body.remainderAngle + (java_fmax(-(turnRate) * dt, java_fmin(diff, turnRate * dt)))
            local change = java_int(body.remainderAngle)
            body.remainderAngle = body.remainderAngle - (change)
            if not rawequal(change, 0) then
                layer.gdObject:setAngle(((((layer.gdObject:Angle() + change)) + 0x8000 & 0xFFFF) - 0x8000), layer)
            end
        end
        if brakeX and rawequal((((layer:getXP() + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), body.targetX) then
            body.vx = 0.0
            body.remainderX = 0.0
        end
        if brakeY and rawequal((((layer:getYP() + dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), body.targetY) then
            body.vy = 0.0
            body.remainderY = 0.0
        end
        local nextX = (((layer:getXP() + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local nextY = (((layer:getYP() + dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if body.navigationCollision and not (state.navigation:traversable(nextX, nextY)) then
            if state.navigation:traversable(nextX, layer:getYP()) then
                nextY = layer:getYP()
            elseif state.navigation:traversable(layer:getXP(), nextY) then
                nextX = layer:getXP()
            else
                nextX = layer:getXP()
                nextY = layer:getYP()
            end
        end
        body.navigationCollision = false
        layer:setPosition(nextX, nextY, layer:getZP())
        layer:updateGDObject(elapsed)
        for java_i_N80552, barrier in require("allbinary_java").each(body.barriers) do
            if not (barrier:isDestroyed()) then
                self:pushOut(layer, barrier, body)
            end
        end
        body.barriers:clear()
end

return GDTopDownMotion

