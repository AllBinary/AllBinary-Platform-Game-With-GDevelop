--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPositionTweens = {}
JR.loaded["org.allbinary.game.canvas.GDPositionTweens"] = GDPositionTweens

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Number = JR.java_lazy("java.lang.Number")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local ArrayList = java_lazy("java.util.ArrayList")
local HashSet = java_lazy("java.util.HashSet")
local WeakHashMap = java_lazy("java.util.WeakHashMap")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local GDInstructionVariables = java_lazy("org.allbinary.game.canvas.GDInstructionVariables")
local GDSceneGlobals = java_lazy("org.allbinary.game.canvas.GDSceneGlobals")
local CameraTransition, SceneTransition, Transition, VariableTransition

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

-- Updates position relative to the layer's current position, including camera scrolling. 
-- class table GDPositionTweens is declared before the requires
GDPositionTweens.__index = GDPositionTweens
GDPositionTweens.className = "GDPositionTweens"
GDPositionTweens.javaClassName = "org.allbinary.game.canvas.GDPositionTweens"
CameraTransition = {}
    CameraTransition.__index = CameraTransition
    CameraTransition.className = "CameraTransition"
    CameraTransition.javaClassName = "org.allbinary.game.canvas.GDPositionTweens$CameraTransition"
    GDPositionTweens.CameraTransition = CameraTransition

    function CameraTransition:_init_fields()
        if self.state == nil then self.state = nil end
        if self.name_f == nil then self.name_f = nil end
        if self.layer == nil then self.layer = nil end
        if self.easing == nil then self.easing = nil end
        if self.fromX == nil then self.fromX = 0 end
        if self.fromY == nil then self.fromY = 0 end
        if self.toX == nil then self.toX = 0.0 end
        if self.toY == nil then self.toY = 0.0 end
        if self.start_f == nil then self.start_f = 0 end
        if self.duration == nil then self.duration = 0 end
    end
    

    function CameraTransition._jinit(self, state, name, layer, x, y, easing, duration)
        CameraTransition._init_fields(self)
            self.state = state
            self.name_f = name
            self.layer = layer
            self.easing = easing
            self.fromX = state:cameraLeft(layer)
            self.fromY = state:cameraTop(layer)
            self.toX = x
            self.toY = y
            self.start_f = state:sceneTime()
            self.duration = duration
        return self
    end

    function CameraTransition.new(...)
        local self = setmetatable({}, CameraTransition)
        CameraTransition._jinit(self, ...)
        return self
    end
    

    function CameraTransition:update(now)
            local t = (function() if self.duration <= 0 then return 1 else return math.max(0, math.min(1, ((now - self.start_f) + 0.0) / (self.duration + 0.0))) end end)()
            local progress = (function() if t >= 1.0 then return 1 else return GDPositionTweens.eased(t, self.easing) end end)()
            self.state:centerWorldView(self.layer, JR.toint(math.floor((self.fromX + 0.0) + (self.toX - (self.fromX + 0.0)) * progress + 0.5)), JR.toint(math.floor((self.fromY + 0.0) + (self.toY - (self.fromY + 0.0)) * progress + 0.5)))
            return t >= 1.0
    end

