<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:template match="/game">
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:variable name="scene" select="layouts[position()=$index+1]"/>
<xsl:variable name="externals" select="externalLayouts[associatedLayout=$scene/name]"/>
<xsl:for-each select="$externals[last()]/instances[position()=$instance+1]">
<xsl:variable name="z"><xsl:choose>
<xsl:when test="contains(layer,'Below') or contains(layer,'touch')"><xsl:value-of select="zOrder"/></xsl:when>
<xsl:when test="not(string(layer)) or contains(layer,'Base Layer')"><xsl:value-of select="zOrder+200"/></xsl:when>
<xsl:when test="contains(layer,'Above')"><xsl:value-of select="zOrder+400"/></xsl:when>
<xsl:when test="contains(layer,'Overlay') or contains(layer,'UI') or contains(layer,'gui')"><xsl:value-of select="zOrder+600"/></xsl:when>
<xsl:when test="contains(layer,'Top')"><xsl:value-of select="zOrder+800"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown instance layer</xsl:message></xsl:otherwise>
</xsl:choose></xsl:variable>
<xsl:text>--externalLayouts - externalLayoutsGDNodes
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = {}
package.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance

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
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = java_lazy("org.allbinary.animation.special.SpecialAnimation")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local </xsl:text><xsl:value-of select="name"/><xsl:text>GDNodeStats = java_lazy("org.allbinary.game.layout.</xsl:text><xsl:value-of select="name"/><xsl:text>GDNodeStats")
local GDNodeStatsFactory = java_lazy("org.allbinary.game.layout.GDNodeStatsFactory")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local ABToGBUtil = java_lazy("org.allbinary.game.canvas.ABToGBUtil")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")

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

--CreateInstance name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance"

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = CommonStrings.getInstance()
    self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = StringUtil.getInstance()
    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = NullUtil.getInstance()
    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = ArrayUtil.getInstance()
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = GDUtil.getInstance()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = GDGameGlobals.getInstance()
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
    self.gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance()
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.getInstance()
        if rawequal(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance_f = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.new()
        end
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance._jinit(self)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance._init_fields(self)
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance._jinit(self, ...)
    return self
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance:init(imageResources, resources)
        local try_ok, try_error, try_value = pcall(function()
            local scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
            local scaleLayout = 1
            local scaleTouchButtons = </xsl:text><xsl:choose><xsl:when test="$index=1"><xsl:text>GDConfig.getInstance():getGameScale(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>)</xsl:text></xsl:when><xsl:otherwise>1.0</xsl:otherwise></xsl:choose><xsl:text>
            local baseLayerScale = scale
            local abToGBUtil = ABToGBUtil.getInstance()
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if true then
</xsl:text><xsl:choose><xsl:when test="number(width)!=0 and number(height)!=0"><xsl:text>                local width = </xsl:text><xsl:value-of select="width"/><xsl:text>
                local height = </xsl:text><xsl:value-of select="height"/><xsl:text>
</xsl:text></xsl:when><xsl:otherwise><xsl:text>                local width = java_int(imageResources.</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle:getWidth())
                local height = java_int(imageResources.</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle:getHeight())
</xsl:text></xsl:otherwise></xsl:choose><xsl:text>                local customScale = 1.0
                local tempX = </xsl:text><xsl:choose><xsl:when test="x &lt; 0 and floor(x)=x"><xsl:text>(-(</xsl:text><xsl:value-of select="-x"/><xsl:text>) + 0.0)</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="format-number(x,'0.0######')"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text> * baseLayerScale
                local tempY = </xsl:text><xsl:choose><xsl:when test="y &lt; 0 and floor(y)=y"><xsl:text>(-(</xsl:text><xsl:value-of select="-y"/><xsl:text>) + 0.0)</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="format-number(y,'0.0######')"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text> * baseLayerScale
                local </xsl:text><xsl:value-of select="name"/><xsl:text>X = java_int(tempX)
                local </xsl:text><xsl:value-of select="name"/><xsl:text>Y = java_int(tempY)
                if rawequal(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.NULL_OBJECT_ARRAY) then
                    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList:ensureCapacity(1)
                end
                local </xsl:text><xsl:value-of select="name"/><xsl:text> = self.gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="name"/><xsl:text>GDObjectFactory:get(width, height, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME)
                </xsl:text><xsl:value-of select="name"/><xsl:text>:set(StringUtil.getInstance().EMPTY_STRING, </xsl:text><xsl:value-of select="name"/><xsl:text>X, </xsl:text><xsl:value-of select="name"/><xsl:text>Y, </xsl:text><xsl:value-of select="$z"/><xsl:text>)
                </xsl:text><xsl:value-of select="name"/><xsl:text>.customScale = customScale
                local index = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList:size()
                local stringBuilder = StringMaker.new()
                local </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer = resources.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerFactory:create(</xsl:text><xsl:value-of select="$index"/><xsl:text>, tostring(stringBuilder:append(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME):append(CommonSeps.getInstance().UNDERSCORE):appendint(index)), </xsl:text><xsl:value-of select="name"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer:setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList:add(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer)
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="name"/><xsl:text>GDInstanceGDGameLayerList:add(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer)
                </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer:updateGDObject(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager:insert(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer)
            end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.EXCEPTION, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.CONSTRUCTOR, e)
        end
end

GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance

</xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
