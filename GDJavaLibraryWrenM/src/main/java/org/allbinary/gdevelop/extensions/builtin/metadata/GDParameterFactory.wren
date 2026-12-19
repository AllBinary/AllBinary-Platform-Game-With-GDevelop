// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

import "../../../../../../allbinary_java" for JObject, JException, JR, RuntimeException

class GDParameterFactory is JObject {
  javaClassName { "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDParameterFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  OBJECT { _OBJECT }
  OBJECT=(value) { _OBJECT = value }
  OBJECT_PTR { _OBJECT_PTR }
  OBJECT_PTR=(value) { _OBJECT_PTR = value }
  OBJECT_LIST { _OBJECT_LIST }
  OBJECT_LIST=(value) { _OBJECT_LIST = value }
  OBJECT_LIST_WITHOUT_PICKING { _OBJECT_LIST_WITHOUT_PICKING }
  OBJECT_LIST_WITHOUT_PICKING=(value) { _OBJECT_LIST_WITHOUT_PICKING = value }
  BEHAVIOR { _BEHAVIOR }
  BEHAVIOR=(value) { _BEHAVIOR = value }
  NUMBER { _NUMBER }
  NUMBER=(value) { _NUMBER = value }
  EXPRESSION { _EXPRESSION }
  EXPRESSION=(value) { _EXPRESSION = value }
  CAMERA { _CAMERA }
  CAMERA=(value) { _CAMERA = value }
  FORCE_MULTIPLIER { _FORCE_MULTIPLIER }
  FORCE_MULTIPLIER=(value) { _FORCE_MULTIPLIER = value }
  STRING { _STRING }
  STRING=(value) { _STRING = value }
  LAYER { _LAYER }
  LAYER=(value) { _LAYER = value }
  COLOR { _COLOR }
  COLOR=(value) { _COLOR = value }
  FILE { _FILE }
  FILE=(value) { _FILE = value }
  JOY_AXIS { _JOY_AXIS }
  JOY_AXIS=(value) { _JOY_AXIS = value }
  STRING_WITH_SELECTOR { _STRING_WITH_SELECTOR }
  STRING_WITH_SELECTOR=(value) { _STRING_WITH_SELECTOR = value }
  SCENE_NAME { _SCENE_NAME }
  SCENE_NAME=(value) { _SCENE_NAME = value }
  OBJECT_POINT_NAME { _OBJECT_POINT_NAME }
  OBJECT_POINT_NAME=(value) { _OBJECT_POINT_NAME = value }
  OBJECT_ANIMATION_NAME { _OBJECT_ANIMATION_NAME }
  OBJECT_ANIMATION_NAME=(value) { _OBJECT_ANIMATION_NAME = value }
  VARIABLE { _VARIABLE }
  VARIABLE=(value) { _VARIABLE = value }
  OBJECT_VAR { _OBJECT_VAR }
  OBJECT_VAR=(value) { _OBJECT_VAR = value }
  GLOBAL_VAR { _GLOBAL_VAR }
  GLOBAL_VAR=(value) { _GLOBAL_VAR = value }
  SCENE_VAR { _SCENE_VAR }
  SCENE_VAR=(value) { _SCENE_VAR = value }
  RELATIONAL_OPERATOR { _RELATIONAL_OPERATOR }
  RELATIONAL_OPERATOR=(value) { _RELATIONAL_OPERATOR = value }
  OPERATOR { _OPERATOR }
  OPERATOR=(value) { _OPERATOR = value }
  TRUE_OR_FALSE { _TRUE_OR_FALSE }
  TRUE_OR_FALSE=(value) { _TRUE_OR_FALSE = value }
  YES_OR_NO { _YES_OR_NO }
  YES_OR_NO=(value) { _YES_OR_NO = value }

  initZeroes_GDParameterFactory() {
    _OBJECT = null
    _OBJECT_PTR = null
    _OBJECT_LIST = null
    _OBJECT_LIST_WITHOUT_PICKING = null
    _BEHAVIOR = null
    _NUMBER = null
    _EXPRESSION = null
    _CAMERA = null
    _FORCE_MULTIPLIER = null
    _STRING = null
    _LAYER = null
    _COLOR = null
    _FILE = null
    _JOY_AXIS = null
    _STRING_WITH_SELECTOR = null
    _SCENE_NAME = null
    _OBJECT_POINT_NAME = null
    _OBJECT_ANIMATION_NAME = null
    _VARIABLE = null
    _OBJECT_VAR = null
    _GLOBAL_VAR = null
    _SCENE_VAR = null
    _RELATIONAL_OPERATOR = null
    _OPERATOR = null
    _TRUE_OR_FALSE = null
    _YES_OR_NO = null
  }
  initFields_GDParameterFactory() {
        _OBJECT = "anyType"
        _OBJECT_PTR = "objectPtr"
        _OBJECT_LIST = "objectList"
        _OBJECT_LIST_WITHOUT_PICKING = "objectListWithoutPicking"
        _BEHAVIOR = "behavior"
        _NUMBER = "number"
        _EXPRESSION = "expression"
        _CAMERA = "camera"
        _FORCE_MULTIPLIER = "forceMultiplier"
        _STRING = "string"
        _LAYER = "layer"
        _COLOR = "color"
        _FILE = "file"
        _JOY_AXIS = "joyaxis"
        _STRING_WITH_SELECTOR = "stringWithSelector"
        _SCENE_NAME = "sceneName"
        _OBJECT_POINT_NAME = "objectPointName"
        _OBJECT_ANIMATION_NAME = "objectAnimationName"
        _VARIABLE = "variable"
        _OBJECT_VAR = "objectvar"
        _GLOBAL_VAR = "globalvar"
        _SCENE_VAR = "scenevar"
        _RELATIONAL_OPERATOR = "relationalOperator"
        _OPERATOR = "operator"
        _TRUE_OR_FALSE = "trueorfale"
        _YES_OR_NO = "yesorno"
  }

  construct new() {
    initZeroes_GDParameterFactory()
    super()
    initFields_GDParameterFactory()
  }
    

    static getInstance() {
        return GDParameterFactory.instance
    }
    

    get(parameterType) {
        if ((JR.compareTo(parameterType, _OBJECT) == 0)) {
            return _OBJECT
        } else if ((JR.compareTo(parameterType, _OBJECT_PTR) == 0)) {
            return _OBJECT_PTR
        } else if ((JR.compareTo(parameterType, _OBJECT_LIST) == 0)) {
            return _OBJECT_LIST
        } else if ((JR.compareTo(parameterType, _OBJECT_LIST_WITHOUT_PICKING) == 0)) {
            return _OBJECT_LIST_WITHOUT_PICKING
        } else if ((JR.compareTo(parameterType, _BEHAVIOR) == 0)) {
            return _BEHAVIOR
        } else if ((JR.compareTo(parameterType, _NUMBER) == 0)) {
            return _NUMBER
        } else if ((JR.compareTo(parameterType, _EXPRESSION) == 0)) {
            return _EXPRESSION
        } else if ((JR.compareTo(parameterType, _CAMERA) == 0)) {
            return _CAMERA
        } else if ((JR.compareTo(parameterType, _FORCE_MULTIPLIER) == 0)) {
            return _FORCE_MULTIPLIER
        } else if ((JR.compareTo(parameterType, _STRING) == 0)) {
            return _STRING
        } else if ((JR.compareTo(parameterType, _LAYER) == 0)) {
            return _LAYER
        } else if ((JR.compareTo(parameterType, _COLOR) == 0)) {
            return _COLOR
        } else if ((JR.compareTo(parameterType, _FILE) == 0)) {
            return _FILE
        } else if ((JR.compareTo(parameterType, _JOY_AXIS) == 0)) {
            return _JOY_AXIS
        } else if ((JR.compareTo(parameterType, _STRING_WITH_SELECTOR) == 0)) {
            return _STRING_WITH_SELECTOR
        } else if ((JR.compareTo(parameterType, _SCENE_NAME) == 0)) {
            return _SCENE_NAME
        } else if ((JR.compareTo(parameterType, _OBJECT_POINT_NAME) == 0)) {
            return _OBJECT_POINT_NAME
        } else if ((JR.compareTo(parameterType, _OBJECT_ANIMATION_NAME) == 0)) {
            return _OBJECT_ANIMATION_NAME
        } else if ((JR.compareTo(parameterType, _VARIABLE) == 0)) {
            return _VARIABLE
        } else if ((JR.compareTo(parameterType, _OBJECT_VAR) == 0)) {
            return _OBJECT_VAR
        } else if ((JR.compareTo(parameterType, _GLOBAL_VAR) == 0)) {
            return _GLOBAL_VAR
        } else if ((JR.compareTo(parameterType, _SCENE_VAR) == 0)) {
            return _SCENE_VAR
        } else if ((JR.compareTo(parameterType, _RELATIONAL_OPERATOR) == 0)) {
            return _RELATIONAL_OPERATOR
        } else {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
    }
    

    isObject(parameterType) {
        return ((((parameterType == _OBJECT) || (parameterType == _OBJECT_PTR)) || (parameterType == _OBJECT_LIST)) || (parameterType == _OBJECT_LIST_WITHOUT_PICKING))
    }
    

    isBehavior(parameterType) {
        return (parameterType == _BEHAVIOR)
    }
    

    isExpression(type, parameterType) {
        if ((type == _NUMBER)) {
            return (((parameterType == _EXPRESSION) || (parameterType == _CAMERA)) || (parameterType == _FORCE_MULTIPLIER))
        } else if ((type == "string")) {
            return (((((((((parameterType == _STRING) || (parameterType == _LAYER)) || (parameterType == _COLOR)) || (parameterType == _FILE)) || (parameterType == _JOY_AXIS)) || (parameterType == _STRING_WITH_SELECTOR)) || (parameterType == _SCENE_NAME)) || (parameterType == _OBJECT_POINT_NAME)) || (parameterType == _OBJECT_ANIMATION_NAME))
        } else if ((type == _VARIABLE)) {
            return (((parameterType == _OBJECT_VAR) || (parameterType == _GLOBAL_VAR)) || (parameterType == _SCENE_VAR))
        }
        return false
    }
}


