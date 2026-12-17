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

local GDGameGameCanvas = {}
package.loaded["org.allbinary.game.canvas.GDGameGameCanvas"] = GDGameGameCanvas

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

local CommandListener = java_lazy("javax.microedition.lcdui.CommandListener")
local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local NullCommandListener = java_lazy("javax.microedition.lcdui.NullCommandListener")
local GDGameStaticInitializerFactory = java_lazy("org.allbinary.game.init.GDGameStaticInitializerFactory")
local GameStateFactory = java_lazy("org.allbinary.game.state.GameStateFactory")
local AccelerometerSensorFactory = java_lazy("org.allbinary.input.accelerometer.AccelerometerSensorFactory")
local AllBinaryOrientationSensor = java_lazy("org.allbinary.input.gyro.AllBinaryOrientationSensor")
local GyroSensorFactory = java_lazy("org.allbinary.input.gyro.GyroSensorFactory")
local GDGameSoundsFactory = java_lazy("org.allbinary.media.audio.GDGameSoundsFactory")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer = java_lazy("org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer")
local GameInfo = java_lazy("org.allbinary.game.GameInfo")
local GameTypeFactory = java_lazy("org.allbinary.game.GameTypeFactory")
local IntermissionFactory = java_lazy("org.allbinary.game.IntermissionFactory")
local OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer = java_lazy("org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer")
local CombatGameCanvas = java_lazy("org.allbinary.game.combat.canvas.CombatGameCanvas")
local GameSpeed = java_lazy("org.allbinary.game.configuration.GameSpeed")
local ChangedGameFeatureListener = java_lazy("org.allbinary.game.configuration.event.ChangedGameFeatureListener")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local GameFeature = java_lazy("org.allbinary.game.configuration.feature.GameFeature")
local GameFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.GameFeatureFactory")
local TouchFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.TouchFeatureFactory")
local AllBinaryGameCanvas = require("org.allbinary.game.displayable.canvas.AllBinaryGameCanvas")
local GamePerformanceInitUpdatePaintable = java_lazy("org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable")
local StartIntermissionPaintable = require("org.allbinary.game.displayable.canvas.StartIntermissionPaintable")
local OptimizedGameInputLayerProcessorForCollidableLayer = java_lazy("org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local PlayerGameInputGameLayer = java_lazy("org.allbinary.game.layer.PlayerGameInputGameLayer")
local GroupLayerManagerListener = java_lazy("org.allbinary.game.layer.identification.GroupLayerManagerListener")
local BasicHighScoresFactory = java_lazy("org.allbinary.game.score.BasicHighScoresFactory")
local GameState = java_lazy("org.allbinary.game.state.GameState")
local OptimizedTickableLayerProcessor = java_lazy("org.allbinary.game.tick.OptimizedTickableLayerProcessor")
local ProgressCanvas = java_lazy("org.allbinary.graphics.canvas.transition.progress.ProgressCanvas")
local ProgressCanvasFactory = java_lazy("org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local MyCommandsFactory = java_lazy("org.allbinary.graphics.displayable.command.MyCommandsFactory")
local BaseTouchInput = java_lazy("org.allbinary.input.motion.button.BaseTouchInput")
local GDGameNeededTouchButtonsBuilder = java_lazy("org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder")
local GDGameTouchButtonsBuilder = java_lazy("org.allbinary.input.motion.button.GDGameTouchButtonsBuilder")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")
local AllBinaryVibration = java_lazy("org.allbinary.media.AllBinaryVibration")
local AllBinaryMediaManager = java_lazy("org.allbinary.media.audio.AllBinaryMediaManager")
local PlayerQueue = java_lazy("org.allbinary.media.audio.PlayerQueue")
local PrimaryPlayerQueueFactory = java_lazy("org.allbinary.media.audio.PrimaryPlayerQueueFactory")
local SecondaryPlayerQueueFactory = java_lazy("org.allbinary.media.audio.SecondaryPlayerQueueFactory")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")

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

-- class table GDGameGameCanvas is declared before the requires
GDGameGameCanvas.__index = GDGameGameCanvas
GDGameGameCanvas.className = "GDGameGameCanvas"
GDGameGameCanvas.javaClassName = "org.allbinary.game.canvas.GDGameGameCanvas"
setmetatable(GDGameGameCanvas, {__index = AllBinaryGameCanvas})

function GDGameGameCanvas:_init_fields()
    self.WAIT_pGDGameGameCanvas = GameSpeed.getInstance():getDelay()
    self.portion_pGDGameGameCanvas = 4
    if self.abeClientInformation_pGDGameGameCanvas == nil then self.abeClientInformation_pGDGameGameCanvas = nil end
    self.gamePerformanceInitUpdatePaintable_pGDGameGameCanvas = GamePerformanceInitUpdatePaintable.new()
    self.gyroOrientationSensor_pGDGameGameCanvas = GyroSensorFactory.getInstance()
    self.accelerometerOrientationSensor_pGDGameGameCanvas = AccelerometerSensorFactory.getInstance()
    self.playerTimeDelayHelper_pGDGameGameCanvas = TimeDelayHelper.new(2000)
    self.primaryPlayerQueue_pGDGameGameCanvas = PrimaryPlayerQueueFactory.getInstance()
    self.secondaryPlayerQueue_pGDGameGameCanvas = SecondaryPlayerQueueFactory.getInstance()
    self.features_pGDGameGameCanvas = Features.getInstance()
    self.soundGameFeature_pGDGameGameCanvas = GameFeatureFactory.getInstance().SOUND
end


function GDGameGameCanvas._jinit(self, abeClientInformation, commandListener, allBinaryGameLayerManager)
    java_super_init(AllBinaryGameCanvas, self, commandListener, allBinaryGameLayerManager, BasicHighScoresFactory.new(abeClientInformation, GDGameSoftwareInfo.getInstance()), GDGameStaticInitializerFactory.new(), false)
    GDGameGameCanvas._init_fields(self)
        -- super(...) made self above
        self.abeClientInformation_pGDGameGameCanvas = abeClientInformation
    return self
end

function GDGameGameCanvas.new(...)
    local self = setmetatable({}, GDGameGameCanvas)
    GDGameGameCanvas._jinit(self, ...)
    return self
end


function GDGameGameCanvas:initSpecialPaint()
        java_super(AllBinaryGameCanvas, "initSpecialPaint", 0)(self)
        local GDStartIntermissionPaintable = {}
        GDStartIntermissionPaintable.__index = GDStartIntermissionPaintable
        GDStartIntermissionPaintable.className = "GDStartIntermissionPaintable"
        GDStartIntermissionPaintable.javaClassName = "org.allbinary.game.canvas.GDGameGameCanvas$GDStartIntermissionPaintable"
        setmetatable(GDStartIntermissionPaintable, {__index = StartIntermissionPaintable})
        

        function GDStartIntermissionPaintable._jinit(self, combatGameCanvas)
            java_super_init(StartIntermissionPaintable, self, combatGameCanvas, {StringUtil.getInstance().EMPTY_STRING}, BasicColorFactory.getInstance().RED, Font.getDefaultFont())
                -- super(...) made self above
                self.lineYOffsetArray = {jt = "I", 0}
            return self
        end

        function GDStartIntermissionPaintable.new(...)
            local self = setmetatable({}, GDStartIntermissionPaintable)
            GDStartIntermissionPaintable._jinit(self, ...)
            return self
        end
            function GDStartIntermissionPaintable.newEnclosed(outer, ...)
                local self = setmetatable({__javaOuter = outer}, GDStartIntermissionPaintable)
                GDStartIntermissionPaintable._jinit(self, ...)
                return self
            end

        self:setStartIntermissionPaintable(GDStartIntermissionPaintable.newEnclosed(self, self))
end
java_overload(GDGameGameCanvas, "initSpecialPaint", 0, nil, "")


-- throws Exception
function GDGameGameCanvas:mediaInit()
        self.logUtil:putF(self.commonStrings.START, self, "mediaInit")
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance())
end
java_overload(GDGameGameCanvas, "mediaInit", 0, nil, "")


-- throws Exception
function GDGameGameCanvas:updateTouch()
        local gameInfo = self.gameLayerManager:getGameInfo()
        if not rawequal(gameInfo:getGameType(), GameTypeFactory.getInstance().BOT) then
            local nextTouchInputFactory = GDGameTouchButtonsBuilder.getInstance(self:getSensorGameUpdateProcessor())
            if Features.getInstance():isFeature(TouchFeatureFactory.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS) then
                if gameInfo:getCurrentLevel() - self:getStartLevel() >= 1 then
                    nextTouchInputFactory = GDGameNeededTouchButtonsBuilder.getInstance(self:getSensorGameUpdateProcessor())
                end
            end
            self:updateCurrentTouchInputFactory(nextTouchInputFactory)
        end
end
java_overload(GDGameGameCanvas, "updateTouch", 0, nil, "")


-- throws Exception
function GDGameGameCanvas:initConfigurable(abeClientInformation)
        local try_ok, try_error, try_value = pcall(function()
            local progressCanvas = ProgressCanvasFactory.getInstance()
            if ChangedGameFeatureListener.getInstance():isChanged() then
                java_super(AllBinaryGameCanvas, "initConfigurable", 1)(self, abeClientInformation)
                progressCanvas:addNormalPortion(self.portion_pGDGameGameCanvas, "Group Manager")
                GroupLayerManagerListener.getInstance():init(3)
                AllBinaryVibration.init()
                ChangedGameFeatureListener.getInstance():setChanged(false)
                if not (self:isRunning()) then
                    do return "__jreturn" end
                end
            else
                progressCanvas:addNormalPortion(4, "Skipping Configurable")
            end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "initConfigurable", e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
end
java_overload(GDGameGameCanvas, "initConfigurable", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "AbeClientInformationInterface")) end, "ClassOrInterfaceType:AbeClientInformationInterface")


