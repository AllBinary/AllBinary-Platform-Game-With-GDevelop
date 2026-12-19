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
<xsl:variable name="id0" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($events[12]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($events[13]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($events[16]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($events[17]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($events[18]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($events[19]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($events[20]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($events[21]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($events[22]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($events[24]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($events[25]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($events[28]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($events[29]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($events[31]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($events[33]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($events[34]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($events[36]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($events[37]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($events[38]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($events[39]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($events[41]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($events[43]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($events[44]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($events[45]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($events[48]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($events[49]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($events[56]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($events[57]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($events[59]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($events[63]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($events[65]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($events[66]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($events[67]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($events[68]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($events[69]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($events[71]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($events[72]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[75]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[77]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[78]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[79]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[80]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($events[81]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[82]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($events[83]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($events[85]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($events[86]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($events[87]),2)) - 65536"/>
<xsl:variable name="id77" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="id78" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>--objectsGroupsAsString=,Enemy,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD0SpecialAnimationOtherEventGDNodes = {}
package.loaded["org.allbinary.game.canvas.GD0SpecialAnimationOtherEventGDNodes"] = GD0SpecialAnimationOtherEventGDNodes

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

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDObjectStrings = java_lazy("org.allbinary.game.layout.GDObjectStrings")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local CollidableCompositeLayer = java_lazy("org.allbinary.game.layer.CollidableCompositeLayer")
local GroupLayerManagerListener = java_lazy("org.allbinary.game.layer.identification.GroupLayerManagerListener")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
local GD0BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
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

--LayoutOtherEvent name=Phase1
-- class table GD0SpecialAnimationOtherEventGDNodes is declared before the requires
GD0SpecialAnimationOtherEventGDNodes.__index = GD0SpecialAnimationOtherEventGDNodes
GD0SpecialAnimationOtherEventGDNodes.className = "GD0SpecialAnimationOtherEventGDNodes"
GD0SpecialAnimationOtherEventGDNodes.javaClassName = "org.allbinary.game.canvas.GD0SpecialAnimationOtherEventGDNodes"
setmetatable(GD0SpecialAnimationOtherEventGDNodes, {__index = SpecialAnimation})

function GD0SpecialAnimationOtherEventGDNodes:_init_fields()
    self.stringUtil_pGD0SpecialAnimationOtherEventGDNodes = StringUtil.getInstance()
    self.nullUtil_pGD0SpecialAnimationOtherEventGDNodes = NullUtil.getInstance()
    self.arrayUtil_pGD0SpecialAnimationOtherEventGDNodes = ArrayUtil.getInstance()
    self.gameTickDisplayInfoSingleton_pGD0SpecialAnimationOtherEventGDNodes = GameTickDisplayInfoSingleton.getInstance()
    self.smallIntegerSingletonFactory_pGD0SpecialAnimationOtherEventGDNodes = SmallIntegerSingletonFactory.getInstance()
    self.objectStrings_pGD0SpecialAnimationOtherEventGDNodes = GDObjectStrings.getInstance()
    self.gdUtil_pGD0SpecialAnimationOtherEventGDNodes = GDUtil.getInstance()
    self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD0SpecialAnimationOtherEventGDNodes = GDExtensionGDNodes.getInstance()
    self.globals_pGD0SpecialAnimationOtherEventGDNodes = GD0SpecialAnimationGlobals.getInstance()
    self.gdObjectsFactory_pGD0SpecialAnimationOtherEventGDNodes = GD0GDObjectsFactory.getInstance()
    self.imageResources_pGD0SpecialAnimationOtherEventGDNodes = GD0SpecialAnimationImageResources.getInstance()
    self.resources_pGD0SpecialAnimationOtherEventGDNodes = GD0SpecialAnimationGDResources.getInstance()
end


function GD0SpecialAnimationOtherEventGDNodes.getInstance()
        if rawequal(GD0SpecialAnimationOtherEventGDNodes.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD0SpecialAnimationOtherEventGDNodes.instance_f = GD0SpecialAnimationOtherEventGDNodes.new()
        end
        return GD0SpecialAnimationOtherEventGDNodes.instance_f
end


function GD0SpecialAnimationOtherEventGDNodes._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD0SpecialAnimationOtherEventGDNodes._init_fields(self)
        -- super(...) made self above
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            local scale = GD0LayoutUtil.getInstance().scale
            local scaleLayout = 1
            local scaleTouchButtons = 1.0
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id0"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id1"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id2"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id3"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id4"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id5"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id6"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id7"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id8"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id9"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id10"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id11"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id12"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id13"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id14"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id15"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id16"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id17"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id18"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id19"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id20"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id21"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id22"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id23"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id24"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id25"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id26"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id27"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id28"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id29"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id30"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id31"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id32"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id33"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id34"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id35"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id36"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id37"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id38"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id39"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id40"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id41"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id42"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id43"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id44"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id45"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id46"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id47"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id48"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id49"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id50"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id51"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id52"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id53"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id54"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id55"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id56"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id57"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id58"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id59"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id60"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id61"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id62"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id63"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id64"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id65"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id66"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id67"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id68"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id69"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id70"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id71"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id72"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id73"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id74"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id75"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text> + 1] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id76"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text> + 1] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>
            self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
    return self
end

function GD0SpecialAnimationOtherEventGDNodes.new(...)
    local self = setmetatable({}, GD0SpecialAnimationOtherEventGDNodes)
    GD0SpecialAnimationOtherEventGDNodes._jinit(self, ...)
    return self
end

GD0SpecialAnimationOtherEventGDNodes.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD0SpecialAnimationOtherEventGDNodes

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD1SpecialAnimationOtherEventGDNodes = {}
package.loaded["org.allbinary.game.canvas.GD1SpecialAnimationOtherEventGDNodes"] = GD1SpecialAnimationOtherEventGDNodes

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

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDObjectStrings = java_lazy("org.allbinary.game.layout.GDObjectStrings")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local CollidableCompositeLayer = java_lazy("org.allbinary.game.layer.CollidableCompositeLayer")
local GroupLayerManagerListener = java_lazy("org.allbinary.game.layer.identification.GroupLayerManagerListener")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GD1BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes")
local GD1BuiltIn1GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes")
local GD1BuiltIn0GDNodes = java_lazy("org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes")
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

--LayoutOtherEvent name=Title
-- class table GD1SpecialAnimationOtherEventGDNodes is declared before the requires
GD1SpecialAnimationOtherEventGDNodes.__index = GD1SpecialAnimationOtherEventGDNodes
GD1SpecialAnimationOtherEventGDNodes.className = "GD1SpecialAnimationOtherEventGDNodes"
GD1SpecialAnimationOtherEventGDNodes.javaClassName = "org.allbinary.game.canvas.GD1SpecialAnimationOtherEventGDNodes"
setmetatable(GD1SpecialAnimationOtherEventGDNodes, {__index = SpecialAnimation})

function GD1SpecialAnimationOtherEventGDNodes:_init_fields()
    self.stringUtil_pGD1SpecialAnimationOtherEventGDNodes = StringUtil.getInstance()
    self.nullUtil_pGD1SpecialAnimationOtherEventGDNodes = NullUtil.getInstance()
    self.arrayUtil_pGD1SpecialAnimationOtherEventGDNodes = ArrayUtil.getInstance()
    self.gameTickDisplayInfoSingleton_pGD1SpecialAnimationOtherEventGDNodes = GameTickDisplayInfoSingleton.getInstance()
    self.smallIntegerSingletonFactory_pGD1SpecialAnimationOtherEventGDNodes = SmallIntegerSingletonFactory.getInstance()
    self.objectStrings_pGD1SpecialAnimationOtherEventGDNodes = GDObjectStrings.getInstance()
    self.gdUtil_pGD1SpecialAnimationOtherEventGDNodes = GDUtil.getInstance()
    self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD1SpecialAnimationOtherEventGDNodes = GDExtensionGDNodes.getInstance()
    self.globals_pGD1SpecialAnimationOtherEventGDNodes = GD1SpecialAnimationGlobals.getInstance()
    self.gdObjectsFactory_pGD1SpecialAnimationOtherEventGDNodes = GD1GDObjectsFactory.getInstance()
    self.imageResources_pGD1SpecialAnimationOtherEventGDNodes = GD1SpecialAnimationImageResources.getInstance()
    self.resources_pGD1SpecialAnimationOtherEventGDNodes = GD1SpecialAnimationGDResources.getInstance()
end


function GD1SpecialAnimationOtherEventGDNodes.getInstance()
        if rawequal(GD1SpecialAnimationOtherEventGDNodes.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD1SpecialAnimationOtherEventGDNodes.instance_f = GD1SpecialAnimationOtherEventGDNodes.new()
        end
        return GD1SpecialAnimationOtherEventGDNodes.instance_f
end


function GD1SpecialAnimationOtherEventGDNodes._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD1SpecialAnimationOtherEventGDNodes._init_fields(self)
        -- super(...) made self above
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            local scale = GD1LayoutUtil.getInstance().scale
            local scaleLayout = 1
            local scaleTouchButtons = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
            if not rawequal(self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id0"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> + 1] = GD1BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id77"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text> + 1] = GD1BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id78"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text> + 1] = GD1BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>
            self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
    return self
end

function GD1SpecialAnimationOtherEventGDNodes.new(...)
    local self = setmetatable({}, GD1SpecialAnimationOtherEventGDNodes)
    GD1SpecialAnimationOtherEventGDNodes._jinit(self, ...)
    return self
end

GD1SpecialAnimationOtherEventGDNodes.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD1SpecialAnimationOtherEventGDNodes

</xsl:text>
</xsl:template>
</xsl:stylesheet>
