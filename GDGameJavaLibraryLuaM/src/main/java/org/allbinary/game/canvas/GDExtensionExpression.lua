-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDExtensionExpression = {}
package.loaded["org.allbinary.game.canvas.GDExtensionExpression"] = GDExtensionExpression

local Frame = {}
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

local Array = java_lazy("java.lang.reflect.Array")
local ArrayList = java_lazy("java.util.ArrayList")
local Arrays = java_lazy("java.util.Arrays")
local HashMap = java_lazy("java.util.HashMap")
local Map = java_lazy("java.util.Map")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDRichText = java_lazy("org.allbinary.game.layer.GDRichText")
local GDPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawing")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local GDNode = require("org.allbinary.game.layout.GDNode")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDExtensionObjectList = java_lazy("org.allbinary.game.canvas.GDExtensionObjectList")
local GDGlobals = java_lazy("org.allbinary.game.canvas.GDGlobals")
local GDInstruction = java_lazy("org.allbinary.game.canvas.GDInstruction")
local GDInstructionOperands = require("org.allbinary.game.canvas.GDInstructionOperands")
local GDInstructionVariables = java_lazy("org.allbinary.game.canvas.GDInstructionVariables")
local GDSceneGlobals = java_lazy("org.allbinary.game.canvas.GDSceneGlobals")
local GDShadowClones = java_lazy("org.allbinary.game.canvas.GDShadowClones")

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

local function java_instanceof_interface(interface, wanted, depth)
    interface = java_real(interface)
    if interface == wanted then return true end
    if type(interface) ~= "table" or depth > 32 then return false end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_instanceof_interface(each, wanted, depth + 1) then return true end end
    end
    return false
end

