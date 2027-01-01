--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDRoomCamera = {}
JR.loaded["org.allbinary.game.canvas.GDRoomCamera"] = GDRoomCamera

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local ArrayList = java_lazy("java.util.ArrayList")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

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
        if (size + 0.0) + 2.0 * margin <= (view + 0.0) then
            return (start + 0.0) + (size + 0.0) * 0.5
        end
        return math.max((start + 0.0) - margin + (view + 0.0) * 0.5, math.min(position, ((((start + size) + 2147483648) % 4294967296 - 2147483648) + 0.0) + margin - (view + 0.0) * 0.5))
end


-- throws Exception
function GDRoomCamera:follow(state, rooms, trigger, camera, speed, maxZoom, minZoom, margin, width, height)
        self.changed = false
        self.moving = false
        self.zooming = false
        local x = trigger:CenterX()
        local y = trigger:CenterY()
        for java_i_N66486, layer in JR.each(rooms) do
            local room = layer.gdObject
            if layer:isDestroyed() or x < room:X() or x >= (((room:X() + room.width) + 2147483648) % 4294967296 - 2147483648) or y < room:Y() or y >= (((room:Y() + room.height) + 2147483648) % 4294967296 - 2147483648) then
                continue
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
            local fit = math.min((width + 0.0) / ((room.width + 0.0) + 2.0 * margin), (height + 0.0) / ((room.height + 0.0) + 2.0 * margin))
            local goalZoom = math.max(minZoom, math.min((function() if maxZoom > 0.0 then return maxZoom else return 1 end end)(), fit))
            local ratio = (function() if speed > 0.0 then return speed else return 0.1 end end)()
            local zoom = state:cameraZoom(camera)
            local nextZoom = math.ceil((zoom + (goalZoom - zoom) * ratio) * 1000.0) / 1000.0
            local nextX = math.ceil((self.centerX_pGDRoomCamera + (goalX - self.centerX_pGDRoomCamera) * ratio) * 100.0) / 100.0
            local nextY = math.ceil((self.centerY_pGDRoomCamera + (goalY - self.centerY_pGDRoomCamera) * ratio) * 100.0) / 100.0
            self.moving = nextX ~= self.centerX_pGDRoomCamera or nextY ~= self.centerY_pGDRoomCamera
            self.zooming = nextZoom ~= zoom
            self.centerX_pGDRoomCamera = nextX
            self.centerY_pGDRoomCamera = nextY
            state:easeView(camera, nextX - (width + 0.0) * 0.5, nextY - (height + 0.0) * 0.5, nextZoom, 1)
            return
        end
end

return GDRoomCamera

