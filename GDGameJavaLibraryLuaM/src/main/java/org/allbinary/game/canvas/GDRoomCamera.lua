-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDRoomCamera = {}
package.loaded["org.allbinary.game.canvas.GDRoomCamera"] = GDRoomCamera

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
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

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

-- State for the RoomBasedCameraMovement extension in one scene. 
-- class table GDRoomCamera is declared before the requires
GDRoomCamera.__index = GDRoomCamera
GDRoomCamera.className = "GDRoomCamera"
GDRoomCamera.javaClassName = "org.allbinary.game.canvas.GDRoomCamera"

function GDRoomCamera:_init_fields()
    self.active_pGDRoomCamera = ArrayList.new()
    if self.centerX_pGDRoomCamera == nil then self.centerX_pGDRoomCamera = 0.0 end
    if self.centerY_pGDRoomCamera == nil then self.centerY_pGDRoomCamera = 0.0 end
    if self.changed == nil then self.changed = false end
    if self.moving == nil then self.moving = false end
    if self.zooming == nil then self.zooming = false end
end

function GDRoomCamera._jinit(self)
    GDRoomCamera._init_fields(self)
    return self
end

function GDRoomCamera.new()
    return GDRoomCamera._jinit(setmetatable({}, GDRoomCamera))
end


function GDRoomCamera:reset()
        self.active_pGDRoomCamera:clear()
        self.changed = false
        self.moving = false
        self.zooming = false
end


function GDRoomCamera.target(position, start, size, view, margin)
        position = position + 0.0
        margin = margin + 0.0
        if (size + 0.0) + 2.0 * margin <= (view + 0.0) then
            return (start + 0.0) + (size + 0.0) * 0.5
        end
        return java_fmax((start + 0.0) - margin + (view + 0.0) * 0.5, java_fmin(position, ((((start + size) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) + margin - (view + 0.0) * 0.5))
end


-- throws Exception
function GDRoomCamera:follow(state, rooms, trigger, camera, speed, maxZoom, minZoom, margin, width, height)
        speed = speed + 0.0
        maxZoom = maxZoom + 0.0
        minZoom = minZoom + 0.0
        margin = margin + 0.0
        self.changed = false
        self.moving = false
        self.zooming = false
        local x = trigger:CenterX()
        local y = trigger:CenterY()
        for java_i_N66486, layer in require("allbinary_java").each(rooms) do
            do
            local room = layer.gdObject
            if layer:isDestroyed() or x < room:X() or x >= (((room:X() + room.width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) or y < room:Y() or y >= (((room:Y() + room.height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
                goto continue_N66486
            end
            if self.active_pGDRoomCamera:isEmpty() then
                self.centerX_pGDRoomCamera = (state:cameraLeft(camera) + 0.0) + (width + 0.0) * 0.5
                self.centerY_pGDRoomCamera = (state:cameraTop(camera) + 0.0) + (height + 0.0) * 0.5
            elseif not rawequal(self.active_pGDRoomCamera:get(0), layer) then
                self.changed = true
            end
            self.active_pGDRoomCamera:clear()
            self.active_pGDRoomCamera:add(layer)
            local goalX = GDRoomCamera.target(x, room:X(), room.width, width, margin)
            local goalY = GDRoomCamera.target(y, room:Y(), room.height, height, margin)
            local fit = java_fmin((width + 0.0) / ((room.width + 0.0) + 2.0 * margin), (height + 0.0) / ((room.height + 0.0) + 2.0 * margin))
            local goalZoom = java_fmax(minZoom, java_fmin((function() if maxZoom > 0.0 then return maxZoom else return 1 end end)(), fit))
            local ratio = (function() if speed > 0.0 then return speed else return 0.1 end end)()
            local zoom = state:cameraZoom(camera)
            local nextZoom = math.ceil((zoom + (goalZoom - zoom) * ratio) * 1000.0) / 1000.0
            local nextX = math.ceil((self.centerX_pGDRoomCamera + (goalX - self.centerX_pGDRoomCamera) * ratio) * 100.0) / 100.0
            local nextY = math.ceil((self.centerY_pGDRoomCamera + (goalY - self.centerY_pGDRoomCamera) * ratio) * 100.0) / 100.0
            self.moving = not rawequal(nextX, self.centerX_pGDRoomCamera) or not rawequal(nextY, self.centerY_pGDRoomCamera)
            self.zooming = not rawequal(nextZoom, zoom)
            self.centerX_pGDRoomCamera = nextX
            self.centerY_pGDRoomCamera = nextY
            state:easeView(camera, nextX - (width + 0.0) * 0.5, nextY - (height + 0.0) * 0.5, nextZoom, 1)
            return
            end
            ::continue_N66486::
        end
end

return GDRoomCamera

