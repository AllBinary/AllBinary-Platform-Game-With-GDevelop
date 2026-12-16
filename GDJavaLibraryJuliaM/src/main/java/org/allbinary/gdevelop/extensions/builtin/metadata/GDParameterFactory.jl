# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

mutable struct GDParameterFactory <: JObject
    OBJECT::Any
    OBJECT_PTR::Any
    OBJECT_LIST::Any
    OBJECT_LIST_WITHOUT_PICKING::Any
    BEHAVIOR::Any
    NUMBER::Any
    EXPRESSION::Any
    CAMERA::Any
    FORCE_MULTIPLIER::Any
    STRING::Any
    LAYER::Any
    COLOR::Any
    FILE::Any
    JOY_AXIS::Any
    STRING_WITH_SELECTOR::Any
    SCENE_NAME::Any
    OBJECT_POINT_NAME::Any
    OBJECT_ANIMATION_NAME::Any
    VARIABLE::Any
    OBJECT_VAR::Any
    GLOBAL_VAR::Any
    SCENE_VAR::Any
    RELATIONAL_OPERATOR::Any
    OPERATOR::Any
    TRUE_OR_FALSE::Any
    YES_OR_NO::Any
    GDParameterFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const GDParameterFactory_instanceValue = Ref{Any}(nothing)
const GDParameterFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDParameterFactory})
    if !GDParameterFactory_instanceSet[]
        GDParameterFactory_instanceSet[] = true
        GDParameterFactory_instanceValue[] = AllBinary.newGDParameterFactory()
    end
    GDParameterFactory_instanceValue[]
end
function staticSet_instance(::Type{GDParameterFactory}, value)
    GDParameterFactory_instanceSet[] = true
    GDParameterFactory_instanceValue[] = value
end

function initFieldsGDParameterFactory(this::GDParameterFactory)
    this.OBJECT = "anyType"
    this.OBJECT_PTR = "objectPtr"
    this.OBJECT_LIST = "objectList"
    this.OBJECT_LIST_WITHOUT_PICKING = "objectListWithoutPicking"
    this.BEHAVIOR = "behavior"
    this.NUMBER = "number"
    this.EXPRESSION = "expression"
    this.CAMERA = "camera"
    this.FORCE_MULTIPLIER = "forceMultiplier"
    this.STRING = "string"
    this.LAYER = "layer"
    this.COLOR = "color"
    this.FILE = "file"
    this.JOY_AXIS = "joyaxis"
    this.STRING_WITH_SELECTOR = "stringWithSelector"
    this.SCENE_NAME = "sceneName"
    this.OBJECT_POINT_NAME = "objectPointName"
    this.OBJECT_ANIMATION_NAME = "objectAnimationName"
    this.VARIABLE = "variable"
    this.OBJECT_VAR = "objectvar"
    this.GLOBAL_VAR = "globalvar"
    this.SCENE_VAR = "scenevar"
    this.RELATIONAL_OPERATOR = "relationalOperator"
    this.OPERATOR = "operator"
    this.TRUE_OR_FALSE = "trueorfale"
    this.YES_OR_NO = "yesorno"
    nothing
end

function initGDParameterFactory(this::GDParameterFactory)
    initFieldsGDParameterFactory(this)
end

function newGDParameterFactory()
    this = GDParameterFactory()
    initGDParameterFactory(this)
    this
end


function getInstance(::Type{GDParameterFactory})
        return staticGet_instance(GDParameterFactory)
end