SceneTransition = {}
    SceneTransition.__index = SceneTransition
    SceneTransition.className = "SceneTransition"
    SceneTransition.javaClassName = "org.allbinary.game.canvas.GDPositionTweens$SceneTransition"
    GDPositionTweens.SceneTransition = SceneTransition

    function SceneTransition:_init_fields()
        if self.scene_pSceneTransition == nil then self.scene_pSceneTransition = nil end
        if self.variables_pSceneTransition == nil then self.variables_pSceneTransition = nil end
        if self.name_f_pSceneTransition == nil then self.name_f_pSceneTransition = nil end
        if self.path_pSceneTransition == nil then self.path_pSceneTransition = nil end
        if self.easing_pSceneTransition == nil then self.easing_pSceneTransition = nil end
        if self.initial_pSceneTransition == nil then self.initial_pSceneTransition = 0.0 end
        if self.target_pSceneTransition == nil then self.target_pSceneTransition = 0.0 end
        if self.start_f_pSceneTransition == nil then self.start_f_pSceneTransition = 0 end
        if self.duration_pSceneTransition == nil then self.duration_pSceneTransition = 0 end
    end
    

    function SceneTransition._jinit(self, scene, variables, name, path, target, easing, start, duration)
        SceneTransition._init_fields(self)
            self.scene_pSceneTransition = scene
            self.variables_pSceneTransition = variables
            self.name_f_pSceneTransition = name
            self.path_pSceneTransition = path
            self.target_pSceneTransition = target
            self.easing_pSceneTransition = easing
            self.start_f_pSceneTransition = start
            self.duration_pSceneTransition = duration
            local value = variables:get(scene, path)
            self.initial_pSceneTransition = (function() if JR.instanceof_lang(value, "Number") then return ((value) + 0.0) else return 0 end end)()
        return self
    end

    function SceneTransition.new(...)
        local self = setmetatable({}, SceneTransition)
        SceneTransition._jinit(self, ...)
        return self
    end
    

    -- throws Exception
    function SceneTransition:update(now)
            local t = (function() if self.duration_pSceneTransition <= 0 then return 1 else return math.min(1, math.max(0, ((now - self.start_f_pSceneTransition) + 0.0) / (self.duration_pSceneTransition + 0.0))) end end)()
            local value = (function() if t >= 1.0 then return self.target_pSceneTransition else return JR.add(self.initial_pSceneTransition, (self.target_pSceneTransition - self.initial_pSceneTransition) * GDPositionTweens.eased(t, self.easing_pSceneTransition)) end end)()
            self.variables_pSceneTransition:set(self.scene_pSceneTransition, self.path_pSceneTransition, value)
            return t >= 1.0
    end

