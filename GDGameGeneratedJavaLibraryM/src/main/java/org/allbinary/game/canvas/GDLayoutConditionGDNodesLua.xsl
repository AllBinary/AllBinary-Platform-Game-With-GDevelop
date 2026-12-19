<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="id0" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($conditions[6]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($conditions[7]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($conditions[8]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($conditions[9]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($actions[50]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($actions[51]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($conditions[10]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($conditions[11]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($conditions[12]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($actions[55]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($actions[56]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($conditions[13]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($conditions[14]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($conditions[15]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($actions[60]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($actions[61]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($actions[62]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($conditions[17]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($conditions[18]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($conditions[19]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($conditions[20]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($conditions[21]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($conditions[22]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($conditions[23]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($conditions[24]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($conditions[25]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($conditions[26]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($conditions[28]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($conditions[30]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($conditions[31]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($conditions[33]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($conditions[34]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($conditions[35]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($conditions[36]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($conditions[37]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($conditions[38]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($conditions[39]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($conditions[41]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($conditions[43]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($conditions[44]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($conditions[45]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($conditions[46]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($conditions[47]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($conditions[48]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($conditions[49]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($conditions[50]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($actions[127]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>--objectsGroupsAsString=,Enemy,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD0SpecialAnimationConditionGDNodes = {}
package.loaded["org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes"] = GD0SpecialAnimationConditionGDNodes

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

local Canvas = java_lazy("javax.microedition.lcdui.Canvas")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local GameGlobalsFactory = java_lazy("org.allbinary.canvas.GameGlobalsFactory")
local AllBinaryGameCanvas = java_lazy("org.allbinary.game.displayable.canvas.AllBinaryGameCanvas")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local GDRGameInputProcessor = java_lazy("org.allbinary.game.input.GDRGameInputProcessor")
local HighScore = java_lazy("org.allbinary.game.score.HighScore")
local HighScores = java_lazy("org.allbinary.game.score.HighScores")
local GameInputProcessor = java_lazy("org.allbinary.game.input.GameInputProcessor")
local InputFactory = java_lazy("org.allbinary.game.input.InputFactory")
local GameKeyEvent = java_lazy("org.allbinary.game.input.event.GameKeyEvent")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDCustomGameLayer = java_lazy("org.allbinary.game.layer.GDCustomGameLayer")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local GDNodes = java_lazy("org.allbinary.game.layout.GDNodes")
local GDNodeUtil = java_lazy("org.allbinary.game.layout.GDNodeUtil")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local BaseGDNodeStats = java_lazy("org.allbinary.game.layout.BaseGDNodeStats")
local GDNodeStatsFactory = java_lazy("org.allbinary.game.layout.GDNodeStatsFactory")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local CollidableCompositeLayer = java_lazy("org.allbinary.game.layer.CollidableCompositeLayer")
local GroupLayerManagerListener = java_lazy("org.allbinary.game.layer.identification.GroupLayerManagerListener")
local GDObjectStrings = java_lazy("org.allbinary.game.layout.GDObjectStrings")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local DisplayPointScalar = java_lazy("org.allbinary.graphics.displayable.screen.DisplayPointScalar")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local TouchMotionGestureFactory = java_lazy("org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local AllBinaryLayerManager = java_lazy("org.allbinary.layer.AllBinaryLayerManager")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local TouchScreenFactory = java_lazy("org.allbinary.input.motion.button.TouchScreenFactory")
local LayerDistanceUtil = java_lazy("org.allbinary.math.LayerDistanceUtil")
local RectangleCollisionUtil = java_lazy("org.allbinary.math.RectangleCollisionUtil")
local NullRunnable = java_lazy("org.allbinary.thread.NullRunnable")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local GDBehaviorUtil = java_lazy("org.allbinary.game.layer.behavior.GDBehaviorUtil")
local VelocityProperties = java_lazy("org.allbinary.game.physics.velocity.VelocityProperties")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local GenericOperatingSystem = java_lazy("org.allbinary.logic.system.os.GenericOperatingSystem")
local OperatingSystemFactory = java_lazy("org.allbinary.logic.system.os.OperatingSystemFactory")
local ABRunnable = java_lazy("org.allbinary.thread.ABRunnable")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GD0GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD0GDObjectsFactory")
local GD0SpecialAnimationGDResources = java_lazy("org.allbinary.game.canvas.GD0SpecialAnimationGDResources")
local GD0SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD0SpecialAnimationGlobals")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")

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

--LayoutCondition name=Phase1
-- class table GD0SpecialAnimationConditionGDNodes is declared before the requires
GD0SpecialAnimationConditionGDNodes.__index = GD0SpecialAnimationConditionGDNodes
GD0SpecialAnimationConditionGDNodes.className = "GD0SpecialAnimationConditionGDNodes"
GD0SpecialAnimationConditionGDNodes.javaClassName = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes"
setmetatable(GD0SpecialAnimationConditionGDNodes, {__index = SpecialAnimation})

function GD0SpecialAnimationConditionGDNodes:_init_fields()
    self.nullUtil_pGD0SpecialAnimationConditionGDNodes = NullUtil.getInstance()
    self.arrayUtil_pGD0SpecialAnimationConditionGDNodes = ArrayUtil.getInstance()
    self.stringUtil_pGD0SpecialAnimationConditionGDNodes = StringUtil.getInstance()
    self.EMPTY_STRING_pGD0SpecialAnimationConditionGDNodes = self.stringUtil_pGD0SpecialAnimationConditionGDNodes.EMPTY_STRING
    self.touchScreenFactory_pGD0SpecialAnimationConditionGDNodes = TouchScreenFactory.getInstance()
    self.touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes = TouchMotionGestureFactory.getInstance()
    self.rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes = RectangleCollisionUtil.getInstance()
    self.smallIntegerSingletonFactory_pGD0SpecialAnimationConditionGDNodes = SmallIntegerSingletonFactory.getInstance()
    self.groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes = GroupLayerManagerListener.getInstance()
    self.gameGlobalsFactory_pGD0SpecialAnimationConditionGDNodes = GameGlobalsFactory.getInstance()
    self.gdNodes_pGD0SpecialAnimationConditionGDNodes = GDNodeUtil.getInstance():getOrCreateInstance(0)
    self.objectStrings_pGD0SpecialAnimationConditionGDNodes = GDObjectStrings.getInstance()
    self.gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes = GDNodeStatsFactory.getInstance()
    self.gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes = GameTickTimeDelayHelperFactory.getInstance()
    self.gameTickDisplayInfoSingleton_pGD0SpecialAnimationConditionGDNodes = GameTickDisplayInfoSingleton.getInstance()
    self.gdBehaviorUtil_pGD0SpecialAnimationConditionGDNodes = GDBehaviorUtil.getInstance()
    self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes = GDExtensionGDNodes.getInstance()
    self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
    self.gdObjectsFactory_pGD0SpecialAnimationConditionGDNodes = GD0GDObjectsFactory.getInstance()
    self.imageResources_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationImageResources.getInstance()
    self.resources_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGDResources.getInstance()
end


function GD0SpecialAnimationConditionGDNodes.getInstance()
        if rawequal(GD0SpecialAnimationConditionGDNodes.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD0SpecialAnimationConditionGDNodes.instance_f = GD0SpecialAnimationConditionGDNodes.new()
        end
        return GD0SpecialAnimationConditionGDNodes.instance_f
end


function GD0SpecialAnimationConditionGDNodes._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD0SpecialAnimationConditionGDNodes._init_fields(self)
        -- super(...) made self above
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            local scale = GD0LayoutUtil.getInstance().scale
            local scaleLayout = 1
            local scaleTouchButtons = 1.0
            local NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id0"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gameGlobalsFactory_pGD0SpecialAnimationConditionGDNodes = GameGlobalsFactory.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.gameGlobalsFactory_pGD0SpecialAnimationConditionGDNodes.newCanvas then
                        self.logUtil:putF(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>, self, self.commonStrings.PROCESS)
                        return true
                    end
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id0"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id1"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: "
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.invader1Count &lt; 9 then
                        java_super(GDNode, "processStatsE", 0)(self)
                        return true
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        if self.globals_pGD0SpecialAnimationConditionGDNodes.invader1Count &lt; 9 then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id1"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id2"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: "
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.invader1Count &lt; 9 then
                        java_super(GDNode, "processStatsE", 0)(self)
                        return true
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        if self.globals_pGD0SpecialAnimationConditionGDNodes.invader1Count &lt; 9 then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id2"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id3"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes = GameTickTimeDelayHelperFactory.getInstance()
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes = GDExtensionGDNodes.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[4])"/><xsl:text> - </xsl:text><xsl:value-of select="$id3"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,=,-1,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    if rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.controlsTimeoutTime, -(1)) then
                        result = true
                    else
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processIndex(index)
                    java_super(GDNode, "processIndexStats", 1)(self, index)
                    return self:process()
                end
                java_overload(o, "processIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id3"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = (function()
                local java_outer_self = self
            local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id4"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes = GameTickTimeDelayHelperFactory.getInstance()
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes = GDExtensionGDNodes.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[5])"/><xsl:text> - </xsl:text><xsl:value-of select="$id4"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    if self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.controlsTimeoutTime &lt; gameTickTimeDelayHelper.startTime - 3000 then
                        result = true
                    else
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processIndex(index)
                    java_super(GDNode, "processIndexStats", 1)(self, index)
                    return self:process()
                end
                java_overload(o, "processIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id4"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id5"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes = GameTickTimeDelayHelperFactory.getInstance()
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.resources_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGDResources.getInstance()
                self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> = "Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id6"/><xsl:text> position=7 type=BuiltinCommonInstructions::Standard disable="
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[6])"/><xsl:text> - </xsl:text><xsl:value-of select="$id5"/><xsl:text> type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    self.globals_pGD0SpecialAnimationConditionGDNodes.InvaderTimerTimeDelayHelper.delay = java_int((java_div(1000 * self.gdUtil_pGD0SpecialAnimationConditionGDNodes:Variable(self.globals_pGD0SpecialAnimationConditionGDNodes.delayNominator), self.gdUtil_pGD0SpecialAnimationConditionGDNodes:GlobalVariable(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.defaultDenominator))))
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.InvaderTimerTimeDelayHelper:isTime(self.gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes.startTime) then
                        return true
                    else
                        return false
                    end
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id5"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id7"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[7])"/><xsl:text> - </xsl:text><xsl:value-of select="$id7"/><xsl:text> type=BuiltinCommonInstructions::And parameters="
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = true
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> + 1]:process()) then
                        result = false
                    end
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> + 1]:process()) then
                        result = false
                    end
                    if result then
                        self:processSub()
                    end
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    local result = true
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)) then
                        result = false
                    end
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)) then
                        result = false
                    end
                    if result then
                        self:processMotionSub(motionGestureEvent, lastMotionGestureInput)
                    end
                    return result
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local result = true
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> + 1]:processGD(gameLayerArray)) then
                        result = false
                    end
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> + 1]:processGD(gameLayerArray)) then
                        result = false
                    end
                    if result then
                        self:processArraySub(gameLayerArray)
                    end
                    return result
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                -- throws Exception
            function o:processSub()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> + 1]:processCreate()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> + 1]:process()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> + 1]:processEnd()
                end
                java_overload(o, "processSub", 0, nil, "")
                

                -- throws Exception
            function o:processMotionSub(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> + 1]:processCreate()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> + 1]:processEnd()
                end
                java_overload(o, "processMotionSub", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processArraySub(gameLayerArray)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> + 1]:processGD(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> + 1]:processGD(gameLayerArray)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> + 1]:processEnd()
                end
                java_overload(o, "processArraySub", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id7"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id8"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[8])"/><xsl:text> - </xsl:text><xsl:value-of select="$id8"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.bombCount &lt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:Variable(self.globals_pGD0SpecialAnimationConditionGDNodes.BOMB_MAX) then
                        java_super(GDNode, "processStatsE", 0)(self)
                        return true
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        local Invader1GDGameLayer = gameLayerArray[5]
                        local Invader1 = Invader1GDGameLayer.gdObject
                        if self.globals_pGD0SpecialAnimationConditionGDNodes.bombCount &lt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:Variable(self.globals_pGD0SpecialAnimationConditionGDNodes.BOMB_MAX) then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id8"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id9"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[9])"/><xsl:text> - </xsl:text><xsl:value-of select="$id9"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.randomValue &lt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:Variable(self.globals_pGD0SpecialAnimationConditionGDNodes.bombFrequency) then
                        java_super(GDNode, "processStatsE", 0)(self)
                        return true
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        local Invader1GDGameLayer = gameLayerArray[5]
                        local Invader1 = Invader1GDGameLayer.gdObject
                        if self.globals_pGD0SpecialAnimationConditionGDNodes.randomValue &lt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:Variable(self.globals_pGD0SpecialAnimationConditionGDNodes.bombFrequency) then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id9"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id12"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[10])"/><xsl:text> - </xsl:text><xsl:value-of select="$id12"/><xsl:text> type=BuiltinCommonInstructions::And parameters="
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = true
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> + 1]:process()) then
                        result = false
                    end
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> + 1]:process()) then
                        result = false
                    end
                    if result then
                        self:processSub()
                    end
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    local result = true
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)) then
                        result = false
                    end
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)) then
                        result = false
                    end
                    if result then
                        self:processMotionSub(motionGestureEvent, lastMotionGestureInput)
                    end
                    return result
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local result = true
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> + 1]:processGD(gameLayerArray)) then
                        result = false
                    end
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> + 1]:processGD(gameLayerArray)) then
                        result = false
                    end
                    if result then
                        self:processArraySub(gameLayerArray)
                    end
                    return result
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                -- throws Exception
            function o:processSub()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> + 1]:processCreate()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> + 1]:process()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> + 1]:processEnd()
                end
                java_overload(o, "processSub", 0, nil, "")
                

                -- throws Exception
            function o:processMotionSub(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> + 1]:processCreate()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> + 1]:processEnd()
                end
                java_overload(o, "processMotionSub", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processArraySub(gameLayerArray)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> + 1]:processGD(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> + 1]:processGD(gameLayerArray)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> + 1]:processEnd()
                end
                java_overload(o, "processArraySub", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id12"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id13"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[11])"/><xsl:text> - </xsl:text><xsl:value-of select="$id13"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.bombCount &lt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:Variable(self.globals_pGD0SpecialAnimationConditionGDNodes.BOMB_MAX) then
                        java_super(GDNode, "processStatsE", 0)(self)
                        return true
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        local Invader2GDGameLayer = gameLayerArray[6]
                        local Invader2 = Invader2GDGameLayer.gdObject
                        if self.globals_pGD0SpecialAnimationConditionGDNodes.bombCount &lt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:Variable(self.globals_pGD0SpecialAnimationConditionGDNodes.BOMB_MAX) then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id13"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id14"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[12])"/><xsl:text> - </xsl:text><xsl:value-of select="$id14"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.randomValue &lt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:Variable(self.globals_pGD0SpecialAnimationConditionGDNodes.bombFrequency) then
                        java_super(GDNode, "processStatsE", 0)(self)
                        return true
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        local Invader2GDGameLayer = gameLayerArray[6]
                        local Invader2 = Invader2GDGameLayer.gdObject
                        if self.globals_pGD0SpecialAnimationConditionGDNodes.randomValue &lt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:Variable(self.globals_pGD0SpecialAnimationConditionGDNodes.bombFrequency) then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id14"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id17"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[13])"/><xsl:text> - </xsl:text><xsl:value-of select="$id17"/><xsl:text> type=BuiltinCommonInstructions::And parameters="
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = true
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> + 1]:process()) then
                        result = false
                    end
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> + 1]:process()) then
                        result = false
                    end
                    if result then
                        self:processSub()
                    end
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    local result = true
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)) then
                        result = false
                    end
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)) then
                        result = false
                    end
                    if result then
                        self:processMotionSub(motionGestureEvent, lastMotionGestureInput)
                    end
                    return result
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local result = true
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> + 1]:processGD(gameLayerArray)) then
                        result = false
                    end
                    if not (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> + 1]:processGD(gameLayerArray)) then
                        result = false
                    end
                    if result then
                        self:processArraySub(gameLayerArray)
                    end
                    return result
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                -- throws Exception
            function o:processSub()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> + 1]:processCreate()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> + 1]:process()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> + 1]:process()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> + 1]:processEnd()
                end
                java_overload(o, "processSub", 0, nil, "")
                

                -- throws Exception
            function o:processMotionSub(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> + 1]:processCreate()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> + 1]:processEnd()
                end
                java_overload(o, "processMotionSub", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processArraySub(gameLayerArray)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> + 1]:processGD(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> + 1]:processGD(gameLayerArray)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> + 1]:processGD(gameLayerArray)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> + 1]:processEnd()
                end
                java_overload(o, "processArraySub", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id17"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id18"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[14])"/><xsl:text> - </xsl:text><xsl:value-of select="$id18"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.bombCount &lt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:Variable(self.globals_pGD0SpecialAnimationConditionGDNodes.BOMB_MAX) then
                        java_super(GDNode, "processStatsE", 0)(self)
                        return true
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        local Invader3GDGameLayer = gameLayerArray[7]
                        local Invader3 = Invader3GDGameLayer.gdObject
                        if self.globals_pGD0SpecialAnimationConditionGDNodes.bombCount &lt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:Variable(self.globals_pGD0SpecialAnimationConditionGDNodes.BOMB_MAX) then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id18"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id19"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[15])"/><xsl:text> - </xsl:text><xsl:value-of select="$id19"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.randomValue &lt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:Variable(self.globals_pGD0SpecialAnimationConditionGDNodes.bombFrequency) then
                        java_super(GDNode, "processStatsE", 0)(self)
                        return true
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        local Invader3GDGameLayer = gameLayerArray[7]
                        local Invader3 = Invader3GDGameLayer.gdObject
                        if self.globals_pGD0SpecialAnimationConditionGDNodes.randomValue &lt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:Variable(self.globals_pGD0SpecialAnimationConditionGDNodes.bombFrequency) then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id19"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id23"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes = GDExtensionGDNodes.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[16])"/><xsl:text> - </xsl:text><xsl:value-of select="$id23"/><xsl:text> type=PosX parameters=Enemy,&lt;,60,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        local EnemyGDGameLayer = gameLayerArray[1]
                        local Enemy = EnemyGDGameLayer.gdObject
                        if EnemyGDGameLayer:getXP() &lt; 60 then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id23"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id24"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[17])"/><xsl:text> - </xsl:text><xsl:value-of select="$id24"/><xsl:text> type=VarScene parameters=delayNominator,&amp;gt;,0.1,: "
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.delayNominator &gt; 0.1 then
                        java_super(GDNode, "processStatsE", 0)(self)
                        return true
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        local EnemyGDGameLayer = gameLayerArray[1]
                        local Enemy = EnemyGDGameLayer.gdObject
                        if self.globals_pGD0SpecialAnimationConditionGDNodes.delayNominator &gt; 0.1 then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id24"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id25"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes = GDExtensionGDNodes.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[18])"/><xsl:text> - </xsl:text><xsl:value-of select="$id25"/><xsl:text> type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        local EnemyGDGameLayer = gameLayerArray[1]
                        local Enemy = EnemyGDGameLayer.gdObject
                        if EnemyGDGameLayer:getXP() &gt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:SceneWindowWidth() then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id25"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id26"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[19])"/><xsl:text> - </xsl:text><xsl:value-of select="$id26"/><xsl:text> type=CollisionNP parameters=Enemy,Base,,,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local EnemySize2 = self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:size()
                    for EnemyIndex2 = 0, EnemySize2 - 1 do
                        local gdGameLayerList2 = (self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:get(EnemyIndex2))
                        local gdGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BaseGDGameLayerList
                        local index2 = 0
                        while index2 &lt; gdGameLayerList2:size() do
                            local initialSize2 = gdGameLayerList2:size()
                            local gameLayer2 = gdGameLayerList2:get(index2)
                            local index = 0
                            while index &lt; gdGameLayerList:size() do
                                local initialSize = gdGameLayerList:size()
                                local gameLayer = gdGameLayerList:get(index)
                                if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                                    if gameLayer2:isDestroyed() then
                                        self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                        return result
                                    end
                                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[45] = gameLayer
                                    result = true
                                end
                                if initialSize &gt; gdGameLayerList:size() then
                                    index = index - 1
                                end
                                index = index + 1
                            end
                            if initialSize2 &gt; gdGameLayerList2:size() then
                                index2 = index2 - 1
                            end
                            index2 = index2 + 1
                        end
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processIndex(index3)
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local EnemySize2 = self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:size()
                    for EnemyIndex2 = 0, EnemySize2 - 1 do
                        local gdGameLayerList2 = (self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:get(EnemyIndex2))
                        local gdGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BaseGDGameLayerList
                        local gameLayer2 = gdGameLayerList2:get(index3)
                        local index = 0
                        while index &lt; gdGameLayerList:size() do
                            local initialSize = gdGameLayerList:size()
                            local gameLayer = gdGameLayerList:get(index)
                            if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                                if gameLayer2:isDestroyed() then
                                    self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                    return result
                                end
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[45] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList:size() then
                                index = index - 1
                            end
                            index = index + 1
                        end
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "processIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    local result = false
                    local try_ok, try_error, try_value = pcall(function()
                        local BaseGDGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BaseGDGameLayerList
                        if rawequal(BaseGDGameLayerList:size(), 0) then
                            do return "__jreturn", false end
                        end
                        local BaseGDGameLayer25 = BaseGDGameLayerList:get(0)
                        local Base25 = BaseGDGameLayer25.gdObject
                        local sizeG = self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:size()
                        for indexG = 0, sizeG - 1 do
                            local EnemyGDGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:get(indexG)
                            if rawequal(EnemyGDGameLayerList:size(), 0) then
                                do return "__jreturn", false end
                            end
                            local EnemyGDGameLayer = EnemyGDGameLayerList:get(0)
                            local Enemy = EnemyGDGameLayer.gdObject
                            if BaseGDGameLayer25:getCollidableInferface():isCollision(BaseGDGameLayer25, EnemyGDGameLayer) then
                                if BaseGDGameLayer25:isDestroyed() then
                                    self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>) .. require("allbinary_java").to_string(" GD Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                    do return "__jreturn", result end
                                end
                                gameLayerArray[1] = EnemyGDGameLayer
                                gameLayerArray[45] = BaseGDGameLayer25
                                result = true
                            end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return result
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id26"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id27"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[20])"/><xsl:text> - </xsl:text><xsl:value-of select="$id27"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,3,: "
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.enemyCount &lt; 3 then
                        java_super(GDNode, "processStatsE", 0)(self)
                        return true
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        if self.globals_pGD0SpecialAnimationConditionGDNodes.enemyCount &lt; 3 then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id27"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id28"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[21])"/><xsl:text> - </xsl:text><xsl:value-of select="$id28"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,7,: "
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.enemyCount &lt; 7 then
                        java_super(GDNode, "processStatsE", 0)(self)
                        return true
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        if self.globals_pGD0SpecialAnimationConditionGDNodes.enemyCount &lt; 7 then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id28"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id29"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[22])"/><xsl:text> - </xsl:text><xsl:value-of select="$id29"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,12,: "
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.enemyCount &lt; 12 then
                        java_super(GDNode, "processStatsE", 0)(self)
                        return true
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        if self.globals_pGD0SpecialAnimationConditionGDNodes.enemyCount &lt; 12 then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id29"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id30"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[23])"/><xsl:text> - </xsl:text><xsl:value-of select="$id30"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,18,: "
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.enemyCount &lt; 18 then
                        java_super(GDNode, "processStatsE", 0)(self)
                        return true
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        if self.globals_pGD0SpecialAnimationConditionGDNodes.enemyCount &lt; 18 then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id30"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id31"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[24])"/><xsl:text> - </xsl:text><xsl:value-of select="$id31"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,23,: "
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.enemyCount &lt; 23 then
                        java_super(GDNode, "processStatsE", 0)(self)
                        return true
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        if self.globals_pGD0SpecialAnimationConditionGDNodes.enemyCount &lt; 23 then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id31"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id32"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes = TouchMotionGestureFactory.getInstance()
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[25])"/><xsl:text> - </xsl:text><xsl:value-of select="$id32"/><xsl:text> type=SourisBouton parameters=,Left,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> + 1]:process()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> + 1]:process()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> + 1]:process()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> + 1]:process()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> + 1]:process()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> + 1]:process()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> + 1]:process()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> + 1]:process()
                    return true
                end
                java_overload(o, "process", 0, nil, "")
                self.released = true
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    if rawequal(motionGestureEvent:getMotionGesture(), self.touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes.RELEASED) then
                        self.released = true
                        return false
                    end
                    if rawequal(motionGestureEvent:getMotionGesture(), self.touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes.PRESSED) then
                        self.released = false
                    end
                    if self.released then
                        return false
                    end
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
                    return true
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processReleased()
                    self:processReleasedStats()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> + 1]:processReleased()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> + 1]:processReleased()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> + 1]:processReleased()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> + 1]:processReleased()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> + 1]:processReleased()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> + 1]:processReleased()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> + 1]:processReleased()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> + 1]:processReleased()
                    return true
                end
                java_overload(o, "processReleased", 0, nil, "")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id32"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id41"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes = TouchMotionGestureFactory.getInstance()
                self.rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes = RectangleCollisionUtil.getInstance()
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id41"/><xsl:text> type=SourisSurObjet parameters=Left,,yes,,"
                self.runnable = (function()
                    local o = ABRunnable.new and ABRunnable.new() or setmetatable({}, {__index = ABRunnable})
                    self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                    self.logUtil = LogUtil.getInstance()
                    self.commonStrings = CommonStrings.getInstance()
                    self.gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes = GDNodeStatsFactory.getInstance()
                    self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                    

                    function o:run()
                        local try_ok, try_error, try_value = pcall(function()
                            self.gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes:push(0, </xsl:text><xsl:value-of select="$id41"/><xsl:text>)
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> + 1]:process()
                            self.gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes:push(1, </xsl:text><xsl:value-of select="$id41"/><xsl:text>)
                        end)
                        if not try_ok then
                            local e = try_error
                            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                            self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string("Runnable"), self, self.commonStrings.RUN, e)
                        end
                    end
                    java_overload(o, "run", 0, nil, "")
                    return o
                end)()
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    self.currentRunnable = self.runnable
                    return true
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    local size = self.globals_pGD0SpecialAnimationConditionGDNodes.LeftGDGameLayerList:size()
                    local gameLayer = nil
                    for index = 0, size - 1 do
                        gameLayer = self.globals_pGD0SpecialAnimationConditionGDNodes.LeftGDGameLayerList:get(index)
                        local point = motionGestureEvent:getCurrentPoint()
                        if self.rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes:isInside(gameLayer:getXP(), gameLayer:getYP() - 2, gameLayer:getX2(), gameLayer:getY2() + 2, point:getX(), point:getY()) then
                            if rawequal(lastMotionGestureInput, self.touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes.PRESSED) then
                                return self:process()
                            elseif rawequal(lastMotionGestureInput, self.touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes.RELEASED) then
                                self:processReleased()
                            end
                        else
                            self:processReleased()
                        end
                    end
                    return false
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processReleased()
                    java_super(GDNode, "processReleasedStats", 0)(self)
                    if not rawequal(self.currentRunnable, NullRunnable.getInstance()) then
                        self.currentRunnable = NullRunnable.getInstance()
                        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> + 1]:processReleased()
                    else
                    end
                    return true
                end
                java_overload(o, "processReleased", 0, nil, "")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id41"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>
            self.gdNodes_pGD0SpecialAnimationConditionGDNodes.runnableList:add(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> + 1])
            local NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id43"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes = GDExtensionGDNodes.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[27])"/><xsl:text> - </xsl:text><xsl:value-of select="$id43"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local size = self.globals_pGD0SpecialAnimationConditionGDNodes.ShipGDGameLayerList:size()
                    local ShipGDGameLayer = nil
                    local Ship = nil
                    for index = 0, size - 1 do
                        ShipGDGameLayer = self.globals_pGD0SpecialAnimationConditionGDNodes.ShipGDGameLayerList:get(index)
                        Ship = ShipGDGameLayer.gdObject
                        if ShipGDGameLayer:getXP() &gt; 50 then
                            return true
                        end
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        if true then
                            error(require("java.lang.RuntimeException").new(), 0)
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id43"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id44"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes = TouchMotionGestureFactory.getInstance()
                self.rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes = RectangleCollisionUtil.getInstance()
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[28])"/><xsl:text> - </xsl:text><xsl:value-of select="$id44"/><xsl:text> type=SourisSurObjet parameters=Right,,yes,,"
                self.runnable = (function()
                    local o = ABRunnable.new and ABRunnable.new() or setmetatable({}, {__index = ABRunnable})
                    self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                    self.logUtil = LogUtil.getInstance()
                    self.commonStrings = CommonStrings.getInstance()
                    self.gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes = GDNodeStatsFactory.getInstance()
                    self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                    

                    function o:run()
                        local try_ok, try_error, try_value = pcall(function()
                            self.gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes:push(0, </xsl:text><xsl:value-of select="$id44"/><xsl:text>)
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> + 1]:process()
                            self.gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes:push(1, </xsl:text><xsl:value-of select="$id44"/><xsl:text>)
                        end)
                        if not try_ok then
                            local e = try_error
                            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                            self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string("Runnable"), self, self.commonStrings.RUN, e)
                        end
                    end
                    java_overload(o, "run", 0, nil, "")
                    return o
                end)()
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    self.currentRunnable = self.runnable
                    return true
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    local size = self.globals_pGD0SpecialAnimationConditionGDNodes.RightGDGameLayerList:size()
                    local gameLayer = nil
                    for index = 0, size - 1 do
                        gameLayer = self.globals_pGD0SpecialAnimationConditionGDNodes.RightGDGameLayerList:get(index)
                        local point = motionGestureEvent:getCurrentPoint()
                        if self.rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes:isInside(gameLayer:getXP(), gameLayer:getYP() - 2, gameLayer:getX2(), gameLayer:getY2() + 2, point:getX(), point:getY()) then
                            if rawequal(lastMotionGestureInput, self.touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes.PRESSED) then
                                return self:process()
                            elseif rawequal(lastMotionGestureInput, self.touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes.RELEASED) then
                                self:processReleased()
                            end
                        else
                            self:processReleased()
                        end
                    end
                    return false
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processReleased()
                    java_super(GDNode, "processReleasedStats", 0)(self)
                    if not rawequal(self.currentRunnable, NullRunnable.getInstance()) then
                        self.currentRunnable = NullRunnable.getInstance()
                        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> + 1]:processReleased()
                    else
                    end
                    return true
                end
                java_overload(o, "processReleased", 0, nil, "")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id44"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>
            self.gdNodes_pGD0SpecialAnimationConditionGDNodes.runnableList:add(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> + 1])
            local NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id46"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes = GDExtensionGDNodes.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[29])"/><xsl:text> - </xsl:text><xsl:value-of select="$id46"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local size = self.globals_pGD0SpecialAnimationConditionGDNodes.ShipGDGameLayerList:size()
                    local ShipGDGameLayer = nil
                    local Ship = nil
                    for index = 0, size - 1 do
                        ShipGDGameLayer = self.globals_pGD0SpecialAnimationConditionGDNodes.ShipGDGameLayerList:get(index)
                        Ship = ShipGDGameLayer.gdObject
                        if ShipGDGameLayer:getXP() &lt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:SceneWindowWidth() then
                            return true
                        end
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        if true then
                            error(require("java.lang.RuntimeException").new(), 0)
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id46"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id47"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes = TouchMotionGestureFactory.getInstance()
                self.rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes = RectangleCollisionUtil.getInstance()
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[30])"/><xsl:text> - </xsl:text><xsl:value-of select="$id47"/><xsl:text> type=SourisSurObjet parameters=Fire,,yes,,"
                self.runnable = (function()
                    local o = ABRunnable.new and ABRunnable.new() or setmetatable({}, {__index = ABRunnable})
                    self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                    self.logUtil = LogUtil.getInstance()
                    self.commonStrings = CommonStrings.getInstance()
                    self.gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes = GDNodeStatsFactory.getInstance()
                    self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                    

                    function o:run()
                        local try_ok, try_error, try_value = pcall(function()
                            self.gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes:push(0, </xsl:text><xsl:value-of select="$id47"/><xsl:text>)
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> + 1]:process()
                            self.gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes:push(1, </xsl:text><xsl:value-of select="$id47"/><xsl:text>)
                        end)
                        if not try_ok then
                            local e = try_error
                            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                            self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string("Runnable"), self, self.commonStrings.RUN, e)
                        end
                    end
                    java_overload(o, "run", 0, nil, "")
                    return o
                end)()
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    self.currentRunnable = self.runnable
                    return true
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    local size = self.globals_pGD0SpecialAnimationConditionGDNodes.FireGDGameLayerList:size()
                    local gameLayer = nil
                    for index = 0, size - 1 do
                        gameLayer = self.globals_pGD0SpecialAnimationConditionGDNodes.FireGDGameLayerList:get(index)
                        local point = motionGestureEvent:getCurrentPoint()
                        if self.rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes:isInside(gameLayer:getXP(), gameLayer:getYP() - 2, gameLayer:getX2(), gameLayer:getY2() + 2, point:getX(), point:getY()) then
                            if rawequal(lastMotionGestureInput, self.touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes.PRESSED) then
                                return self:process()
                            elseif rawequal(lastMotionGestureInput, self.touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes.RELEASED) then
                                self:processReleased()
                            end
                        else
                            self:processReleased()
                        end
                    end
                    return false
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processReleased()
                    java_super(GDNode, "processReleasedStats", 0)(self)
                    if not rawequal(self.currentRunnable, NullRunnable.getInstance()) then
                        self.currentRunnable = NullRunnable.getInstance()
                        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> + 1]:processReleased()
                    else
                    end
                    return true
                end
                java_overload(o, "processReleased", 0, nil, "")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id47"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>
            self.gdNodes_pGD0SpecialAnimationConditionGDNodes.runnableList:add(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> + 1])
            local NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id49"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes = GroupLayerManagerListener.getInstance()
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[31])"/><xsl:text> - </xsl:text><xsl:value-of select="$id49"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = self:processC()
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                -- throws Exception
            function o:processC()
                    local size = self.groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes:getGroupSize(self.globals_pGD0SpecialAnimationConditionGDNodes.BulletGroupInterface)
                    if size &lt; 1 then
                        return true
                    else
                        return false
                    end
                end
                java_overload(o, "processC", 0, nil, "")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id49"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id50"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[32])"/><xsl:text> - </xsl:text><xsl:value-of select="$id50"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    self.logUtil:putF(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>, self, self.commonStrings.PROCESS)
                    self.globals_pGD0SpecialAnimationConditionGDNodes.inputProcessorArray[Canvas.LEFT + 1] = (function()
                        local o = GDRGameInputProcessor.new and GDRGameInputProcessor.new() or setmetatable({}, {__index = GDRGameInputProcessor})
                        self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                        self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                        self.hasPressed = false
                        

                        -- throws Exception
                    function o:processEvent(allbinaryLayerManager, gameKeyEvent)
                            self.releasedGameInputProcessor:processEvent(allbinaryLayerManager, gameKeyEvent)
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text> + 1]:process()
                        end
                        java_overload(o, "processEvent", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or java_is(java_a2, "GameKeyEvent")) end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent")
                        

                        -- throws Exception
                    function o:processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text> + 1]:processReleased()
                            self.releasedGameInputProcessor:processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                        end
                        java_overload(o, "processReleasedEvent", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or java_is(java_a2, "GameKeyEvent")) end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent")
                        return o
                    end)()
                    local size = InputFactory.getInstance().MAX
                    for index = 0, size - 1 do
                        if not rawequal(index, Canvas.LEFT) then
                            self.globals_pGD0SpecialAnimationConditionGDNodes.unmappedInputProcessorArray[index + 1] = (function()
                                local o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index = GameInputProcessor})
                                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                                self.hasPressed = false
                                

                                -- throws Exception
                            function o:processEvent(allbinaryLayerManager, gameKeyEvent)
                                end
                                java_overload(o, "processEvent", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or java_is(java_a2, "GameKeyEvent")) end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent")
                                

                                -- throws Exception
                            function o:processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                                end
                                java_overload(o, "processReleasedEvent", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or java_is(java_a2, "GameKeyEvent")) end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent")
                                

                                -- throws Exception
                            function o:process(allbinaryLayerManager, keyAsInteger)
                                end
                                java_overload(o, "process", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or math.type(java_a2) == "integer") end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:Integer")
                                

                                -- throws Exception
                            function o:processReleased(allbinaryLayerManager, keyAsInteger)
                                end
                                java_overload(o, "processReleased", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or math.type(java_a2) == "integer") end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:Integer")
                                return o
                            end)()
                        end
                    end
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> + 1] = GDNode.new(</xsl:text><xsl:value-of select="$id50"/><xsl:text>)
                    return true
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id50"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id52"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes = GDExtensionGDNodes.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id52"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[33])"/><xsl:text> - </xsl:text><xsl:value-of select="$id52"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local size = self.globals_pGD0SpecialAnimationConditionGDNodes.ShipGDGameLayerList:size()
                    local ShipGDGameLayer = nil
                    local Ship = nil
                    for index = 0, size - 1 do
                        ShipGDGameLayer = self.globals_pGD0SpecialAnimationConditionGDNodes.ShipGDGameLayerList:get(index)
                        Ship = ShipGDGameLayer.gdObject
                        if ShipGDGameLayer:getXP() &gt; 50 then
                            return true
                        end
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        if true then
                            error(require("java.lang.RuntimeException").new(), 0)
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id52"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id52"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id53"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id53"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[34])"/><xsl:text> - </xsl:text><xsl:value-of select="$id53"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    self.logUtil:putF(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id53"/><xsl:text>, self, self.commonStrings.PROCESS)
                    self.globals_pGD0SpecialAnimationConditionGDNodes.inputProcessorArray[Canvas.RIGHT + 1] = (function()
                        local o = GDRGameInputProcessor.new and GDRGameInputProcessor.new() or setmetatable({}, {__index = GDRGameInputProcessor})
                        self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                        self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                        self.hasPressed = false
                        

                        -- throws Exception
                    function o:processEvent(allbinaryLayerManager, gameKeyEvent)
                            self.releasedGameInputProcessor:processEvent(allbinaryLayerManager, gameKeyEvent)
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text> + 1]:process()
                        end
                        java_overload(o, "processEvent", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or java_is(java_a2, "GameKeyEvent")) end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent")
                        

                        -- throws Exception
                    function o:processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text> + 1]:processReleased()
                            self.releasedGameInputProcessor:processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                        end
                        java_overload(o, "processReleasedEvent", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or java_is(java_a2, "GameKeyEvent")) end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent")
                        return o
                    end)()
                    local size = InputFactory.getInstance().MAX
                    for index = 0, size - 1 do
                        if not rawequal(index, Canvas.RIGHT) then
                            self.globals_pGD0SpecialAnimationConditionGDNodes.unmappedInputProcessorArray[index + 1] = (function()
                                local o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index = GameInputProcessor})
                                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                                self.hasPressed = false
                                

                                -- throws Exception
                            function o:processEvent(allbinaryLayerManager, gameKeyEvent)
                                end
                                java_overload(o, "processEvent", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or java_is(java_a2, "GameKeyEvent")) end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent")
                                

                                -- throws Exception
                            function o:processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                                end
                                java_overload(o, "processReleasedEvent", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or java_is(java_a2, "GameKeyEvent")) end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent")
                                

                                -- throws Exception
                            function o:process(allbinaryLayerManager, keyAsInteger)
                                end
                                java_overload(o, "process", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or math.type(java_a2) == "integer") end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:Integer")
                                

                                -- throws Exception
                            function o:processReleased(allbinaryLayerManager, keyAsInteger)
                                end
                                java_overload(o, "processReleased", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or math.type(java_a2) == "integer") end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:Integer")
                                return o
                            end)()
                        end
                    end
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> + 1] = GDNode.new(</xsl:text><xsl:value-of select="$id53"/><xsl:text>)
                    return true
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id53"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id53"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id55"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes = GDExtensionGDNodes.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id55"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[35])"/><xsl:text> - </xsl:text><xsl:value-of select="$id55"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local size = self.globals_pGD0SpecialAnimationConditionGDNodes.ShipGDGameLayerList:size()
                    local ShipGDGameLayer = nil
                    local Ship = nil
                    for index = 0, size - 1 do
                        ShipGDGameLayer = self.globals_pGD0SpecialAnimationConditionGDNodes.ShipGDGameLayerList:get(index)
                        Ship = ShipGDGameLayer.gdObject
                        if ShipGDGameLayer:getXP() &lt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:SceneWindowWidth() - 50 then
                            return true
                        end
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        if true then
                            error(require("java.lang.RuntimeException").new(), 0)
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id55"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id55"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id56"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id56"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[36])"/><xsl:text> - </xsl:text><xsl:value-of select="$id56"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    self.logUtil:putF(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id56"/><xsl:text>, self, self.commonStrings.PROCESS)
                    self.globals_pGD0SpecialAnimationConditionGDNodes.inputProcessorArray[Canvas.KEY_NUM0 + 1] = (function()
                        local o = GDRGameInputProcessor.new and GDRGameInputProcessor.new() or setmetatable({}, {__index = GDRGameInputProcessor})
                        self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                        self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                        self.hasPressed = false
                        

                        -- throws Exception
                    function o:processEvent(allbinaryLayerManager, gameKeyEvent)
                            self.releasedGameInputProcessor:processEvent(allbinaryLayerManager, gameKeyEvent)
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text> + 1]:process()
                        end
                        java_overload(o, "processEvent", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or java_is(java_a2, "GameKeyEvent")) end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent")
                        

                        -- throws Exception
                    function o:processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text> + 1]:processReleased()
                            self.releasedGameInputProcessor:processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                        end
                        java_overload(o, "processReleasedEvent", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or java_is(java_a2, "GameKeyEvent")) end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent")
                        return o
                    end)()
                    local size = InputFactory.getInstance().MAX
                    for index = 0, size - 1 do
                        if not rawequal(index, Canvas.KEY_NUM0) then
                            self.globals_pGD0SpecialAnimationConditionGDNodes.unmappedInputProcessorArray[index + 1] = (function()
                                local o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index = GameInputProcessor})
                                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                                self.hasPressed = false
                                

                                -- throws Exception
                            function o:processEvent(allbinaryLayerManager, gameKeyEvent)
                                end
                                java_overload(o, "processEvent", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or java_is(java_a2, "GameKeyEvent")) end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent")
                                

                                -- throws Exception
                            function o:processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                                end
                                java_overload(o, "processReleasedEvent", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or java_is(java_a2, "GameKeyEvent")) end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent")
                                

                                -- throws Exception
                            function o:process(allbinaryLayerManager, keyAsInteger)
                                end
                                java_overload(o, "process", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or math.type(java_a2) == "integer") end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:Integer")
                                

                                -- throws Exception
                            function o:processReleased(allbinaryLayerManager, keyAsInteger)
                                end
                                java_overload(o, "processReleased", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or math.type(java_a2) == "integer") end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:Integer")
                                return o
                            end)()
                        end
                    end
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> + 1] = GDNode.new(</xsl:text><xsl:value-of select="$id56"/><xsl:text>)
                    return true
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id56"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id56"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id58"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes = GroupLayerManagerListener.getInstance()
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id58"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[37])"/><xsl:text> - </xsl:text><xsl:value-of select="$id58"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = self:processC()
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id58"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                -- throws Exception
            function o:processC()
                    local size = self.groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes:getGroupSize(self.globals_pGD0SpecialAnimationConditionGDNodes.BulletGroupInterface)
                    if size &lt; 1 then
                        return true
                    else
                        return false
                    end
                end
                java_overload(o, "processC", 0, nil, "")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id58"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id59"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id59"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[38])"/><xsl:text> - </xsl:text><xsl:value-of select="$id59"/><xsl:text> type=CollisionNP parameters=Bullet,Enemy,,,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local gdGameLayerList2 = self.globals_pGD0SpecialAnimationConditionGDNodes.BulletGDGameLayerList
                    local EnemySize3 = self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:size()
                    for EnemyIndex3 = 0, EnemySize3 - 1 do
                        local gdGameLayerList = (self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:get(EnemyIndex3))
                        local index2 = 0
                        while index2 &lt; gdGameLayerList2:size() do
                            local initialSize2 = gdGameLayerList2:size()
                            local gameLayer2 = gdGameLayerList2:get(index2)
                            local index = 0
                            while index &lt; gdGameLayerList:size() do
                                local initialSize = gdGameLayerList:size()
                                local gameLayer = gdGameLayerList:get(index)
                                if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                                    if gameLayer2:isDestroyed() then
                                        self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id59"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                        return result
                                    end
                                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[10] = gameLayer2
                                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[26] = gameLayer
                                    result = true
                                end
                                if initialSize &gt; gdGameLayerList:size() then
                                    index = index - 1
                                end
                                index = index + 1
                            end
                            if initialSize2 &gt; gdGameLayerList2:size() then
                                index2 = index2 - 1
                            end
                            index2 = index2 + 1
                        end
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processIndex(index3)
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local gdGameLayerList2 = self.globals_pGD0SpecialAnimationConditionGDNodes.BulletGDGameLayerList
                    local EnemySize3 = self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:size()
                    for EnemyIndex3 = 0, EnemySize3 - 1 do
                        local gdGameLayerList = (self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:get(EnemyIndex3))
                        local gameLayer2 = gdGameLayerList2:get(index3)
                        local index = 0
                        while index &lt; gdGameLayerList:size() do
                            local initialSize = gdGameLayerList:size()
                            local gameLayer = gdGameLayerList:get(index)
                            if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                                if gameLayer2:isDestroyed() then
                                    self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id59"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                    return result
                                end
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[10] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[26] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList:size() then
                                index = index - 1
                            end
                            index = index + 1
                        end
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "processIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    local result = false
                    local try_ok, try_error, try_value = pcall(function()
                        local BulletGDGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BulletGDGameLayerList
                        if rawequal(BulletGDGameLayerList:size(), 0) then
                            do return "__jreturn", false end
                        end
                        local BulletGDGameLayer = BulletGDGameLayerList:get(0)
                        local Bullet = BulletGDGameLayer.gdObject
                        local sizeG25 = self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:size()
                        for indexG25 = 0, sizeG25 - 1 do
                            local EnemyGDGameLayerList25 = self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:get(indexG25)
                            if rawequal(EnemyGDGameLayerList25:size(), 0) then
                                do return "__jreturn", false end
                            end
                            local EnemyGDGameLayer25 = EnemyGDGameLayerList25:get(0)
                            local Enemy25 = EnemyGDGameLayer25.gdObject
                            if EnemyGDGameLayer25:getCollidableInferface():isCollision(EnemyGDGameLayer25, BulletGDGameLayer) then
                                if EnemyGDGameLayer25:isDestroyed() then
                                    self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id59"/><xsl:text>) .. require("allbinary_java").to_string(" GD Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                    do return "__jreturn", result end
                                end
                                gameLayerArray[10] = BulletGDGameLayer
                                gameLayerArray[26] = EnemyGDGameLayer25
                                result = true
                            end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id59"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return result
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id59"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id60"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id60"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[39])"/><xsl:text> - </xsl:text><xsl:value-of select="$id60"/><xsl:text> type=CollisionNP parameters=Bullet,Bomb,,,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local gdGameLayerList2 = self.globals_pGD0SpecialAnimationConditionGDNodes.BulletGDGameLayerList
                    local gdGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BombGDGameLayerList
                    local index2 = 0
                    while index2 &lt; gdGameLayerList2:size() do
                        local initialSize2 = gdGameLayerList2:size()
                        local gameLayer2 = gdGameLayerList2:get(index2)
                        local index = 0
                        while index &lt; gdGameLayerList:size() do
                            local initialSize = gdGameLayerList:size()
                            local gameLayer = gdGameLayerList:get(index)
                            if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                                if gameLayer2:isDestroyed() then
                                    self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id60"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                    return result
                                end
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[10] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[42] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList:size() then
                                index = index - 1
                            end
                            index = index + 1
                        end
                        if initialSize2 &gt; gdGameLayerList2:size() then
                            index2 = index2 - 1
                        end
                        index2 = index2 + 1
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processIndex(index3)
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local gdGameLayerList2 = self.globals_pGD0SpecialAnimationConditionGDNodes.BulletGDGameLayerList
                    local gdGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BombGDGameLayerList
                    local gameLayer2 = gdGameLayerList2:get(index3)
                    local index = 0
                    while index &lt; gdGameLayerList:size() do
                        local initialSize = gdGameLayerList:size()
                        local gameLayer = gdGameLayerList:get(index)
                        if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                            if gameLayer2:isDestroyed() then
                                self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id60"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                return result
                            end
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[10] = gameLayer2
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[42] = gameLayer
                            result = true
                        end
                        if initialSize &gt; gdGameLayerList:size() then
                            index = index - 1
                        end
                        index = index + 1
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "processIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    local result = false
                    local try_ok, try_error, try_value = pcall(function()
                        local BulletGDGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BulletGDGameLayerList
                        if rawequal(BulletGDGameLayerList:size(), 0) then
                            do return "__jreturn", false end
                        end
                        local BulletGDGameLayer = BulletGDGameLayerList:get(0)
                        local Bullet = BulletGDGameLayer.gdObject
                        local BombGDGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BombGDGameLayerList
                        if rawequal(BombGDGameLayerList:size(), 0) then
                            do return "__jreturn", false end
                        end
                        local BombGDGameLayer25 = BombGDGameLayerList:get(0)
                        local Bomb25 = BombGDGameLayer25.gdObject
                        if BombGDGameLayer25:getCollidableInferface():isCollision(BombGDGameLayer25, BulletGDGameLayer) then
                            if BombGDGameLayer25:isDestroyed() then
                                self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id60"/><xsl:text>) .. require("allbinary_java").to_string(" GD Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                do return "__jreturn", result end
                            end
                            gameLayerArray[10] = BulletGDGameLayer
                            gameLayerArray[42] = BombGDGameLayer25
                            result = true
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id60"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return result
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id60"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id61"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id61"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[40])"/><xsl:text> - </xsl:text><xsl:value-of select="$id61"/><xsl:text> type=CollisionNP parameters=Bullet,Base,,,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local gdGameLayerList2 = self.globals_pGD0SpecialAnimationConditionGDNodes.BulletGDGameLayerList
                    local gdGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BaseGDGameLayerList
                    local index2 = 0
                    while index2 &lt; gdGameLayerList2:size() do
                        local initialSize2 = gdGameLayerList2:size()
                        local gameLayer2 = gdGameLayerList2:get(index2)
                        local index = 0
                        while index &lt; gdGameLayerList:size() do
                            local initialSize = gdGameLayerList:size()
                            local gameLayer = gdGameLayerList:get(index)
                            if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                                if gameLayer2:isDestroyed() then
                                    self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id61"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                    return result
                                end
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[10] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[45] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList:size() then
                                index = index - 1
                            end
                            index = index + 1
                        end
                        if initialSize2 &gt; gdGameLayerList2:size() then
                            index2 = index2 - 1
                        end
                        index2 = index2 + 1
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processIndex(index3)
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local gdGameLayerList2 = self.globals_pGD0SpecialAnimationConditionGDNodes.BulletGDGameLayerList
                    local gdGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BaseGDGameLayerList
                    local gameLayer2 = gdGameLayerList2:get(index3)
                    local index = 0
                    while index &lt; gdGameLayerList:size() do
                        local initialSize = gdGameLayerList:size()
                        local gameLayer = gdGameLayerList:get(index)
                        if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                            if gameLayer2:isDestroyed() then
                                self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id61"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                return result
                            end
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[10] = gameLayer2
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[45] = gameLayer
                            result = true
                        end
                        if initialSize &gt; gdGameLayerList:size() then
                            index = index - 1
                        end
                        index = index + 1
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "processIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    local result = false
                    local try_ok, try_error, try_value = pcall(function()
                        local BulletGDGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BulletGDGameLayerList
                        if rawequal(BulletGDGameLayerList:size(), 0) then
                            do return "__jreturn", false end
                        end
                        local BulletGDGameLayer = BulletGDGameLayerList:get(0)
                        local Bullet = BulletGDGameLayer.gdObject
                        local BaseGDGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BaseGDGameLayerList
                        if rawequal(BaseGDGameLayerList:size(), 0) then
                            do return "__jreturn", false end
                        end
                        local BaseGDGameLayer25 = BaseGDGameLayerList:get(0)
                        local Base25 = BaseGDGameLayer25.gdObject
                        if BaseGDGameLayer25:getCollidableInferface():isCollision(BaseGDGameLayer25, BulletGDGameLayer) then
                            if BaseGDGameLayer25:isDestroyed() then
                                self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id61"/><xsl:text>) .. require("allbinary_java").to_string(" GD Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                do return "__jreturn", result end
                            end
                            gameLayerArray[10] = BulletGDGameLayer
                            gameLayerArray[45] = BaseGDGameLayer25
                            result = true
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id61"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return result
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id61"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id62"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes = GDExtensionGDNodes.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id62"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[41])"/><xsl:text> - </xsl:text><xsl:value-of select="$id62"/><xsl:text> type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        local BulletGDGameLayer = gameLayerArray[10]
                        local Bullet = BulletGDGameLayer.gdObject
                        if BulletGDGameLayer:getYP() &lt; -(Bullet:Height(nil)) then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id62"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id62"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id63"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes = GDExtensionGDNodes.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id63"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[42])"/><xsl:text> - </xsl:text><xsl:value-of select="$id63"/><xsl:text> type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    java_super(GDNode, "processStatsE", 0)(self)
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        local BombGDGameLayer = gameLayerArray[17]
                        local Bomb = BombGDGameLayer.gdObject
                        if BombGDGameLayer:getYP() &gt; self.gdUtil_pGD0SpecialAnimationConditionGDNodes:SceneWindowHeight() then
                            do return "__jreturn", true end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id63"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id63"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id64"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id64"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[43])"/><xsl:text> - </xsl:text><xsl:value-of select="$id64"/><xsl:text> type=CollisionNP parameters=Bomb,Base,,,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local gdGameLayerList2 = self.globals_pGD0SpecialAnimationConditionGDNodes.BombGDGameLayerList
                    local gdGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BaseGDGameLayerList
                    local index2 = 0
                    while index2 &lt; gdGameLayerList2:size() do
                        local initialSize2 = gdGameLayerList2:size()
                        local gameLayer2 = gdGameLayerList2:get(index2)
                        local index = 0
                        while index &lt; gdGameLayerList:size() do
                            local initialSize = gdGameLayerList:size()
                            local gameLayer = gdGameLayerList:get(index)
                            if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                                if gameLayer2:isDestroyed() then
                                    self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id64"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                    return result
                                end
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[17] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[45] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList:size() then
                                index = index - 1
                            end
                            index = index + 1
                        end
                        if initialSize2 &gt; gdGameLayerList2:size() then
                            index2 = index2 - 1
                        end
                        index2 = index2 + 1
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processIndex(index3)
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local gdGameLayerList2 = self.globals_pGD0SpecialAnimationConditionGDNodes.BombGDGameLayerList
                    local gdGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BaseGDGameLayerList
                    local gameLayer2 = gdGameLayerList2:get(index3)
                    local index = 0
                    while index &lt; gdGameLayerList:size() do
                        local initialSize = gdGameLayerList:size()
                        local gameLayer = gdGameLayerList:get(index)
                        if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                            if gameLayer2:isDestroyed() then
                                self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id64"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                return result
                            end
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[17] = gameLayer2
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[45] = gameLayer
                            result = true
                        end
                        if initialSize &gt; gdGameLayerList:size() then
                            index = index - 1
                        end
                        index = index + 1
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "processIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    local result = false
                    local try_ok, try_error, try_value = pcall(function()
                        local BombGDGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BombGDGameLayerList
                        if rawequal(BombGDGameLayerList:size(), 0) then
                            do return "__jreturn", false end
                        end
                        local BombGDGameLayer = BombGDGameLayerList:get(0)
                        local Bomb = BombGDGameLayer.gdObject
                        local BaseGDGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BaseGDGameLayerList
                        if rawequal(BaseGDGameLayerList:size(), 0) then
                            do return "__jreturn", false end
                        end
                        local BaseGDGameLayer25 = BaseGDGameLayerList:get(0)
                        local Base25 = BaseGDGameLayer25.gdObject
                        if BaseGDGameLayer25:getCollidableInferface():isCollision(BaseGDGameLayer25, BombGDGameLayer) then
                            if BaseGDGameLayer25:isDestroyed() then
                                self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id64"/><xsl:text>) .. require("allbinary_java").to_string(" GD Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                do return "__jreturn", result end
                            end
                            gameLayerArray[17] = BombGDGameLayer
                            gameLayerArray[45] = BaseGDGameLayer25
                            result = true
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id64"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return result
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id64"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id65"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes = GameTickTimeDelayHelperFactory.getInstance()
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.resources_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGDResources.getInstance()
                self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id66"/><xsl:text> = "Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[74])"/><xsl:text> - </xsl:text><xsl:value-of select="$id66"/><xsl:text> position=29 type=BuiltinCommonInstructions::Standard disable="
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id65"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[44])"/><xsl:text> - </xsl:text><xsl:value-of select="$id65"/><xsl:text> type=Timer parameters=,15,UFOTimer,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    self.globals_pGD0SpecialAnimationConditionGDNodes.UFOTimerTimeDelayHelper.delay = (1000 * 15)
                    if self.globals_pGD0SpecialAnimationConditionGDNodes.UFOTimerTimeDelayHelper:isTime(self.gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes.startTime) then
                        return true
                    else
                        return false
                    end
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id65"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id65"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id67"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes = GroupLayerManagerListener.getInstance()
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id67"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[45])"/><xsl:text> - </xsl:text><xsl:value-of select="$id67"/><xsl:text> type=NbObjet parameters=UFO,&lt;,1,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = self:processC()
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id67"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                -- throws Exception
            function o:processC()
                    local size = self.groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes:getGroupSize(self.globals_pGD0SpecialAnimationConditionGDNodes.UFOGroupInterface)
                    if size &lt; 1 then
                        return true
                    else
                        return false
                    end
                end
                java_overload(o, "processC", 0, nil, "")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id67"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id68"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id68"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[46])"/><xsl:text> - </xsl:text><xsl:value-of select="$id68"/><xsl:text> type=SoundStopped parameters=,5,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    return true
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id68"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id68"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id69"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id69"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[47])"/><xsl:text> - </xsl:text><xsl:value-of select="$id69"/><xsl:text> type=CollisionNP parameters=UFO,Bullet,,,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local gdGameLayerList2 = self.globals_pGD0SpecialAnimationConditionGDNodes.UFOGDGameLayerList
                    local gdGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BulletGDGameLayerList
                    local index2 = 0
                    while index2 &lt; gdGameLayerList2:size() do
                        local initialSize2 = gdGameLayerList2:size()
                        local gameLayer2 = gdGameLayerList2:get(index2)
                        local index = 0
                        while index &lt; gdGameLayerList:size() do
                            local initialSize = gdGameLayerList:size()
                            local gameLayer = gdGameLayerList:get(index)
                            if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                                if gameLayer2:isDestroyed() then
                                    self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id69"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                    return result
                                end
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[16] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[35] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList:size() then
                                index = index - 1
                            end
                            index = index + 1
                        end
                        if initialSize2 &gt; gdGameLayerList2:size() then
                            index2 = index2 - 1
                        end
                        index2 = index2 + 1
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processIndex(index3)
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local gdGameLayerList2 = self.globals_pGD0SpecialAnimationConditionGDNodes.UFOGDGameLayerList
                    local gdGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BulletGDGameLayerList
                    local gameLayer2 = gdGameLayerList2:get(index3)
                    local index = 0
                    while index &lt; gdGameLayerList:size() do
                        local initialSize = gdGameLayerList:size()
                        local gameLayer = gdGameLayerList:get(index)
                        if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                            if gameLayer2:isDestroyed() then
                                self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id69"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                return result
                            end
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[16] = gameLayer2
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[35] = gameLayer
                            result = true
                        end
                        if initialSize &gt; gdGameLayerList:size() then
                            index = index - 1
                        end
                        index = index + 1
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "processIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    local result = false
                    local try_ok, try_error, try_value = pcall(function()
                        local BulletGDGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BulletGDGameLayerList
                        if rawequal(BulletGDGameLayerList:size(), 0) then
                            do return "__jreturn", false end
                        end
                        local BulletGDGameLayer25 = BulletGDGameLayerList:get(0)
                        local Bullet25 = BulletGDGameLayer25.gdObject
                        local UFOGDGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.UFOGDGameLayerList
                        if rawequal(UFOGDGameLayerList:size(), 0) then
                            do return "__jreturn", false end
                        end
                        local UFOGDGameLayer = UFOGDGameLayerList:get(0)
                        local UFO = UFOGDGameLayer.gdObject
                        if BulletGDGameLayer25:getCollidableInferface():isCollision(BulletGDGameLayer25, UFOGDGameLayer) then
                            if BulletGDGameLayer25:isDestroyed() then
                                self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id69"/><xsl:text>) .. require("allbinary_java").to_string(" GD Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                do return "__jreturn", result end
                            end
                            gameLayerArray[16] = UFOGDGameLayer
                            gameLayerArray[35] = BulletGDGameLayer25
                            result = true
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id69"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return result
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id69"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id70"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes = GroupLayerManagerListener.getInstance()
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id70"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[48])"/><xsl:text> - </xsl:text><xsl:value-of select="$id70"/><xsl:text> type=NbObjet parameters=Enemy,=,0,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = self:processC()
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id70"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                -- throws Exception
            function o:processC()
                    local size = self.groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes:getGroupSize(self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGroupInterface)
                    if rawequal(size, 0) then
                        return true
                    else
                        return false
                    end
                end
                java_overload(o, "processC", 0, nil, "")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id70"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id71"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id71"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[49])"/><xsl:text> - </xsl:text><xsl:value-of select="$id71"/><xsl:text> type=BuiltinCommonInstructions::Or parameters="
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    if self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> + 1]:process() then
                        result = true
                    end
                    if result then
                        self:processSub()
                        return result
                    end
                    if self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> + 1]:process() then
                        result = true
                    end
                    if result then
                        self:processSub()
                        return result
                    end
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    if self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput) then
                        self:processMotionSub(motionGestureEvent, lastMotionGestureInput)
                        return true
                    end
                    if self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput) then
                        self:processMotionSub(motionGestureEvent, lastMotionGestureInput)
                        return true
                    end
                    return false
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    if self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> + 1]:processGD(gameLayerArray) then
                        self:processArraySub(gameLayerArray)
                        return true
                    end
                    if self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> + 1]:processGD(gameLayerArray) then
                        self:processArraySub(gameLayerArray)
                        return true
                    end
                    return false
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                -- throws Exception
            function o:processSub()
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text> + 1]:process()
                end
                java_overload(o, "processSub", 0, nil, "")
                

                -- throws Exception
            function o:processMotionSub(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
                end
                java_overload(o, "processMotionSub", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processArraySub(gameLayerArray)
                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text> + 1]:processGD(gameLayerArray)
                end
                java_overload(o, "processArraySub", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id71"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id72"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id72"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[50])"/><xsl:text> - </xsl:text><xsl:value-of select="$id72"/><xsl:text> type=CollisionNP parameters=Ship,Enemy,,,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local gdGameLayerList2 = self.globals_pGD0SpecialAnimationConditionGDNodes.ShipGDGameLayerList
                    local EnemySize3 = self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:size()
                    for EnemyIndex3 = 0, EnemySize3 - 1 do
                        local gdGameLayerList = (self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:get(EnemyIndex3))
                        local index2 = 0
                        while index2 &lt; gdGameLayerList2:size() do
                            local initialSize2 = gdGameLayerList2:size()
                            local gameLayer2 = gdGameLayerList2:get(index2)
                            local index = 0
                            while index &lt; gdGameLayerList:size() do
                                local initialSize = gdGameLayerList:size()
                                local gameLayer = gdGameLayerList:get(index)
                                if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                                    if gameLayer2:isDestroyed() then
                                        self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id72"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                        return result
                                    end
                                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[8] = gameLayer2
                                    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[26] = gameLayer
                                    result = true
                                end
                                if initialSize &gt; gdGameLayerList:size() then
                                    index = index - 1
                                end
                                index = index + 1
                            end
                            if initialSize2 &gt; gdGameLayerList2:size() then
                                index2 = index2 - 1
                            end
                            index2 = index2 + 1
                        end
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processIndex(index3)
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local gdGameLayerList2 = self.globals_pGD0SpecialAnimationConditionGDNodes.ShipGDGameLayerList
                    local EnemySize3 = self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:size()
                    for EnemyIndex3 = 0, EnemySize3 - 1 do
                        local gdGameLayerList = (self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:get(EnemyIndex3))
                        local gameLayer2 = gdGameLayerList2:get(index3)
                        local index = 0
                        while index &lt; gdGameLayerList:size() do
                            local initialSize = gdGameLayerList:size()
                            local gameLayer = gdGameLayerList:get(index)
                            if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                                if gameLayer2:isDestroyed() then
                                    self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id72"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                    return result
                                end
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[8] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[26] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList:size() then
                                index = index - 1
                            end
                            index = index + 1
                        end
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "processIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    local result = false
                    local try_ok, try_error, try_value = pcall(function()
                        local ShipGDGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.ShipGDGameLayerList
                        if rawequal(ShipGDGameLayerList:size(), 0) then
                            do return "__jreturn", false end
                        end
                        local ShipGDGameLayer = ShipGDGameLayerList:get(0)
                        local Ship = ShipGDGameLayer.gdObject
                        local sizeG25 = self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:size()
                        for indexG25 = 0, sizeG25 - 1 do
                            local EnemyGDGameLayerList25 = self.globals_pGD0SpecialAnimationConditionGDNodes.EnemyGDGameLayerListOfList:get(indexG25)
                            if rawequal(EnemyGDGameLayerList25:size(), 0) then
                                do return "__jreturn", false end
                            end
                            local EnemyGDGameLayer25 = EnemyGDGameLayerList25:get(0)
                            local Enemy25 = EnemyGDGameLayer25.gdObject
                            if EnemyGDGameLayer25:getCollidableInferface():isCollision(EnemyGDGameLayer25, ShipGDGameLayer) then
                                if EnemyGDGameLayer25:isDestroyed() then
                                    self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id72"/><xsl:text>) .. require("allbinary_java").to_string(" GD Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                    do return "__jreturn", result end
                                end
                                gameLayerArray[8] = ShipGDGameLayer
                                gameLayerArray[26] = EnemyGDGameLayer25
                                result = true
                            end
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id72"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return result
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id72"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id73"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[51])"/><xsl:text> - </xsl:text><xsl:value-of select="$id73"/><xsl:text> type=CollisionNP parameters=Ship,Bomb,,,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local gdGameLayerList2 = self.globals_pGD0SpecialAnimationConditionGDNodes.ShipGDGameLayerList
                    local gdGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BombGDGameLayerList
                    local index2 = 0
                    while index2 &lt; gdGameLayerList2:size() do
                        local initialSize2 = gdGameLayerList2:size()
                        local gameLayer2 = gdGameLayerList2:get(index2)
                        local index = 0
                        while index &lt; gdGameLayerList:size() do
                            local initialSize = gdGameLayerList:size()
                            local gameLayer = gdGameLayerList:get(index)
                            if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                                if gameLayer2:isDestroyed() then
                                    self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                    return result
                                end
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[8] = gameLayer2
                                self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[42] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList:size() then
                                index = index - 1
                            end
                            index = index + 1
                        end
                        if initialSize2 &gt; gdGameLayerList2:size() then
                            index2 = index2 - 1
                        end
                        index2 = index2 + 1
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processIndex(index3)
                    java_super(GDNode, "processStats", 0)(self)
                    local result = false
                    local gdGameLayerList2 = self.globals_pGD0SpecialAnimationConditionGDNodes.ShipGDGameLayerList
                    local gdGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BombGDGameLayerList
                    local gameLayer2 = gdGameLayerList2:get(index3)
                    local index = 0
                    while index &lt; gdGameLayerList:size() do
                        local initialSize = gdGameLayerList:size()
                        local gameLayer = gdGameLayerList:get(index)
                        if gameLayer2:getCollidableInferface():isCollision(gameLayer2, gameLayer) then
                            if gameLayer2:isDestroyed() then
                                self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text>) .. require("allbinary_java").to_string(" Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                return result
                            end
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[1] = gameLayer2
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[2] = gameLayer
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[8] = gameLayer2
                            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.tempGameLayerArray[42] = gameLayer
                            result = true
                        end
                        if initialSize &gt; gdGameLayerList:size() then
                            index = index - 1
                        end
                        index = index + 1
                    end
                    java_super(GDNode, "processStatsE", 0)(self)
                    return result
                end
                java_overload(o, "processIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    local result = false
                    local try_ok, try_error, try_value = pcall(function()
                        local ShipGDGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.ShipGDGameLayerList
                        if rawequal(ShipGDGameLayerList:size(), 0) then
                            do return "__jreturn", false end
                        end
                        local ShipGDGameLayer = ShipGDGameLayerList:get(0)
                        local Ship = ShipGDGameLayer.gdObject
                        local BombGDGameLayerList = self.globals_pGD0SpecialAnimationConditionGDNodes.BombGDGameLayerList
                        if rawequal(BombGDGameLayerList:size(), 0) then
                            do return "__jreturn", false end
                        end
                        local BombGDGameLayer25 = BombGDGameLayerList:get(0)
                        local Bomb25 = BombGDGameLayer25.gdObject
                        if BombGDGameLayer25:getCollidableInferface():isCollision(BombGDGameLayer25, ShipGDGameLayer) then
                            if BombGDGameLayer25:isDestroyed() then
                                self.logUtil:putF(require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text>) .. require("allbinary_java").to_string(" GD Collision not allowed is already destroyed"), self, self.commonStrings.PROCESS)
                                do return "__jreturn", result end
                            end
                            gameLayerArray[8] = ShipGDGameLayer
                            gameLayerArray[42] = BombGDGameLayer25
                            result = true
                        end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return result
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id73"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>
            self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
    return self
end

function GD0SpecialAnimationConditionGDNodes.new(...)
    local self = setmetatable({}, GD0SpecialAnimationConditionGDNodes)
    GD0SpecialAnimationConditionGDNodes._jinit(self, ...)
    return self
end

GD0SpecialAnimationConditionGDNodes.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD0SpecialAnimationConditionGDNodes

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD1SpecialAnimationConditionGDNodes = {}
package.loaded["org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes"] = GD1SpecialAnimationConditionGDNodes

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

local Canvas = java_lazy("javax.microedition.lcdui.Canvas")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local GameGlobalsFactory = java_lazy("org.allbinary.canvas.GameGlobalsFactory")
local AllBinaryGameCanvas = java_lazy("org.allbinary.game.displayable.canvas.AllBinaryGameCanvas")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local GDRGameInputProcessor = java_lazy("org.allbinary.game.input.GDRGameInputProcessor")
local HighScore = java_lazy("org.allbinary.game.score.HighScore")
local HighScores = java_lazy("org.allbinary.game.score.HighScores")
local GameInputProcessor = java_lazy("org.allbinary.game.input.GameInputProcessor")
local InputFactory = java_lazy("org.allbinary.game.input.InputFactory")
local GameKeyEvent = java_lazy("org.allbinary.game.input.event.GameKeyEvent")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDCustomGameLayer = java_lazy("org.allbinary.game.layer.GDCustomGameLayer")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local GDNodes = java_lazy("org.allbinary.game.layout.GDNodes")
local GDNodeUtil = java_lazy("org.allbinary.game.layout.GDNodeUtil")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local BaseGDNodeStats = java_lazy("org.allbinary.game.layout.BaseGDNodeStats")
local GDNodeStatsFactory = java_lazy("org.allbinary.game.layout.GDNodeStatsFactory")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local CollidableCompositeLayer = java_lazy("org.allbinary.game.layer.CollidableCompositeLayer")
local GroupLayerManagerListener = java_lazy("org.allbinary.game.layer.identification.GroupLayerManagerListener")
local GDObjectStrings = java_lazy("org.allbinary.game.layout.GDObjectStrings")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local DisplayPointScalar = java_lazy("org.allbinary.graphics.displayable.screen.DisplayPointScalar")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local TouchMotionGestureFactory = java_lazy("org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local AllBinaryLayerManager = java_lazy("org.allbinary.layer.AllBinaryLayerManager")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local TouchScreenFactory = java_lazy("org.allbinary.input.motion.button.TouchScreenFactory")
local LayerDistanceUtil = java_lazy("org.allbinary.math.LayerDistanceUtil")
local RectangleCollisionUtil = java_lazy("org.allbinary.math.RectangleCollisionUtil")
local NullRunnable = java_lazy("org.allbinary.thread.NullRunnable")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local GDBehaviorUtil = java_lazy("org.allbinary.game.layer.behavior.GDBehaviorUtil")
local VelocityProperties = java_lazy("org.allbinary.game.physics.velocity.VelocityProperties")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local GenericOperatingSystem = java_lazy("org.allbinary.logic.system.os.GenericOperatingSystem")
local OperatingSystemFactory = java_lazy("org.allbinary.logic.system.os.OperatingSystemFactory")
local ABRunnable = java_lazy("org.allbinary.thread.ABRunnable")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GD1GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD1GDObjectsFactory")
local GD1SpecialAnimationGDResources = java_lazy("org.allbinary.game.canvas.GD1SpecialAnimationGDResources")
local GD1SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD1SpecialAnimationGlobals")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")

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

--LayoutCondition name=Title
-- class table GD1SpecialAnimationConditionGDNodes is declared before the requires
GD1SpecialAnimationConditionGDNodes.__index = GD1SpecialAnimationConditionGDNodes
GD1SpecialAnimationConditionGDNodes.className = "GD1SpecialAnimationConditionGDNodes"
GD1SpecialAnimationConditionGDNodes.javaClassName = "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes"
setmetatable(GD1SpecialAnimationConditionGDNodes, {__index = SpecialAnimation})

function GD1SpecialAnimationConditionGDNodes:_init_fields()
    self.nullUtil_pGD1SpecialAnimationConditionGDNodes = NullUtil.getInstance()
    self.arrayUtil_pGD1SpecialAnimationConditionGDNodes = ArrayUtil.getInstance()
    self.stringUtil_pGD1SpecialAnimationConditionGDNodes = StringUtil.getInstance()
    self.EMPTY_STRING_pGD1SpecialAnimationConditionGDNodes = self.stringUtil_pGD1SpecialAnimationConditionGDNodes.EMPTY_STRING
    self.touchScreenFactory_pGD1SpecialAnimationConditionGDNodes = TouchScreenFactory.getInstance()
    self.touchMotionGestureFactory_pGD1SpecialAnimationConditionGDNodes = TouchMotionGestureFactory.getInstance()
    self.rectangleCollisionUtil_pGD1SpecialAnimationConditionGDNodes = RectangleCollisionUtil.getInstance()
    self.smallIntegerSingletonFactory_pGD1SpecialAnimationConditionGDNodes = SmallIntegerSingletonFactory.getInstance()
    self.groupLayerManagerListener_pGD1SpecialAnimationConditionGDNodes = GroupLayerManagerListener.getInstance()
    self.gameGlobalsFactory_pGD1SpecialAnimationConditionGDNodes = GameGlobalsFactory.getInstance()
    self.gdNodes_pGD1SpecialAnimationConditionGDNodes = GDNodeUtil.getInstance():getOrCreateInstance(1)
    self.objectStrings_pGD1SpecialAnimationConditionGDNodes = GDObjectStrings.getInstance()
    self.gdNodeStatsFactory_pGD1SpecialAnimationConditionGDNodes = GDNodeStatsFactory.getInstance()
    self.gameTickTimeDelayHelper_pGD1SpecialAnimationConditionGDNodes = GameTickTimeDelayHelperFactory.getInstance()
    self.gameTickDisplayInfoSingleton_pGD1SpecialAnimationConditionGDNodes = GameTickDisplayInfoSingleton.getInstance()
    self.gdBehaviorUtil_pGD1SpecialAnimationConditionGDNodes = GDBehaviorUtil.getInstance()
    self.gdUtil_pGD1SpecialAnimationConditionGDNodes = GDUtil.getInstance()
    self.gameGlobals_pGD1SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD1SpecialAnimationConditionGDNodes = GDExtensionGDNodes.getInstance()
    self.globals_pGD1SpecialAnimationConditionGDNodes = GD1SpecialAnimationGlobals.getInstance()
    self.gdObjectsFactory_pGD1SpecialAnimationConditionGDNodes = GD1GDObjectsFactory.getInstance()
    self.imageResources_pGD1SpecialAnimationConditionGDNodes = GD1SpecialAnimationImageResources.getInstance()
    self.resources_pGD1SpecialAnimationConditionGDNodes = GD1SpecialAnimationGDResources.getInstance()
end


function GD1SpecialAnimationConditionGDNodes.getInstance()
        if rawequal(GD1SpecialAnimationConditionGDNodes.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD1SpecialAnimationConditionGDNodes.instance_f = GD1SpecialAnimationConditionGDNodes.new()
        end
        return GD1SpecialAnimationConditionGDNodes.instance_f
end


function GD1SpecialAnimationConditionGDNodes._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD1SpecialAnimationConditionGDNodes._init_fields(self)
        -- super(...) made self above
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            local scale = GD1LayoutUtil.getInstance().scale
            local scaleLayout = 1
            local scaleTouchButtons = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
            local NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id0"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gameGlobalsFactory_pGD1SpecialAnimationConditionGDNodes = GameGlobalsFactory.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    if self.gameGlobalsFactory_pGD1SpecialAnimationConditionGDNodes.newCanvas then
                        self.logUtil:putF(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>, self, self.commonStrings.PROCESS)
                        return true
                    end
                    return false
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id0"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id1"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.touchMotionGestureFactory_pGD1SpecialAnimationConditionGDNodes = TouchMotionGestureFactory.getInstance()
                self.gdUtil_pGD1SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD1SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD1SpecialAnimationConditionGDNodes = GD1SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=SourisBouton parameters=,Left,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text> + 1]:process()
                    return true
                end
                java_overload(o, "process", 0, nil, "")
                self.released = true
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    if rawequal(motionGestureEvent:getMotionGesture(), self.touchMotionGestureFactory_pGD1SpecialAnimationConditionGDNodes.RELEASED) then
                        self.released = true
                        return false
                    end
                    if rawequal(motionGestureEvent:getMotionGesture(), self.touchMotionGestureFactory_pGD1SpecialAnimationConditionGDNodes.PRESSED) then
                        self.released = false
                    end
                    if self.released then
                        return false
                    end
                    self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text> + 1]:processMotion(motionGestureEvent, lastMotionGestureInput)
                    return true
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processReleased()
                    self:processReleasedStats()
                    self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text> + 1]:processReleased()
                    return true
                end
                java_overload(o, "processReleased", 0, nil, "")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id1"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
            local NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = (function()
                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id2"/><xsl:text>) or setmetatable({}, {__index = GDNode})
                self.gdUtil_pGD1SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                self.gameGlobals_pGD1SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                self.globals_pGD1SpecialAnimationConditionGDNodes = GD1SpecialAnimationGlobals.getInstance()
                self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=AnyKeyPressed parameters=,"
                

                -- throws Exception
            function o:process()
                    java_super(GDNode, "processStats", 0)(self)
                    self.logUtil:putF(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>, self, self.commonStrings.PROCESS)
                    self.globals_pGD1SpecialAnimationConditionGDNodes.anyKeyProcessorArray[1] = (function()
                        local o = GDRGameInputProcessor.new and GDRGameInputProcessor.new() or setmetatable({}, {__index = GDRGameInputProcessor})
                        self.gdUtil_pGD1SpecialAnimationConditionGDNodes = GDUtil.getInstance()
                        self.gameGlobals_pGD1SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance()
                        self.globals_pGD1SpecialAnimationConditionGDNodes = GD1SpecialAnimationGlobals.getInstance()
                        

                        -- throws Exception
                    function o:process(allbinaryLayerManager, keyAsInteger)
                            self.releasedGameInputProcessor:process(allbinaryLayerManager, keyAsInteger)
                            self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text> + 1]:process()
                        end
                        java_overload(o, "process", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or math.type(java_a2) == "integer") end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:Integer")
                        

                        -- throws Exception
                    function o:processReleased(allbinaryLayerManager, keyAsInteger)
                            self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text> + 1]:processReleased()
                            self.releasedGameInputProcessor:processReleased(allbinaryLayerManager, keyAsInteger)
                        end
                        java_overload(o, "processReleased", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) and (java_a2 == nil or math.type(java_a2) == "integer") end, "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:Integer")
                        return o
                    end)()
                    self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> + 1] = GDNode.new(</xsl:text><xsl:value-of select="$id2"/><xsl:text>)
                    return true
                end
                java_overload(o, "process", 0, nil, "")
                

                -- throws Exception
            function o:processMotion(motionGestureEvent, lastMotionGestureInput)
                    java_super(GDNode, "processMotionStats", 1)(self, motionGestureEvent)
                    return self:process()
                end
                java_overload(o, "processMotion", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "MotionGestureEvent")) and (java_a2 == nil or java_is(java_a2, "MotionGestureInput")) end, "ClassOrInterfaceType:MotionGestureEvent,ClassOrInterfaceType:MotionGestureInput")
                

                -- throws Exception
            function o:processGD(gameLayerArray)
                    java_super(GDNode, "processGDStats", 1)(self, gameLayerArray)
                    local try_ok, try_error, try_value = pcall(function()
                        do return "__jreturn", self:process() end
                    end)
                    if not try_ok then
                        local e = try_error
                        if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                        self.logUtil:put(require("allbinary_java").to_string(self.commonStrings.EXCEPTION_LABEL) .. require("allbinary_java").to_string(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    end
                    if try_ok and try_error == "__jreturn" then return try_value end
                    return true
                end
                java_overload(o, "processGD", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")
                

                function o:processGDGameLayer(gameLayer, x, y)
                    local gdObject = gameLayer.gdObject
                    self:processGDObject(gdObject, x, y)
                end
                java_overload(o, "processGDGameLayer", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:")
                

                function o:processGDObject(gdObject, x, y)
                    error(require("java.lang.RuntimeException").new(), 0)
                end
                java_overload(o, "processGDObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,INT:,INT:")
                return o
            end)()
            if not rawequal(self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id2"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
            self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
    return self
end

function GD1SpecialAnimationConditionGDNodes.new(...)
    local self = setmetatable({}, GD1SpecialAnimationConditionGDNodes)
    GD1SpecialAnimationConditionGDNodes._jinit(self, ...)
    return self
end

GD1SpecialAnimationConditionGDNodes.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD1SpecialAnimationConditionGDNodes

</xsl:text>
</xsl:template>
</xsl:stylesheet>