-- throws Exception
function GDGameGameCanvas:threadInit()
        local try_ok, try_error, try_value = pcall(function()
            local portion = 60
            java_super(AllBinaryGameCanvas, "initApp", 1)(self, self.abeClientInformation_pGDGameGameCanvas)
            if not (self:isRunning()) then
                do return "__jreturn" end
            end
            if not (self:isInitialized()) then
                if not (self:isRunning()) then
                    do return "__jreturn" end
                end
                local progressCanvas = ProgressCanvasFactory.getInstance()
                progressCanvas:addNormalPortion(self.portion_pGDGameGameCanvas, "Main Processors")
                self:setWait(self.WAIT_pGDGameGameCanvas)
                self:loadState()
                local list = BasicArrayListD.new()
                local features = Features.getInstance()
                local gameFeatureFactory = GameFeatureFactory.getInstance()
                if features:isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR) then
                    list:add(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.new())
                end
                if features:isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR) then
                    list:add(OptimizedGameInputLayerProcessorForCollidableLayer.new())
                end
                if features:isFeature(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR) then
                    list:add(OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.new())
                end
                if features:isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR) then
                    list:add(OptimizedTickableLayerProcessor.new())
                end
                self.gameLayerManager:setLayerProcessorList(list)
                progressCanvas:addNormalPortion(self.portion_pGDGameGameCanvas, "Initializing Game")
            end
            self:buildGameInit(false)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "_init", e)
        end
        if try_ok and try_error == "__jreturn" then return try_value end