Transition = {}
    Transition.__index = Transition
    Transition.className = "Transition"
    Transition.javaClassName = "org.allbinary.game.canvas.GDPositionTweens$Transition"
    GDPositionTweens.Transition = Transition

    function Transition:_init_fields()
        if self.layer == nil then self.layer = nil end
        if self.owner == nil then self.owner = nil end
        if self.name_f == nil then self.name_f = nil end
        if self.horizontal == nil then self.horizontal = false end
        if self.distance == nil then self.distance = 0.0 end
        if self.angular == nil then self.angular = false end
        if self.resizing == nil then self.resizing = false end
        if self.scaling == nil then self.scaling = false end
        if self.initialScaleX == nil then self.initialScaleX = 0.0 end
        if self.initialScaleY == nil then self.initialScaleY = 0.0 end
        if self.initialSize == nil then self.initialSize = 0 end
        if self.alpha == nil then self.alpha = false end
        if self.initialOpacity == nil then self.initialOpacity = 0.0 end
        if self.initialAngle == nil then self.initialAngle = 0 end
        if self.easing == nil then self.easing = nil end
        if self.start_f == nil then self.start_f = 0 end
        if self.duration == nil then self.duration = 0 end
        if self.destroy == nil then self.destroy = false end
        if self.advanced == nil then self.advanced = 0 end
        if self.otherDistance == nil then self.otherDistance = 0.0 end
        if self.otherAdvanced == nil then self.otherAdvanced = 0 end
    end
    

    function Transition._jinit(self, layer, name, horizontal, target, easing, start, duration, destroy)
        Transition._init_fields(self)
            self.layer = layer
            self.owner = layer.gdObject
            self.name_f = name
            self.horizontal = horizontal
            self.distance = target - (((function() if horizontal then return layer:getXP() else return layer:getYP() end end)()) + 0.0)
            self.easing = easing
            self.start_f = start
            self.duration = duration
            self.destroy = destroy
        return self
    end

    function Transition.new(...)
        local self = setmetatable({}, Transition)
        Transition._jinit(self, ...)
        return self
    end
    

    function Transition:progress(now)
            return (function() if self.duration <= 0 then return 1.0 else return math.max(0, math.min(1, ((now - self.start_f) + 0.0) / (self.duration + 0.0))) end end)()
    end
    

    -- throws Exception
    function Transition:update(now)
            if not rawequal(self.layer.gdObject, self.owner) or self.layer:isDestroyed() then
                return true
            end
            local t = self:progress(now)
            self:apply(GDPositionTweens.eased(t, self.easing))
            if t >= 1.0 and self.destroy then
                self.layer:setDestroyed(true)
            end
            return t >= 1.0
    end
    

    -- throws Exception
    function Transition:apply(progress)
            local amount = JR.toint(math.floor(self.distance * progress + 0.5))
            local delta = (((amount - self.advanced) + 2147483648) % 4294967296 - 2147483648)
            self.advanced = amount
            local otherAmount = JR.toint(math.floor(self.otherDistance * progress + 0.5))
            local otherDelta = (((otherAmount - self.otherAdvanced) + 2147483648) % 4294967296 - 2147483648)
            self.otherAdvanced = otherAmount
            if self.scaling then
                self.owner.scaleX = (self.initialScaleX + self.distance * progress)
                self.owner.scaleY = (self.initialScaleY + self.otherDistance * progress)
                self.layer:updateGDObject(0)
            elseif self.resizing then
                local dimension = math.max(0, (((self.initialSize + amount) + 2147483648) % 4294967296 - 2147483648))
                self.layer.gdObject:updateSize((function() if self.horizontal then return dimension else return self.layer.gdObject.width end end)(), (function() if self.horizontal then return self.layer.gdObject.height else return dimension end end)())
                self.layer:updateSize()
            elseif self.alpha then
                self.layer.gdObject.opacity = (self.initialOpacity + self.distance * progress)
                self.layer:updateGDObject(0)
            elseif self.angular then
                if delta ~= 0 then
                    self.layer.gdObject:setAngle((JR.band((self.initialAngle + amount) + 0x8000, 0xFFFF) - 0x8000), self.layer)
                end
            elseif delta ~= 0 or otherDelta ~= 0 then
                self.layer:setPosition(JR.add(self.layer:getXP(), ((function() if self.horizontal then return delta else return otherDelta end end)())), JR.add(self.layer:getYP(), ((function() if self.horizontal then return otherDelta else return delta end end)())), self.layer:getZP())
                self.layer:updateGDObject(0)
            end
    end

VariableTransition = {}
    VariableTransition.__index = VariableTransition
    VariableTransition.className = "VariableTransition"
    VariableTransition.javaClassName = "org.allbinary.game.canvas.GDPositionTweens$VariableTransition"
    setmetatable(VariableTransition, {__index = Transition})
    GDPositionTweens.VariableTransition = VariableTransition

    function VariableTransition:_init_fields()
        if self.variables_pVariableTransition == nil then self.variables_pVariableTransition = nil end
        if self.path_pVariableTransition == nil then self.path_pVariableTransition = nil end
        if self.initial_pVariableTransition == nil then self.initial_pVariableTransition = 0.0 end
        if self.target_pVariableTransition == nil then self.target_pVariableTransition = 0.0 end
    end
    

    function VariableTransition._jinit(self, layer, name, path, variables, target, easing, start, duration, destroy)
        java_super_init(Transition, self, layer, name, true, layer:getXP(), easing, start, duration, destroy)
        VariableTransition._init_fields(self)
            -- super(...) made self above
            self.variables_pVariableTransition = variables
            self.path_pVariableTransition = path
            self.target_pVariableTransition = target
            local value = variables:get(self.owner, path)
            self.initial_pVariableTransition = (function() if JR.instanceof_lang(value, "Number") then return ((value) + 0.0) else return 0.0 end end)()
        return self
    end

    function VariableTransition.new(...)
        local self = setmetatable({}, VariableTransition)
        VariableTransition._jinit(self, ...)
        return self
    end
    

    -- throws Exception
    function VariableTransition:apply(progress)
            self.variables_pVariableTransition:set(self.owner, self.path_pVariableTransition, (function() if progress == 1.0 then return self.target_pVariableTransition else return self.initial_pVariableTransition + (self.target_pVariableTransition - self.initial_pVariableTransition) * progress end end)())
    end
    java_overload(VariableTransition, "apply", 1, function(java_a1) return true and type(java_a1) == "number" end, "DOUBLE:")


