<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index + 1]"/>
<xsl:variable name="gd" select="concat('GD',$index)"/>
<xsl:variable name="prefix" select="concat($gd,'SpecialAnimation')"/>
<xsl:variable name="externals" select="/game/externalLayouts[associatedLayout=$scene/name]"/>
<xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
<xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>
<xsl:template match="/game">

<xsl:text>--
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
-- package org.allbinary.game

local GDGameMIDlet = {}
package.loaded["org.allbinary.game.GDGameMIDlet"] = GDGameMIDlet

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

local Command = java_lazy("javax.microedition.lcdui.Command")
local Displayable = java_lazy("javax.microedition.lcdui.Displayable")
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>local GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas = java_lazy("org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas")
</xsl:text></xsl:for-each>
<xsl:text></xsl:text>
<xsl:for-each select="layouts"><xsl:text>local GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable = java_lazy("org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable")
</xsl:text></xsl:for-each>
<xsl:text>local RunnableCanvas = java_lazy("org.allbinary.canvas.RunnableCanvas")
local GDGameInputMappingHelpPaintable = java_lazy("org.allbinary.game.canvas.GDGameInputMappingHelpPaintable")
local GDGameSoftwareInfo = java_lazy("org.allbinary.game.canvas.GDGameSoftwareInfo")
local GameCommandsFactory = java_lazy("org.allbinary.game.commands.GameCommandsFactory")
local GDGameLayerManager = java_lazy("org.allbinary.game.layer.GDGameLayerManager")
local GDGameSoundsFactory = java_lazy("org.allbinary.media.audio.GDGameSoundsFactory")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local PreLogUtil = java_lazy("org.allbinary.logic.communication.log.PreLogUtil")
local GameGlobalsFactory = java_lazy("org.allbinary.canvas.GameGlobalsFactory")
local GameInfo = java_lazy("org.allbinary.game.GameInfo")
local GameMode = java_lazy("org.allbinary.game.GameMode")
local GameTypeFactory = java_lazy("org.allbinary.game.GameTypeFactory")
local LicenseCheckRunnableFactory = java_lazy("org.allbinary.game.midlet.LicenseCheckRunnableFactory")
local LicensedDemoSetupFactory = java_lazy("org.allbinary.game.midlet.LicensedDemoSetupFactory")
local PlayerTypesFactory = java_lazy("org.allbinary.game.PlayerTypesFactory")
local HighScoresCanvasNoInputProcessorFactory = java_lazy("org.allbinary.game.score.HighScoresCanvasNoInputProcessorFactory")
local GameCanvasRunnableInterface = java_lazy("org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface")
local GroupFactory = java_lazy("org.allbinary.game.identification.GroupFactory")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GroupLayerManagerListener = java_lazy("org.allbinary.game.layer.identification.GroupLayerManagerListener")
local LicenseLevelUtil = java_lazy("org.allbinary.game.midlet.LicenseLevelUtil")
local LicenseLoadingTypeFactory = java_lazy("org.allbinary.game.midlet.LicenseLoadingTypeFactory")
local SpecialDemoGameMidlet = require("org.allbinary.game.midlet.SpecialDemoGameMidlet")
local HelpPaintable = java_lazy("org.allbinary.game.paint.help.HelpPaintable")
local BasicHighScoresFactory = java_lazy("org.allbinary.game.score.BasicHighScoresFactory")
local NoHighScoresFactory = java_lazy("org.allbinary.game.score.NoHighScoresFactory")
local HighScoresPaintable = java_lazy("org.allbinary.game.score.HighScoresPaintable")
local HighScoresCanvas = java_lazy("org.allbinary.game.score.displayable.HighScoresCanvas")
local ProgressCanvasFactory = java_lazy("org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local OpenGLESImageExclusionUtil = java_lazy("org.allbinary.image.opengles.OpenGLESImageExclusionUtil")
local StdUtil = java_lazy("org.allbinary.logic.StdUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local ClientInformationFactory = java_lazy("org.allbinary.logic.system.security.licensing.ClientInformationFactory")
local AllBinaryMediaManagerShutdown = java_lazy("org.allbinary.media.audio.AllBinaryMediaManagerShutdown")
local EarlySoundsFactory = java_lazy("org.allbinary.media.audio.EarlySoundsFactory")
local MidletStrings = java_lazy("org.allbinary.midlet.MidletStrings")
local PrimaryThreadPool = java_lazy("org.allbinary.thread.PrimaryThreadPool")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")
local ABHashtable = java_lazy("org.allbinary.util.ABHashtable")

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) &gt; 0 then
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

local function java_instanceof(object, class)
    class = java_real(class)
    local metatable = getmetatable(object)
    while metatable do
        if metatable == class then return true end
        local parent = getmetatable(metatable)
        metatable = parent and java_real(parent.__index)
    end
    return false
end

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth &gt; 32 then return false end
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
    if q &lt; 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q &lt; 0 and q * b ~= a then q = q + 1 end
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
    if value &lt; 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

-- class table GDGameMIDlet is declared before the requires
GDGameMIDlet.__index = GDGameMIDlet
GDGameMIDlet.className = "GDGameMIDlet"
GDGameMIDlet.javaClassName = "org.allbinary.game.GDGameMIDlet"
setmetatable(GDGameMIDlet, {__index = SpecialDemoGameMidlet})

function GDGameMIDlet:_init_fields()
    self.gameTickTimeDelayHelper_pGDGameMIDlet = GameTickTimeDelayHelperFactory.getInstance()
    self.gameGlobalsFactory_pGDGameMIDlet = GameGlobalsFactory.getInstance()
end


function GDGameMIDlet._jinit(self, clientInformationFactory)
    java_super_init(SpecialDemoGameMidlet, self, clientInformationFactory, LicenseLoadingTypeFactory.getIntance().OTHER, LicensedDemoSetupFactory.new(), LicenseCheckRunnableFactory.new())
    GDGameMIDlet._init_fields(self)
        -- super(...) made self above
        local SIZE = 26
        local groupNames = java_new_array(nil, SIZE)
        local GROUP_ = "Group "
        local stringBuilder = StringMaker.new()
        for index = 0, SIZE - 1 do
            stringBuilder:delete(0, stringBuilder:length())
            groupNames[index + 1] = tostring(stringBuilder:append(GROUP_):appendint(index))
        end
        GroupFactory.getInstance():init(((java_int(SIZE) + 0x8000 &amp; 0xFFFF) - 0x8000), groupNames)
        GroupLayerManagerListener.getInstance():init(SIZE)
        local openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance()
    return self
end

function GDGameMIDlet.new(...)
    local self = setmetatable({}, GDGameMIDlet)
    GDGameMIDlet._jinit(self, ...)
    return self
end


-- throws Exception
function GDGameMIDlet:getHelpPaintable()
        return GDGameInputMappingHelpPaintable.getInstance()
end
java_overload(GDGameMIDlet, "getHelpPaintable", 0, nil, "")


-- throws Exception
</xsl:text>
<xsl:for-each select="layouts"><xsl:text></xsl:text>
<xsl:if test="position()=1"><xsl:text>function GDGameMIDlet:createDemoGameCanvasRunnableInterface()
        return self:createGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface()
end
java_overload(GDGameMIDlet, "createDemoGameCanvasRunnableInterface", 0, nil, "")


-- throws Exception
</xsl:text></xsl:if>
<xsl:text>function GDGameMIDlet:createGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface_j0()
        return GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas.new(self.abeClientInformation, self, self:createGameLayerManager())
end


-- throws Exception
function GDGameMIDlet:createGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface_j1(allBinaryGameLayerManager)
        return GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas.new(self.abeClientInformation, self, allBinaryGameLayerManager)
end
function GDGameMIDlet:createGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface(...)
    local count = select("#", ...)
    if count == 0 then return self:createGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface_j0(...) end
    if count == 1 then return self:createGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface_j1(...) end
    local parent = getmetatable(GDGameMIDlet).__index
    if parent.createGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface then return parent.createGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface(self, ...) end
    error("No method createGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface takes " .. count .. " arguments")
end
GDGameMIDlet.createGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface__jdispatcher = GDGameMIDlet.createGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface


-- throws Exception
function GDGameMIDlet:setGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface()
        self.logUtil:putF(self.commonStrings.START, self, "setGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>Canvas")
        ProgressCanvasFactory.getInstance():start()
        local hashtable = self:getStartStateHashtable()
        self:setStartStateHashtable(StdUtil.getInstance().NULL_TABLE)
        PrimaryThreadPool.getInstance():runTask(GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable.new(self, hashtable))
end
java_overload(GDGameMIDlet, "setGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface", 0, nil, "")


-- throws Exception
</xsl:text>
<xsl:if test="position()=2 or last()=1"><xsl:text>function GDGameMIDlet:createGameCanvasRunnable(allBinaryGameLayerManager)
        return self:createGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface(allBinaryGameLayerManager)
end
java_overload(GDGameMIDlet, "createGameCanvasRunnable", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryGameLayerManager")) end, "ClassOrInterfaceType:AllBinaryGameLayerManager")


-- throws Exception
</xsl:text></xsl:if>
<xsl:text></xsl:text></xsl:for-each>
<xsl:text>function GDGameMIDlet:createHighScoresCanvas()
        local layerManager = self:createGameLayerManager()
        return HighScoresCanvas.new(self, layerManager, layerManager:getGameInfo(), HighScoresPaintable.new(), NoHighScoresFactory.getInstance(), HighScoresCanvasNoInputProcessorFactory.new())
end
java_overload(GDGameMIDlet, "createHighScoresCanvas", 0, nil, "")


function GDGameMIDlet:getHighestLevel()
        PreLogUtil.put("******************Demo Level Limited To: 6", self, "getMaxLevel")
        return LicenseLevelUtil.getInstance():getMaxLevel(GDGameLayerManager.MAX_LEVEL, 6)
end
java_overload(GDGameMIDlet, "getHighestLevel", 0, nil, "")


function GDGameMIDlet:createGameLayerManager()
        local gameInfo = GameInfo.new(GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, self:getHighestLevel(), 1)
        local basicColorFactory = BasicColorFactory.getInstance()
        local backgroundBasicColor = basicColorFactory.BLACK
        local foregroundBasicColor = basicColorFactory.WHITE
        return GDGameLayerManager.new(backgroundBasicColor, foregroundBasicColor, gameInfo)
end
java_overload(GDGameMIDlet, "createGameLayerManager", 0, nil, "")


-- throws Exception
function GDGameMIDlet:mediaShutdown()
        self.logUtil:putF(self.commonStrings.START, self, "mediaShutdown - postStopGameCanvasRunnableInterface")
        AllBinaryMediaManagerShutdown.shutdown(EarlySoundsFactory.getInstance())
        AllBinaryMediaManagerShutdown.shutdown(GDGameSoundsFactory.getInstance())
        self.logUtil:putF(self.commonStrings.END, self, "mediaShutdown - postStopGameCanvasRunnableInterface")
end
java_overload(GDGameMIDlet, "mediaShutdown", 0, nil, "")


function GDGameMIDlet:setDisplay(newDisplay)
        self.gameGlobalsFactory_pGDGameMIDlet.newDisplaybleTime = require("java.lang.System").currentTimeMillis()
        java_super(SpecialDemoGameMidlet, "setDisplay", 1)(self, newDisplay)
end
java_overload(GDGameMIDlet, "setDisplay", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Displayable")) end, "ClassOrInterfaceType:Displayable")


-- throws Exception
function GDGameMIDlet:startGameCanvasRunnableInterface()
        self.gameGlobalsFactory_pGDGameMIDlet.newCanvas = true
        java_super(SpecialDemoGameMidlet, "startGameCanvasRunnableInterface", 0)(self)
end
java_overload(GDGameMIDlet, "startGameCanvasRunnableInterface", 0, nil, "")


function GDGameMIDlet:commandAction(command, displayable2)
        local try_ok, try_error, try_value = pcall(function()
            local gdGameCommandFactory = GDGameCommandFactory.getInstance()
            local displayable = self:getCurrentDisplayable()
            if java_instanceof(displayable, RunnableCanvas) then
                local runnableCanvas = displayable
                runnableCanvas:end2()
            end
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>            </xsl:text>
<xsl:if test="position()!=1"><xsl:text>else</xsl:text></xsl:if>
<xsl:text>if require("allbinary_java").equals(command, gdGameCommandFactory.</xsl:text><xsl:value-of select="translate(name,$lower,$upper)"/><xsl:text>_GD_LAYOUT) then
                if self.gameStartTimeHelper:isTimeTNT() then
                    self:setGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface()
                else
                    self.logUtil:putF("Starting Game Too Often", self, MidletStrings.getInstance().COMMAND_ACTION)
                end
</xsl:text></xsl:for-each>
<xsl:text>            else
                java_super(SpecialDemoGameMidlet, "commandAction", 2)(self, command, displayable2)
            end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, MidletStrings.getInstance().COMMAND_ACTION, e)
            if not rawequal(command, GameCommandsFactory.getInstance().EXIT_COMMAND) then
                self:exitProgress(false)
            end
        end
end
java_overload(GDGameMIDlet, "commandAction", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "Command")) and (java_a2 == nil or java_is(java_a2, "Displayable")) end, "ClassOrInterfaceType:Command,ClassOrInterfaceType:Displayable")

return GDGameMIDlet

</xsl:text>
</xsl:template>
</xsl:stylesheet>
