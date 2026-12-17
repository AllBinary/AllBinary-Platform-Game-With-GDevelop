# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata
class_name GDParameterFactory
extends JObject

const jinterfaces_GDParameterFactory = " "
const jclassname_GDParameterFactory = "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory"
var OBJECT = "anyType"
var OBJECT_PTR = "objectPtr"
var OBJECT_LIST = "objectList"
var OBJECT_LIST_WITHOUT_PICKING = "objectListWithoutPicking"
var BEHAVIOR = "behavior"
var NUMBER = "number"
var EXPRESSION = "expression"
var CAMERA = "camera"
var FORCE_MULTIPLIER = "forceMultiplier"
var STRING = "string"
var LAYER = "layer"
var COLOR = "color"
var FILE = "file"
var JOY_AXIS = "joyaxis"
var STRING_WITH_SELECTOR = "stringWithSelector"
var SCENE_NAME = "sceneName"
var OBJECT_POINT_NAME = "objectPointName"
var OBJECT_ANIMATION_NAME = "objectAnimationName"
var VARIABLE = "variable"
var OBJECT_VAR = "objectvar"
var GLOBAL_VAR = "globalvar"
var SCENE_VAR = "scenevar"
var RELATIONAL_OPERATOR = "relationalOperator"
var OPERATOR = "operator"
var TRUE_OR_FALSE = "trueorfale"
var YES_OR_NO = "yesorno"
static var instance = null
static func jget_instance():
    jclinit_GDParameterFactory()
    return instance
static func jset_instance(value):
    jclinit_GDParameterFactory()
    instance = value
    return value

static var jclinitstate_GDParameterFactory = false
static func jclinit_GDParameterFactory():
    if jclinitstate_GDParameterFactory:
        return
    jclinitstate_GDParameterFactory = true
    instance = GDParameterFactory.new().jinit_GDParameterFactory_0()

func jfields_GDParameterFactory():
    return self

func jinit_GDParameterFactory_0():
    jclinit_GDParameterFactory()
    super.jinit_JObject_0()
    self.jfields_GDParameterFactory()
    return self

static func getInstance_0():
    jclinit_GDParameterFactory()
    return GDParameterFactory.instance

func get_1(parameterType):
    if (J.s_compareTo_1(parameterType, self.OBJECT) == 0):
        return self.OBJECT
    elif (J.s_compareTo_1(parameterType, self.OBJECT_PTR) == 0):
        return self.OBJECT_PTR
    elif (J.s_compareTo_1(parameterType, self.OBJECT_LIST) == 0):
        return self.OBJECT_LIST
    elif (J.s_compareTo_1(parameterType, self.OBJECT_LIST_WITHOUT_PICKING) == 0):
        return self.OBJECT_LIST_WITHOUT_PICKING
    elif (J.s_compareTo_1(parameterType, self.BEHAVIOR) == 0):
        return self.BEHAVIOR
    elif (J.s_compareTo_1(parameterType, self.NUMBER) == 0):
        return self.NUMBER
    elif (J.s_compareTo_1(parameterType, self.EXPRESSION) == 0):
        return self.EXPRESSION
    elif (J.s_compareTo_1(parameterType, self.CAMERA) == 0):
        return self.CAMERA
    elif (J.s_compareTo_1(parameterType, self.FORCE_MULTIPLIER) == 0):
        return self.FORCE_MULTIPLIER
    elif (J.s_compareTo_1(parameterType, self.STRING) == 0):
        return self.STRING
    elif (J.s_compareTo_1(parameterType, self.LAYER) == 0):
        return self.LAYER
    elif (J.s_compareTo_1(parameterType, self.COLOR) == 0):
        return self.COLOR
    elif (J.s_compareTo_1(parameterType, self.FILE) == 0):
        return self.FILE
    elif (J.s_compareTo_1(parameterType, self.JOY_AXIS) == 0):
        return self.JOY_AXIS
    elif (J.s_compareTo_1(parameterType, self.STRING_WITH_SELECTOR) == 0):
        return self.STRING_WITH_SELECTOR
    elif (J.s_compareTo_1(parameterType, self.SCENE_NAME) == 0):
        return self.SCENE_NAME
    elif (J.s_compareTo_1(parameterType, self.OBJECT_POINT_NAME) == 0):
        return self.OBJECT_POINT_NAME
    elif (J.s_compareTo_1(parameterType, self.OBJECT_ANIMATION_NAME) == 0):
        return self.OBJECT_ANIMATION_NAME
    elif (J.s_compareTo_1(parameterType, self.VARIABLE) == 0):
        return self.VARIABLE
    elif (J.s_compareTo_1(parameterType, self.OBJECT_VAR) == 0):
        return self.OBJECT_VAR
    elif (J.s_compareTo_1(parameterType, self.GLOBAL_VAR) == 0):
        return self.GLOBAL_VAR
    elif (J.s_compareTo_1(parameterType, self.SCENE_VAR) == 0):
        return self.SCENE_VAR
    elif (J.s_compareTo_1(parameterType, self.RELATIONAL_OPERATOR) == 0):
        return self.RELATIONAL_OPERATOR
    else:
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func isObject_1(parameterType):
    return (((J.jsame(parameterType, self.OBJECT) or J.jsame(parameterType, self.OBJECT_PTR)) or J.jsame(parameterType, self.OBJECT_LIST)) or J.jsame(parameterType, self.OBJECT_LIST_WITHOUT_PICKING))

func isBehavior_1(parameterType):
    return J.jsame(parameterType, self.BEHAVIOR)

func isExpression_2(type, parameterType):
    if J.jsame(type, self.NUMBER):
        return ((J.jsame(parameterType, self.EXPRESSION) or J.jsame(parameterType, self.CAMERA)) or J.jsame(parameterType, self.FORCE_MULTIPLIER))
    elif J.jsame(type, "string"):
        return ((((((((J.jsame(parameterType, self.STRING) or J.jsame(parameterType, self.LAYER)) or J.jsame(parameterType, self.COLOR)) or J.jsame(parameterType, self.FILE)) or J.jsame(parameterType, self.JOY_AXIS)) or J.jsame(parameterType, self.STRING_WITH_SELECTOR)) or J.jsame(parameterType, self.SCENE_NAME)) or J.jsame(parameterType, self.OBJECT_POINT_NAME)) or J.jsame(parameterType, self.OBJECT_ANIMATION_NAME))
    elif J.jsame(type, self.VARIABLE):
        return ((J.jsame(parameterType, self.OBJECT_VAR) or J.jsame(parameterType, self.GLOBAL_VAR)) or J.jsame(parameterType, self.SCENE_VAR))
    return false