end
java_overload(GDGameGameCanvas, "threadInit", 0, nil, "")


-- throws Exception
function GDGameGameCanvas:buildGameInit(isProgress)
        self:loadResources(self.gameLayerManager:getGameInfo():getCurrentLevel())
        local progressCanvas = ProgressCanvasFactory.getInstance()
        local portion = 30
        if isProgress and self:isMainCanvas() then
            progressCanvas:start()
            self:getCustomCommandListener():commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        end
        PrimaryPlayerQueueFactory.getInstance():clear()
        SecondaryPlayerQueueFactory.getInstance():clear()
        self.gameLayerManager:cleanup()
        if not (self:isRunning()) then
            return
        end
        progressCanvas:addNormalPortion(self.portion_pGDGameGameCanvas, "Building Game Level")
        progressCanvas:addNormalPortion(self.portion_pGDGameGameCanvas, "Set Background")
        if not (self:isRunning()) then
            return
        end
        self.gameLayerManager:append(PlayerGameInputGameLayer.new(0))
        progressCanvas:addNormalPortion(self.portion_pGDGameGameCanvas, "Ending Custom Build")
        if not rawequal(self.gameLayerManager:getGameInfo():getGameType(), GameTypeFactory.getInstance().BOT) then
        end
        java_super(AllBinaryGameCanvas, "buildGame", 1)(self, self.portion_pGDGameGameCanvas)
        self:getStartIntermissionInterface():setEnabled(true)
        self:getEndLevelIntermissionInterface():setEnabled(false)
        self:setGameState(self.gameStateFactory.PLAYING_GAME_STATE)