local function java_instanceof(object, class)
    class = java_real(class)
    local metatable = getmetatable(object)
    while metatable do
        if metatable == class then return true end
        local interfaces = rawget(metatable, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_instanceof_interface(each, class, 0) then return true end end
        end
        local parent = getmetatable(metatable)
        metatable = parent and java_real(parent.__index)
    end
    return false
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

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
end

local java_super_found = setmetatable({}, {__mode = "k"})
local function java_super(class, name, count)
    local byName = java_super_found[class]
    local byCount = byName and byName[name]
    local found = byCount and byCount[count]
    if found ~= nil then return found end
    local mangled = name .. "_j" .. count
    local current = class
    while type(current) == "table" do
        local method = rawget(current, mangled)
        if method == nil then
            method = rawget(current, name)
            if method ~= nil and method == rawget(current, name .. "__jdispatcher") then method = nil end
        end
        if method ~= nil then found = method break end
        local parent = getmetatable(current)
        local index = parent and parent.__index
        if index == current then index = nil end
        current = index
    end
    if found == nil then return class[name] end
    if byName == nil then byName = {} java_super_found[class] = byName end
    if byCount == nil then byCount = {} byName[name] = byCount end
    byCount[count] = found
    return found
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

-- Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
-- class table GDExtensionExpression is declared before the requires
GDExtensionExpression.__index = GDExtensionExpression
GDExtensionExpression.className = "GDExtensionExpression"
GDExtensionExpression.javaClassName = "org.allbinary.game.canvas.GDExtensionExpression"
setmetatable(GDExtensionExpression, {__index = GDNode})
-- class table Frame is declared before the requires
    Frame.__index = Frame
    Frame.className = "Frame"
    Frame.javaClassName = "org.allbinary.game.canvas.GDExtensionExpression$Frame"
    setmetatable(Frame, {__index = GDInstructionOperands})
    GDExtensionExpression.Frame = Frame

    function Frame:_init_fields()
        self.groups_pFrame = HashMap.new()
        self.factories_pFrame = HashMap.new()
        if self.iterationCount_pFrame == nil then self.iterationCount_pFrame = 0 end
        if self.result_pFrame == nil then self.result_pFrame = 0.0 end
        self.returned_pFrame = 0
        if self.hasReturn_pFrame == nil then self.hasReturn_pFrame = false end
        if self.receiverDeleted_pFrame == nil then self.receiverDeleted_pFrame = false end
        if self.registry_pFrame == nil then self.registry_pFrame = nil end
        self.extension = ""
        self.behaviorType = ""
        self.opacity_pFrame = 255
        self.outlineOpacity_pFrame = 255
        if self.outlineWidth_pFrame == nil then self.outlineWidth_pFrame = 0 end
        self.fillColor_pFrame = "255;255;255"
        self.outlineColor_pFrame = "0;0;0"
    end
    

    function Frame:canContinue()
            if (function() local java_v = (((self.iterationCount_pFrame + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) self.iterationCount_pFrame = java_v return java_v end)() > 1000000 then
                error(require("java.lang.IllegalStateException").new("Extension loop did not finish"), 0)
            end
            return true
    end
    java_overload(Frame, "canContinue", 0, nil, "")
    

    -- throws Exception
    function Frame:repetitions(expression)
            return math.max(0, java_int(self:number(expression)))
    end
    java_overload(Frame, "repetitions", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:indexedPath(path)
            local start = ((string.find(path, "[", 1, true) or 0) - 1)
            if start < 0 then
                return path
            end
            local result = require("java.lang.StringBuilder").new(string.sub(path, (0) + 1, start))
            while start >= 0 do
                local end_ = ((string.find(path, "]", ((((start + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, true) or 0) - 1)
                if end_ < 0 then
                    error(require("java.lang.IllegalArgumentException").new(path), 0)
                end
                local key = string.sub(path, ((((start + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, end_)
                if (string.find(key, "GetArgumentAsString(", 1, true) ~= nil) then
                    result:append("."):append(self:text(key))
                elseif (type(self.arguments:get(key)) == "string") then
                    result:append("."):append(self.arguments:get(key))
                else
                    result:append("."):append(java_int(self:number(key)))
                end
                start = ((string.find(path, "[", ((((end_ + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, true) or 0) - 1)
                result:append(path, (((end_ + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (function() if start < 0 then return #path else return start end end)())
            end
            return require("allbinary_java").to_string(result)
    end
    java_overload(Frame, "indexedPath", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function Frame._jinit(self, scene, game, registry)
        java_super_init(GDInstructionOperands, self, scene, game)
        Frame._init_fields(self)
            -- super(...) made self above
            self.registry_pFrame = registry
        return self
    end

    function Frame.new(...)
        local self = setmetatable({}, Frame)
        Frame._jinit(self, ...)
        return self
    end
    

    function Frame:bind(name, value)
            local layers = ArrayList.new()
            if java_instanceof(value, GDExtensionObjectList) then
                local factory = value
                self.factories_pFrame:put(name, factory)
                self:bind(name, factory.instances)
                return
            end
            if java_instanceof(value, BasicArrayList) then
                local group = value
                do
                    local i = 0
                    while i < group:size() do
                    layers:add(group:get(i))
                    i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    end
                end
            elseif java_instanceof(value, table) then
                for java_i_N74078, layer in require("allbinary_java").each(value) do
                    if not rawequal(layer, nil) then
                        layers:add(layer)
                    end
                end
            elseif java_instanceof(value, GDGameLayer) then
                layers:add(value)
            else
                self.arguments:put(name, value)
                return
            end
            self.groups_pFrame:put(name, layers)
            if not (layers:isEmpty()) then
                self:select(name, layers:get(0))
            end
    end
    java_overload(Frame, "bind", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String,ClassOrInterfaceType:Any")
    

    function Frame:layers(name)
            if not (self.groups_pFrame:containsKey(name)) then
                error(require("java.lang.IllegalArgumentException").new("No object argument " .. require("allbinary_java").to_string(name)), 0)
            end
            return self.groups_pFrame:get(name)
    end
    java_overload(Frame, "layers", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function Frame:snapshot(name)
            return ArrayList.new(self:layers(name))
    end
    java_overload(Frame, "snapshot", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function Frame:select(name, layer)
            self.arguments:put(name, layer)
    end
    java_overload(Frame, "select", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or java_is(java_a2, "GDGameLayer")) end, "ClassOrInterfaceType:String,ClassOrInterfaceType:GDGameLayer")
    

    -- throws Exception
    function Frame:collect(name, list)
            if self.groups_pFrame:containsKey(name) then
                list:clear()
                if java_instanceof(self.arguments:get(name), GDGameLayer) then
                    list:add(self.arguments:get(name))
                end
            else
                java_super(GDInstructionOperands, "collect", 2)(self, name, list)
            end
    end
    java_overload(Frame, "collect", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or java_is(java_a2, "ArrayList")) end, "ClassOrInterfaceType:String,ClassOrInterfaceType:ArrayList")
    

    -- throws Exception
    function Frame:countInstances(name, picked)
            if self.groups_pFrame:containsKey(name) then
                return self.groups_pFrame:get(name):size()
            end
            return java_super(GDInstructionOperands, "countInstances", 2)(self, name, picked)
    end
    java_overload(Frame, "countInstances", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and type(java_a2) == "boolean" end, "ClassOrInterfaceType:String,BOOLEAN:")
    

    -- throws Exception
    function Frame:childKeys(source)
            local keys = ArrayList.new()
            local container = self.variables:get(self.scene, source)
            if java_instanceof(container, Map) then
                for java_i_N75887, key in require("allbinary_java").each((container):keySet()) do
                    keys:add(require("allbinary_java").to_string(key))
                end
            elseif require("allbinary_java").get_class(container):isArray() then
                do
                    local i = 0
                    while i < Array.getLength(container) do
                    keys:add(require("java.lang.Integer").toString(i))
                    i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    end
                end
            end
            return keys
    end
    java_overload(Frame, "childKeys", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:bindChild(source, key, keyName, valueName)
            local container = self.variables:get(self.scene, source)
            local child = (function() if java_instanceof(container, Map) then return (container):get(key) else return Array.get(container, require("java.lang.Integer").parseInt(key)) end end)()
            if not ((#keyName == 0)) then
                self.arguments:put(keyName, key)
            end
            if not ((#valueName == 0)) then
                self.arguments:put(valueName, child)
            end
    end
    java_overload(Frame, "bindChild", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") and (java_a3 == nil or type(java_a3) == "string") and (java_a4 == nil or type(java_a4) == "string") end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:animateClones()
            local source = self:target("Object")
            if source:isDestroyed() then
                return
            end
            local shadows = self.state.shadows:get(source)
            if rawequal(shadows, nil) then
                shadows = GDShadowClones.new(source)
                self.state.shadows:put(source, shadows)
            end
            shadows:animate(self.state, self.factories_pFrame:get("Clone"), java_int(self:number("ClonesCount")), java_int(self:number("FramesGap")), self:number("OpacityStart"), self:number("OpacityEnd"), self:number("ScaleEnd"), require("allbinary_java").equals(true, self:behaviorField("MatchScaleX")), require("allbinary_java").equals(true, self:behaviorField("MatchScaleY")), require("allbinary_java").equals(true, self:behaviorField("MatchAngle")), require("allbinary_java").equals(true, self:behaviorField("MatchAnimation")), require("allbinary_java").equals(true, self:behaviorField("MatchAnimationFrame")), require("allbinary_java").equals(true, self:behaviorField("MatchHorizontalFlip")), require("allbinary_java").equals(true, self:behaviorField("MatchVerticalFlip")))
    end
    java_overload(Frame, "animateClones", 0, nil, "")
    

    -- throws Exception
    function Frame:snapPointyGrid()
            local width = self:number("CellWidth")
            local height = self:number("CellHeight")
            if width <= 0.0 or height <= 0.0 then
                return
            end
            local offsetX = self:number("OffsetX")
            local offsetY = self:number("OffsetY")
            for java_i_N77661, layer in require("allbinary_java").each(self:layers("Object")) do
                local z = ((layer.gdObject:Y() + 0.0) - offsetY) * 4.0 / (3.0 * height)
                local x = ((layer.gdObject:X() + 0.0) - offsetX) / width - 0.5 * z
                local y = -(x) - z
                local column = math.floor(x + 0.5)
                local row = math.floor(z + 0.5)
                local diagonal = math.floor(y + 0.5)
                local dx = math.abs(column - x)
                local dy = math.abs(diagonal - y)
                local dz = math.abs(row - z)
                if dx > dy and dx > dz then
                    column = -(diagonal) - row
                elseif dy <= dz then
                    row = -(column) - diagonal
                end
                local px = (((java_round_l((column + row * 0.5) * width + offsetX)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local py = (((java_round_l(row * 0.75 * height + offsetY)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                layer:setPosition(px, py, layer:getZP())
                layer:updateGDObject(0)
            end
    end
    java_overload(Frame, "snapPointyGrid", 0, nil, "")
    

    function Frame:setNoiseFrequency()
            local name = require("allbinary_java").to_string(self.extension) .. "/" .. require("allbinary_java").to_string(self.arguments:get("Name"))
            self.state.noiseFrequencies:put(name, require("java.lang.Double").parseDouble(require("allbinary_java").to_string(self.arguments:get("Frequency"))))
    end
    java_overload(Frame, "setNoiseFrequency", 0, nil, "")
    

    function Frame:readNoiseFrequency()
            local name = require("allbinary_java").to_string(self.extension) .. "/" .. require("allbinary_java").to_string(self.arguments:get("Name"))
            self.result_pFrame = self.state.noiseFrequencies:getOrDefault(name, 0.0)
    end
    java_overload(Frame, "readNoiseFrequency", 0, nil, "")
    

    -- throws Exception
    function Frame:assign_j3(path, op, source)
            self:assign(self.scene, self:indexedPath(path), op, source)
    end
    

    -- throws Exception
    function Frame:assign_j4(owner, path, op, source)
            local right = self:number(source)
            if (("=") == op) then
                self.variables:set(owner, path, right)
                return
            end
            local left = (function() if self.variables:has(owner, path) then return ((self.variables:get(owner, path)) + 0.0) else return 0 end end)()
            do
                local switch_value = op
                if switch_value == "+" then
                    self.variables:set(owner, path, left + right)
                    
                elseif switch_value == "-" then
                    self.variables:set(owner, path, left - right)
                    
                elseif switch_value == "*" then
                    self.variables:set(owner, path, left * right)
                    
                elseif switch_value == "/" then
                    self.variables:set(owner, path, left / right)
                    
                else
                    error(require("java.lang.IllegalArgumentException").new("Assignment " .. require("allbinary_java").to_string(op)), 0)
                end
                ::switch_N79740::
            end
    end
    function Frame:assign(...)
        local count = select("#", ...)
        if count == 3 then return self:assign_j3(...) end
        if count == 4 then return self:assign_j4(...) end
        local parent = getmetatable(Frame).__index
        if parent.assign then return parent.assign(self, ...) end
        error("No method assign takes " .. count .. " arguments")
    end
    Frame.assign__jdispatcher = Frame.assign
    

    -- throws Exception
    function Frame:firstStep(event)
            local layer = self:target("Object")
            local key = self:propertyPath(require("allbinary_java").to_string(self.arguments:get("Behavior")), "firstStep" .. require("allbinary_java").to_string(event))
            if self.variables:has(layer.gdObject, key) then
                return false
            end
            self.variables:set(layer.gdObject, key, true)
            return true
    end
    java_overload(Frame, "firstStep", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:timerSeconds(params)
            return self.state:objectSeconds(self:target(params[1]), self:text(params[2]))
    end
    java_overload(Frame, "timerSeconds", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "string"))) end, "ArrayType:[ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:dispatch(type, parameters)
            local function_ = self.game_pGDExtensionExpression:extensionNode(require("allbinary_java").to_string(type:replace("::", "__")) .. "GDNode", self.registry_pFrame)
            local callerSlot = java_instanceof(function_, GDExtensionExpression) and rawequal(((string.find(type, "::", 1, true) or 0) - 1), type:lastIndexOf("::")) and (parameters.n or #parameters) > ((function_).names_pGDExtensionExpression.n or #(function_).names_pGDExtensionExpression) and java_instanceof(self.arguments:get(parameters[1]), GDGameLayer)
            local start = (function() if (parameters.n or #parameters) > 0 and (parameters[1]:isEmpty() or callerSlot) then return 1 else return 0 end end)()
            local args = java_new_array(nil, ((((parameters.n or #parameters) + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            for i = start, (parameters.n or #parameters) - 1 do
                local token = parameters[i + 1]
                local dot = ((string.find(token, ".", 1, true) or 0) - 1)
                if self.factories_pFrame:containsKey(token) then
                    args[i - start + 1 + 1] = self.factories_pFrame:get(token)
                elseif dot > 0 and java_instanceof(self.arguments:get(string.sub(token, (0) + 1, dot)), Map) then
                    args[i - start + 1 + 1] = self.variables:get(self.arguments:get(string.sub(token, (0) + 1, dot)), string.sub(token, ((((dot + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
                elseif self.arguments:containsKey(token) then
                    args[i - start + 1 + 1] = self.arguments:get(token)
                elseif java_instanceof(function_, GDExtensionExpression) and (function_):numericParameter(i - start + 1) and not ((#token == 0)) then
                    args[i - start + 1 + 1] = self:number(token)
                elseif (string.find(token, "::", 1, true) ~= nil) then
                    args[i - start + 1 + 1] = self:property(token:replace("::this.gdUtil.", "::"))
                else
                    args[i - start + 1 + 1] = self:text(token)
                end
            end
            if java_instanceof(function_, GDExtensionExpression) then
                local action = function_
                local getterName = action:operatorGetter()
                if not ((#getterName == 0)) and (args.n or #args) > 2 and (parameters.n or #parameters) >= start + 2 then
                    local operator = parameters[start + 1]
                    local operand = self:number(parameters[start + 1 + 1])
                    local target = (action.names_pGDExtensionExpression.n or #action.names_pGDExtensionExpression) - 1
                    table.move(args, (3) + 1, (3) + (target - 1), (1) + 1, args)
                    local value = operand
                    if not ((("=") == operator)) then
                        local getter = self.game_pGDExtensionExpression:extensionNode(getterName, self.registry_pFrame)
                        getter:processExtensionParams(args, java_typed_array("I", java_new_array(0, (args.n or #args))), java_typed_array("J", java_new_array(0, (args.n or #args))), java_typed_array("F", java_new_array(0.0, (args.n or #args))))
                        local previous = ((getter:getReturnValue()) + 0.0)
                        do
                            local switch_value = operator
                            if switch_value == "+" then
                                value = previous + operand
                                
                            elseif switch_value == "-" then
                                value = previous - operand
                                
                            elseif switch_value == "*" then
                                value = previous * operand
                                
                            elseif switch_value == "/" then
                                value = previous / operand
                                
                            else
                                error(require("java.lang.IllegalArgumentException").new("Unsupported operator " .. require("allbinary_java").to_string(operator)), 0)
                            end
                            ::switch_N83240::
                        end
                    end
                    args[target + 1] = value
                end
            end
            function_:processExtensionParams(args, java_typed_array("I", java_new_array(0, (args.n or #args))), java_typed_array("J", java_new_array(0, (args.n or #args))), java_typed_array("F", java_new_array(0.0, (args.n or #args))))
            return function_:getReturnValue()
    end
    java_overload(Frame, "dispatch", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "string"))) end, "ClassOrInterfaceType:String,ArrayType:[ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:condition(type, inverted, parameters)
            if self.receiverDeleted_pFrame then
                return false
            end
            if (string.sub(type, 1, #"PlayingCard::PlayingCard::Check") == "PlayingCard::PlayingCard::Check") then
                return not rawequal(inverted, self:checkCard(self:target(parameters[1]), type, require("allbinary_java").to_string(self.arguments:getOrDefault(parameters[2], parameters[2])), parameters[3]))
            end
            if (("GlobalVolume") == type) then
                return not rawequal(inverted, GDInstructionOperands.compare(self.game_pGDExtensionExpression:masterVolume(), parameters[2], self:number(parameters[3])))
            end
            if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked") == type) or (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked") == type) then
                return not rawequal(inverted, self.state:justSwitched(self:target(parameters[1]), ("BeenChecked" == "" or string.sub(type, -#"BeenChecked") == "BeenChecked")))
            end
            if (("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered") == type) then
                local button = self:target(parameters[1])
                return not rawequal(inverted, (button:isVisible() and self.state:hovered(button, self.util:MouseX(), self.util:MouseY())))
            end
            if (("ObjectTimer") == type) then
                return not rawequal(inverted, (self:timerSeconds(parameters) > self:number(parameters[3])))
            end
            if (("CompareObjectTimer") == type) then
                return not rawequal(inverted, GDInstructionOperands.compare(self:timerSeconds(parameters), parameters[3], self:number(parameters[4])))
            end
            do
                local switch_value = type
                local layer
                local path
                local current
                local numericText
                local number
                local argument
                local dx
                local dy
                local flag
                local position
                if switch_value == "VarGlobal" then
                    return not rawequal(inverted, GDInstructionOperands.compare(self:numericVariable(self.game_pGDExtensionExpression, self:indexedPath(parameters[1])), parameters[2], self:number(parameters[3])))
                elseif switch_value == "NumberVariable" or switch_value == "BuiltinCommonInstructions::CompareNumbers" then
                    return not rawequal(inverted, GDInstructionOperands.compare(self:number(parameters[1]), parameters[2], self:number(parameters[3])))
                elseif switch_value == "BehaviorActivated" then
                    return not rawequal(inverted, self.state:enabled(self:target(parameters[1]), require("allbinary_java").to_string(self.arguments:getOrDefault(parameters[2], parameters[2]))))
                elseif switch_value == "Speed" or switch_value == "Vitesse" then
                    return not rawequal(inverted, GDInstructionOperands.compare(self.state.eventForces:speed(self:target(parameters[1])), parameters[2], self:number(parameters[3])))
                elseif switch_value == "MouseButtonPressed" then
                    return not rawequal(inverted, self.state:pointerDown())
                elseif switch_value == "IsCursorOnObject" then
                    return not rawequal(inverted, self.state:hovered(self:target(parameters[1]), self.util:MouseX(), self.util:MouseY()))
                elseif switch_value == "CompareObjectText" or switch_value == "TextObject::String" then
                    return not rawequal(inverted, GDInstructionOperands.compare(((self:target(parameters[1]):Text() < self:text(parameters[3]) and -1) or (self:target(parameters[1]):Text() > self:text(parameters[3]) and 1) or 0), parameters[2], 0))
                elseif switch_value == "VarObjet" then
                    layer = self:target(parameters[1])
                    path = self:indexedPath(parameters[2])
                    current = (function() if self.variables:has(layer.gdObject, path) then return self.variables:get(layer.gdObject, path) else return 0 end end)()
                    numericText = require("allbinary_java").to_string(current):trim()
                    number = (function() if (#numericText == 0) then return 0 else return require("java.lang.Double").parseDouble(numericText) end end)()
                    return not rawequal(inverted, GDInstructionOperands.compare(number, parameters[3], self:number(parameters[4])))
                elseif switch_value == "VariableChildExists2" then
                    if self.arguments:containsKey(parameters[1]) then
                        return not rawequal(inverted, self.variables:has(self.arguments:get(parameters[1]), self:text(parameters[2])))
                    end
                    
                elseif switch_value == "BooleanVariable" then
                    if parameters[1]:contains("[") then
                        return not rawequal(inverted, (rawequal(require("allbinary_java").equals(true, self.variables:get(self.scene, self:indexedPath(parameters[1]))), self:truth(parameters[2]))))
                    end
                    if self.arguments:containsKey(parameters[1]) then
                        return not rawequal(inverted, (rawequal(self:truth(require("allbinary_java").to_string(self.arguments:get(parameters[1]))), self:truth(parameters[2]))))
                    end
                    if self:hasBehaviorField(parameters[1]) then
                        return not rawequal(inverted, (rawequal(require("allbinary_java").equals(true, self:behaviorField(parameters[1])), self:truth(parameters[2]))))
                    end
                    
                elseif switch_value == "StringVariable" then
                    if self.arguments:containsKey(parameters[1]) or self:hasBehaviorField(parameters[1]) then
                        local source = (function() if self.arguments:containsKey(parameters[1]) then return self.arguments:get(parameters[1]) else return self:behaviorField(parameters[1]) end end)()
                        return not rawequal(inverted, GDInstructionOperands.compare(require("allbinary_java").to_string(source):compareTo(self:text(parameters[3])), parameters[2], 0))
                    end
                    
                elseif switch_value == "CompareArgumentAsString" then
                    argument = require("allbinary_java").to_string(self.arguments:getOrDefault(self:text(parameters[1]), ""))
                    return not rawequal(inverted, GDInstructionOperands.compare(((argument < self:text(parameters[3]) and -1) or (argument > self:text(parameters[3]) and 1) or 0), parameters[2], 0))
                elseif switch_value == "TiledSpriteObject::Opacity" then
                    return not rawequal(inverted, GDInstructionOperands.compare(self:target(parameters[1]).gdObject.opacity, parameters[2], self:number(parameters[3])))
                elseif switch_value == "SceneVariableAsBoolean" then
                    return not rawequal(inverted, (rawequal(require("allbinary_java").equals(true, self.variables:get(self.scene, parameters[1])), self:truth(parameters[2]))))
                elseif switch_value == "DepartScene" then
                    return not rawequal(inverted, self.state.sceneStarted)
                elseif switch_value == "KeyFromTextPressed" then
                    return not rawequal(inverted, self.state:held(self:text(parameters[2])))
                elseif switch_value == "KeyFromTextReleased" then
                    return not rawequal(inverted, self.state:justReleased(self:text(parameters[2])))
                elseif switch_value == "CollisionNP" then
                    return not rawequal(inverted, self:collides(parameters[1], parameters[2]))
                elseif switch_value == "FlippableCapability::FlippableBehavior::FlippedY" or switch_value == "FlippedY" then
                    return not rawequal(inverted, (self:target(parameters[1]).gdObject.scaleY < 0.0))
                elseif switch_value == "FlippableCapability::FlippableBehavior::FlippedX" or switch_value == "FlippedX" then
                    return not rawequal(inverted, (self:target(parameters[1]).gdObject.scaleX < 0.0))
                elseif switch_value == "Distance" then
                    dx = self:number(require("allbinary_java").to_string(parameters[1]) .. ".CenterX()") - self:number(require("allbinary_java").to_string(parameters[2]) .. ".CenterX()")
                    dy = self:number(require("allbinary_java").to_string(parameters[1]) .. ".CenterY()") - self:number(require("allbinary_java").to_string(parameters[2]) .. ".CenterY()")
                    return not rawequal(inverted, (require("java.lang.Math").hypot(dx, dy) <= self:number(parameters[3])))
                elseif switch_value == "ObjectVariableAsBoolean" then
                    flag = self.variables:get(self:target(parameters[1]).gdObject, parameters[2])
                    return not rawequal(inverted, (rawequal(require("allbinary_java").equals(true, flag), self:truth(parameters[3]))))
                elseif switch_value == "PosX" or switch_value == "PosY" then
                    position = self:number(require("allbinary_java").to_string(parameters[1]) .. "." .. require("allbinary_java").to_string(string.sub(type, (3) + 1)) .. "()")
                    return not rawequal(inverted, GDInstructionOperands.compare(position, parameters[2], self:number(parameters[3])))
                elseif switch_value == "BoundingBoxCenterX" or switch_value == "BoundingBoxLeft" or switch_value == "BoundingBoxRight" or switch_value == "BoundingBoxCenterY" or switch_value == "BoundingBoxTop" or switch_value == "BoundingBoxBottom" then
                    return not rawequal(inverted, GDInstructionOperands.compare(GDInstructionOperands.property(self:target(parameters[1]).gdObject, type), parameters[2], self:number(parameters[3])))
                elseif switch_value == "PickedInstancesCount" then
                    return not rawequal(inverted, GDInstructionOperands.compare(self:layers(parameters[1]):size(), parameters[2], self:number(parameters[3])))
                elseif switch_value == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle" then
                    return not rawequal(inverted, self.scene.instructions.platforms:moving(self:target(parameters[1])))
                elseif switch_value == "PlatformBehavior::CanJump" then
                    return not rawequal(inverted, self.state.platforms:canJump(self:target(parameters[1])))
                elseif switch_value == "PlatformBehavior::IsJumping" then
                    return not rawequal(inverted, self.state.platforms:jumping(self:target(parameters[1])))
                elseif switch_value == "GetArgumentAsBoolean" then
                    return not rawequal(inverted, self:truth(require("allbinary_java").to_string(self.arguments:get(GDInstructionOperands.unquote(parameters[1])))))
                else
                    
                end
                ::switch_N84784::
            end
            if (type == "LayerVisible") then
                local layer = self:target("Object")
                return not rawequal(inverted, (layer:isVisible() and (layer.gdObject.gdLayerName == self:text(parameters[2]))))
            end
            if (type == "Visible") then
                return not rawequal(inverted, self:target(parameters[1]):isVisible())
            end
            if (type == "SourisX") or (type == "SourisY") then
                local layer = self:text(parameters[4])
                local coordinate = ((function() if (type == "SourisX") then return (((self.util:MouseX() + self.state:cameraLeft(layer)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return (((self.util:MouseY() + self.state:cameraTop(layer)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)() + 0.0)
                return not rawequal(inverted, GDInstructionOperands.compare(coordinate, parameters[2], self:number(parameters[3])))
            end
            if (type == "SourisBouton") then
                return not rawequal(inverted, self.state.touchStarted)
            end
            if (type == "Egal") then
                return not rawequal(inverted, GDInstructionOperands.compare(self:number(parameters[1]), parameters[2], self:number(parameters[3])))
            end
            local property = type:lastIndexOf("::Property")
            if property > 0 then
                local name = self:propertyPath(require("allbinary_java").to_string(self.arguments:get(parameters[2])), string.sub(type, ((((property + 10) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
                local value = self.variables:get(self:target(parameters[1]).gdObject, name)
                if rawequal((parameters.n or #parameters), 2) then
                    return not rawequal(inverted, require("allbinary_java").equals(true, value))
                end
                if (type(value) == "string") then
                    return not rawequal(inverted, GDInstructionOperands.compare((((value) < self:text(parameters[4]) and -1) or ((value) > self:text(parameters[4]) and 1) or 0), parameters[3], 0))
                end
                return not rawequal(inverted, GDInstructionOperands.compare(((value) + 0.0), parameters[3], self:number(parameters[4])))
            end
            if (string.sub(type, 1, #require("allbinary_java").to_string(self.extension) .. "::") == require("allbinary_java").to_string(self.extension) .. "::") then
                return not rawequal(inverted, require("allbinary_java").equals(true, self:dispatch(type, parameters)))
            end
            if (("VarScene") == type) then
                if parameters[1]:endsWith("]") then
                    return not rawequal(inverted, GDInstructionOperands.compare(self:number(parameters[1]), parameters[2], self:number(parameters[3])))
                end
                local path = self:indexedPath(parameters[1])
                local left = (function() if self.variables:has(self.scene, path) then return self.variables:get(self.scene, path) else return 0 end end)()
                return not rawequal(inverted, GDInstructionOperands.compare(((left) + 0.0), parameters[2], self:number(parameters[3])))
            end
            if (("Angle") == type) then
                local layer = self.arguments:get(parameters[1])
                return not rawequal(inverted, GDInstructionOperands.compare(layer.gdObject:Angle(), parameters[2], self:number(parameters[3])))
            end
            local instruction = GDInstruction.new(self.scene, self.game_pGDExtensionExpression, java_new_array(nil, 0), type, inverted, parameters)
            instruction.arguments:putAll(self.arguments)
            return instruction:execute()
    end
    java_overload(Frame, "condition", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or type(java_a1) == "string") and type(java_a2) == "boolean" and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and java_a3.jt == nil and (java_a3[1] == nil or type(java_a3[1]) == "string"))) end, "ClassOrInterfaceType:String,BOOLEAN:,ArrayType:[ClassOrInterfaceType:String")
    

    function Frame:truth(value)
            return (string.lower(("true")) == string.lower(value)) or (string.lower(("yes")) == string.lower(value)) or (("1") == value)
    end
    java_overload(Frame, "truth", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function Frame:overlap(a, b)
            return not rawequal(a, b) and a.gdObject:X() < b.gdObject:X2() and a.gdObject:X2() > b.gdObject:X() and a.gdObject:Y() < b.gdObject:Y2() and a.gdObject:Y2() > b.gdObject:Y()
    end
    java_overload(Frame, "overlap", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and (java_a2 == nil or java_is(java_a2, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer,ClassOrInterfaceType:GDGameLayer")
    

    function Frame:collides(first, second)
            if not (self.arguments:containsKey(first)) then
                return false
            end
            local a = self:target(first)
            for java_i_N93224, b in require("allbinary_java").each(self:layers(second)) do
                if self:overlap(a, b) then
                    return true
                end
            end
            return false
    end
    java_overload(Frame, "collides", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String")
    

    function Frame:separate(a, b)
            if not (self:overlap(a, b)) then
                return
            end
            local left = (((b.gdObject:X() - a.gdObject:X2()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local right = (((b.gdObject:X2() - a.gdObject:X()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local top = (((b.gdObject:Y() - a.gdObject:Y2()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local bottom = (((b.gdObject:Y2() - a.gdObject:Y()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local dx = (function() if (((math.abs(left)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < (((math.abs(right)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then return left else return right end end)()
            local dy = (function() if (((math.abs(top)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < (((math.abs(bottom)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then return top else return bottom end end)()
            local horizontal = (((math.abs(dx)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < (((math.abs(dy)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            a:setPosition((((a.gdObject:X() + ((function() if horizontal then return dx else return 0 end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((a.gdObject:Y() + ((function() if horizontal then return 0 else return dy end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), a:getZP())
            a:updateGDObject(0)
    end
    java_overload(Frame, "separate", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and (java_a2 == nil or java_is(java_a2, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer,ClassOrInterfaceType:GDGameLayer")
    

    function Frame:target(name)
            local value = self.arguments:get(name)
            if not (java_instanceof(value, GDGameLayer)) then
                error(require("java.lang.IllegalArgumentException").new("Missing object " .. require("allbinary_java").to_string(name)), 0)
            end
            return value
    end
    java_overload(Frame, "target", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function Frame:propertyPath(behavior, property)
            return "__behavior." .. require("allbinary_java").to_string(behavior) .. "." .. require("allbinary_java").to_string(property)
    end
    java_overload(Frame, "propertyPath", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:defaultValue(key, type, value)
            local path = self:propertyPath(require("allbinary_java").to_string(self.arguments:get("Behavior")), key)
            local owner = self:target("Object")
            if not (self.variables:has(owner.gdObject, path)) then
                local initial = nil
                if (type == "Number") then
                    initial = (function() if value:isEmpty() then return 0.0 else return require("java.lang.Double").parseDouble(value:replace(",", ".")) end end)()
                elseif (type == "Boolean") then
                    initial = tostring(value)
                else
                    initial = value
                end
                self.variables:set(owner.gdObject, path, initial)
            end
    end
    java_overload(Frame, "defaultValue", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") and (java_a3 == nil or type(java_a3) == "string") end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:String")
    

    function Frame:fieldPath(key)
            return self:propertyPath(require("allbinary_java").to_string(self.arguments:get("Behavior")), key)
    end
    java_overload(Frame, "fieldPath", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:hasBehaviorField(key)
            return self.arguments:containsKey("Behavior") and java_instanceof(self.arguments:get("Object"), GDGameLayer) and self.variables:has(self:target("Object").gdObject, self:fieldPath(key))
    end
    java_overload(Frame, "hasBehaviorField", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:behaviorField(key)
            return self.variables:get(self:target("Object").gdObject, self:fieldPath(key))
    end
    java_overload(Frame, "behaviorField", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:text(value)
            local expression = value:trim()
            if not (self.arguments:containsKey(expression)) and self:hasBehaviorField(expression) then
                local field = self:behaviorField(expression)
                if (type(field) == "string") then
                    return field
                end
            end
            local dot = ((string.find(expression, ".", 1, true) or 0) - 1)
            local separator = ((string.find(expression, "::", 1, true) or 0) - 1)
            if dot > 0 and separator > dot and ("()" == "" or string.sub(expression, -#"()") == "()") and rawequal(((string.find(expression, "(", 1, true) or 0) - 1), #expression - 2) and java_instanceof(self.arguments:get(string.sub(expression, (0) + 1, dot)), GDGameLayer) and ((string.find(expression, " ", 1, true) or 0) - 1) < 0 and ((string.find(expression, "+", 1, true) or 0) - 1) < 0 then
                return require("allbinary_java").to_string(self:property(expression:replace("::this.gdUtil.", "::")))
            end
            return java_super(GDInstructionOperands, "text", 1)(self, value)
    end
    java_overload(Frame, "text", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:property(expression)
            local dot = ((string.find(expression, ".", 1, true) or 0) - 1)
            local marker = ((string.find(expression, "::", 1, true) or 0) - 1)
            local name = string.sub(expression, ((((dot + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, marker)
            local behavior = require("allbinary_java").to_string(self.arguments:getOrDefault(name, name))
            local owner = self:target(string.sub(expression, (0) + 1, dot))
            local member = string.sub(expression, ((((marker + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, #expression - 2)
            if (("PlayingCard") == behavior) or ((("Behavior") == name) and (("PlayingCard") == self.behaviorType)) then
                if (("Value") == member) or (("SuiteId") == member) or (("Id") == member) then
                    return GDInstructionOperands.cardNumber(self:cardId(owner, behavior), member)
                end
            end
            if (member == "MaxSpeed") then
                return self.state.platforms:maximumSpeed(owner)
            end
            if (string.sub(member, 1, #"Property") == "Property") then
                return self.variables:get(owner.gdObject, self:propertyPath(behavior, string.sub(member, (8) + 1)))
            end
            local type = (function() if (("Behavior") == name) and not ((#self.behaviorType == 0)) then return self.behaviorType else return behavior end end)()
            local node = self.game_pGDExtensionExpression:extensionNode(require("allbinary_java").to_string(self.extension) .. "__" .. require("allbinary_java").to_string(type) .. "__" .. require("allbinary_java").to_string(member) .. "GDNode", self.registry_pFrame)
            node:processExtensionParams({self, owner, behavior}, java_typed_array("I", java_new_array(0, 3)), java_typed_array("J", java_new_array(0, 3)), java_typed_array("F", java_new_array(0.0, 3)))
            return node:getReturnValue()
    end
    java_overload(Frame, "property", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:number(source)
            local expression = string.match(source, "^%s*(.-)%s*$"):replace("::this.gdUtil.", "::"):replace("this.gdUtil.", "")
            if (string.sub(expression, 1, #"PlayingCard::") == "PlayingCard::") then
                return java_super(GDInstructionOperands, "number", 1)(self, expression)
            end
            if self:hasBehaviorField(expression) and (type(self:behaviorField(expression)) == "number") then
                return ((self:behaviorField(expression)) + 0.0)
            end
            if (string.sub(expression, 1, #"Inventories[") == "Inventories[") then
                return java_super(GDInstructionOperands, "number", 1)(self, self:structurePath(expression))
            end
            if (string.sub(expression, 1, #"round(") == "round(") and (")" == "" or string.sub(expression, -#")") == ")") then
                return (java_round_l(self:number(string.sub(expression, (6) + 1, #expression - 1))) + 0.0)
            end
            if (string.sub(expression, 1, #"RandomFloatInRange(") == "RandomFloatInRange(") and (")" == "" or string.sub(expression, -#")") == ")") then
                local args = string.sub(expression, (19) + 1, #expression - 1)
                local split = GDInstructionOperands.operator(args, ",")
                return self.util:RandomFloatInRange(self:number(args:substring(0, split)), self:number(args:substring((((split + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))))
            end
            if (string.sub(expression, 1, #"max(") == "max(") and (")" == "" or string.sub(expression, -#")") == ")") then
                local args = string.sub(expression, (4) + 1, #expression - 1)
                local split = GDInstructionOperands.operator(args, ",")
                return java_fmax(self:number(args:substring(0, split)), self:number(args:substring((((split + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))))
            end
            local dot = ((string.find(expression, ".", 1, true) or 0) - 1)
            if dot > 0 and ((string.find(expression, "::", 1, true) or 0) - 1) > dot and java_instanceof(self.arguments:get(string.sub(expression, (0) + 1, dot)), GDGameLayer) and ("()" == "" or string.sub(expression, -#"()") == "()") and rawequal(((string.find(expression, "(", 1, true) or 0) - 1), #expression - 2) and ((string.find(expression, "*", 1, true) or 0) - 1) < 0 and ((string.find(expression, "/", 1, true) or 0) - 1) < 0 and ((string.find(expression, "+", 1, true) or 0) - 1) < 0 and ((string.find(expression, "-", 1, true) or 0) - 1) < 0 then
                return ((self:property(expression)) + 0.0)
            end
            return java_super(GDInstructionOperands, "number", 1)(self, expression)
    end
    java_overload(Frame, "number", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function Frame:paintColor(drawing, color, alpha)
            local first = ((string.find(color, ";", 1, true) or 0) - 1)
            local last = color:lastIndexOf(";")
            local rgb = (((require("java.lang.Integer").parseInt(string.sub(color, (0) + 1, first)) * 65536 + require("java.lang.Integer").parseInt(string.sub(color, ((((first + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, last)) * 256 + require("java.lang.Integer").parseInt(string.sub(color, ((((last + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            drawing:addFillColor(BasicColorFactory.getInstance():createInstanceA((((((alpha) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000), rgb))
    end
    java_overload(Frame, "paintColor", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDPrimitiveDrawing")) and (java_a2 == nil or type(java_a2) == "string") and type(java_a3) == "number" end, "ClassOrInterfaceType:GDPrimitiveDrawing,ClassOrInterfaceType:String,INT:")
    

    -- throws Exception
    function Frame:draw(kind, args)
            local drawing = self:target(args[1]).primitiveDrawing
            do
                local switch_value = kind
                local x
                local y
                local right
                local bottom
                local border
                local cx
                local cy
                local radius
                if switch_value == "FillOpacity" then
                    self.opacity_pFrame = java_int(self:number(args[3]))
                    return
                elseif switch_value == "OutlineOpacity" then
                    self.outlineOpacity_pFrame = java_int(self:number(args[3]))
                    return
                elseif switch_value == "OutlineSize" then
                    self.outlineWidth_pFrame = java_int(self:number(args[3]))
                    return
                elseif switch_value == "FillColor" then
                    self.fillColor_pFrame = self:color(args[2])
                    return
                elseif switch_value == "OutlineColor" then
                    self.outlineColor_pFrame = self:color(args[2])
                    return
                elseif switch_value == "Rectangle" then
                    x = java_int(self:number(args[2]))
                    y = java_int(self:number(args[3]))
                    right = java_int(self:number(args[4]))
                    bottom = java_int(self:number(args[5]))
                    border = self.outlineWidth_pFrame
                    if border > 0 then
                        self:paintColor(drawing, self.outlineColor_pFrame, self.outlineOpacity_pFrame)
                        drawing:addFillRectangle(x, y, right, bottom)
                    end
                    self:paintColor(drawing, self.fillColor_pFrame, self.opacity_pFrame)
                    drawing:addFillRectangle((((x + border) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + border) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((right - border) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((bottom - border) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    return
                elseif switch_value == "Circle" then
                    cx = java_int(self:number(args[2]))
                    cy = java_int(self:number(args[3]))
                    radius = java_int(self:number(args[4]))
                    self:paintColor(drawing, self.fillColor_pFrame, self.opacity_pFrame)
                    for row = (((-(radius)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), radius do
                        local chord = java_int(math.sqrt((radius + 0.0) * (radius + 0.0) - (row + 0.0) * (row + 0.0)))
                        drawing:addFillRectangle((((cx - chord) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((cy + row) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((cx + chord + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((cy + row + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    end
                    return
                else
                    error(require("java.lang.UnsupportedOperationException").new("Primitive drawing " .. require("allbinary_java").to_string(kind)), 0)
                end
                ::switch_N100500::
            end
    end
    java_overload(Frame, "draw", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "string"))) end, "ClassOrInterfaceType:String,ArrayType:[ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:color(arg)
            return (function() if (string.find(arg, "::", 1, true) ~= nil) then return require("allbinary_java").to_string(self:property(arg:replace("::this.gdUtil.", "::"))) else return self:text(arg) end end)()
    end
    java_overload(Frame, "color", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:action(type, inverted, parameters)
            if self.receiverDeleted_pFrame then
                return
            end
            do
                local switch_value = type
                local outline
                local shadow
                local label
                local content
                local eventAction
                local actionArgs
                local action
                local turning
                local difference
                local speedLimit
                local maxTurn
                local rotated
                local aimed
                local dx
                local dy
                local direction
                local operation
                local copyOut
                local operands
                local instruction
                local effect
                local name
                local created
                local target
                local size
                local ownerLayer
                local fieldName
                local prefix
                if switch_value == "PlayingCard::PlayingCard::SetCardId" then
                    self:setCardId(self:target(parameters[1]), require("allbinary_java").to_string(self.arguments:getOrDefault(parameters[2], parameters[2])), self:number(parameters[3]))
                    return
                elseif switch_value == "Tween::TweenBehavior::AddObjectWidthTween2" or switch_value == "Tween::TweenBehavior::AddObjectHeightTween2" then
                    self.state.tweens:startSize(self:target(parameters[1]), self:text(parameters[3]), ("WidthTween2" == "" or string.sub(type, -#"WidthTween2") == "WidthTween2"), self:number(parameters[4]), self:text(parameters[5]), self.state:sceneTime(), java_long((1000.0 * self:number(parameters[6]))), self:truth(parameters[7]))
                    return
                elseif switch_value == "TextObject::ChangeColor" then
                    do local java_o = self:target(parameters[1]):textStyle() java_o.color = GDRichText.rgb(self:text(parameters[2])) end
                    return
                elseif switch_value == "TextObject::ShowShadow" then
                    do local java_o = self:target(parameters[1]):textStyle() java_o.shadow = (("yes") == parameters[2]) or (string.lower(tostring(parameters[2])) == "true") end
                    return
                elseif switch_value == "TextObject::SetOutline" then
                    outline = self:target(parameters[1]):textStyle()
                    outline.outline = GDRichText.rgb(self:text(parameters[2]))
                    outline.outlineWidth = java_int(self:number(parameters[3]))
                    return
                elseif switch_value == "TextObject::SetShadow" then
                    shadow = self:target(parameters[1]):textStyle()
                    shadow.shadowColor = GDRichText.rgb(self:text(parameters[2]))
                    shadow.distance = java_int(self:number(parameters[4]))
                    shadow.direction = self:number(parameters[5])
                    return
                elseif switch_value == "TextObject::Text::SetFontSize" then
                    do local java_o = self:target(parameters[1]):textStyle() java_o.size_f = math.max(1, java_int(self:number(parameters[3]))) end
                    return
                elseif switch_value == "TextObject::String" then
                    label = self:target(parameters[1])
                    content = self:text(parameters[3])
                    label:setText((function() if (("+") == parameters[2]) then return require("allbinary_java").to_string(label:Text()) .. require("allbinary_java").to_string(content) else return content end end)())
                    return
                elseif switch_value == "TiledSpriteObject::Opacity" or switch_value == "SetX" or switch_value == "SetY" then
                    eventAction = (function() if (type == "SetX") then return "MettreX" else return (function() if (type == "SetY") then return "MettreY" else return (function() if (type == "TiledSpriteObject::Opacity") then return "Opacity" else return type end end)() end end)() end end)()
                    actionArgs = Arrays.copyOf(parameters, (parameters.n or #parameters))
                    if (type == "SetX") or (type == "SetY") then
                        actionArgs[3] = require("java.lang.Double").toString(self:number(parameters[3]))
                    end
                    action = GDInstruction.new(self.scene, self.game_pGDExtensionExpression, java_new_array(nil, 0), eventAction, false, actionArgs)
                    action.arguments:putAll(self.arguments)
                    action:execute()
                    return
                elseif switch_value == "RotateTowardAngle" then
                    turning = self:target(parameters[1])
                    difference = require("java.lang.Math").IEEEremainder(self:number(parameters[2]) - (turning.gdObject:Angle() + 0.0), 360.0)
                    speedLimit = math.abs(self:number(parameters[3]))
                    maxTurn = (function() if rawequal(speedLimit, 0.0) then return 180 else return speedLimit * self.util:TimeDelta() end end)()
                    self.state.eventForces:rotate(turning, java_fmax(-(maxTurn), java_fmin(maxTurn, difference)))
                    return
                elseif switch_value == "SetAngle" then
                    rotated = self:target(parameters[1])
                    rotated.gdObject:setAngle((((java_round_l(self:number(parameters[3]))) + 0x8000 & 0xFFFF) - 0x8000), rotated)
                    return
                elseif switch_value == "AddForceTowardPosition" or switch_value == "RotateTowardPosition" then
                    aimed = self:target(parameters[1])
                    dx = self:number(parameters[2]) - (aimed.gdObject:CenterX() + 0.0)
                    dy = self:number(parameters[3]) - (aimed.gdObject:CenterY() + 0.0)
                    if rawequal(dx, 0.0) and rawequal(dy, 0.0) then
                        return
                    end
                    direction = math.deg(math.atan(dy, dx))
                    if (("AddForceTowardPosition") == type) then
                        self.state.eventForces:add(aimed, direction, self:number(parameters[4]))
                    else
                        local current = (aimed.gdObject:Angle() + 0.0)
                        local speed = math.abs(self:number(parameters[4]))
                        local limit = (function() if rawequal(speed, 0.0) then return 180 else return speed * self.util:TimeDelta() end end)()
                        local turn = require("java.lang.Math").IEEEremainder(direction - current, 360)
                        aimed.gdObject:setAngle((((java_round_l(current + java_fmax(-(limit), java_fmin(limit, turn)))) + 0x8000 & 0xFFFF) - 0x8000), aimed)
                    end
                    return
                elseif switch_value == "AddForceAL" then
                    self.state.eventForces:add(self:target(parameters[1]), self:number(parameters[2]), self:number(parameters[3]))
                    return
                elseif switch_value == "ClearForces" or switch_value == "Arreter" then
                    self.state.eventForces:stop(self:target(parameters[1]))
                    return
                elseif switch_value == "SetNumberVariable" then
                    if self:hasBehaviorField(parameters[1]) then
                        self:assign(self:target("Object").gdObject, self:fieldPath(parameters[1]), parameters[2], parameters[3])
                        return
                    end
                    self:assign(parameters[1], parameters[2], parameters[3])
                    return
                elseif switch_value == "SetBooleanVariable" then
                    if self:hasBehaviorField(parameters[1]) then
                        self.variables:set(self:target("Object").gdObject, self:fieldPath(parameters[1]), self:truth(parameters[2]))
                        return
                    end
                    
                elseif switch_value == "SetStringVariable" then
                    if not (self:hasBehaviorField(parameters[1])) and (("=") == parameters[2]) then
                        self.variables:set(self.scene, self:indexedPath(parameters[1]), self:text(parameters[3]))
                        return
                    end
                    if self:hasBehaviorField(parameters[1]) then
                        local prefix = (function() if (("+") == parameters[2]) then return require("allbinary_java").to_string(self:behaviorField(parameters[1])) else return "" end end)()
                        self.variables:set(self:target("Object").gdObject, self:fieldPath(parameters[1]), require("allbinary_java").to_string(prefix) .. require("allbinary_java").to_string(self:text(parameters[3])))
                        return
                    end
                    
                elseif switch_value == "PlaySound" then
                    self.game_pGDExtensionExpression:playExtensionSound(parameters[2])
                    return
                elseif switch_value == "SceneVariablePushNumber" or switch_value == "SceneVariableRemoveAt" or switch_value == "GlobalVariableRemoveAt" or switch_value == "GlobalVariablePushString" or switch_value == "PushStringToObjectVariable" or switch_value == "CopyVariableToArgument" or switch_value == "CopyVariableToArgument2" or switch_value == "CopyArgumentToVariable" or switch_value == "CopyArgumentToVariable2" or switch_value == "SetZOrder" or switch_value == "VariableRemoveChild" then
                    operation = (function() if (("CopyArgumentToVariable") == type) then return "CopyArgumentToVariable2" else return type end end)()
                    copyOut = (type == "CopyVariableToArgument") or (type == "CopyVariableToArgument2")
                    operands = (function() if copyOut then return {parameters[1], self:indexedPath(parameters[2])} else return parameters end end)()
                    instruction = GDInstruction.new(self.scene, self.game_pGDExtensionExpression, java_new_array(nil, 0), operation, false, operands)
                    instruction.arguments:putAll(self.arguments)
                    instruction:execute()
                    return
                elseif switch_value == "ResetTimer" then
                    self.state:resetTimer(self:text(parameters[2]))
                    return
                elseif switch_value == "RemoveTimer" then
                    self.state:removeTimer(self:text(parameters[2]))
                    return
                elseif switch_value == "ModVarGlobal" then
                    self:assign(self.game_pGDExtensionExpression, self:indexedPath(parameters[1]), parameters[2], parameters[3])
                    return
                elseif switch_value == "ModVarGlobalTxt" then
                    do
                        local path = self:indexedPath(parameters[1])
                        local before = (function() if (("+") == parameters[2]) and self.variables:has(self.game_pGDExtensionExpression, path) then return require("allbinary_java").to_string(self.variables:get(self.game_pGDExtensionExpression, path)) else return "" end end)()
                        self.variables:set(self.game_pGDExtensionExpression, path, require("allbinary_java").to_string(before) .. require("allbinary_java").to_string(self:text(parameters[3])))
                        return
                    end
                elseif switch_value == "SetGlobalVariableAsBoolean" then
                    self.variables:set(self.game_pGDExtensionExpression, self:indexedPath(parameters[1]), self:truth(parameters[2]))
                    return
                elseif switch_value == "ResetObjectTimer" then
                    self.state:resetObjectTimer(self:target(parameters[1]), self:text(parameters[2]))
                    return
                elseif switch_value == "RemoveObjectTimer" then
                    self.state:removeObjectTimer(self:target(parameters[1]), self:text(parameters[2]))
                    return
                elseif switch_value == "SetReturnBoolean" then
                    self.returned_pFrame = self:truth(parameters[1])
                    self.hasReturn_pFrame = true
                    return
                elseif switch_value == "SetReturnString" then
                    self.returned_pFrame = self:text(parameters[1])
                    self.hasReturn_pFrame = true
                    return
                elseif switch_value == "EnableEffect" or switch_value == "SetEffectStringParameter" then
                    effect = GDInstruction.new(self.scene, self.game_pGDExtensionExpression, java_new_array(nil, 0), type, false, parameters)
                    effect.arguments:putAll(self.arguments)
                    effect:execute()
                    return
                elseif switch_value == "SetSceneVariableAsBoolean" then
                    self.variables:set(self.scene, self:indexedPath(parameters[1]), self:truth(parameters[2]))
                    return
                elseif switch_value == "Create" then
                    name = parameters[2]
                    if not (self.factories_pFrame:containsKey(name)) then
                        error(require("java.lang.IllegalArgumentException").new("No creation binding for " .. require("allbinary_java").to_string(name)), 0)
                    end
                    created = self.factories_pFrame:get(name):create(self.state, java_int(self:number(parameters[3])), java_int(self:number(parameters[4])), self:text(parameters[5]))
                    self:layers(name):add(created)
                    self:select(name, created)
                    return
                elseif switch_value == "ChangeWidth" or switch_value == "ChangeHeight" then
                    target = self:target(parameters[1])
                    size = java_int(self:number(parameters[3]))
                    if not ((("=") == parameters[2])) then
                        error(require("java.lang.UnsupportedOperationException").new(require("allbinary_java").to_string(type) .. " " .. require("allbinary_java").to_string(parameters[2])), 0)
                    end
                    target.gdObject:updateSize((function() if (type == "ChangeWidth") then return size else return target.gdObject.width end end)(), (function() if (type == "ChangeHeight") then return size else return target.gdObject.height end end)())
                    target:updateSize()
                    return
                elseif switch_value == "Delete" then
                    for java_i_N110413, anyType in require("allbinary_java").each(self:layers(parameters[1])) do
                        if not (anyType:isDestroyed()) then
                            anyType:setDestroyed(true)
                        end
                    end
                    self:layers(parameters[1]):clear()
                    if (("Object") == parameters[1]) and self.arguments:containsKey("Behavior") then
                        self.receiverDeleted_pFrame = true
                    end
                    self.arguments:remove(parameters[1])
                    return
                elseif switch_value == "TopDownMovementBehavior::SimulateLeftKey" or switch_value == "TopDownMovementBehavior::SimulateRightKey" or switch_value == "TopDownMovementBehavior::SimulateUpKey" or switch_value == "TopDownMovementBehavior::SimulateDownKey" then
                    self.state.topDown:control(self:target(parameters[1]), string.sub(type, (((string.find(type, "::Simulate", 1, true) or 0) - 1) + 10) + 1, #type - 3))
                    return
                elseif switch_value == "PlatformBehavior::SimulateRightKey" or switch_value == "PlatformBehavior::SimulateLeftKey" then
                    self.state.platforms:control(self:target(parameters[1]), (function() if ("RightKey" == "" or string.sub(type, -#"RightKey") == "RightKey") then return "Right" else return "Left" end end)())
                    return
                elseif switch_value == "PlatformBehavior::MaxSpeed" then
                    self.state.platforms:setMaximumSpeed(self:target(parameters[1]), self:number(parameters[4]))
                    return
                elseif switch_value == "PlatformBehavior::IgnoreDefaultControls" then
                    self.state.platforms:ignoreControls(self:target(parameters[1]), self:truth(parameters[3]))
                    return
                elseif switch_value == "PlatformBehavior::ChangePlatformType" then
                    self.state.platforms:jumpThrough(self:target(parameters[1]), (("Jumpthru") == self:text(parameters[3])))
                    return
                elseif switch_value == "SetBooleanObjectVariable" or switch_value == "SetObjectVariableAsBoolean" then
                    self.variables:set(self:target(parameters[1]).gdObject, parameters[2], self:truth(parameters[3]))
                    return
                elseif switch_value == "SeparateFromObjects" then
                    for java_i_N111568, other in require("allbinary_java").each(self:layers(parameters[2])) do
                        self:separate(self:target(parameters[1]), other)
                    end
                    return
                elseif switch_value == "SetStringObjectVariable" then
                    ownerLayer = self:target(parameters[1])
                    fieldName = self:indexedPath(parameters[2])
                    prefix = (function() if (("+") == parameters[3]) and self.variables:has(ownerLayer.gdObject, fieldName) then return require("allbinary_java").to_string(self.variables:get(ownerLayer.gdObject, fieldName)) else return "" end end)()
                    self.variables:set(ownerLayer.gdObject, fieldName, require("allbinary_java").to_string(prefix) .. require("allbinary_java").to_string(self:text(parameters[4])))
                    return
                elseif switch_value == "SetNumberObjectVariable" or switch_value == "ModVarObjet" then
                    self:assign(self:target(parameters[1]).gdObject, parameters[2], parameters[3], parameters[4])
                    return
                else
                    
                end
                ::switch_N102444::
            end
            if (string.sub(type, 1, #"PrimitiveDrawing::") == "PrimitiveDrawing::") then
                self:draw(string.sub(type, (#("PrimitiveDrawing::")) + 1), parameters)
                return
            end
            if (type == "Montre") or (type == "Cache") or (type == "Show") or (type == "Hide") then
                self:target(parameters[1]):setVisible((type == "Montre") or (type == "Show"))
                return
            end
            local separator = type:lastIndexOf("::")
            if separator > 0 then
                local member = string.sub(type, ((((separator + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)
                if (string.sub(member, 1, #"SetProperty") == "SetProperty") and rawequal((parameters.n or #parameters), 3) then
                    local behavior = require("allbinary_java").to_string(self.arguments:getOrDefault(parameters[2], parameters[2]))
                    local path = self:propertyPath(behavior, string.sub(member, (#("SetProperty")) + 1))
                    self.variables:set(self:target(parameters[1]).gdObject, path, self:truth(parameters[3]))
                    return
                end
                if (string.sub(member, 1, #"SetProperty") == "SetProperty") and rawequal((parameters.n or #parameters), 4) then
                    local behavior = require("allbinary_java").to_string(self.arguments:getOrDefault(parameters[2], parameters[2]))
                    local path = self:propertyPath(behavior, string.sub(member, (#("SetProperty")) + 1))
                    local owner = self:target(parameters[1]).gdObject
                    if (type(self.variables:get(owner, path)) == "string") then
                        self.variables:set(owner, path, self:text(parameters[4]))
                    else
                        self:assign(owner, path, parameters[3], parameters[4])
                    end
                    return
                end
                if (parameters.n or #parameters) >= 4 and require("allbinary_java").equals(parameters[3], "=") then
                    local node = self.game_pGDExtensionExpression:extensionNode(require("allbinary_java").to_string(type:replace("::", "__")) .. "GDNode", self.registry_pFrame)
                    local objects = {self, self:target(parameters[1]), parameters[2], require("java.lang.Double").valueOf(self:number(parameters[4]))}
                    node:processExtensionParams(objects, java_typed_array("I", java_new_array(0, 4)), java_typed_array("J", java_new_array(0, 4)), java_typed_array("F", java_new_array(0.0, 4)))
                    return
                end
            end
            if (string.sub(type, 1, #require("allbinary_java").to_string(self.extension) .. "::") == require("allbinary_java").to_string(self.extension) .. "::") then
                self:dispatch(type, parameters)
                return
            end
            error(require("java.lang.UnsupportedOperationException").new("Extension action " .. require("allbinary_java").to_string(type)), 0)
    end
    java_overload(Frame, "action", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or type(java_a1) == "string") and type(java_a2) == "boolean" and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and java_a3.jt == nil and (java_a3[1] == nil or type(java_a3[1]) == "string"))) end, "ClassOrInterfaceType:String,BOOLEAN:,ArrayType:[ClassOrInterfaceType:String")
    

    -- throws Exception
    function Frame:setResult(expression)
            self.result_pFrame = self:number(expression)
    end
    java_overload(Frame, "setResult", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")


function GDExtensionExpression:_init_fields()
    if self.game_pGDExtensionExpression == nil then self.game_pGDExtensionExpression = nil end
    if self.registry_pGDExtensionExpression == nil then self.registry_pGDExtensionExpression = nil end
    if self.names_pGDExtensionExpression == nil then self.names_pGDExtensionExpression = nil end
    self.result_pGDExtensionExpression = 0
end


function GDExtensionExpression._jinit(self, id, game, registry, names)
    java_super_init(GDNode, self, id)
    GDExtensionExpression._init_fields(self)
        -- super(...) made self above
        self.game_pGDExtensionExpression = game
        self.names_pGDExtensionExpression = names
        self.registry_pGDExtensionExpression = registry
    return self
end

function GDExtensionExpression.new(...)
    local self = setmetatable({}, GDExtensionExpression)
    GDExtensionExpression._jinit(self, ...)
    return self
end


function GDExtensionExpression:processExtensionParams(objects, ints, longs, floats)
        local frame = Frame.new(GDSceneGlobals.current(), self.game_pGDExtensionExpression, self.registry_pGDExtensionExpression)
        if not rawequal(objects, nil) and (objects.n or #objects) > 0 and java_instanceof(objects[1], HashMap) then
            for java_i_N66419, entry in require("allbinary_java").each((objects[1]):entrySet()) do
                if java_instanceof(entry:getValue(), GDGameLayer) then
                    frame:bind(require("allbinary_java").to_string(entry:getKey()), entry:getValue())
                end
            end
        end
        for i = 1, (self.names_pGDExtensionExpression.n or #self.names_pGDExtensionExpression) - 1 do
            if not rawequal(objects, nil) and i < (objects.n or #objects) and not rawequal(objects[i + 1], nil) then
                frame:bind(self.names_pGDExtensionExpression[i + 1], objects[i + 1])
            elseif not rawequal(ints, nil) and i < (ints.n or #ints) then
                frame:bind(self.names_pGDExtensionExpression[i + 1], ints[i + 1])
            end
        end
        local try_ok, try_error, try_value = pcall(function()
            if not rawequal(objects, nil) and (objects.n or #objects) > 0 and java_instanceof(objects[1], table) then
                for java_i_N67119, entry in require("allbinary_java").each(objects[1]) do
                    frame:defaultValue(entry[1], entry[2], entry[3])
                end
            end
            self:evaluate(frame)
            self.result_pGDExtensionExpression = (function() if frame.hasReturn_pFrame then return frame.returned_pFrame else return require("java.lang.Double").valueOf(frame.result_pFrame) end end)()
            do return "__jreturn", true end
        end)
        if not try_ok then
            try_error = require("allbinary_java").throwable(try_error)
            if require("allbinary_java").catches(try_error, "Exception") then
                try_ok = true
                local problem = try_error
            error(require("java.lang.IllegalStateException").new(problem), 0)
            end
        end
        if not try_ok then error(try_error, 0) end
        if try_ok and try_error == "__jreturn" then return try_value end
end
java_overload(GDExtensionExpression, "processExtensionParams", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or true))) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and (java_a2.jt == nil or java_a2.jt == "I") and (java_a2[1] == nil or math.type(java_a2[1]) == "integer"))) and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and (java_a3.jt == nil or java_a3.jt == "J") and (java_a3[1] == nil or math.type(java_a3[1]) == "integer"))) and (java_a4 == nil or (type(java_a4) == "table" and getmetatable(java_a4) == nil and (java_a4.jt == nil or java_a4.jt == "F") and (java_a4[1] == nil or type(java_a4[1]) == "number"))) end, "ArrayType:[ClassOrInterfaceType:Any,ArrayType:[INT:,ArrayType:[LONG:,ArrayType:[FLOAT:")


-- throws Exception
function GDExtensionExpression:applyTo(caller, layer, defaults)
        local args = java_new_array(nil, (self.names_pGDExtensionExpression.n or #self.names_pGDExtensionExpression))
        args[1] = defaults
        args[2] = layer
        args[3] = caller:p(1)
        for i = 3, (args.n or #args) - 1 do
            local argument = caller:p(i - 1)
            if self:numericParameter(i) then
                args[i + 1] = require("java.lang.Double").valueOf(caller:n(i - 1))
            else
                args[i + 1] = argument
            end
        end
        self:processExtensionParams(args, java_typed_array("I", java_new_array(0, (args.n or #args))), java_typed_array("J", java_new_array(0, (args.n or #args))), java_typed_array("F", java_new_array(0.0, (args.n or #args))))
end
java_overload(GDExtensionExpression, "applyTo", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDInstruction")) and (java_a2 == nil or java_is(java_a2, "GDGameLayer")) and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and java_a3.jt == nil and (java_a3[1] == nil or type(java_a3[1]) == "table"))) end, "ClassOrInterfaceType:GDInstruction,ClassOrInterfaceType:GDGameLayer,ArrayType:[ArrayType:")


-- throws Exception
function GDExtensionExpression:processBehavior(scene, params, types, index, picks, ...)
        local factories = (function(...) local java_n, java_a = select("#", ...), ... if java_n == 1 and type(java_a) == "table" and getmetatable(java_a) == nil then return java_a end return table.pack(...) end)(...)
        local frame = Frame.new(scene, self.game_pGDExtensionExpression, self.registry_pGDExtensionExpression)
        local layers = ArrayList.new()
        frame.context = picks
        frame:collect(params[1], layers)
        for i = 0, layers:size() - 1 do
            do
            local layer = layers:get(i)
            if index >= 0 and not rawequal(i, index) then
                goto continue_N68577
            end
            if (picks.n or #picks) > 0 and not (GDExtensionExpression.contains(picks, layer)) and GDExtensionExpression.hasSelection(picks, layers) then
                goto continue_N68577
            end
            local args = java_new_array(nil, (self.names_pGDExtensionExpression.n or #self.names_pGDExtensionExpression))
            args[2] = layer
            do
                local p = 1
                while p < (types.n or #types) and p < (params.n or #params) do
                if ((("objectListOrEmptyIfJustDeclared") == types[p + 1]) or (("objectList") == types[p + 1])) and (factories.n or #factories) > 0 then
                    args[p + 1 + 1] = factories[1]
                elseif (("expression") == types[p + 1]) then
                    args[p + 1 + 1] = require("java.lang.Double").valueOf(frame:number(params[p + 1]))
                else
                    args[p + 1 + 1] = frame:text(params[p + 1])
                end
                p = (((p + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
            end
            if rawequal((args.n or #args), ((((types.n or #types) + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) and (("Value") == self.names_pGDExtensionExpression[(self.names_pGDExtensionExpression.n or #self.names_pGDExtensionExpression) - 1 + 1]) and (params.n or #params) > (types.n or #types) then
                local valueIndex = (function() if (("=") == params[(types.n or #types) - 1 + 1]) then return (types.n or #types) else return ((((types.n or #types) + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
                if valueIndex < (params.n or #params) then
                    args[(args.n or #args) - 1 + 1] = frame:number(params[valueIndex + 1])
                end
            end
            self:processExtensionParams(args, java_typed_array("I", java_new_array(0, (args.n or #args))), java_typed_array("J", java_new_array(0, (args.n or #args))), java_typed_array("F", java_new_array(0.0, (args.n or #args))))
            end
            ::continue_N68577::
        end
        return true
end


function GDExtensionExpression.contains(picks, layer)
        for java_i_N70271, picked in require("allbinary_java").each(picks) do
            if rawequal(picked, layer) then
                return true
            end
        end
        return false
end


function GDExtensionExpression.hasSelection(picks, layers)
        for java_i_N70454, picked in require("allbinary_java").each(picks) do
            if layers:contains(picked) then
                return true
            end
        end
        return false
end


-- throws Exception
function GDExtensionExpression:initializeBehavior(layers, behavior, defaults)
        local variables = GDSceneGlobals.current().instructions.variables
        local initialized = "__behavior." .. require("allbinary_java").to_string(behavior) .. ".__initialized"
        for i = 0, layers:size() - 1 do
            do
            local layer = layers:get(i)
            if variables:has(layer.gdObject, initialized) then
                goto continue_N70780
            end
            local parameters = {defaults, layer, behavior}
            self:processExtensionParams(parameters, java_typed_array("I", java_new_array(0, 3)), java_typed_array("J", java_new_array(0, 3)), java_typed_array("F", java_new_array(0.0, 3)))
            variables:set(layer.gdObject, initialized, true)
            end
            ::continue_N70780::
        end
end
java_overload(GDExtensionExpression, "initializeBehavior", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "BasicArrayList")) and (java_a2 == nil or type(java_a2) == "string") and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and java_a3.jt == nil and (java_a3[1] == nil or type(java_a3[1]) == "table"))) end, "ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:String,ArrayType:[ArrayType:")


function GDExtensionExpression:stepBehavior(layers, behavior, defaults)
        for i = 0, layers:size() - 1 do
            do
            local layer = layers:get(i)
            if not (GDSceneGlobals.current().instructions:enabled(layer, behavior)) then
                goto continue_N71317
            end
            local parameters = {defaults, layer, behavior}
            self:processExtensionParams(parameters, java_typed_array("I", java_new_array(0, 3)), java_typed_array("J", java_new_array(0, 3)), java_typed_array("F", java_new_array(0.0, 3)))
            end
            ::continue_N71317::
        end
end
java_overload(GDExtensionExpression, "stepBehavior", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "BasicArrayList")) and (java_a2 == nil or type(java_a2) == "string") and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and java_a3.jt == nil and (java_a3[1] == nil or type(java_a3[1]) == "table"))) end, "ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:String,ArrayType:[ArrayType:")


function GDExtensionExpression:operatorGetter()
        return ""
end
java_overload(GDExtensionExpression, "operatorGetter", 0, nil, "")


function GDExtensionExpression:numericParameter(position)
        return false
end
java_overload(GDExtensionExpression, "numericParameter", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


-- throws Exception
function GDExtensionExpression:evaluate(frame)
        error(require("java.lang.UnsupportedOperationException").new("Missing expression body"), 0)
end
java_overload(GDExtensionExpression, "evaluate", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Frame")) end, "ClassOrInterfaceType:Frame")


function GDExtensionExpression:getReturnValue()
        return self.result_pGDExtensionExpression
end
java_overload(GDExtensionExpression, "getReturnValue", 0, nil, "")

return GDExtensionExpression

