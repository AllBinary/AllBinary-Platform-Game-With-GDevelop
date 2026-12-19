<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = {}
JR.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local RuntimeException = JR.java_lazy("java.lang.RuntimeException")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local SoftJoystickInterface = java_lazy("org.allbinary.game.layer.SoftJoystickInterface")
local SWTUtil = java_lazy("org.allbinary.game.layer.SWTUtil")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = require("org.allbinary.game.layout.GDObject")
local GDObjectFactory = require("org.allbinary.game.layout.GDObjectFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local GDBehaviorUtil = java_lazy("org.allbinary.game.layer.behavior.GDBehaviorUtil")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
local </xsl:text><xsl:value-of select="$name0"/><xsl:text>, </xsl:text><xsl:value-of select="$name1"/><xsl:text>, </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name2"/><xsl:text>, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name3"/><xsl:text>, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name4"/><xsl:text>, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name5"/><xsl:text>, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name6"/><xsl:text>, </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name7"/><xsl:text>, </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name8"/><xsl:text>, </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name9"/><xsl:text>, </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name10"/><xsl:text>, </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name11"/><xsl:text>, </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name12"/><xsl:text>, </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name13"/><xsl:text>, </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name14"/><xsl:text>, </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name15"/><xsl:text>, </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name16"/><xsl:text>, </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory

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

--LayoutGDObjects name=Phase1
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory"
--ObjectsGroups - GDObject
    </xsl:text><xsl:value-of select="$name0"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name0"/><xsl:text>
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name0"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name0"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name0"/><xsl:text> = </xsl:text><xsl:value-of select="$name0"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name0"/><xsl:text>:_init_fields()
        self.stringUtil_pEnemy = StringUtil.getInstance()
        self.tsUtil_pEnemy = TsUtil.getInstance()
    end
    

    function </xsl:text><xsl:value-of select="$name0"/><xsl:text>._jinit(self, width, height, name, type)
        java_super_init(GDObject, self, width, height, name, type)
        </xsl:text><xsl:value-of select="$name0"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name0"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name0"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name0"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name0"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name0"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name0"/><xsl:text>._jinit(self, ...)
            return self
        end
    

    function </xsl:text><xsl:value-of select="$name0"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name0"/><xsl:text>, "reset", 0, nil, "")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name1"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name1"/><xsl:text>
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name1"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name1"/><xsl:text>, {__index = </xsl:text><xsl:value-of select="$name0"/><xsl:text>})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name1"/><xsl:text> = </xsl:text><xsl:value-of select="$name1"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>:_init_fields()
        self.globals_pInvader1 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pInvader1 = StringUtil.getInstance()
        self.tsUtil_pInvader1 = TsUtil.getInstance()
        self.ANIMATION_NAMES = {self.globals_pInvader1.INVADER}
    end
    

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(</xsl:text><xsl:value-of select="$name0"/><xsl:text>, self, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name1"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name1"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name1"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name1"/><xsl:text>._jinit(self, ...)
            return self
        end
    

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>:getAnimationFromIndex(index)
            return self.ANIMATION_NAMES[index + 1]
    end
    java_overload(</xsl:text><xsl:value-of select="$name1"/><xsl:text>, "getAnimationFromIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
    

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>:getAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            for index = 0, size - 1 do
                if self.tsUtil_pInvader1:compareTo(self.ANIMATION_NAMES[index + 1], animationName) == 0 then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            error(require("java.lang.RuntimeException").new(animationName), 0)
    end
    java_overload(</xsl:text><xsl:value-of select="$name1"/><xsl:text>, "getAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>:setAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    if self.animation ~= index then
                        self.animation = index
                        return true
                    elseif (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES) == 1 then
                        return true
                    else
                        return false
                    end
                end
            end
            return false
    end
    java_overload(</xsl:text><xsl:value-of select="$name1"/><xsl:text>, "setAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name1"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name2"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name2"/><xsl:text>
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name2"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name2"/><xsl:text>, {__index = </xsl:text><xsl:value-of select="$name0"/><xsl:text>})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name2"/><xsl:text> = </xsl:text><xsl:value-of select="$name2"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>:_init_fields()
        self.globals_pInvader2 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pInvader2 = StringUtil.getInstance()
        self.tsUtil_pInvader2 = TsUtil.getInstance()
        self.ANIMATION_NAMES = {}
    end
    

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(</xsl:text><xsl:value-of select="$name0"/><xsl:text>, self, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
        </xsl:text><xsl:value-of select="$name2"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name2"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name2"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name2"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name2"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>._jinit(self, ...)
            return self
        end
    

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>:getAnimationFromIndex(index)
            return self.stringUtil_pInvader2.EMPTY_STRING
    end
    java_overload(</xsl:text><xsl:value-of select="$name2"/><xsl:text>, "getAnimationFromIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
    

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>:getAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            for index = 0, size - 1 do
                if self.tsUtil_pInvader2:compareTo(self.ANIMATION_NAMES[index + 1], animationName) == 0 then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            error(require("java.lang.RuntimeException").new(animationName), 0)
    end
    java_overload(</xsl:text><xsl:value-of select="$name2"/><xsl:text>, "getAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>:setAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    if self.animation ~= index then
                        self.animation = index
                        return true
                    elseif (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES) == 1 then
                        return true
                    else
                        return false
                    end
                end
            end
            return false
    end
    java_overload(</xsl:text><xsl:value-of select="$name2"/><xsl:text>, "setAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name2"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name3"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name3"/><xsl:text>
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name3"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name3"/><xsl:text>, {__index = </xsl:text><xsl:value-of select="$name0"/><xsl:text>})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name3"/><xsl:text> = </xsl:text><xsl:value-of select="$name3"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>:_init_fields()
        self.globals_pInvader3 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pInvader3 = StringUtil.getInstance()
        self.tsUtil_pInvader3 = TsUtil.getInstance()
        self.ANIMATION_NAMES = {}
    end
    

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(</xsl:text><xsl:value-of select="$name0"/><xsl:text>, self, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name3"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name3"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name3"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>._jinit(self, ...)
            return self
        end
    

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>:getAnimationFromIndex(index)
            return self.stringUtil_pInvader3.EMPTY_STRING
    end
    java_overload(</xsl:text><xsl:value-of select="$name3"/><xsl:text>, "getAnimationFromIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
    

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>:getAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            for index = 0, size - 1 do
                if self.tsUtil_pInvader3:compareTo(self.ANIMATION_NAMES[index + 1], animationName) == 0 then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            error(require("java.lang.RuntimeException").new(animationName), 0)
    end
    java_overload(</xsl:text><xsl:value-of select="$name3"/><xsl:text>, "getAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>:setAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    if self.animation ~= index then
                        self.animation = index
                        return true
                    elseif (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES) == 1 then
                        return true
                    else
                        return false
                    end
                end
            end
            return false
    end
    java_overload(</xsl:text><xsl:value-of select="$name3"/><xsl:text>, "setAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name3"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name4"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name4"/><xsl:text>
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name4"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name4"/><xsl:text> = </xsl:text><xsl:value-of select="$name4"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>:_init_fields()
        self.globals_pShip = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pShip = StringUtil.getInstance()
        self.tsUtil_pShip = TsUtil.getInstance()
        self.ANIMATION_NAMES = {self.globals_pShip.SHIP}
    end
    

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name4"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name4"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name4"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name4"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>._jinit(self, ...)
            return self
        end
    

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>:getAnimationFromIndex(index)
            return self.ANIMATION_NAMES[index + 1]
    end
    java_overload(</xsl:text><xsl:value-of select="$name4"/><xsl:text>, "getAnimationFromIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
    

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>:getAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            for index = 0, size - 1 do
                if self.tsUtil_pShip:compareTo(self.ANIMATION_NAMES[index + 1], animationName) == 0 then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            error(require("java.lang.RuntimeException").new(animationName), 0)
    end
    java_overload(</xsl:text><xsl:value-of select="$name4"/><xsl:text>, "getAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>:setAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    if self.animation ~= index then
                        self.animation = index
                        return true
                    elseif (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES) == 1 then
                        return true
                    else
                        return false
                    end
                end
            end
            return false
    end
    java_overload(</xsl:text><xsl:value-of select="$name4"/><xsl:text>, "setAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name4"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name5"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name5"/><xsl:text>
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name5"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name5"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name5"/><xsl:text> = </xsl:text><xsl:value-of select="$name5"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>:_init_fields()
        self.globals_pBackground = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pBackground = StringUtil.getInstance()
        self.tsUtil_pBackground = TsUtil.getInstance()
        self.ANIMATION_NAMES = {}
    end
    

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name5"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name5"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name5"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name5"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>._jinit(self, ...)
            return self
        end
    

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>:getAnimationFromIndex(index)
            return self.stringUtil_pBackground.EMPTY_STRING
    end
    java_overload(</xsl:text><xsl:value-of select="$name5"/><xsl:text>, "getAnimationFromIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
    

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>:getAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            for index = 0, size - 1 do
                if self.tsUtil_pBackground:compareTo(self.ANIMATION_NAMES[index + 1], animationName) == 0 then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            error(require("java.lang.RuntimeException").new(animationName), 0)
    end
    java_overload(</xsl:text><xsl:value-of select="$name5"/><xsl:text>, "getAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>:setAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    if self.animation ~= index then
                        self.animation = index
                        return true
                    elseif (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES) == 1 then
                        return true
                    else
                        return false
                    end
                end
            end
            return false
    end
    java_overload(</xsl:text><xsl:value-of select="$name5"/><xsl:text>, "setAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name5"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name6"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name6"/><xsl:text>
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name6"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name6"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name6"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name6"/><xsl:text> = </xsl:text><xsl:value-of select="$name6"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name6"/><xsl:text>:_init_fields()
        self.globals_pBullet = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pBullet = StringUtil.getInstance()
        self.tsUtil_pBullet = TsUtil.getInstance()
        self.ANIMATION_NAMES = {}
    end
    

    function </xsl:text><xsl:value-of select="$name6"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name6"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name6"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
        </xsl:text><xsl:value-of select="$name6"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name6"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name6"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name6"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name6"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name6"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name6"/><xsl:text>._jinit(self, ...)
            return self
        end
    

    function </xsl:text><xsl:value-of select="$name6"/><xsl:text>:getAnimationFromIndex(index)
            return self.stringUtil_pBullet.EMPTY_STRING
    end
    java_overload(</xsl:text><xsl:value-of select="$name6"/><xsl:text>, "getAnimationFromIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
    

    function </xsl:text><xsl:value-of select="$name6"/><xsl:text>:getAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            for index = 0, size - 1 do
                if self.tsUtil_pBullet:compareTo(self.ANIMATION_NAMES[index + 1], animationName) == 0 then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            error(require("java.lang.RuntimeException").new(animationName), 0)
    end
    java_overload(</xsl:text><xsl:value-of select="$name6"/><xsl:text>, "getAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function </xsl:text><xsl:value-of select="$name6"/><xsl:text>:setAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    if self.animation ~= index then
                        self.animation = index
                        return true
                    elseif (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES) == 1 then
                        return true
                    else
                        return false
                    end
                end
            end
            return false
    end
    java_overload(</xsl:text><xsl:value-of select="$name6"/><xsl:text>, "setAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name6"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name7"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name7"/><xsl:text>
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name7"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name7"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name7"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name7"/><xsl:text> = </xsl:text><xsl:value-of select="$name7"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name7"/><xsl:text>:_init_fields()
        self.globals_pLeft = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pLeft = StringUtil.getInstance()
        self.tsUtil_pLeft = TsUtil.getInstance()
        self.ANIMATION_NAMES = {}
    end
    

    function </xsl:text><xsl:value-of select="$name7"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name7"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name7"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
        </xsl:text><xsl:value-of select="$name7"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name7"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name7"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name7"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name7"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name7"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name7"/><xsl:text>._jinit(self, ...)
            return self
        end
    

    function </xsl:text><xsl:value-of select="$name7"/><xsl:text>:getAnimationFromIndex(index)
            return self.stringUtil_pLeft.EMPTY_STRING
    end
    java_overload(</xsl:text><xsl:value-of select="$name7"/><xsl:text>, "getAnimationFromIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
    

    function </xsl:text><xsl:value-of select="$name7"/><xsl:text>:getAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            for index = 0, size - 1 do
                if self.tsUtil_pLeft:compareTo(self.ANIMATION_NAMES[index + 1], animationName) == 0 then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            error(require("java.lang.RuntimeException").new(animationName), 0)
    end
    java_overload(</xsl:text><xsl:value-of select="$name7"/><xsl:text>, "getAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function </xsl:text><xsl:value-of select="$name7"/><xsl:text>:setAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    if self.animation ~= index then
                        self.animation = index
                        return true
                    elseif (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES) == 1 then
                        return true
                    else
                        return false
                    end
                end
            end
            return false
    end
    java_overload(</xsl:text><xsl:value-of select="$name7"/><xsl:text>, "setAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name7"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name8"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name8"/><xsl:text>
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name8"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name8"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name8"/><xsl:text> = </xsl:text><xsl:value-of select="$name8"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name8"/><xsl:text>:_init_fields()
        self.globals_pRight = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pRight = StringUtil.getInstance()
        self.tsUtil_pRight = TsUtil.getInstance()
        self.ANIMATION_NAMES = {}
    end
    

    function </xsl:text><xsl:value-of select="$name8"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name8"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name8"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
        </xsl:text><xsl:value-of select="$name8"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name8"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name8"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name8"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name8"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name8"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name8"/><xsl:text>._jinit(self, ...)
            return self
        end
    

    function </xsl:text><xsl:value-of select="$name8"/><xsl:text>:getAnimationFromIndex(index)
            return self.stringUtil_pRight.EMPTY_STRING
    end
    java_overload(</xsl:text><xsl:value-of select="$name8"/><xsl:text>, "getAnimationFromIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
    

    function </xsl:text><xsl:value-of select="$name8"/><xsl:text>:getAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            for index = 0, size - 1 do
                if self.tsUtil_pRight:compareTo(self.ANIMATION_NAMES[index + 1], animationName) == 0 then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            error(require("java.lang.RuntimeException").new(animationName), 0)
    end
    java_overload(</xsl:text><xsl:value-of select="$name8"/><xsl:text>, "getAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function </xsl:text><xsl:value-of select="$name8"/><xsl:text>:setAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    if self.animation ~= index then
                        self.animation = index
                        return true
                    elseif (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES) == 1 then
                        return true
                    else
                        return false
                    end
                end
            end
            return false
    end
    java_overload(</xsl:text><xsl:value-of select="$name8"/><xsl:text>, "setAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name8"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name9"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name9"/><xsl:text>
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name9"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name9"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name9"/><xsl:text> = </xsl:text><xsl:value-of select="$name9"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name9"/><xsl:text>:_init_fields()
        self.globals_pFire = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pFire = StringUtil.getInstance()
        self.tsUtil_pFire = TsUtil.getInstance()
        self.ANIMATION_NAMES = {}
    end
    

    function </xsl:text><xsl:value-of select="$name9"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name9"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name9"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
        </xsl:text><xsl:value-of select="$name9"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name9"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name9"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name9"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name9"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name9"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name9"/><xsl:text>._jinit(self, ...)
            return self
        end
    

    function </xsl:text><xsl:value-of select="$name9"/><xsl:text>:getAnimationFromIndex(index)
            return self.stringUtil_pFire.EMPTY_STRING
    end
    java_overload(</xsl:text><xsl:value-of select="$name9"/><xsl:text>, "getAnimationFromIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
    

    function </xsl:text><xsl:value-of select="$name9"/><xsl:text>:getAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            for index = 0, size - 1 do
                if self.tsUtil_pFire:compareTo(self.ANIMATION_NAMES[index + 1], animationName) == 0 then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            error(require("java.lang.RuntimeException").new(animationName), 0)
    end
    java_overload(</xsl:text><xsl:value-of select="$name9"/><xsl:text>, "getAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function </xsl:text><xsl:value-of select="$name9"/><xsl:text>:setAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    if self.animation ~= index then
                        self.animation = index
                        return true
                    elseif (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES) == 1 then
                        return true
                    else
                        return false
                    end
                end
            end
            return false
    end
    java_overload(</xsl:text><xsl:value-of select="$name9"/><xsl:text>, "setAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name9"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name10"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name10"/><xsl:text>
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name10"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name10"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name10"/><xsl:text> = </xsl:text><xsl:value-of select="$name10"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name10"/><xsl:text>:_init_fields()
        self.globals_pScoreTEXT = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pScoreTEXT = StringUtil.getInstance()
        self.tsUtil_pScoreTEXT = TsUtil.getInstance()
    end
    

    function </xsl:text><xsl:value-of select="$name10"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name10"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name10"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, StringUtil.getInstance().EMPTY_STRING)
        </xsl:text><xsl:value-of select="$name10"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name10"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name10"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name10"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name10"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name10"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>._jinit(self, ...)
            return self
        end

</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name10"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name11"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name11"/><xsl:text>
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name11"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name11"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name11"/><xsl:text> = </xsl:text><xsl:value-of select="$name11"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name11"/><xsl:text>:_init_fields()
        self.globals_pScoreNUM = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pScoreNUM = StringUtil.getInstance()
        self.tsUtil_pScoreNUM = TsUtil.getInstance()
    end
    

    function </xsl:text><xsl:value-of select="$name11"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name11"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name11"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, StringUtil.getInstance().EMPTY_STRING)
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name11"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name11"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name11"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name11"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>._jinit(self, ...)
            return self
        end

</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name11"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name12"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name12"/><xsl:text>
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name12"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name12"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name12"/><xsl:text> = </xsl:text><xsl:value-of select="$name12"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name12"/><xsl:text>:_init_fields()
        self.globals_pUFO = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pUFO = StringUtil.getInstance()
        self.tsUtil_pUFO = TsUtil.getInstance()
        self.ANIMATION_NAMES = {}
    end
    

    function </xsl:text><xsl:value-of select="$name12"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name12"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name12"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name12"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name12"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name12"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name12"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name12"/><xsl:text>._jinit(self, ...)
            return self
        end
    

    function </xsl:text><xsl:value-of select="$name12"/><xsl:text>:getAnimationFromIndex(index)
            return self.stringUtil_pUFO.EMPTY_STRING
    end
    java_overload(</xsl:text><xsl:value-of select="$name12"/><xsl:text>, "getAnimationFromIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
    

    function </xsl:text><xsl:value-of select="$name12"/><xsl:text>:getAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            for index = 0, size - 1 do
                if self.tsUtil_pUFO:compareTo(self.ANIMATION_NAMES[index + 1], animationName) == 0 then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            error(require("java.lang.RuntimeException").new(animationName), 0)
    end
    java_overload(</xsl:text><xsl:value-of select="$name12"/><xsl:text>, "getAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function </xsl:text><xsl:value-of select="$name12"/><xsl:text>:setAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    if self.animation ~= index then
                        self.animation = index
                        return true
                    elseif (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES) == 1 then
                        return true
                    else
                        return false
                    end
                end
            end
            return false
    end
    java_overload(</xsl:text><xsl:value-of select="$name12"/><xsl:text>, "setAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name12"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name13"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name13"/><xsl:text>
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name13"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name13"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name13"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name13"/><xsl:text> = </xsl:text><xsl:value-of select="$name13"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name13"/><xsl:text>:_init_fields()
        self.globals_pBomb = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pBomb = StringUtil.getInstance()
        self.tsUtil_pBomb = TsUtil.getInstance()
        self.ANIMATION_NAMES = {}
    end
    

    function </xsl:text><xsl:value-of select="$name13"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name13"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name13"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
        </xsl:text><xsl:value-of select="$name13"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name13"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name13"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name13"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name13"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name13"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name13"/><xsl:text>._jinit(self, ...)
            return self
        end
    

    function </xsl:text><xsl:value-of select="$name13"/><xsl:text>:getAnimationFromIndex(index)
            return self.stringUtil_pBomb.EMPTY_STRING
    end
    java_overload(</xsl:text><xsl:value-of select="$name13"/><xsl:text>, "getAnimationFromIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
    

    function </xsl:text><xsl:value-of select="$name13"/><xsl:text>:getAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            for index = 0, size - 1 do
                if self.tsUtil_pBomb:compareTo(self.ANIMATION_NAMES[index + 1], animationName) == 0 then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            error(require("java.lang.RuntimeException").new(animationName), 0)
    end
    java_overload(</xsl:text><xsl:value-of select="$name13"/><xsl:text>, "getAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function </xsl:text><xsl:value-of select="$name13"/><xsl:text>:setAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    if self.animation ~= index then
                        self.animation = index
                        return true
                    elseif (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES) == 1 then
                        return true
                    else
                        return false
                    end
                end
            end
            return false
    end
    java_overload(</xsl:text><xsl:value-of select="$name13"/><xsl:text>, "setAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name13"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name14"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name14"/><xsl:text>
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name14"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name14"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name14"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name14"/><xsl:text> = </xsl:text><xsl:value-of select="$name14"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name14"/><xsl:text>:_init_fields()
        self.globals_pCount = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pCount = StringUtil.getInstance()
        self.tsUtil_pCount = TsUtil.getInstance()
    end
    

    function </xsl:text><xsl:value-of select="$name14"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name14"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name14"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, StringUtil.getInstance().EMPTY_STRING)
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name14"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name14"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name14"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name14"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name14"/><xsl:text>._jinit(self, ...)
            return self
        end

</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name14"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name15"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name15"/><xsl:text>
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name15"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name15"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name15"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name15"/><xsl:text> = </xsl:text><xsl:value-of select="$name15"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name15"/><xsl:text>:_init_fields()
        self.globals_pBombTextNUM = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pBombTextNUM = StringUtil.getInstance()
        self.tsUtil_pBombTextNUM = TsUtil.getInstance()
    end
    

    function </xsl:text><xsl:value-of select="$name15"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name15"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name15"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, StringUtil.getInstance().EMPTY_STRING)
        </xsl:text><xsl:value-of select="$name15"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name15"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name15"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name15"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name15"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name15"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name15"/><xsl:text>._jinit(self, ...)
            return self
        end

</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name15"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name16"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name16"/><xsl:text>
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name16"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name16"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name16"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name16"/><xsl:text> = </xsl:text><xsl:value-of select="$name16"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name16"/><xsl:text>:_init_fields()
        self.globals_pBase = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pBase = StringUtil.getInstance()
        self.tsUtil_pBase = TsUtil.getInstance()
        self.ANIMATION_NAMES = {}
    end
    

    function </xsl:text><xsl:value-of select="$name16"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name16"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name16"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name16"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name16"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name16"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name16"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name16"/><xsl:text>._jinit(self, ...)
            return self
        end
    

    function </xsl:text><xsl:value-of select="$name16"/><xsl:text>:getAnimationFromIndex(index)
            return self.stringUtil_pBase.EMPTY_STRING
    end
    java_overload(</xsl:text><xsl:value-of select="$name16"/><xsl:text>, "getAnimationFromIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
    

    function </xsl:text><xsl:value-of select="$name16"/><xsl:text>:getAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            for index = 0, size - 1 do
                if self.tsUtil_pBase:compareTo(self.ANIMATION_NAMES[index + 1], animationName) == 0 then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            error(require("java.lang.RuntimeException").new(animationName), 0)
    end
    java_overload(</xsl:text><xsl:value-of select="$name16"/><xsl:text>, "getAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function </xsl:text><xsl:value-of select="$name16"/><xsl:text>:setAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    if self.animation ~= index then
                        self.animation = index
                        return true
                    elseif (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES) == 1 then
                        return true
                    else
                        return false
                    end
                end
            end
            return false
    end
    java_overload(</xsl:text><xsl:value-of select="$name16"/><xsl:text>, "setAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name16"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = CommonStrings.getInstance()
    self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = StringUtil.getInstance()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = PointFactory.getInstance()
    self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = BasicColorUtil.getInstance()
    self.gdBehaviorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDBehaviorUtil.getInstance()
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDUtil.getInstance()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDExtensionGDNodes.getInstance()
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList = BasicArrayListD.new()
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstanceOrCreate()
        if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_f == NullUtil.getInstance().NULL_OBJECT then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_f = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.new()
        end
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance()
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory._jinit(self)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory._init_fields(self)
        self.logUtil:putF(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.START, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.CONSTRUCTOR)
        self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList:add(self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory)
        self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList:add(self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory)
        self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList:add(self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory)
        self.logUtil:putF(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.END, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.CONSTRUCTOR)
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory._jinit(self, ...)
    return self
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory:getEnemyIndex(name)
        if name == self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER1_OBJECT_NAME then
            return 0
        elseif name == self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER2_OBJECT_NAME then
            return 1
        elseif name == self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER3_OBJECT_NAME then
            return 2
        end
        error(require("java.lang.RuntimeException").new("Missing index for Name: " .. name), 0)
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory:getEnemyName(name)
        if name == self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER1_OBJECT_NAME then
            return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER1_OBJECT_NAME
        elseif name == self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER2_OBJECT_NAME then
            return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER2_OBJECT_NAME
        elseif name == self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER3_OBJECT_NAME then
            return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER3_OBJECT_NAME
        elseif (name == self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER1_OBJECT_NAME) then
            return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER1_OBJECT_NAME
        elseif (name == self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER2_OBJECT_NAME) then
            return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER2_OBJECT_NAME
        elseif (name == self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER3_OBJECT_NAME) then
            return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER3_OBJECT_NAME
        end
        error(require("java.lang.RuntimeException").new("Missing Name: " .. name), 0)
end

GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = {}
JR.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local RuntimeException = JR.java_lazy("java.lang.RuntimeException")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local SoftJoystickInterface = java_lazy("org.allbinary.game.layer.SoftJoystickInterface")
local SWTUtil = java_lazy("org.allbinary.game.layer.SWTUtil")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = require("org.allbinary.game.layout.GDObject")
local GDObjectFactory = require("org.allbinary.game.layout.GDObjectFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local GDBehaviorUtil = java_lazy("org.allbinary.game.layer.behavior.GDBehaviorUtil")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
local Enemy, </xsl:text><xsl:value-of select="$name1"/><xsl:text>, </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name2"/><xsl:text>, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name3"/><xsl:text>, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name4"/><xsl:text>, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory, </xsl:text><xsl:value-of select="$name5"/><xsl:text>, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory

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

--LayoutGDObjects name=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory"
--ObjectsGroups - GDObject
    Enemy = {}
    Enemy.__index = Enemy
    Enemy.className = "Enemy"
    Enemy.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$Enemy"
    setmetatable(Enemy, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.Enemy = Enemy

    function Enemy:_init_fields()
        self.stringUtil_pEnemy = StringUtil.getInstance()
        self.tsUtil_pEnemy = TsUtil.getInstance()
    end
    

    function Enemy._jinit(self, width, height, name, type)
        java_super_init(GDObject, self, width, height, name, type)
        Enemy._init_fields(self)
            -- super(...) made self above
        return self
    end

    function Enemy.new(...)
        local self = setmetatable({}, Enemy)
        Enemy._jinit(self, ...)
        return self
    end
        function Enemy.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, Enemy)
            Enemy._jinit(self, ...)
            return self
        end
    

    function Enemy:reset()
            self.initialVariables:reset()
    end
    java_overload(Enemy, "reset", 0, nil, "")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name1"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name1"/><xsl:text>
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name1"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name1"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name1"/><xsl:text> = </xsl:text><xsl:value-of select="$name1"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>:_init_fields()
        self.globals_pBackground = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pBackground = StringUtil.getInstance()
        self.tsUtil_pBackground = TsUtil.getInstance()
        self.ANIMATION_NAMES = {}
    end
    

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name1"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name1"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name1"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name1"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name1"/><xsl:text>._jinit(self, ...)
            return self
        end
    

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>:getAnimationFromIndex(index)
            return self.stringUtil_pBackground.EMPTY_STRING
    end
    java_overload(</xsl:text><xsl:value-of select="$name1"/><xsl:text>, "getAnimationFromIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")
    

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>:getAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            for index = 0, size - 1 do
                if self.tsUtil_pBackground:compareTo(self.ANIMATION_NAMES[index + 1], animationName) == 0 then
                    return self.ANIMATION_NAMES[index + 1]
                end
            end
            error(require("java.lang.RuntimeException").new(animationName), 0)
    end
    java_overload(</xsl:text><xsl:value-of select="$name1"/><xsl:text>, "getAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")
    

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>:setAnimation(animationName)
            local size = (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES)
            for index = 0, size - 1 do
                if self.ANIMATION_NAMES[index + 1] == animationName then
                    if self.animation ~= index then
                        self.animation = index
                        return true
                    elseif (self.ANIMATION_NAMES.n or #self.ANIMATION_NAMES) == 1 then
                        return true
                    else
                        return false
                    end
                end
            end
            return false
    end
    java_overload(</xsl:text><xsl:value-of select="$name1"/><xsl:text>, "setAnimation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name1"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name2"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name2"/><xsl:text>
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name2"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name2"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name2"/><xsl:text> = </xsl:text><xsl:value-of select="$name2"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>:_init_fields()
        self.globals_pTitle = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pTitle = StringUtil.getInstance()
        self.tsUtil_pTitle = TsUtil.getInstance()
    end
    

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name2"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, StringUtil.getInstance().EMPTY_STRING)
        </xsl:text><xsl:value-of select="$name2"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name2"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name2"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name2"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name2"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>._jinit(self, ...)
            return self
        end

</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name2"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name3"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name3"/><xsl:text>
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name3"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name3"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name3"/><xsl:text> = </xsl:text><xsl:value-of select="$name3"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>:_init_fields()
        self.globals_pInstruction1 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pInstruction1 = StringUtil.getInstance()
        self.tsUtil_pInstruction1 = TsUtil.getInstance()
    end
    

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name3"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, StringUtil.getInstance().EMPTY_STRING)
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name3"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name3"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name3"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>._jinit(self, ...)
            return self
        end

</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name3"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name4"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name4"/><xsl:text>
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name4"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name4"/><xsl:text> = </xsl:text><xsl:value-of select="$name4"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>:_init_fields()
        self.globals_pInstruction2 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pInstruction2 = StringUtil.getInstance()
        self.tsUtil_pInstruction2 = TsUtil.getInstance()
    end
    

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name4"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, StringUtil.getInstance().EMPTY_STRING)
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name4"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name4"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name4"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>._jinit(self, ...)
            return self
        end

</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name4"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")

--Generic GDObject
    </xsl:text><xsl:value-of select="$name5"/><xsl:text> = {}
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>.__index = </xsl:text><xsl:value-of select="$name5"/><xsl:text>
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>.className = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name5"/><xsl:text>"
    setmetatable(</xsl:text><xsl:value-of select="$name5"/><xsl:text>, {__index = GDObject})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name5"/><xsl:text> = </xsl:text><xsl:value-of select="$name5"/><xsl:text>

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>:_init_fields()
        self.globals_pInstruction1b = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        self.stringUtil_pInstruction1b = StringUtil.getInstance()
        self.tsUtil_pInstruction1b = TsUtil.getInstance()
    end
    

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>:reset()
            self.initialVariables:reset()
    end
    java_overload(</xsl:text><xsl:value-of select="$name5"/><xsl:text>, "reset", 0, nil, "")
    

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>._jinit(self, width, height, name)
        java_super_init(GDObject, self, width, height, name, StringUtil.getInstance().EMPTY_STRING)
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>._init_fields(self)
            -- super(...) made self above
        return self
    end

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>.new(...)
        local self = setmetatable({}, </xsl:text><xsl:value-of select="$name5"/><xsl:text>)
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>._jinit(self, ...)
        return self
    end
        function </xsl:text><xsl:value-of select="$name5"/><xsl:text>.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name5"/><xsl:text>)
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>._jinit(self, ...)
            return self
        end

</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory = {}
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.__index = </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.className = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory"
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory$</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory"
    setmetatable(</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory, {__index = GDObjectFactory})
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory._jinit(self)
        java_super_init(GDObjectFactory, self)
        return self
    end

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.new()
        return </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({}, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(outer)
        return </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory._jinit(setmetatable({__javaOuter = outer}, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory))
    end
    

    function </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory:get(width, height, name)
            return </xsl:text><xsl:value-of select="$name5"/><xsl:text>.newEnclosed(self, width, height, name)
    end
    java_overload(</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory, "get", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and (java_a3 == nil or type(java_a3) == "string") end, "INT:,INT:,ClassOrInterfaceType:String")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = CommonStrings.getInstance()
    self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = StringUtil.getInstance()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = PointFactory.getInstance()
    self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = BasicColorUtil.getInstance()
    self.gdBehaviorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDBehaviorUtil.getInstance()
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDUtil.getInstance()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDExtensionGDNodes.getInstance()
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.newEnclosed(self)
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstanceOrCreate()
        if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_f == NullUtil.getInstance().NULL_OBJECT then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_f = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.new()
        end
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance()
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory._jinit(self)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory._init_fields(self)
        self.logUtil:putF(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.START, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.CONSTRUCTOR)
        self.logUtil:putF(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.END, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.CONSTRUCTOR)
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory._jinit(self, ...)
    return self
end

GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
