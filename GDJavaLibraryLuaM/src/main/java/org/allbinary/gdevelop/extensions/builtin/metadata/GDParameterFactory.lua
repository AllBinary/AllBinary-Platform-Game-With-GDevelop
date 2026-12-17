-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata

local GDParameterFactory = {}
package.loaded["org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory"] = GDParameterFactory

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

-- class table GDParameterFactory is declared before the requires
GDParameterFactory.__index = GDParameterFactory
GDParameterFactory.className = "GDParameterFactory"
GDParameterFactory.javaClassName = "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory"

function GDParameterFactory:_init_fields()
    self.OBJECT = "anyType"
    self.OBJECT_PTR = "objectPtr"
    self.OBJECT_LIST = "objectList"
    self.OBJECT_LIST_WITHOUT_PICKING = "objectListWithoutPicking"
    self.BEHAVIOR = "behavior"
    self.NUMBER = "number"
    self.EXPRESSION = "expression"
    self.CAMERA = "camera"
    self.FORCE_MULTIPLIER = "forceMultiplier"
    self.STRING = "string"
    self.LAYER = "layer"
    self.COLOR = "color"
    self.FILE = "file"
    self.JOY_AXIS = "joyaxis"
    self.STRING_WITH_SELECTOR = "stringWithSelector"
    self.SCENE_NAME = "sceneName"
    self.OBJECT_POINT_NAME = "objectPointName"
    self.OBJECT_ANIMATION_NAME = "objectAnimationName"
    self.VARIABLE = "variable"
    self.OBJECT_VAR = "objectvar"
    self.GLOBAL_VAR = "globalvar"
    self.SCENE_VAR = "scenevar"
    self.RELATIONAL_OPERATOR = "relationalOperator"
    self.OPERATOR = "operator"
    self.TRUE_OR_FALSE = "trueorfale"
    self.YES_OR_NO = "yesorno"
end

function GDParameterFactory._jinit(self)
    GDParameterFactory._init_fields(self)
    return self
end

function GDParameterFactory.new()
    return GDParameterFactory._jinit(setmetatable({}, GDParameterFactory))
end


function GDParameterFactory.getInstance()
        return GDParameterFactory.instance_f
end