end
java_overload(GDGameGameCanvas, "buildGameInit", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


-- throws Exception
function GDGameGameCanvas:setGameState(gameState)
        java_super(AllBinaryGameCanvas, "setGameState", 1)(self, gameState)
        local intermissionFactory = IntermissionFactory.getInstance()
        if rawequal(self:getGameState(), self.gameStateFactory.PLAYING_GAME_STATE) then
            self:setMainStateProcessor(self:getProcessGameProcessor())
        elseif rawequal(self:getGameState(), intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE) or rawequal(self:getGameState(), intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE) or rawequal(self:getGameState(), intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) then
        else
            self:setMainStateProcessor(self:getProcessGameProcessor())
        end
end
java_overload(GDGameGameCanvas, "setGameState", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GameState")) end, "ClassOrInterfaceType:GameState")


function GDGameGameCanvas:draw(graphics)
        self:clear(graphics)
        self.basicSetColorUtil:setBasicColorP(graphics, self.gameLayerManager:getForegroundBasicColor())
        self.gameLayerManager:paint(graphics, 0, 0)
        self.nonBotPaintable:paint(graphics)
        self.gameSpecificPaintable:paint(graphics)
        self.gamePerformanceInitUpdatePaintable_pGDGameGameCanvas:paint(graphics)
        self.touchPaintable:paint(graphics)
        self.screenCapture:saveFrame()
        local halfHeight = GameTickDisplayInfoSingleton.getInstance():getLastHalfHeight()
        graphics:drawString(tostring(self.gyroOrientationSensor_pGDGameGameCanvas), 0, halfHeight + 30 + 60, 0)
        graphics:drawString(tostring(self.accelerometerOrientationSensor_pGDGameGameCanvas), 0, halfHeight + 30 + 75, 0)
        self:getTouchPaintableP():paint(graphics)
end
java_overload(GDGameGameCanvas, "draw", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")


-- throws Exception
function GDGameGameCanvas:processGame()
        if self.playerTimeDelayHelper_pGDGameGameCanvas:isTimeTNT() then
            if self.features_pGDGameGameCanvas:isFeature(self.soundGameFeature_pGDGameGameCanvas) then
            end
        end
        java_super(AllBinaryGameCanvas, "processGame", 0)(self)
        self.gamePerformanceInitUpdatePaintable_pGDGameGameCanvas:update()
end
java_overload(GDGameGameCanvas, "processGame", 0, nil, "")

return GDGameGameCanvas

