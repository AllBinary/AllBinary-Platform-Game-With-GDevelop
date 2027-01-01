-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPlatformMotion = {}
package.loaded["org.allbinary.game.canvas.GDPlatformMotion"] = GDPlatformMotion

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
local WeakHashMap = java_lazy("java.util.WeakHashMap")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDMutableGrid = java_lazy("org.allbinary.game.layer.GDMutableGrid")
local GDPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawing")
local GDMarchingField = java_lazy("org.allbinary.game.layer.GDMarchingField")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local GDPlatformerTrajectory = java_lazy("org.allbinary.game.canvas.GDPlatformerTrajectory")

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

-- Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
-- class table GDPlatformMotion is declared before the requires
GDPlatformMotion.__index = GDPlatformMotion
GDPlatformMotion.className = "GDPlatformMotion"
GDPlatformMotion.javaClassName = "org.allbinary.game.canvas.GDPlatformMotion"
local Body = {}
    Body.__index = Body
    Body.className = "Body"
    Body.javaClassName = "org.allbinary.game.canvas.GDPlatformMotion$Body"
    GDPlatformMotion.Body = Body

    function Body:_init_fields()
        self.controls_pBody = java_new_array(nil, 0)
        if self.vx == nil then self.vx = 0.0 end
        if self.vy == nil then self.vy = 0.0 end
        if self.remainderX == nil then self.remainderX = 0.0 end
        if self.remainderY == nil then self.remainderY = 0.0 end
        if self.grounded_f == nil then self.grounded_f = false end
        if self.footOrigin == nil then self.footOrigin = false end
        self.graceMillis = -(1)
        if self.remainingMillis == nil then self.remainingMillis = 0 end
        self.initialStep = true
        if self.paused == nil then self.paused = false end
        self.canJump_f = true
        if self.jump == nil then self.jump = false end
        if self.jumpHeld == nil then self.jumpHeld = false end
        if self.touchJumpHeld == nil then self.touchJumpHeld = false end
        if self.jumpSpeed_f == nil then self.jumpSpeed_f = 0.0 end
        if self.customJumpSpeed == nil then self.customJumpSpeed = false end
        if self.evaluator == nil then self.evaluator = false end
        if self.customSustain == nil then self.customSustain = false end
        self.gravity_f = 1000.0
        self.maxFall_f = 700.0
        if self.customGravity == nil then self.customGravity = false end
        if self.customMaxFall == nil then self.customMaxFall = false end
        if self.flightTime == nil then self.flightTime = 0.0 end
        if self.flightSpeed == nil then self.flightSpeed = 0.0 end
        if self.flightSustain == nil then self.flightSustain = 0.0 end
        if self.sustainLeft == nil then self.sustainLeft = 0.0 end
        if self.sustainDuration == nil then self.sustainDuration = 0.0 end
        if self.diving == nil then self.diving = false end
        if self.requestDive == nil then self.requestDive = false end
        if self.dashHeld == nil then self.dashHeld = false end
        if self.dashing == nil then self.dashing = false end
        self.dashReady = true
        self.facing = 1
        if self.dashTime == nil then self.dashTime = 0.0 end
        if self.dashInitial == nil then self.dashInitial = 0.0 end
        if self.dashAcceleration == nil then self.dashAcceleration = 0.0 end
        if self.dashMax == nil then self.dashMax = 0.0 end
        if self.dashGravity == nil then self.dashGravity = 0.0 end
        if self.minDuration == nil then self.minDuration = 0.0 end
        if self.maxDuration == nil then self.maxDuration = 0.0 end
        if self.diveSpeed == nil then self.diveSpeed = 0.0 end
        if self.diveGravity == nil then self.diveGravity = 0.0 end
        if self.diveLimit == nil then self.diveLimit = 0.0 end
        if self.move == nil then self.move = 0 end
        self.speedLimit = (-(1) + 0.0)
        if self.maxSpeed == nil then self.maxSpeed = 0.0 end
        if self.ignoreControls_f == nil then self.ignoreControls_f = false end
        if self.jumpThrough_f == nil then self.jumpThrough_f = false end
        if self.climbing == nil then self.climbing = false end
        if self.grabLadder == nil then self.grabLadder = false end
        if self.climb == nil then self.climb = 0 end
    end

    function Body._jinit(self)
        Body._init_fields(self)
        return self
    end

    function Body.new()
        return Body._jinit(setmetatable({}, Body))
    end