function GDPositionTweens:_init_fields()
    self.lockObject_pGDPositionTweens = {}
    self.active_pGDPositionTweens = ArrayList.new()
    self.sceneTransitions_pGDPositionTweens = ArrayList.new()
    self.cameraTransitions_pGDPositionTweens = ArrayList.new()
    self.completed_pGDPositionTweens = WeakHashMap.new()
end

function GDPositionTweens._jinit(self)
    GDPositionTweens._init_fields(self)
    return self
end

function GDPositionTweens.new()
    return GDPositionTweens._jinit(setmetatable({}, GDPositionTweens))
end


function GDPositionTweens.eased(t, easing)
        local progress = 0.0
        if (("swingFrom") == easing) or (("easeInBack") == easing) then
            progress = t * t * (2.70158 * t - 1.70158)
        elseif (("swingTo") == easing) or (("easeOutBack") == easing) then
            local u = t - 1.0
            progress = u * u * (2.70158 * u + 1.70158) + 1.0
        elseif (("bouncePast") == easing) then
            local center = (function() if t < 1.0 / 2.75 then return 0 else return (function() if t < 2.0 / 2.75 then return 1.5 else return (function() if t < 2.5 / 2.75 then return 2.25 else return 2.625 end end)() end end)() end end)()
            local distance = 2.75 * t - center
            progress = (function() if center == 0.0 then return distance * distance else return ((function() if center == 1.5 then return 1.25 else return (function() if center == 2.25 then return 1.0625 else return 1.015625 end end)() end end)()) - distance * distance end end)()
        elseif (("easeOutQuad") == easing) then
            progress = t * (2.0 - t)
        elseif (("easeInOutQuad") == easing) then
            progress = (function() if t < 0.5 then return 2.0 * t * t else return 1.0 - 2.0 * (1.0 - t) * (1.0 - t) end end)()
        elseif (("easeInOutCubic") == easing) then
            progress = (function() if t < 0.5 then return 4.0 * t * t * t else return 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t) end end)()
        elseif (("easeInOutSine") == easing) then
            progress = (1.0 - math.cos(t * require("java.lang.Math").PI)) / 2.0
        elseif (("easeOutSine") == easing) then
            progress = math.sin(luau_ldiv(t * require("java.lang.Math").PI, 2))
        elseif (("easeOutExpo") == easing) then
            progress = (function() if t >= 1.0 then return 1 else return 1.0 - ((2) ^ ((-(10) + 0.0) * t)) end end)()
        elseif (("easeOutCubic") == easing) then
            local inverse = 1.0 - t
            progress = 1.0 - inverse * inverse * inverse
        elseif (("easeInCirc") == easing) then
            progress = 1.0 - math.sqrt(math.max(0, 1.0 - t * t))
        elseif (("easeInCubic") == easing) then
            progress = t * t * t
        else
            progress = t
        end
        return progress
end


function GDPositionTweens:startCamera(state, name, layer, x, y, easing, duration)
        do -- synchronized (self.lockObject_pGDPositionTweens)
            for i = self.cameraTransitions_pGDPositionTweens:size() - 1, 0, -1 do
                local prior = self.cameraTransitions_pGDPositionTweens:get(i)
                if require("allbinary_java").equals(prior.name_f, name) or require("allbinary_java").equals(prior.layer, layer) then
                    self.cameraTransitions_pGDPositionTweens:remove(i)
                end
            end
            local camera = CameraTransition.new(state, name, layer, x, y, easing, duration)
            if not (camera:update(camera.start_f)) then
                self.cameraTransitions_pGDPositionTweens:add(camera)
            end
        end
