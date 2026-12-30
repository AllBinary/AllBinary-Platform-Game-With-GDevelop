# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDParameterFactory:
    instance: GDParameterFactory = None

    def _init_fields(self) -> None:
        self.OBJECT: str = "anyType"
        self.OBJECT_PTR: str = "objectPtr"
        self.OBJECT_LIST: str = "objectList"
        self.OBJECT_LIST_WITHOUT_PICKING: str = "objectListWithoutPicking"
        self.BEHAVIOR: str = "behavior"
        self.NUMBER: str = "number"
        self.EXPRESSION: str = "expression"
        self.CAMERA: str = "camera"
        self.FORCE_MULTIPLIER: str = "forceMultiplier"
        self.STRING: str = "string"
        self.LAYER: str = "layer"
        self.COLOR: str = "color"
        self.FILE: str = "file"
        self.JOY_AXIS: str = "joyaxis"
        self.STRING_WITH_SELECTOR: str = "stringWithSelector"
        self.SCENE_NAME: str = "sceneName"
        self.OBJECT_POINT_NAME: str = "objectPointName"
        self.OBJECT_ANIMATION_NAME: str = "objectAnimationName"
        self.VARIABLE: str = "variable"
        self.OBJECT_VAR: str = "objectvar"
        self.GLOBAL_VAR: str = "globalvar"
        self.SCENE_VAR: str = "scenevar"
        self.RELATIONAL_OPERATOR: str = "relationalOperator"
        self.OPERATOR: str = "operator"
        self.TRUE_OR_FALSE: str = "trueorfale"
        self.YES_OR_NO: str = "yesorno"

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> GDParameterFactory:
        return GDParameterFactory.instance
    

    def get(self, parameterType: str) -> str:
        if java_compare_to(parameterType, self.OBJECT) == 0:
            return self.OBJECT
        elif java_compare_to(parameterType, self.OBJECT_PTR) == 0:
            return self.OBJECT_PTR
        elif java_compare_to(parameterType, self.OBJECT_LIST) == 0:
            return self.OBJECT_LIST
        elif java_compare_to(parameterType, self.OBJECT_LIST_WITHOUT_PICKING) == 0:
            return self.OBJECT_LIST_WITHOUT_PICKING
        elif java_compare_to(parameterType, self.BEHAVIOR) == 0:
            return self.BEHAVIOR
        elif java_compare_to(parameterType, self.NUMBER) == 0:
            return self.NUMBER
        elif java_compare_to(parameterType, self.EXPRESSION) == 0:
            return self.EXPRESSION
        elif java_compare_to(parameterType, self.CAMERA) == 0:
            return self.CAMERA
        elif java_compare_to(parameterType, self.FORCE_MULTIPLIER) == 0:
            return self.FORCE_MULTIPLIER
        elif java_compare_to(parameterType, self.STRING) == 0:
            return self.STRING
        elif java_compare_to(parameterType, self.LAYER) == 0:
            return self.LAYER
        elif java_compare_to(parameterType, self.COLOR) == 0:
            return self.COLOR
        elif java_compare_to(parameterType, self.FILE) == 0:
            return self.FILE
        elif java_compare_to(parameterType, self.JOY_AXIS) == 0:
            return self.JOY_AXIS
        elif java_compare_to(parameterType, self.STRING_WITH_SELECTOR) == 0:
            return self.STRING_WITH_SELECTOR
        elif java_compare_to(parameterType, self.SCENE_NAME) == 0:
            return self.SCENE_NAME
        elif java_compare_to(parameterType, self.OBJECT_POINT_NAME) == 0:
            return self.OBJECT_POINT_NAME
        elif java_compare_to(parameterType, self.OBJECT_ANIMATION_NAME) == 0:
            return self.OBJECT_ANIMATION_NAME
        elif java_compare_to(parameterType, self.VARIABLE) == 0:
            return self.VARIABLE
        elif java_compare_to(parameterType, self.OBJECT_VAR) == 0:
            return self.OBJECT_VAR
        elif java_compare_to(parameterType, self.GLOBAL_VAR) == 0:
            return self.GLOBAL_VAR
        elif java_compare_to(parameterType, self.SCENE_VAR) == 0:
            return self.SCENE_VAR
        elif java_compare_to(parameterType, self.RELATIONAL_OPERATOR) == 0:
            return self.RELATIONAL_OPERATOR
        else:
            raise RuntimeError()
    

    def isObject(self, parameterType: str) -> bool:
        return parameterType == self.OBJECT or parameterType == self.OBJECT_PTR or parameterType == self.OBJECT_LIST or parameterType == self.OBJECT_LIST_WITHOUT_PICKING
    

    def isBehavior(self, parameterType: str) -> bool:
        return parameterType == self.BEHAVIOR
    

    def isExpression(self, type_: str, parameterType: str) -> bool:
        if type_ == self.NUMBER:
            return parameterType == self.EXPRESSION or parameterType == self.CAMERA or parameterType == self.FORCE_MULTIPLIER
        elif type_ == "string":
            return parameterType == self.STRING or parameterType == self.LAYER or parameterType == self.COLOR or parameterType == self.FILE or parameterType == self.JOY_AXIS or parameterType == self.STRING_WITH_SELECTOR or parameterType == self.SCENE_NAME or parameterType == self.OBJECT_POINT_NAME or parameterType == self.OBJECT_ANIMATION_NAME
        elif type_ == self.VARIABLE:
            return parameterType == self.OBJECT_VAR or parameterType == self.GLOBAL_VAR or parameterType == self.SCENE_VAR
        return False


def _GDParameterFactory_instance() -> object:
    return GDParameterFactory()

lazy_static(GDParameterFactory, "instance", _GDParameterFactory_instance)