function GDPlatformMotion:_init_fields()
    self.bodies_pGDPlatformMotion = WeakHashMap.new()
    self.bounds_pGDPlatformMotion = IdentityHashMap.new()
    self.surfaces_pGDPlatformMotion = ArrayList.new()
    self.ladders_pGDPlatformMotion = ArrayList.new()
end

function GDPlatformMotion._jinit(self)
    GDPlatformMotion._init_fields(self)
    return self
end

function GDPlatformMotion.new()
    return GDPlatformMotion._jinit(setmetatable({}, GDPlatformMotion))
end


function GDPlatformMotion:body(layer)
        if not (self.bodies_pGDPlatformMotion:containsKey(layer)) then
            self.bodies_pGDPlatformMotion:put(layer, Body.new())
        end
        return self.bodies_pGDPlatformMotion:get(layer)
end


function GDPlatformMotion:reset()
        self.surfaces_pGDPlatformMotion:clear()
        self.ladders_pGDPlatformMotion:clear()
        self.bodies_pGDPlatformMotion:clear()
        self.bounds_pGDPlatformMotion:clear()
end


function GDPlatformMotion:beginFrame()
        self.surfaces_pGDPlatformMotion:clear()
        self.ladders_pGDPlatformMotion:clear()
end


function GDPlatformMotion:addLadders_j1(platforms)
        self.ladders_pGDPlatformMotion:add(platforms)
end


function GDPlatformMotion:addLadders_j2(platforms, rectangles)
        self:addLadders(platforms)
        self.bounds_pGDPlatformMotion:put(platforms, rectangles)
end
function GDPlatformMotion:addLadders(...)
    local count = select("#", ...)
    if count == 1 then return self:addLadders_j1(...) end
    if count == 2 then return self:addLadders_j2(...) end
    error("No method addLadders takes " .. count .. " arguments")
end
GDPlatformMotion.addLadders__jdispatcher = GDPlatformMotion.addLadders


-- throws Exception
function GDPlatformMotion:addJumpThroughTiles(platforms, rectangles)
        self:addSurfaces(platforms, rectangles)
        for i = 0, platforms:size() - 1 do
            self:jumpThrough(platforms:get(i), true)
        end
end


function GDPlatformMotion:onLadder(layer)
        return self:body(layer).climbing
end


