--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDGameStartCanvas = {}
package.loaded["org.allbinary.game.canvas.GDGameStartCanvas"] = GDGameStartCanvas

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

local GDGameSoftwareInfo = java_lazy("org.allbinary.game.canvas.GDGameSoftwareInfo")
local GDGameMenuPaintable = java_lazy("org.allbinary.game.canvas.GDGameMenuPaintable")
local CommandListener = java_lazy("javax.microedition.lcdui.CommandListener")
local NullCommandListener = java_lazy("javax.microedition.lcdui.NullCommandListener")
local GDGameStaticInitializerFactory = java_lazy("org.allbinary.game.init.GDGameStaticInitializerFactory")
local GDGameLayerManager = java_lazy("org.allbinary.game.layer.GDGameLayerManager")
local PreLogUtil = java_lazy("org.allbinary.logic.communication.log.PreLogUtil")
local GameInfo = java_lazy("org.allbinary.game.GameInfo")
local GameMode = java_lazy("org.allbinary.game.GameMode")
local GameTypeFactory = java_lazy("org.allbinary.game.GameTypeFactory")
local PlayerTypesFactory = java_lazy("org.allbinary.game.PlayerTypesFactory")
local GameSpeed = java_lazy("org.allbinary.game.configuration.GameSpeed")
local DemoCanvas = require("org.allbinary.game.displayable.canvas.DemoCanvas")
local GameCanvasRunnableInterface = java_lazy("org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local ColorFillPaintableFactory = java_lazy("org.allbinary.game.paint.ColorFillPaintableFactory")
local BasicHighScoresFactory = java_lazy("org.allbinary.game.score.BasicHighScoresFactory")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local FormPaintable = java_lazy("org.allbinary.graphics.form.FormPaintable")
local NullInitUpdatePaintable = java_lazy("org.allbinary.graphics.paint.NullInitUpdatePaintable")
local NullPaintable = java_lazy("org.allbinary.graphics.paint.NullPaintable")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")
local GDGameGameCanvas = java_lazy("org.allbinary.game.canvas.GDGameGameCanvas")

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

-- class table GDGameStartCanvas is declared before the requires
GDGameStartCanvas.__index = GDGameStartCanvas
GDGameStartCanvas.className = "GDGameStartCanvas"
GDGameStartCanvas.javaClassName = "org.allbinary.game.canvas.GDGameStartCanvas"
setmetatable(GDGameStartCanvas, {__index = DemoCanvas})

function GDGameStartCanvas:_init_fields()
    self.WAIT_pGDGameStartCanvas = ((((GameSpeed.getInstance():getDelay() * 3)) // (1 << (1))))
end


function GDGameStartCanvas._jinit(self, abeClientInformation, commandListener)
    java_super_init(DemoCanvas, self, abeClientInformation, commandListener, BasicHighScoresFactory.new(abeClientInformation, GDGameSoftwareInfo.getInstance()), NullPaintable.getInstance(), NullInitUpdatePaintable.getInstance(), GDGameStaticInitializerFactory.new(), false)
    GDGameStartCanvas._init_fields(self)
        -- super(...) made self above
        self:setWait(self.WAIT_pGDGameStartCanvas)
        GD0SpecialAnimation.getInstance(self, AllBinaryGameLayerManager.getNullInstance())
    return self
end

function GDGameStartCanvas.new(...)
    local self = setmetatable({}, GDGameStartCanvas)
    GDGameStartCanvas._jinit(self, ...)
    return self
end


-- throws Exception
function GDGameStartCanvas:initPostPaint()
        self:setBasicGameDemoPaintable(GDGameMenuPaintable.new(FormPaintable.new(self:getMenuForm())))
        self:setSpecialAnimationInterface(GD0SpecialAnimation.getInstance())
        self:setDefaultPaintableInterface(ColorFillPaintableFactory.getInstance():getInstance(BasicColorFactory.getInstance().RED, false))
end
java_overload(GDGameStartCanvas, "initPostPaint", 0, nil, "")


function GDGameStartCanvas:getNextRandom()
        PreLogUtil.put("******************Demo Next Random Is Always 1", self, "getNextRandom")
        return 1
end
java_overload(GDGameStartCanvas, "getNextRandom", 0, nil, "")


-- throws Exception
function GDGameStartCanvas:createGameLayerManager(randomValue)
        local gameInfo = GameInfo.new(GameTypeFactory.getInstance().BOT, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, GDGameLayerManager.MAX_LEVEL, randomValue)
        local basicColorFactory = BasicColorFactory.getInstance()
        return GDGameLayerManager.new(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo)
end
java_overload(GDGameStartCanvas, "createGameLayerManager", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


-- throws Exception
function GDGameStartCanvas:createRunnable(randomValue)
        return GDGameGameCanvas.new(self.abeClientInformation, NullCommandListener.NULL_COMMAND_LISTENER, self:createGameLayerManager(self:getNextRandom()))
end
java_overload(GDGameStartCanvas, "createRunnable", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")

return GDGameStartCanvas

