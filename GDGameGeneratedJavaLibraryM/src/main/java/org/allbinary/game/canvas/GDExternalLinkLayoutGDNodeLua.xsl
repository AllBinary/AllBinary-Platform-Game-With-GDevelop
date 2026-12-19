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
<xsl:for-each select="$externals[position()=$external+1]"><xsl:variable name="id" select="number(substring(generate-id(),2))-65536"/><xsl:text>--externalLayouts - externalLayoutsGDNodes
</xsl:text><xsl:text>-- Generated Code Do Not Modify
</xsl:text><xsl:text>-- package org.allbinary.game.canvas
</xsl:text><xsl:text>
</xsl:text><xsl:text>local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = {}
</xsl:text><xsl:text>package.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode
</xsl:text><xsl:text>
</xsl:text><xsl:text>require("java.lang.String")
</xsl:text><xsl:text>local function java_lazy(name)
</xsl:text><xsl:text>    local module
</xsl:text><xsl:text>    return setmetatable({}, {__jmodule = name,
</xsl:text><xsl:text>        __index = function(_, key) module = module or require(name) return module[key] end,
</xsl:text><xsl:text>        __newindex = function(_, key, value) module = module or require(name) module[key] = value end})
</xsl:text><xsl:text>end
</xsl:text><xsl:text>local function java_real(class)
</xsl:text><xsl:text>    local metatable = type(class) == "table" and getmetatable(class)
</xsl:text><xsl:text>    if metatable and rawget(metatable, "__jmodule") then return require(metatable.__jmodule) end
</xsl:text><xsl:text>    return class
</xsl:text><xsl:text>end
</xsl:text><xsl:text>
</xsl:text><xsl:text>local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
</xsl:text><xsl:text>local JSONArray = java_lazy("org.json.me.JSONArray")
</xsl:text><xsl:text>local JSONObject = java_lazy("org.json.me.JSONObject")
</xsl:text><xsl:text>local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
</xsl:text><xsl:text>local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
</xsl:text><xsl:text>local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
</xsl:text><xsl:text>local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
</xsl:text><xsl:text>local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
</xsl:text><xsl:text>local SpecialAnimation = java_lazy("org.allbinary.animation.special.SpecialAnimation")
</xsl:text><xsl:text>local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
</xsl:text><xsl:text>local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
</xsl:text><xsl:text>local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
</xsl:text><xsl:text>local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
</xsl:text><xsl:text>local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
</xsl:text><xsl:text>local BaseGDNodeStats = java_lazy("org.allbinary.game.layout.BaseGDNodeStats")
</xsl:text><xsl:text>local GDNodeStatsFactory = java_lazy("org.allbinary.game.layout.GDNodeStatsFactory")
</xsl:text><xsl:text>local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
</xsl:text><xsl:text>local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
</xsl:text><xsl:text>local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
</xsl:text><xsl:text>local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
</xsl:text><xsl:text>local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
</xsl:text><xsl:text>local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
</xsl:text><xsl:text>local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
</xsl:text><xsl:text>local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
</xsl:text><xsl:text>local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
</xsl:text><xsl:text>local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
</xsl:text><xsl:text>local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
</xsl:text><xsl:text>local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
</xsl:text><xsl:text>local TsUtil = java_lazy("org.allbinary.TsUtil")
</xsl:text><xsl:text>local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory")
</xsl:text><xsl:for-each select="instances"><xsl:text>local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance")
</xsl:text></xsl:for-each>
<xsl:text>local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources")
</xsl:text><xsl:text>local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals")
</xsl:text><xsl:text>local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
</xsl:text><xsl:text>
</xsl:text><xsl:text>-- Java library Throwable. tostring gives the message like Java getMessage.
</xsl:text><xsl:text>local function java_exception(className, message, cause)
</xsl:text><xsl:text>    if cause == nil and type(message) == "table" then
</xsl:text><xsl:text>        cause = message
</xsl:text><xsl:text>        message = tostring(message)
</xsl:text><xsl:text>    end
</xsl:text><xsl:text>    local exception = {className = className, message = message, cause = cause}
</xsl:text><xsl:text>    function exception:getMessage() return self.message end
</xsl:text><xsl:text>    function exception:getCause() return self.cause end
</xsl:text><xsl:text>    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
</xsl:text><xsl:text>    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
</xsl:text><xsl:text>end
</xsl:text><xsl:text>
</xsl:text><xsl:text>-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
</xsl:text><xsl:text>local function java_is_interface(interface, name, depth)
</xsl:text><xsl:text>    interface = java_real(interface)
</xsl:text><xsl:text>    if type(interface) ~= "table" or depth &gt; 32 then return false end
</xsl:text><xsl:text>    if rawget(interface, "className") == name then return true end
</xsl:text><xsl:text>    local interfaces = rawget(interface, "java_interfaces")
</xsl:text><xsl:text>    if interfaces ~= nil then
</xsl:text><xsl:text>        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
</xsl:text><xsl:text>    end
</xsl:text><xsl:text>    local parent = getmetatable(interface)
</xsl:text><xsl:text>    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
</xsl:text><xsl:text>end
</xsl:text><xsl:text>
</xsl:text><xsl:text>local function java_class_matches(class, name)
</xsl:text><xsl:text>    while type(class) == "table" do
</xsl:text><xsl:text>        class = java_real(class)
</xsl:text><xsl:text>        if rawget(class, "className") == name then return true end
</xsl:text><xsl:text>        local implements = rawget(class, "java_implements")
</xsl:text><xsl:text>        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
</xsl:text><xsl:text>        local interfaces = rawget(class, "java_interfaces")
</xsl:text><xsl:text>        if interfaces ~= nil then
</xsl:text><xsl:text>            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
</xsl:text><xsl:text>        end
</xsl:text><xsl:text>        local parent = getmetatable(class)
</xsl:text><xsl:text>        if parent ~= nil then class = parent.__index
</xsl:text><xsl:text>        else
</xsl:text><xsl:text>            local index = rawget(class, "__index")
</xsl:text><xsl:text>            if index ~= class then class = index else class = nil end
</xsl:text><xsl:text>        end
</xsl:text><xsl:text>    end
</xsl:text><xsl:text>    return false
</xsl:text><xsl:text>end
</xsl:text><xsl:text>local java_type_matches = setmetatable({}, {__mode = "k"})
</xsl:text><xsl:text>local function java_is(object, name)
</xsl:text><xsl:text>    if type(object) ~= "table" then return false end
</xsl:text><xsl:text>    local class = getmetatable(object)
</xsl:text><xsl:text>    if type(class) ~= "table" then return false end
</xsl:text><xsl:text>    local matches = java_type_matches[class]
</xsl:text><xsl:text>    if matches and matches[name] then return true end
</xsl:text><xsl:text>    if not java_class_matches(class, name) then return false end
</xsl:text><xsl:text>    if not matches then matches = {}; java_type_matches[class] = matches end
</xsl:text><xsl:text>    matches[name] = true
</xsl:text><xsl:text>    return true
</xsl:text><xsl:text>end
</xsl:text><xsl:text>
</xsl:text><xsl:text>local function java_overload(class, name, count, test, signature)
</xsl:text><xsl:text>    local parent = getmetatable(class)
</xsl:text><xsl:text>    local base = parent and parent.__index
</xsl:text><xsl:text>    if type(base) ~= "table" or base == class then return end
</xsl:text><xsl:text>    local override = rawget(class, name)
</xsl:text><xsl:text>    local mangled = name .. "_j" .. count
</xsl:text><xsl:text>    local signatureKey = mangled .. "__jsignature"
</xsl:text><xsl:text>    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
</xsl:text><xsl:text>    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
</xsl:text><xsl:text>    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
</xsl:text><xsl:text>    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
</xsl:text><xsl:text>    local resolved = nil
</xsl:text><xsl:text>    local function resolve()
</xsl:text><xsl:text>        local inherited = base[mangled]
</xsl:text><xsl:text>        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
</xsl:text><xsl:text>        if inherited == nil or inherited == override then return false end
</xsl:text><xsl:text>        if signature ~= nil then
</xsl:text><xsl:text>            local current = base
</xsl:text><xsl:text>            while type(current) == "table" do
</xsl:text><xsl:text>                if rawget(current, mangled) ~= nil then
</xsl:text><xsl:text>                    if rawget(current, signatureKey) == signature then return false end
</xsl:text><xsl:text>                    break
</xsl:text><xsl:text>                end
</xsl:text><xsl:text>                local up = getmetatable(current)
</xsl:text><xsl:text>                up = up and up.__index
</xsl:text><xsl:text>                if up == current then up = nil end
</xsl:text><xsl:text>                current = up
</xsl:text><xsl:text>            end
</xsl:text><xsl:text>        end
</xsl:text><xsl:text>        return inherited
</xsl:text><xsl:text>    end
</xsl:text><xsl:text>    local typed = function(self, ...)
</xsl:text><xsl:text>        if resolved == nil then resolved = resolve() end
</xsl:text><xsl:text>        if resolved == false or test == nil or test(...) then return override(self, ...) end
</xsl:text><xsl:text>        return resolved(self, ...)
</xsl:text><xsl:text>    end
</xsl:text><xsl:text>    class[mangled] = typed
</xsl:text><xsl:text>    if signature ~= nil then class[signatureKey] = signature end
</xsl:text><xsl:text>    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
</xsl:text><xsl:text>    local dispatcher = function(self, ...)
</xsl:text><xsl:text>        if select("#", ...) == count then return typed(self, ...) end
</xsl:text><xsl:text>        local inherited = base[name]
</xsl:text><xsl:text>        if inherited == nil then return override(self, ...) end
</xsl:text><xsl:text>        return inherited(self, ...)
</xsl:text><xsl:text>    end
</xsl:text><xsl:text>    class[name] = dispatcher
</xsl:text><xsl:text>    class[name .. "__jdispatcher"] = dispatcher
</xsl:text><xsl:text>end
</xsl:text><xsl:text>
</xsl:text><xsl:text>local function java_idiv(a, b)
</xsl:text><xsl:text>    local q = a / b
</xsl:text><xsl:text>    if q &lt; 0 then return math.ceil(q) end
</xsl:text><xsl:text>    return math.floor(q)
</xsl:text><xsl:text>end
</xsl:text><xsl:text>
</xsl:text><xsl:text>local function java_div(a, b)
</xsl:text><xsl:text>    if math.type(a) == "integer" and math.type(b) == "integer" then
</xsl:text><xsl:text>        local q = a // b
</xsl:text><xsl:text>        if q &lt; 0 and q * b ~= a then q = q + 1 end
</xsl:text><xsl:text>        return q
</xsl:text><xsl:text>    end
</xsl:text><xsl:text>    return a / b
</xsl:text><xsl:text>end
</xsl:text><xsl:text>
</xsl:text><xsl:text>local function java_int(value)
</xsl:text><xsl:text>    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
</xsl:text><xsl:text>    if type(value) == "string" then
</xsl:text><xsl:text>        local ok, code = pcall(utf8.codepoint, value)
</xsl:text><xsl:text>        if ok and code ~= nil then return code end
</xsl:text><xsl:text>        return string.byte(value) or 0
</xsl:text><xsl:text>    end
</xsl:text><xsl:text>    if value &lt; 0 then return math.tointeger(math.ceil(value)) end
</xsl:text><xsl:text>    return math.tointeger(math.floor(value))
</xsl:text><xsl:text>end
</xsl:text><xsl:text>
</xsl:text><xsl:text>--LayoutExternalEvent name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
</xsl:text><xsl:text>-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode is declared before the requires
</xsl:text><xsl:text>GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode
</xsl:text><xsl:text>GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode"
</xsl:text><xsl:text>GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode"
</xsl:text><xsl:text>
</xsl:text><xsl:text>function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode:_init_fields()
</xsl:text><xsl:text>    self.logUtil = LogUtil.getInstance()
</xsl:text><xsl:text>    self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = CommonStrings.getInstance()
</xsl:text><xsl:text>    self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = StringUtil.getInstance()
</xsl:text><xsl:text>    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = NullUtil.getInstance()
</xsl:text><xsl:text>    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = ArrayUtil.getInstance()
</xsl:text><xsl:text>    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = GDUtil.getInstance()
</xsl:text><xsl:text>    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = GDGameGlobals.getInstance()
</xsl:text><xsl:text>    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
</xsl:text><xsl:text>    self.gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance()
</xsl:text><xsl:text>end
</xsl:text><xsl:text>
</xsl:text><xsl:text>
</xsl:text><xsl:text>function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.getInstance()
</xsl:text><xsl:text>        if rawequal(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance_f, NullUtil.getInstance().NULL_OBJECT) then
</xsl:text><xsl:text>            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance_f = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.new()
</xsl:text><xsl:text>        end
</xsl:text><xsl:text>        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance_f
</xsl:text><xsl:text>end
</xsl:text><xsl:text>
</xsl:text><xsl:text>
</xsl:text><xsl:text>function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode._jinit(self)
</xsl:text><xsl:text>    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode._init_fields(self)
</xsl:text><xsl:text>    return self
</xsl:text><xsl:text>end
</xsl:text><xsl:text>
</xsl:text><xsl:text>function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.new(...)
</xsl:text><xsl:text>    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode)
</xsl:text><xsl:text>    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode._jinit(self, ...)
</xsl:text><xsl:text>    return self
</xsl:text><xsl:text>end
</xsl:text><xsl:text>
</xsl:text><xsl:text>
</xsl:text><xsl:text>function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode:init(imageResources, resources)
</xsl:text><xsl:text>        local try_ok, try_error, try_value = pcall(function()
</xsl:text><xsl:text>            self.logUtil:putF(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.START, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.CONSTRUCTOR)
</xsl:text><xsl:text>            local scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
</xsl:text><xsl:text>            local scaleLayout = 1
</xsl:text><xsl:text>            local scaleTouchButtons = 1.0
</xsl:text><xsl:text>            if not rawequal(self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text> + 1], nil) then
</xsl:text><xsl:text>                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id"/><xsl:text>"), 0)
</xsl:text><xsl:text>            end
</xsl:text><xsl:text>            local NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text> = (function()
</xsl:text><xsl:text>                local o = GDNode.new and GDNode.new(</xsl:text><xsl:value-of select="$id"/><xsl:text>) or setmetatable({}, {__index = GDNode})
</xsl:text><xsl:text>                self.imageResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstance()
</xsl:text><xsl:text>                self.resources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstance()
</xsl:text><xsl:text>                self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text> = "Event - nodeId=</xsl:text><xsl:value-of select="generate-id()"/><xsl:text> - </xsl:text><xsl:value-of select="$id"/><xsl:text> position=</xsl:text><xsl:value-of select="$external+1"/><xsl:text> totalRecursions=-1 type= disable="
</xsl:text><xsl:text>                
</xsl:text><xsl:text>
</xsl:text><xsl:text>                -- throws Exception
</xsl:text><xsl:text>            function o:process()
</xsl:text><xsl:text>                    self.logUtil:putF(require("allbinary_java").to_string(self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text>) .. require("allbinary_java").to_string("</xsl:text><xsl:value-of select="name"/><xsl:text>"), self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.PROCESS)
</xsl:text><xsl:for-each select="instances"><xsl:text>                    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance.getInstance():init(self.imageResources, self.resources)
</xsl:text></xsl:for-each>
<xsl:text>                    return true
</xsl:text><xsl:text>                end
</xsl:text><xsl:text>                java_overload(o, "process", 0, nil, "")
</xsl:text><xsl:text>                return o
</xsl:text><xsl:text>            end)()
</xsl:text><xsl:text>            self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text> + 1] = NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>
</xsl:text><xsl:text>            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.</xsl:text><xsl:value-of select="name"/><xsl:text>GDNode = NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>
</xsl:text><xsl:text>            self.logUtil:putF(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.END, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.CONSTRUCTOR)
</xsl:text><xsl:text>        end)
</xsl:text><xsl:text>        if not try_ok then
</xsl:text><xsl:text>            local e = try_error
</xsl:text><xsl:text>            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
</xsl:text><xsl:text>            self.logUtil:put(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.EXCEPTION, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.CONSTRUCTOR, e)
</xsl:text><xsl:text>        end
</xsl:text><xsl:text>end
</xsl:text><xsl:text>
</xsl:text><xsl:text>GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance_f = NullUtil.getInstance().NULL_OBJECT
</xsl:text><xsl:text>
</xsl:text><xsl:text>return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode
</xsl:text></xsl:for-each></xsl:template>
</xsl:stylesheet>
