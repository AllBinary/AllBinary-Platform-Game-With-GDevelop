<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>--game
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDGameGlobals = {}
package.loaded["org.allbinary.game.canvas.GDGameGlobals"] = GDGameGlobals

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

local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local JSONTokener = java_lazy("org.json.me.JSONTokener")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local SWTUtil = java_lazy("org.allbinary.game.layer.SWTUtil")
local CustomTextAnimation = java_lazy("org.allbinary.animation.text.CustomTextAnimation")
local Group = java_lazy("org.allbinary.game.identification.Group")
local GroupFactory = java_lazy("org.allbinary.game.identification.GroupFactory")
local GameInputProcessor = java_lazy("org.allbinary.game.input.GameInputProcessor")
local InputFactory = java_lazy("org.allbinary.game.input.InputFactory")
local GDGameLayerStrings = java_lazy("org.allbinary.game.layer.GDGameLayerStrings")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local DestroyOutsideBehavior = java_lazy("org.allbinary.game.layer.behavior.DestroyOutsideBehavior")
local GDBehavior = java_lazy("org.allbinary.game.layer.behavior.GDBehavior")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local HighScoresHelper2 = java_lazy("org.allbinary.game.score.HighScoresHelper2")
local HighScoresHelperBase = java_lazy("org.allbinary.game.score.HighScoresHelperBase")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local BaseMotionGestureEventListener = java_lazy("org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener")
local GDMotionGestureEventListener = java_lazy("org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local LayerManagerEvent = java_lazy("org.allbinary.layer.event.LayerManagerEvent")
local LayerManagerEventHandler = java_lazy("org.allbinary.layer.event.LayerManagerEventHandler")
local LayerManagerEventListener = require("org.allbinary.layer.event.LayerManagerEventListener")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local EventListenerInterface = java_lazy("org.allbinary.logic.util.event.EventListenerInterface")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local Sound = java_lazy("org.allbinary.media.audio.Sound")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local GDGlobals = require("org.allbinary.game.canvas.GDGlobals")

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

--GameGlobals name=Mini Space invaders
-- class table GDGameGlobals is declared before the requires
GDGameGlobals.__index = GDGameGlobals
GDGameGlobals.className = "GDGameGlobals"
GDGameGlobals.javaClassName = "org.allbinary.game.canvas.GDGameGlobals"
setmetatable(GDGameGlobals, {__index = GDGlobals})

function GDGameGlobals:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.stringUtil_pGDGameGlobals = StringUtil.getInstance()
    self.basicColorUtil_pGDGameGlobals = BasicColorUtil.getInstance()
    self.smallBasicColorCacheFactory_pGDGameGlobals = SmallBasicColorCacheFactory.getInstance()
    self.gameLayerStrings_pGDGameGlobals = GDGameLayerStrings.getInstance()
    self.highScoresHelper = HighScoresHelper2.new()
</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>    self.</xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text> = </xsl:text><xsl:value-of select="position()-1"/><xsl:text>
</xsl:text></xsl:for-each>
<xsl:text>    self.MAX_NODES_pGDGameGlobals = </xsl:text><xsl:value-of select="count($nodes)"/><xsl:text>
    self.nodeArray = java_new_array(nil, self.MAX_NODES_pGDGameGlobals)
    self.channelSoundArray = java_new_array(nil, 16)
    self.SPRITE = "Sprite"
    self.TEXTOBJECT__TEXT = "TextObject::Text"
    self.eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER
    self.scoreLong = 0
    self.difficultyNominator = 1000
    self.defaultDenominator = 1000
    self.controlsTimeoutTime = -(1)
    self.player_hold_num0_key = self.stringUtil_pGDGameGlobals.EMPTY_STRING
    self.player_turnright_key = self.stringUtil_pGDGameGlobals.EMPTY_STRING
    self.player_turnleft_key = self.stringUtil_pGDGameGlobals.EMPTY_STRING
    self.tempGameLayerArray = java_new_array(nil, 51)
    self.creationIndex = java_typed_array("I", java_new_array(0, 26))
    if self.layerManagerEventListener_pGDGameGlobals == nil then self.layerManagerEventListener_pGDGameGlobals = nil end
end


function GDGameGlobals.getInstance()
        return GDGameGlobals.instance_f
end


function GDGameGlobals._jinit(self)
    java_super_init(GDGlobals, self)
    GDGameGlobals._init_fields(self)
        self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        local size = (self.channelSoundArray.n or #self.channelSoundArray)
        for index = 0, size - 1 do
            self.channelSoundArray[index + 1] = BasicArrayListD.new()
        end
        local layerManagerEventHandler = LayerManagerEventHandler.getInstance()
        local GlobalsLayerManagerEventListener = {}
        GlobalsLayerManagerEventListener.__index = GlobalsLayerManagerEventListener
        GlobalsLayerManagerEventListener.className = "GlobalsLayerManagerEventListener"
        GlobalsLayerManagerEventListener.javaClassName = "org.allbinary.game.canvas.GDGameGlobals$GlobalsLayerManagerEventListener"
        setmetatable(GlobalsLayerManagerEventListener, {__index = LayerManagerEventListener})

        function GlobalsLayerManagerEventListener:_init_fields()
            if self.gdGameGlobals_pGlobalsLayerManagerEventListener == nil then self.gdGameGlobals_pGlobalsLayerManagerEventListener = nil end
        end
        

        function GlobalsLayerManagerEventListener._jinit(self, gdGameGlobals)
            java_super_init(LayerManagerEventListener, self)
            GlobalsLayerManagerEventListener._init_fields(self)
                self.gdGameGlobals_pGlobalsLayerManagerEventListener = gdGameGlobals
            return self
        end

        function GlobalsLayerManagerEventListener.new(...)
            local self = setmetatable({}, GlobalsLayerManagerEventListener)
            GlobalsLayerManagerEventListener._jinit(self, ...)
            return self
        end
            function GlobalsLayerManagerEventListener.newEnclosed(outer, ...)
                local self = setmetatable({__javaOuter = outer}, GlobalsLayerManagerEventListener)
                GlobalsLayerManagerEventListener._jinit(self, ...)
                return self
            end
        

        -- throws Exception
        function GlobalsLayerManagerEventListener:onDeleteLayerManagerEvent(layerManagerEvent)
                local layerInterface = layerManagerEvent:getLayerInterface()
                self.gdGameGlobals_pGlobalsLayerManagerEventListener:layerManagerEventListenerRemove(layerInterface)
        end
        java_overload(GlobalsLayerManagerEventListener, "onDeleteLayerManagerEvent", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "LayerManagerEvent")) end, "ClassOrInterfaceType:LayerManagerEvent")

        self.layerManagerEventListener_pGDGameGlobals = GlobalsLayerManagerEventListener.newEnclosed(self, self)
        layerManagerEventHandler:addListener(self.layerManagerEventListener_pGDGameGlobals)
        self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    return self
end

function GDGameGlobals.new(...)
    local self = setmetatable({}, GDGameGlobals)
    GDGameGlobals._jinit(self, ...)
    return self
end


function GDGameGlobals:layerManagerEventListenerRemove(layerInterface)
end
java_overload(GDGameGlobals, "layerManagerEventListenerRemove", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayer")) end, "ClassOrInterfaceType:AllBinaryLayer")


function GDGameGlobals:reset()
end
java_overload(GDGameGlobals, "reset", 0, nil, "")


function GDGameGlobals:VariableString(string_)
        return string_
end
java_overload(GDGameGlobals, "VariableString", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

GDGameGlobals.instance_f = GDGameGlobals.new()

return GDGameGlobals

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