function GDParameterFactory:get(parameterType)
        if rawequal(((parameterType < self.OBJECT and -1) or (parameterType > self.OBJECT and 1) or 0), 0) then
            return self.OBJECT
        elseif rawequal(((parameterType < self.OBJECT_PTR and -1) or (parameterType > self.OBJECT_PTR and 1) or 0), 0) then
            return self.OBJECT_PTR
        elseif rawequal(((parameterType < self.OBJECT_LIST and -1) or (parameterType > self.OBJECT_LIST and 1) or 0), 0) then
            return self.OBJECT_LIST
        elseif rawequal(((parameterType < self.OBJECT_LIST_WITHOUT_PICKING and -1) or (parameterType > self.OBJECT_LIST_WITHOUT_PICKING and 1) or 0), 0) then
            return self.OBJECT_LIST_WITHOUT_PICKING
        elseif rawequal(((parameterType < self.BEHAVIOR and -1) or (parameterType > self.BEHAVIOR and 1) or 0), 0) then
            return self.BEHAVIOR
        elseif rawequal(((parameterType < self.NUMBER and -1) or (parameterType > self.NUMBER and 1) or 0), 0) then
            return self.NUMBER
        elseif rawequal(((parameterType < self.EXPRESSION and -1) or (parameterType > self.EXPRESSION and 1) or 0), 0) then
            return self.EXPRESSION
        elseif rawequal(((parameterType < self.CAMERA and -1) or (parameterType > self.CAMERA and 1) or 0), 0) then
            return self.CAMERA
        elseif rawequal(((parameterType < self.FORCE_MULTIPLIER and -1) or (parameterType > self.FORCE_MULTIPLIER and 1) or 0), 0) then
            return self.FORCE_MULTIPLIER
        elseif rawequal(((parameterType < self.STRING and -1) or (parameterType > self.STRING and 1) or 0), 0) then
            return self.STRING
        elseif rawequal(((parameterType < self.LAYER and -1) or (parameterType > self.LAYER and 1) or 0), 0) then
            return self.LAYER
        elseif rawequal(((parameterType < self.COLOR and -1) or (parameterType > self.COLOR and 1) or 0), 0) then
            return self.COLOR
        elseif rawequal(((parameterType < self.FILE and -1) or (parameterType > self.FILE and 1) or 0), 0) then
            return self.FILE
        elseif rawequal(((parameterType < self.JOY_AXIS and -1) or (parameterType > self.JOY_AXIS and 1) or 0), 0) then
            return self.JOY_AXIS
        elseif rawequal(((parameterType < self.STRING_WITH_SELECTOR and -1) or (parameterType > self.STRING_WITH_SELECTOR and 1) or 0), 0) then
            return self.STRING_WITH_SELECTOR
        elseif rawequal(((parameterType < self.SCENE_NAME and -1) or (parameterType > self.SCENE_NAME and 1) or 0), 0) then
            return self.SCENE_NAME
        elseif rawequal(((parameterType < self.OBJECT_POINT_NAME and -1) or (parameterType > self.OBJECT_POINT_NAME and 1) or 0), 0) then
            return self.OBJECT_POINT_NAME
        elseif rawequal(((parameterType < self.OBJECT_ANIMATION_NAME and -1) or (parameterType > self.OBJECT_ANIMATION_NAME and 1) or 0), 0) then
            return self.OBJECT_ANIMATION_NAME
        elseif rawequal(((parameterType < self.VARIABLE and -1) or (parameterType > self.VARIABLE and 1) or 0), 0) then
            return self.VARIABLE
        elseif rawequal(((parameterType < self.OBJECT_VAR and -1) or (parameterType > self.OBJECT_VAR and 1) or 0), 0) then
            return self.OBJECT_VAR
        elseif rawequal(((parameterType < self.GLOBAL_VAR and -1) or (parameterType > self.GLOBAL_VAR and 1) or 0), 0) then
            return self.GLOBAL_VAR
        elseif rawequal(((parameterType < self.SCENE_VAR and -1) or (parameterType > self.SCENE_VAR and 1) or 0), 0) then
            return self.SCENE_VAR
        elseif rawequal(((parameterType < self.RELATIONAL_OPERATOR and -1) or (parameterType > self.RELATIONAL_OPERATOR and 1) or 0), 0) then
            return self.RELATIONAL_OPERATOR
        else
            error(require("java.lang.RuntimeException").new(), 0)
        end
end


function GDParameterFactory:isObject(parameterType)
        return rawequal(parameterType, self.OBJECT) or rawequal(parameterType, self.OBJECT_PTR) or rawequal(parameterType, self.OBJECT_LIST) or rawequal(parameterType, self.OBJECT_LIST_WITHOUT_PICKING)
end


function GDParameterFactory:isBehavior(parameterType)
        return rawequal(parameterType, self.BEHAVIOR)
end


function GDParameterFactory:isExpression(type, parameterType)
        if rawequal(type, self.NUMBER) then
            return rawequal(parameterType, self.EXPRESSION) or rawequal(parameterType, self.CAMERA) or rawequal(parameterType, self.FORCE_MULTIPLIER)
        elseif rawequal(type, "string") then
            return rawequal(parameterType, self.STRING) or rawequal(parameterType, self.LAYER) or rawequal(parameterType, self.COLOR) or rawequal(parameterType, self.FILE) or rawequal(parameterType, self.JOY_AXIS) or rawequal(parameterType, self.STRING_WITH_SELECTOR) or rawequal(parameterType, self.SCENE_NAME) or rawequal(parameterType, self.OBJECT_POINT_NAME) or rawequal(parameterType, self.OBJECT_ANIMATION_NAME)
        elseif rawequal(type, self.VARIABLE) then
            return rawequal(parameterType, self.OBJECT_VAR) or rawequal(parameterType, self.GLOBAL_VAR) or rawequal(parameterType, self.SCENE_VAR)
        end
        return false
end

GDParameterFactory.instance_f = GDParameterFactory.new()

return GDParameterFactory