end


-- throws Exception
function GDPositionTweens:startSceneVariable(scene, variables, name, path, target, easing, start, duration)
        do -- synchronized (self.lockObject_pGDPositionTweens)
            for index = self.sceneTransitions_pGDPositionTweens:size() - 1, 0, -1 do
                if require("allbinary_java").equals(self.sceneTransitions_pGDPositionTweens:get(index).name_f, name) then
                    self.sceneTransitions_pGDPositionTweens:remove(index)
                end
            end
            local transition = SceneTransition.new(scene, variables, name, path, target, easing, start, duration)
            if not (transition:update(start)) then
                self.sceneTransitions_pGDPositionTweens:add(transition)
            end
        end
end


-- throws Exception
function GDPositionTweens:startVariable(layer, name, path, variables, target, easing, start, duration, destroy)
        self:schedule(VariableTransition.new(layer, name, path, variables, target, easing, start, duration, destroy))
end


-- throws Exception
function GDPositionTweens:stop(layer, name, finish)
        do -- synchronized (self.lockObject_pGDPositionTweens)
            for index = self.active_pGDPositionTweens:size() - 1, 0, -1 do
                local item = self.active_pGDPositionTweens:get(index)
                if rawequal(item.layer, layer) and require("allbinary_java").equals(item.name_f, name) then
                    self.active_pGDPositionTweens:remove(index)
                    if finish and item:update(item.start_f + item.duration) then
                        self:complete(item)
                    end
                end
            end
        end
end


function GDPositionTweens:clear()
        do -- synchronized (self.lockObject_pGDPositionTweens)
            self.active_pGDPositionTweens:clear()
            self.sceneTransitions_pGDPositionTweens:clear()
            self.cameraTransitions_pGDPositionTweens:clear()
            self.completed_pGDPositionTweens:clear()
        end
end


function GDPositionTweens:finished(layer, name)
        do -- synchronized (self.lockObject_pGDPositionTweens)
            return self.completed_pGDPositionTweens:containsKey(layer.gdObject) and self.completed_pGDPositionTweens:get(layer.gdObject):contains(name)
        end
end


-- throws Exception
function GDPositionTweens:complete(transition)
        if not rawequal(transition.layer.gdObject, transition.owner) or transition.layer:isDestroyed() then
            self.completed_pGDPositionTweens:remove(transition.owner)
            return
        end
        if not (self.completed_pGDPositionTweens:containsKey(transition.layer.gdObject)) then
            self.completed_pGDPositionTweens:put(transition.layer.gdObject, HashSet.new())
        end
        self.completed_pGDPositionTweens:get(transition.layer.gdObject):add(transition.name_f)
end


function GDPositionTweens:progress(layer, name, now)
        do -- synchronized (self.lockObject_pGDPositionTweens)
            for java_i_N77329, item in JR.each(self.active_pGDPositionTweens) do
                if rawequal(item.layer, layer) and rawequal(item.owner, layer.gdObject) and require("allbinary_java").equals(item.name_f, name) then
                    return item:progress(now)
                end
            end
            return (function() if self:finished(layer, name) then return 1.0 else return 0.0 end end)()
        end
end


function GDPositionTweens:playing(layer, name)
        do -- synchronized (self.lockObject_pGDPositionTweens)
            for java_i_N77692, item in JR.each(self.active_pGDPositionTweens) do
                if rawequal(item.layer, layer) and rawequal(item.owner, layer.gdObject) and require("allbinary_java").equals(item.name_f, name) then
                    return true
                end
            end
            return false
        end
end


