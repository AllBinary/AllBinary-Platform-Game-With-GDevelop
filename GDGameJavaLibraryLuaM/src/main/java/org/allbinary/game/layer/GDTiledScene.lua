-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDTiledScene = {}
package.loaded["org.allbinary.game.layer.GDTiledScene"] = GDTiledScene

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

local HashMap = java_lazy("java.util.HashMap")
local Arrays = java_lazy("java.util.Arrays")
local Image = java_lazy("javax.microedition.lcdui.Image")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")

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

-- Projects the imported Tiled layers and per-cell animation sequences. 
-- class table GDTiledScene is declared before the requires
GDTiledScene.__index = GDTiledScene
GDTiledScene.className = "GDTiledScene"
GDTiledScene.javaClassName = "org.allbinary.game.layer.GDTiledScene"
local MapData = {}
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
                    self.layers[i + 1][k + 1] = require("java.lang.Integer").parseInt(tokens[k + 1])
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
        fps = fps + 0.0
        speed = speed + 0.0
        self.file = file
        self.mode = mode
        self.index = index
        self.fps_pGDTiledScene = fps
        self.speed = speed
    return self
end


-- throws Exception
function GDTiledScene:add(file, texture, w, h, tileSize, animated, layers)
        if rawequal((self.atlas_pGDTiledScene.n or #self.atlas_pGDTiledScene), 0) then
            local source = GDWorldImage.load(texture)
            self.stride_pGDTiledScene = source:getWidth()
            self.atlas_pGDTiledScene = java_typed_array("I", java_new_array(0, (((self.stride_pGDTiledScene * source:getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
            source:getRGB(self.atlas_pGDTiledScene, 0, self.stride_pGDTiledScene, 0, 0, self.stride_pGDTiledScene, source:getHeight())
            self.width_pGDTiledScene = w
            self.height_pGDTiledScene = h
            self.frame_pGDTiledScene = java_typed_array("I", java_new_array(0, (((w * h) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        end
        if not rawequal(self.width_pGDTiledScene, w) or not rawequal(self.height_pGDTiledScene, h) then
            error(require("java.lang.IllegalArgumentException").new("Inconsistent map size " .. require("allbinary_java").to_string(file)), 0)
        end
        self.maps_pGDTiledScene:put(file, MapData.new(tileSize, animated, layers))
end


function GDTiledScene:update(image, milliseconds)
        local map = self.maps_pGDTiledScene:get(self.file)
        if rawequal(map, nil) then
            error(require("java.lang.IllegalArgumentException").new("Unknown Tiled map " .. require("allbinary_java").to_string(self.file)), 0)
        end
        if map.animated and self.speed > 0.0 and self.fps_pGDTiledScene > 0.0 then
            self.elapsed_pGDTiledScene = self.elapsed_pGDTiledScene + ((milliseconds + 0.0) * 0.001 * self.fps_pGDTiledScene * self.speed)
            local frames = java_int(self.elapsed_pGDTiledScene)
            self.tick = (((self.tick + (frames)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            self.elapsed_pGDTiledScene = self.elapsed_pGDTiledScene - (frames)
        end
        if rawequal(self.tick, self.lastFrame_pGDTiledScene) and rawequal(self.index, self.lastIndex_pGDTiledScene) and (self.mode == self.lastMode_pGDTiledScene) and (self.file == self.lastFile_pGDTiledScene) then
            return
        end
        Arrays.fill(self.frame_pGDTiledScene, 0)
        for i = 0, (map.layers.n or #map.layers) - 1 do
            do
            local layer = map.layers[i + 1]
            if (function() if (("index") == self.mode) then return not rawequal(i, self.index) else return (("visible") == self.mode) and rawequal(layer[1], 0) end end)() then
                goto continue_N68613
            end
            local size = map.tileSize
            local offset = 1
            while offset < (layer.n or #layer) do
                local x = layer[(function() local java_v = offset offset = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() + 1]
                local y = layer[(function() local java_v = offset offset = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() + 1]
                local flags = layer[(function() local java_v = offset offset = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() + 1]
                local count = layer[(function() local java_v = offset offset = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() + 1]
                local sample = (((offset + require("java.lang.Math").floorMod(self.tick, count) * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local u = layer[sample + 1]
                local v = layer[sample + 1 + 1]
                offset = (((offset + (count * 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                for dy = 0, size - 1 do
                    do
                    if (((y + dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < 0 or (((y + dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= self.height_pGDTiledScene then
                        goto continue_N69342
                    end
                    local iy = (function() if rawequal((flags & 2), 0) then return dy else return (((size - 1 - dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
                    for dx = 0, size - 1 do
                        do
                        if (((x + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < 0 or (((x + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= self.width_pGDTiledScene then
                            goto continue_N69538
                        end
                        local ix = (function() if rawequal((flags & 4), 0) then return dx else return (((size - 1 - dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
                        local pixel = (function() if rawequal((flags & 1), 0) then return self.atlas_pGDTiledScene[(v + iy) * self.stride_pGDTiledScene + u + ix + 1] else return self.atlas_pGDTiledScene[(v + ix) * self.stride_pGDTiledScene + u + iy + 1] end end)()
                        if not rawequal((((pixel) & 0xFFFFFFFF) >> ((24) & 31)), 0) then
                            self.frame_pGDTiledScene[(y + dy) * self.width_pGDTiledScene + x + dx + 1] = pixel
                        end
                        end
                        ::continue_N69538::
                    end
                    end
                    ::continue_N69342::
                end
            end
            end
            ::continue_N68613::
        end
        self.lastFrame_pGDTiledScene = self.tick
        self.lastIndex_pGDTiledScene = self.index
        self.lastMode_pGDTiledScene = self.mode
        self.lastFile_pGDTiledScene = self.file
        image:setFrame(self.frame_pGDTiledScene)
end

GDTiledScene.EMPTY = GDTiledScene.new()

return GDTiledScene