function get(this::GDParameterFactory, parameterType)
        if jCompareTo(parameterType, this.OBJECT) == (0 % Int32)
            return this.OBJECT
        elseif jCompareTo(parameterType, this.OBJECT_PTR) == (0 % Int32)
            return this.OBJECT_PTR
        elseif jCompareTo(parameterType, this.OBJECT_LIST) == (0 % Int32)
            return this.OBJECT_LIST
        elseif jCompareTo(parameterType, this.OBJECT_LIST_WITHOUT_PICKING) == (0 % Int32)
            return this.OBJECT_LIST_WITHOUT_PICKING
        elseif jCompareTo(parameterType, this.BEHAVIOR) == (0 % Int32)
            return this.BEHAVIOR
        elseif jCompareTo(parameterType, this.NUMBER) == (0 % Int32)
            return this.NUMBER
        elseif jCompareTo(parameterType, this.EXPRESSION) == (0 % Int32)
            return this.EXPRESSION
        elseif jCompareTo(parameterType, this.CAMERA) == (0 % Int32)
            return this.CAMERA
        elseif jCompareTo(parameterType, this.FORCE_MULTIPLIER) == (0 % Int32)
            return this.FORCE_MULTIPLIER
        elseif jCompareTo(parameterType, this.STRING) == (0 % Int32)
            return this.STRING
        elseif jCompareTo(parameterType, this.LAYER) == (0 % Int32)
            return this.LAYER
        elseif jCompareTo(parameterType, this.COLOR) == (0 % Int32)
            return this.COLOR
        elseif jCompareTo(parameterType, this.FILE) == (0 % Int32)
            return this.FILE
        elseif jCompareTo(parameterType, this.JOY_AXIS) == (0 % Int32)
            return this.JOY_AXIS
        elseif jCompareTo(parameterType, this.STRING_WITH_SELECTOR) == (0 % Int32)
            return this.STRING_WITH_SELECTOR
        elseif jCompareTo(parameterType, this.SCENE_NAME) == (0 % Int32)
            return this.SCENE_NAME
        elseif jCompareTo(parameterType, this.OBJECT_POINT_NAME) == (0 % Int32)
            return this.OBJECT_POINT_NAME
        elseif jCompareTo(parameterType, this.OBJECT_ANIMATION_NAME) == (0 % Int32)
            return this.OBJECT_ANIMATION_NAME
        elseif jCompareTo(parameterType, this.VARIABLE) == (0 % Int32)
            return this.VARIABLE
        elseif jCompareTo(parameterType, this.OBJECT_VAR) == (0 % Int32)
            return this.OBJECT_VAR
        elseif jCompareTo(parameterType, this.GLOBAL_VAR) == (0 % Int32)
            return this.GLOBAL_VAR
        elseif jCompareTo(parameterType, this.SCENE_VAR) == (0 % Int32)
            return this.SCENE_VAR
        elseif jCompareTo(parameterType, this.RELATIONAL_OPERATOR) == (0 % Int32)
            return this.RELATIONAL_OPERATOR
        else
            throw(jNewException("RuntimeException", ""))
        end
end


function isObject(this::GDParameterFactory, parameterType)
        return parameterType == this.OBJECT || parameterType == this.OBJECT_PTR || parameterType == this.OBJECT_LIST || parameterType == this.OBJECT_LIST_WITHOUT_PICKING
end


function isBehavior(this::GDParameterFactory, parameterType)
        return parameterType == this.BEHAVIOR
end


function isExpression(this::GDParameterFactory, type_, parameterType)
        if type_ == this.NUMBER
            return parameterType == this.EXPRESSION || parameterType == this.CAMERA || parameterType == this.FORCE_MULTIPLIER
        elseif type_ == "string"
            return parameterType == this.STRING || parameterType == this.LAYER || parameterType == this.COLOR || parameterType == this.FILE || parameterType == this.JOY_AXIS || parameterType == this.STRING_WITH_SELECTOR || parameterType == this.SCENE_NAME || parameterType == this.OBJECT_POINT_NAME || parameterType == this.OBJECT_ANIMATION_NAME
        elseif type_ == this.VARIABLE
            return parameterType == this.OBJECT_VAR || parameterType == this.GLOBAL_VAR || parameterType == this.SCENE_VAR
        end
        return false
end