-- throws Exception
function GDPositionTweens:start(layer, name, horizontal, target, easing, now, duration, destroy)
        self:schedule(Transition.new(layer, name, horizontal, target, easing, now, duration, destroy))
end


-- throws Exception
function GDPositionTweens:startSize(layer, name, width, target, easing, now, duration, destroy)
        local item = Transition.new(layer, name, width, target, easing, now, duration, destroy)
        item.resizing = true
        item.initialSize = (function() if width then return layer.gdObject.width else return layer.gdObject.height end end)()
        item.distance = target - (item.initialSize + 0.0)
        self:schedule(item)
end


-- throws Exception
function GDPositionTweens:startOpacity(layer, name, target, easing, now, duration, destroy)
        local transition = Transition.new(layer, name, true, layer:getXP(), easing, now, duration, destroy)
        transition.alpha = true
        transition.initialOpacity = layer.gdObject.opacity
        transition.distance = math.max(0, math.min(255, target)) - transition.initialOpacity
        self:schedule(transition)
end


-- throws Exception
function GDPositionTweens:startScale(layer, name, x, y, easing, now, duration, destroy)
        local transition = Transition.new(layer, name, true, layer:getXP(), easing, now, duration, destroy)
        transition.scaling = true
        transition.initialScaleX = layer.gdObject.scaleX
        transition.initialScaleY = layer.gdObject.scaleY
        transition.distance = x - transition.initialScaleX
        transition.otherDistance = y - transition.initialScaleY
        layer:setScalable()
        self:schedule(transition)
end


-- throws Exception
function GDPositionTweens:startAngle(layer, name, target, easing, now, duration, destroy)
        local transition = Transition.new(layer, name, true, layer:getXP(), easing, now, duration, destroy)
        transition.angular = true
        transition.initialAngle = layer.gdObject:Angle()
        transition.distance = target - (transition.initialAngle + 0.0)
        self:schedule(transition)
end


-- throws Exception
function GDPositionTweens:startPosition(layer, name, x, y, easing, now, duration, destroy)
        local transition = Transition.new(layer, name, true, x, easing, now, duration, destroy)
        transition.otherDistance = y - (layer:getYP() + 0.0)
        self:schedule(transition)
end


-- throws Exception
function GDPositionTweens:schedule(next)
        do -- synchronized (self.lockObject_pGDPositionTweens)
            for index = self.active_pGDPositionTweens:size() - 1, 0, -1 do
                local item = self.active_pGDPositionTweens:get(index)
                if rawequal(item.layer, next.layer) and require("allbinary_java").equals(item.name_f, next.name_f) then
                    self.active_pGDPositionTweens:remove(index)
                end
            end
            if self.completed_pGDPositionTweens:containsKey(next.layer.gdObject) then
                self.completed_pGDPositionTweens:get(next.layer.gdObject):remove(next.name_f)
            end
            if next:update(next.start_f) then
                self:complete(next)
            else
                self.active_pGDPositionTweens:add(next)
            end
        end
end


-- throws Exception
function GDPositionTweens:update(now)
        do -- synchronized (self.lockObject_pGDPositionTweens)
            for index = self.cameraTransitions_pGDPositionTweens:size() - 1, 0, -1 do
                if self.cameraTransitions_pGDPositionTweens:get(index):update(now) then
                    self.cameraTransitions_pGDPositionTweens:remove(index)
                end
            end
            for index = self.sceneTransitions_pGDPositionTweens:size() - 1, 0, -1 do
                if self.sceneTransitions_pGDPositionTweens:get(index):update(now) then
                    self.sceneTransitions_pGDPositionTweens:remove(index)
                end
            end
            for index = self.active_pGDPositionTweens:size() - 1, 0, -1 do
                local transition = self.active_pGDPositionTweens:get(index)
                if transition:update(now) then
                    self.active_pGDPositionTweens:remove(index)
                    self:complete(transition)
                end
            end
        end
end

return GDPositionTweens