-- throws Exception
function GDPlatformMotion:nearLadder(layer)
        local mid = (((layer:getXP() + java_idiv(layer.gdObject.width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        for java_i_N68227, list in require("allbinary_java").each(self.ladders_pGDPlatformMotion) do
            for i = 0, list:size() - 1 do
                do
                local ladder = list:get(i)
                if ladder:isDestroyed() then
                    goto continue_N68235
                end
                if self.bounds_pGDPlatformMotion:containsKey(list) then
                    local rectangles = self.bounds_pGDPlatformMotion:get(list)
                    for r = 0, (rectangles.n or #rectangles) - 1, 4 do
                        local left = (((ladder:getXP() + rectangles[r + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        local top = (((ladder:getYP() + rectangles[r + 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        if mid >= left and mid < (((left + rectangles[r + 2 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and layer:getY2() > top and layer:getYP() < (((top + rectangles[r + 3 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
                            return true
                        end
                    end
                    goto continue_N68235
                end
                if mid >= ladder:getXP() and mid < ladder:getX2() and layer:getY2() > ladder:getYP() and layer:getYP() < ladder:getY2() then
                    return true
                end
                end
                ::continue_N68235::
            end
        end
        return false
end


function GDPlatformMotion:addSurfaces_j1(platforms)
        self.surfaces_pGDPlatformMotion:add(platforms)
end


function GDPlatformMotion:contains(target, x, y)
        for java_i_N69336, list in require("allbinary_java").each(self.bounds_pGDPlatformMotion:keySet()) do
            do
            if not (list:contains(target)) then
                goto continue_N69336
            end
            local rectangles = self.bounds_pGDPlatformMotion:get(list)
            for r = 0, (rectangles.n or #rectangles) - 1, 4 do
                local left = (((target:getXP() + rectangles[r + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local top = (((target:getYP() + rectangles[r + 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                if x >= left and x < (((left + rectangles[r + 2 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and y >= top and y < (((top + rectangles[r + 3 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
                    return true
                end
            end
            return false
            end
            ::continue_N69336::
        end
        return x >= target:getXP() and x < target:getX2() and y >= target:getYP() and y < target:getY2()
end


function GDPlatformMotion:addSurfaces_j2(platforms, rectangles)
        self:addSurfaces(platforms)
        self.bounds_pGDPlatformMotion:put(platforms, rectangles)
end
function GDPlatformMotion:addSurfaces(...)
    local count = select("#", ...)
    if count == 1 then return self:addSurfaces_j1(...) end
    if count == 2 then return self:addSurfaces_j2(...) end
    error("No method addSurfaces takes " .. count .. " arguments")
end
GDPlatformMotion.addSurfaces__jdispatcher = GDPlatformMotion.addSurfaces


function GDPlatformMotion:falling(layer)
        return self:body(layer).vy > 0.0
end


function GDPlatformMotion:grounded(layer)
        return self:body(layer).grounded_f
end


function GDPlatformMotion:markFootOrigin(layer)
        do local java_o = self:body(layer) java_o.footOrigin = true end
end


function GDPlatformMotion:canJump(layer)
        local body = self:body(layer)
        return not (body.paused) and (body.canJump_f or body.remainingMillis > 0)
end


function GDPlatformMotion:allowJump(layer)
        do local java_o = self:body(layer) java_o.canJump_f = true end
end


function GDPlatformMotion:jumpSpeed_j1(layer)
        return self:body(layer).jumpSpeed_f
end


-- throws Exception
function GDPlatformMotion:configureEvaluator(characters, gravity, maxFall, maxSpeed, sustain, height)
        gravity = gravity + 0.0
        maxFall = maxFall + 0.0
        maxSpeed = maxSpeed + 0.0
        sustain = sustain + 0.0
        height = height + 0.0
        for index = 0, characters:size() - 1 do
            do
            local layer = characters:get(index)
            local body = self:body(layer)
            if body.evaluator then
                goto continue_N70918
            end
            body.evaluator = true
            body.gravity_f = gravity
            body.maxFall_f = maxFall
            body.maxSpeed = maxSpeed
            self:setJumpSustain(layer, sustain)
            self:jumpHeight(layer, height)
            end
            ::continue_N70918::
        end
end


function GDPlatformMotion:gravity_j1(layer)
        return self:body(layer).gravity_f
end


function GDPlatformMotion:maxFall_j1(layer)
        return self:body(layer).maxFall_f
end


function GDPlatformMotion:sustain_j1(layer)
        return self:body(layer).sustainDuration
end


function GDPlatformMotion:gravity_j2(layer, value)
        value = value + 0.0
        local body = self:body(layer)
        body.gravity_f = java_fmax(0, value)
        body.customGravity = true
end
function GDPlatformMotion:gravity(...)
    local count = select("#", ...)
    if count == 1 then return self:gravity_j1(...) end
    if count == 2 then return self:gravity_j2(...) end
    error("No method gravity takes " .. count .. " arguments")
end
GDPlatformMotion.gravity__jdispatcher = GDPlatformMotion.gravity


function GDPlatformMotion:maxFall_j2(layer, value)
        value = value + 0.0
        local body = self:body(layer)
        body.maxFall_f = java_fmax(0, value)
        body.customMaxFall = true
end
function GDPlatformMotion:maxFall(...)
    local count = select("#", ...)
    if count == 1 then return self:maxFall_j1(...) end
    if count == 2 then return self:maxFall_j2(...) end
    error("No method maxFall takes " .. count .. " arguments")
end
GDPlatformMotion.maxFall__jdispatcher = GDPlatformMotion.maxFall


function GDPlatformMotion:sustain_j2(layer, value)
        value = value + 0.0
        local body = self:body(layer)
        body.sustainDuration = java_fmax(0, value)
        body.customSustain = true
end
function GDPlatformMotion:sustain(...)
    local count = select("#", ...)
    if count == 1 then return self:sustain_j1(...) end
    if count == 2 then return self:sustain_j2(...) end
    error("No method sustain takes " .. count .. " arguments")
end
GDPlatformMotion.sustain__jdispatcher = GDPlatformMotion.sustain


function GDPlatformMotion:jumpHeight(layer, height)
        height = height + 0.0
        local body = self:body(layer)
        self:jumpSpeed(layer, GDPlatformerTrajectory.speedForHeight(height, body.sustainDuration, body.gravity_f, body.maxFall_f))
end


function GDPlatformMotion:drawJump(layer, painter)
        local body = self:body(layer)
        local frequency = 30
        local samples = 3 * frequency
        local x = java_typed_array("I", java_new_array(0, samples))
        local held = java_typed_array("I", java_new_array(0, samples))
        local released = java_typed_array("I", java_new_array(0, samples))
        local speed = self:maximumSpeed(layer)
        for index = 0, samples - 1 do
            local time = (index + 0.0) / (frequency + 0.0)
            x[index + 1] = (((java_round_l(speed * time)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            held[index + 1] = (((java_round_l(GDPlatformerTrajectory.jumpY(time, body.sustainDuration, body.jumpSpeed_f, body.gravity_f, body.maxFall_f))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            released[index + 1] = (((java_round_l(GDPlatformerTrajectory.jumpY(time, 0, body.jumpSpeed_f, body.gravity_f, body.maxFall_f))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        painter:drawBand(x, held, released)
end


function GDPlatformMotion:evaluateJump(layer, property, value, sustain)
        value = value + 0.0
        sustain = sustain + 0.0
        local body = self:body(layer)
        local speed = body.jumpSpeed_f
        if (property == "JumpY") then
            return GDPlatformerTrajectory.jumpY(value, sustain, speed, body.gravity_f, body.maxFall_f)
        end
        if (property == "JumpPeakTime") or (property == "JumpPeakY") then
            local peak = GDPlatformerTrajectory.peakTime(sustain, speed, body.gravity_f, body.maxFall_f)
            return (function() if (property == "JumpPeakTime") then return peak else return GDPlatformerTrajectory.jumpY(peak, sustain, speed, body.gravity_f, body.maxFall_f) end end)()
        end
        return GDPlatformerTrajectory.crossingTime(value, (property == "JumpDownTime"), sustain, speed, body.gravity_f, body.maxFall_f)
end


function GDPlatformMotion:jumpSpeed_j2(layer, value)
        value = value + 0.0
        local body = self:body(layer)
        body.jumpSpeed_f = java_fmax(0, value)
        body.customJumpSpeed = true
end
function GDPlatformMotion:jumpSpeed(...)
    local count = select("#", ...)
    if count == 1 then return self:jumpSpeed_j1(...) end
    if count == 2 then return self:jumpSpeed_j2(...) end
    error("No method jumpSpeed takes " .. count .. " arguments")
end
GDPlatformMotion.jumpSpeed__jdispatcher = GDPlatformMotion.jumpSpeed


function GDPlatformMotion:coyoteTime(layer, seconds)
        seconds = seconds + 0.0
        local body = self:body(layer)
        if body.initialStep then
            body.canJump_f = false
        end
        body.graceMillis = math.max(0, java_round_l(seconds * 1000.0))
end


function GDPlatformMotion:canCoyoteJump(layer)
        return self:body(layer).remainingMillis > 0
end


function GDPlatformMotion:jumping(layer)
        return not (self:onLadder(layer)) and self:body(layer).vy < 0.0
end


function GDPlatformMotion:hasBodies()
        return not (self.bodies_pGDPlatformMotion:isEmpty())
end


function GDPlatformMotion:usesLayerBounds(layer)
        return self.bodies_pGDPlatformMotion:containsKey(layer) and self:body(layer).maxSpeed > 0.0
end


function GDPlatformMotion:horizontalSpeed(layer)
        return self:body(layer).vx
end


function GDPlatformMotion:moving(layer)
        local body = self:body(layer)
        return not rawequal(body.vx, 0.0) or not rawequal(body.vy, 0.0) or not rawequal(body.move, 0)
end


function GDPlatformMotion:movingEvenALittle(layer)
        local body = self:body(layer)
        return not rawequal(body.vx, 0.0) or not rawequal(body.vy, 0.0)
end


function GDPlatformMotion:setMaximumSpeed(layer, value)
        value = value + 0.0
        do local java_o = self:body(layer) java_o.speedLimit = java_fmax(0, value) end
end


function GDPlatformMotion:maximumSpeed(layer)
        local body = self:body(layer)
        return (function() if body.speedLimit >= 0.0 then return body.speedLimit else return body.maxSpeed end end)()
end


function GDPlatformMotion:ignoreControls(layer, ignore)
        do local java_o = self:body(layer) java_o.ignoreControls_f = ignore end
end


function GDPlatformMotion:jumpThrough(layer, jumpThrough)
        do local java_o = self:body(layer) java_o.jumpThrough_f = jumpThrough end
end


function GDPlatformMotion:active(layer, active)
        do local java_o = self:body(layer) java_o.paused = not (active) end
end


function GDPlatformMotion:configureDive(layer, speed, gravity, limit)
        speed = speed + 0.0
        gravity = gravity + 0.0
        limit = limit + 0.0
        local body = self:body(layer)
        body.diveSpeed = speed
        body.diveGravity = gravity
        body.diveLimit = limit
end


function GDPlatformMotion:configureDash(layer, initial, acceleration, maximum, gravity, minimumTime, maximumTime)
        initial = initial + 0.0
        acceleration = acceleration + 0.0
        maximum = maximum + 0.0
        gravity = gravity + 0.0
        minimumTime = minimumTime + 0.0
        maximumTime = maximumTime + 0.0
        local body = self:body(layer)
        body.dashInitial = initial
        body.dashAcceleration = acceleration
        body.dashMax = maximum
        body.dashGravity = gravity
        body.minDuration = minimumTime
        body.maxDuration = maximumTime
end


function GDPlatformMotion:dash(layer)
        do local java_o = self:body(layer) java_o.dashHeld = true end
end


function GDPlatformMotion:dive(layer)
        local body = self:body(layer)
        if not (body.paused) and not (body.grounded_f) and not (body.diving) and not rawequal(body.vy, 0.0) then
            body.requestDive = true
        end
end


function GDPlatformMotion:setJumpSustain(layer, seconds)
        seconds = seconds + 0.0
        local body = self:body(layer)
        if not (body.customSustain) then
            body.sustainDuration = java_fmax(0, seconds)
        end
end


function GDPlatformMotion:mapControls(layer, up, left, down, right, jump)
        do local java_o = self:body(layer) java_o.controls_pBody = {up, left, down, right, jump} end
end


function GDPlatformMotion:remappedControls(layer, state, defaults)
        local body = self:body(layer)
        if rawequal((body.controls_pBody.n or #body.controls_pBody), 0) then
            if defaults then
                self:defaultControls(layer, state)
            end
            return
        end
        if body.ignoreControls_f or body.paused then
            return
        end
        if state:held(body.controls_pBody[1]) then
            self:control(layer, "Up")
        end
        if state:held(body.controls_pBody[2]) then
            self:control(layer, "Left")
        end
        if state:held(body.controls_pBody[3]) then
            self:control(layer, "Down")
        end
        if state:held(body.controls_pBody[4]) then
            self:control(layer, "Right")
        end
        body.jumpHeld = state:held(body.controls_pBody[5])
        if state:justPressed(body.controls_pBody[5]) then
            self:control(layer, "Jump")
        end
end


function GDPlatformMotion:defaultControls(layer, state)
        local body = self:body(layer)
        if body.ignoreControls_f or body.paused then
            return
        end
        if not (self.ladders_pGDPlatformMotion:isEmpty()) then
            if state:held("Up") then
                self:control(layer, "Up")
            end
            if state:held("Down") then
                self:control(layer, "Down")
            end
        end
        if state:held("Left") then
            self:control(layer, "Left")
        end
        if state:held("Right") then
            self:control(layer, "Right")
        end
        body.jumpHeld = state:held("Space") or state:held("Up") or state:held("LShift")
        if state:justPressed("Space") or state:justPressed("Up") or state:justPressed("LShift") then
            self:control(layer, "Jump")
        end
end


function GDPlatformMotion:touchControls(layer, state, mapper, sticks, buttons)
        local body = self:body(layer)
        if body.paused or not (state:enabled(layer, mapper)) then
            body.touchJumpHeld = false
            return
        end
        for i = 0, sticks:size() - 1 do
            do
            local stick = sticks:get(i)
            if state:joystick(stick, false) <= 0.2 then
                goto continue_N79366
            end
            local direction = state:joystick(stick, true)
            local angle = math.abs(direction)
            if angle < 67.5 then
                self:control(layer, "Right")
            end
            if angle > 112.5 then
                self:control(layer, "Left")
            end
            if not (self.ladders_pGDPlatformMotion:isEmpty()) and angle > 22.5 and angle < 157.5 then
                self:control(layer, (function() if direction < 0.0 then return "Up" else return "Down" end end)())
            end
            break
            end
            ::continue_N79366::
        end
        local pressed = state:pressingAny(buttons)
        if pressed and not (body.touchJumpHeld) then
            self:control(layer, "Jump")
        end
        body.touchJumpHeld = pressed
        body.jumpHeld = (function(a, b) return a or b end)(body.jumpHeld, (pressed))
end


function GDPlatformMotion:control(layer, command)
        local body = self:body(layer)
        if (string.lower(("Jump")) == string.lower(command)) then
            body.jump = true
            body.jumpHeld = true
        end
        if (string.lower(("Ladder")) == string.lower(command)) then
            body.grabLadder = true
        end
        if (string.lower(("Up")) == string.lower(command)) then
            body.climb = -(1)
        end
        if (string.lower(("Down")) == string.lower(command)) then
            body.climb = 1
        end
        if (string.lower(("Right")) == string.lower(command)) then
            body.move = (((body.move + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        if (string.lower(("Left")) == string.lower(command)) then
            body.move = (((body.move - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
end


-- throws Exception
function GDPlatformMotion:step(layer, elapsed, gravity, maxFall, jump, maxSpeed, acceleration, deceleration)
        gravity = gravity + 0.0
        maxFall = maxFall + 0.0
        jump = jump + 0.0
        maxSpeed = maxSpeed + 0.0
        acceleration = acceleration + 0.0
        deceleration = deceleration + 0.0
        if elapsed <= 0 or layer:isDestroyed() then
            return
        end
        local body = self:body(layer)
        if not (body.customJumpSpeed) then
            body.jumpSpeed_f = jump
        end
        if not (body.customGravity) then
            body.gravity_f = gravity
        end
        if not (body.customMaxFall) then
            body.maxFall_f = maxFall
        end
        if body.paused then
            return
        end
        body.maxSpeed = maxSpeed
        local limit = self:maximumSpeed(layer)
        local seconds = (math.min(elapsed, 100) + 0.0) / 1000.0
        if body.remainingMillis > 0 then
            body.remainingMillis = math.max(0, body.remainingMillis - elapsed)
        end
        local ladder = (not (self.ladders_pGDPlatformMotion:isEmpty()) and (body.climbing or body.grabLadder or not rawequal(body.climb, 0))) and self:nearLadder(layer)
        body.climbing = ladder and (not (body.jump) or not rawequal(body.climb, 0))
        body.grabLadder = false
        if body.climbing then
            body.jump = false
            body.canJump_f = true
            body.sustainLeft = 0.0
        end
        local takingOff = (body.canJump_f or body.remainingMillis > 0) and body.jump
        if takingOff then
            body.remainingMillis = 0
            body.vy = -(body.jumpSpeed_f)
            if body.evaluator then
                body.flightTime = 0.0
                body.flightSpeed = body.jumpSpeed_f
                body.flightSustain = body.sustainDuration
            end
            body.sustainLeft = body.sustainDuration
            body.canJump_f = false
        end
        body.jump = false
        if not (body.dashing) and not rawequal(body.move, 0) then
            body.facing = (function() if body.move < 0 then return -(1) else return 1 end end)()
        end
        if body.dashHeld and body.dashReady and body.maxDuration > 0.0 then
            body.dashReady = false
            body.dashing = true
            body.dashTime = 0.0
            body.vx = (body.facing + 0.0) * body.dashInitial
            body.vy = 0.0
            body.remainderY = 0.0
        end
        if body.dashing and (body.requestDive or body.dashTime >= body.maxDuration or (not (body.dashHeld) and body.dashTime >= body.minDuration)) then
            body.dashing = false
        end
        if not (body.dashHeld) and body.grounded_f and not (body.dashing) then
            body.dashReady = true
        end
        body.dashHeld = false
        if body.dashing then
            body.dashTime = body.dashTime + (seconds)
            body.vx = (body.facing + 0.0) * java_fmin(body.dashMax, math.abs(body.vx) + body.dashAcceleration * seconds)
        elseif not rawequal(body.move, 0) then
            body.vx = java_fmax(-(limit), java_fmin(limit, body.vx + require("java.lang.Math").signum(body.move) * acceleration * seconds))
        else
            body.vx = require("java.lang.Math").signum(body.vx) * java_fmax(0, math.abs(body.vx) - deceleration * seconds)
        end
        body.move = 0
        if body.requestDive and body.diveLimit > 0.0 then
            body.diving = true
            body.remainingMillis = 0
            body.canJump_f = false
            body.vy = body.diveSpeed
            body.remainderY = 0.0
        end
        body.requestDive = false
        if not (body.jumpHeld) and body.evaluator then
            body.flightSustain = java_fmin(body.flightTime, body.flightSustain)
        end
        if not (body.jumpHeld) or body.vy >= 0.0 or body.dashing or body.diving then
            body.sustainLeft = 0.0
        end
        body.jumpHeld = false
        local sustained = java_fmin(seconds, body.sustainLeft)
        body.sustainLeft = body.sustainLeft - (sustained)
        body.remainderX = body.remainderX + (body.vx * seconds)
        if body.evaluator and body.flightSpeed > 0.0 and not (body.diving) and not (body.dashing) and not (body.climbing) then
            local before = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity_f, body.maxFall_f)
            body.flightTime = body.flightTime + (seconds)
            local after = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity_f, body.maxFall_f)
            body.vy = (after - before) / seconds
            body.remainderY = body.remainderY + (after - before)
        else
            body.flightSpeed = 0.0
            body.vy = (function() if body.diving then return java_fmin(body.diveLimit, body.vy + body.diveGravity * seconds) else return java_fmin(body.maxFall_f, body.vy + ((function() if body.dashing then return body.dashGravity else return body.gravity_f end end)()) * (seconds - sustained)) end end)()
            if body.climbing then
                body.vy = (body.climb + 0.0) * limit
            end
            body.remainderY = body.remainderY + (body.vy * seconds)
        end
        body.climb = 0
        local dx = java_int(body.remainderX)
        local dy = java_int(body.remainderY)
        body.remainderX = body.remainderX - (dx)
        body.remainderY = body.remainderY - (dy)
        local x = (((layer:getXP() + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local y = (((layer:getYP() + dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local height = (((layer:getY2() - layer:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local wasGrounded = body.grounded_f
        body.grounded_f = false
        for java_i_N85726, platforms in require("allbinary_java").each(self.surfaces_pGDPlatformMotion) do
            local fixed = self.bounds_pGDPlatformMotion:getOrDefault(platforms, GDPlatformMotion.WHOLE_OBJECT)
            for i = 0, platforms:size() - 1 do
                do
                local platform = platforms:get(i)
                if rawequal(platform, layer) or platform:isDestroyed() then
                    goto continue_N85815
                end
                local field = not rawequal(platform.field, GDMarchingField.EMPTY)
                local grid = not rawequal(platform.grid, GDMutableGrid.EMPTY)
                local rectangles = (function() if field then return platform.field:hitboxes() else return (function() if grid then return platform.grid.bounds else return fixed end end)() end end)()
                local whole = rawequal((rectangles.n or #rectangles), 0)
                if (field or grid) and whole then
                    goto continue_N85815
                end
                for r = 0, math.max(4, (rectangles.n or #rectangles)) - 1, 4 do
                    do
                    local left = (((((function() if field then return 0 else return platform:getXP() end end)()) + ((function() if whole then return 0 else return rectangles[r + 1] end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    local right = (function() if whole then return platform:getX2() else return (((left + rectangles[r + 2 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
                    if x >= right or (((layer:getX2() + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) <= left then
                        goto continue_N86308
                    end
                    local top = (((((function() if field then return 0 else return platform:getYP() end end)()) + ((function() if whole then return 0 else return rectangles[r + 1 + 1] end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    local bottom = (function() if whole then return platform:getY2() else return (((top + rectangles[r + 3 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
                    local footAtTop = body.initialStep and body.footOrigin and rawequal(layer:getYP(), top)
                    local startsOnFloor = (body.initialStep or grid) and not (self:body(platform).jumpThrough_f) and (footAtTop or (((layer:getYP() + java_idiv(height, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) <= top) and layer:getY2() > top
                    if body.vy >= 0.0 and (layer:getY2() <= top or startsOnFloor) and (((y + height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= top then
                        y = (((top - height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        body.flightSpeed = 0.0
                        body.grounded_f = true
                        body.diving = false
                        body.canJump_f = true
                        body.vy = 0.0
                        body.remainderY = 0.0
                    elseif not (self:body(platform).jumpThrough_f) and body.vy < 0.0 and layer:getYP() >= bottom and y <= bottom then
                        y = bottom
                        body.flightSpeed = 0.0
                        body.vy = 0.0
                        body.remainderY = 0.0
                    end
                    end
                    ::continue_N86308::
                end
                end
                ::continue_N85815::
            end
        end
        if body.grounded_f then
            body.remainingMillis = 0
        elseif wasGrounded and not (takingOff) and body.graceMillis >= 0 then
            body.canJump_f = false
            body.remainingMillis = body.graceMillis
        end
        body.initialStep = false
        layer:setPosition(x, y, layer:getZP())
        layer:updateGDObject(elapsed)
end

GDPlatformMotion.WHOLE_OBJECT = java_typed_array("I", java_new_array(0, 0))

return GDPlatformMotion

