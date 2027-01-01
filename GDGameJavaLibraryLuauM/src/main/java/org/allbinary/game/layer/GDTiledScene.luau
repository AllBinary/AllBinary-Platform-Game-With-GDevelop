--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDTiledScene = {}
JR.loaded["org.allbinary.game.layer.GDTiledScene"] = GDTiledScene

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Integer = JR.java_lazy("java.lang.Integer")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local IllegalArgumentException = JR.java_lazy("java.lang.IllegalArgumentException")
local HashMap = java_lazy("java.util.HashMap")
local Arrays = java_lazy("java.util.Arrays")
local Image = java_lazy("javax.microedition.lcdui.Image")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
local MapData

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

-- Projects the imported Tiled layers and per-cell animation sequences. 
-- class table GDTiledScene is declared before the requires
GDTiledScene.__index = GDTiledScene
GDTiledScene.className = "GDTiledScene"
GDTiledScene.javaClassName = "org.allbinary.game.layer.GDTiledScene"
MapData = {}
    MapData.__index = MapData
    MapData.className = "MapData"
    MapData.javaClassName = "org.allbinary.game.layer.GDTiledScene$MapData"
    GDTiledScene.MapData = MapData

    function MapData:_init_fields()
        if self.layers == nil then self.layers = nil end
        if self.animated == nil then self.animated = false end
        if self.tileSize == nil then self.tileSize = 0 end
    end
    

    function MapData._jinit(self, tileSize, animated, layers)
        MapData._init_fields(self)
            self.tileSize = tileSize
            self.animated = animated
            self.layers = java_new_array(nil, (layers.n or #layers))
            for i = 0, (layers.n or #layers) - 1 do
                local tokens = layers[i + 1]:split(",")
                self.layers[i + 1] = java_typed_array("I", java_new_array(0, (tokens.n or #tokens)))
                for k = 0, (tokens.n or #tokens) - 1 do
                    self.layers[i + 1][k + 1] = JR.parse_int(JR.parse_args(tokens[k + 1]))
                end
            end
        return self
    end

    function MapData.new(...)
        local self = setmetatable({}, MapData)
        MapData._jinit(self, ...)
        return self
    end


function GDTiledScene:_init_fields()
    self.maps_pGDTiledScene = HashMap.new()
    self.atlas_pGDTiledScene = java_typed_array("I", java_new_array(0, 0))
    self.frame_pGDTiledScene = java_typed_array("I", java_new_array(0, 0))
    if self.stride_pGDTiledScene == nil then self.stride_pGDTiledScene = 0 end
    if self.width_pGDTiledScene == nil then self.width_pGDTiledScene = 0 end
    if self.height_pGDTiledScene == nil then self.height_pGDTiledScene = 0 end
    if self.fps_pGDTiledScene == nil then self.fps_pGDTiledScene = 0.0 end
    if self.elapsed_pGDTiledScene == nil then self.elapsed_pGDTiledScene = 0.0 end
    self.lastIndex_pGDTiledScene = -(1)
    self.lastMode_pGDTiledScene = ""
    self.lastFile_pGDTiledScene = ""
    self.lastFrame_pGDTiledScene = -(1)
    if self.tick == nil then self.tick = 0 end
    self.file = ""
    self.mode = ""
    if self.index == nil then self.index = 0 end
    if self.speed == nil then self.speed = 0.0 end
end

function GDTiledScene._jinit(self, ...)
    local count = select("#", ...)
    if count == 0 then return GDTiledScene._new0(self, ...)
    elseif count == 5 then return GDTiledScene._new5(self, ...)
    end
    error("No constructor of GDTiledScene takes " .. count .. " arguments")
end

function GDTiledScene.new(...)
    local self = setmetatable({}, GDTiledScene)
    GDTiledScene._jinit(self, ...)
    return self
end


function GDTiledScene._new0(self)
    GDTiledScene._init_fields(self)
    return self
end


function GDTiledScene._new5(self, file, mode, index, fps, speed)
    GDTiledScene._init_fields(self)
        self.file = file
        self.mode = mode
        self.index = index
        self.fps_pGDTiledScene = fps
        self.speed = speed
    return self
end


-- throws Exception
function GDTiledScene:add(file, texture, w, h, tileSize, animated, layers)
        if (self.atlas_pGDTiledScene.n or #self.atlas_pGDTiledScene) == 0 then
            local source = GDWorldImage.load(texture)
            self.stride_pGDTiledScene = source:getWidth()
            self.atlas_pGDTiledScene = java_typed_array("I", java_new_array(0, luau_imul(self.stride_pGDTiledScene, source:getHeight())))
            source:getRGB(self.atlas_pGDTiledScene, 0, self.stride_pGDTiledScene, 0, 0, self.stride_pGDTiledScene, source:getHeight())
            self.width_pGDTiledScene = w
            self.height_pGDTiledScene = h
            self.frame_pGDTiledScene = java_typed_array("I", java_new_array(0, luau_imul(w, h)))
        end
        if self.width_pGDTiledScene ~= w or self.height_pGDTiledScene ~= h then
            error(require("java.lang.IllegalArgumentException").new("Inconsistent map size " .. JR.to_string(file)), 0)
        end
        self.maps_pGDTiledScene:put(file, MapData.new(tileSize, animated, layers))
end


function GDTiledScene:update(image, milliseconds)
        local map = self.maps_pGDTiledScene:get(self.file)
        if map == nil then
            error(require("java.lang.IllegalArgumentException").new("Unknown Tiled map " .. JR.to_string(self.file)), 0)
        end
        if map.animated and self.speed > 0.0 and self.fps_pGDTiledScene > 0.0 then
            self.elapsed_pGDTiledScene = self.elapsed_pGDTiledScene + ((milliseconds + 0.0) * 0.001 * self.fps_pGDTiledScene * self.speed)
            local frames = JR.d2i(self.elapsed_pGDTiledScene)
            self.tick = (((self.tick + (frames)) + 2147483648) % 4294967296 - 2147483648)
            self.elapsed_pGDTiledScene = self.elapsed_pGDTiledScene - (frames)
        end
        if self.tick == self.lastFrame_pGDTiledScene and self.index == self.lastIndex_pGDTiledScene and (self.mode == self.lastMode_pGDTiledScene) and (self.file == self.lastFile_pGDTiledScene) then
            return
        end
        Arrays.fill(self.frame_pGDTiledScene, 0)
        for i = 0, (map.layers.n or #map.layers) - 1 do
            local layer = map.layers[i + 1]
            if (function() if (("index") == self.mode) then return i ~= self.index else return (("visible") == self.mode) and layer[1] == 0 end end)() then
                continue
            end
            local size = map.tileSize
            local offset = 1
            while offset < (layer.n or #layer) do
                local x = layer[(function() local java_v = offset offset = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() + 1]
                local y = layer[(function() local java_v = offset offset = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() + 1]
                local flags = layer[(function() local java_v = offset offset = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() + 1]
                local count = layer[(function() local java_v = offset offset = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() + 1]
                local sample = (((JR.add(offset, require("java.lang.Math").floorMod(self.tick, count) * 2)) + 2147483648) % 4294967296 - 2147483648)
                local u = layer[sample + 1]
                local v = layer[sample + 1 + 1]
                offset = (((offset + (count * 2)) + 2147483648) % 4294967296 - 2147483648)
                for dy = 0, size - 1 do
                    if (((y + dy) + 2147483648) % 4294967296 - 2147483648) < 0 or (((y + dy) + 2147483648) % 4294967296 - 2147483648) >= self.height_pGDTiledScene then
                        continue
                    end
                    local iy = (function() if (JR.band(flags, 2)) == 0 then return dy else return (((size - 1 - dy) + 2147483648) % 4294967296 - 2147483648) end end)()
                    for dx = 0, size - 1 do
                        if (((x + dx) + 2147483648) % 4294967296 - 2147483648) < 0 or (((x + dx) + 2147483648) % 4294967296 - 2147483648) >= self.width_pGDTiledScene then
                            continue
                        end
                        local ix = (function() if (JR.band(flags, 4)) == 0 then return dx else return (((size - 1 - dx) + 2147483648) % 4294967296 - 2147483648) end end)()
                        local pixel = (function() if (JR.band(flags, 1)) == 0 then return self.atlas_pGDTiledScene[luau_imul((v + iy), self.stride_pGDTiledScene) + u + ix + 1] else return self.atlas_pGDTiledScene[luau_imul((v + ix), self.stride_pGDTiledScene) + u + iy + 1] end end)()
                        if JR.rshift(pixel, 24) ~= 0 then
                            self.frame_pGDTiledScene[luau_imul((y + dy), self.width_pGDTiledScene) + x + dx + 1] = pixel
                        end
                    end
                end
            end
        end
        self.lastFrame_pGDTiledScene = self.tick
        self.lastIndex_pGDTiledScene = self.index
        self.lastMode_pGDTiledScene = self.mode
        self.lastFile_pGDTiledScene = self.file
        image:setFrame(self.frame_pGDTiledScene)
end

GDTiledScene.EMPTY = GDTiledScene.new()

return GDTiledScene

