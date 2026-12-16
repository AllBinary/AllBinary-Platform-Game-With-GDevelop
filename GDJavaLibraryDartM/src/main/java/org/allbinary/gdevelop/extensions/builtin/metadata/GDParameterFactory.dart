// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.extensions.builtin.metadata

import 'package:allbinary/allbinary_java.dart';

class GDParameterFactory {
    static final GDParameterFactory instance = GDParameterFactory();
    dynamic OBJECT;
    dynamic OBJECT_PTR;
    dynamic OBJECT_LIST;
    dynamic OBJECT_LIST_WITHOUT_PICKING;
    dynamic BEHAVIOR;
    dynamic NUMBER;
    dynamic EXPRESSION;
    dynamic CAMERA;
    dynamic FORCE_MULTIPLIER;
    dynamic STRING;
    dynamic LAYER;
    dynamic COLOR;
    dynamic FILE;
    dynamic JOY_AXIS;
    dynamic STRING_WITH_SELECTOR;
    dynamic SCENE_NAME;
    dynamic OBJECT_POINT_NAME;
    dynamic OBJECT_ANIMATION_NAME;
    dynamic VARIABLE;
    dynamic OBJECT_VAR;
    dynamic GLOBAL_VAR;
    dynamic SCENE_VAR;
    late String RELATIONAL_OPERATOR;
    late String OPERATOR;
    late String TRUE_OR_FALSE;
    late String YES_OR_NO;

    // Java field initializers run after the base constructor
    void initFieldsGDParameterFactory() {
    this.OBJECT = "anyType";
    this.OBJECT_PTR = "objectPtr";
    this.OBJECT_LIST = "objectList";
    this.OBJECT_LIST_WITHOUT_PICKING = "objectListWithoutPicking";
    this.BEHAVIOR = "behavior";
    this.NUMBER = "number";
    this.EXPRESSION = "expression";
    this.CAMERA = "camera";
    this.FORCE_MULTIPLIER = "forceMultiplier";
    this.STRING = "string";
    this.LAYER = "layer";
    this.COLOR = "color";
    this.FILE = "file";
    this.JOY_AXIS = "joyaxis";
    this.STRING_WITH_SELECTOR = "stringWithSelector";
    this.SCENE_NAME = "sceneName";
    this.OBJECT_POINT_NAME = "objectPointName";
    this.OBJECT_ANIMATION_NAME = "objectAnimationName";
    this.VARIABLE = "variable";
    this.OBJECT_VAR = "objectvar";
    this.GLOBAL_VAR = "globalvar";
    this.SCENE_VAR = "scenevar";
    this.RELATIONAL_OPERATOR = "relationalOperator";
    this.OPERATOR = "operator";
    this.TRUE_OR_FALSE = "trueorfale";
    this.YES_OR_NO = "yesorno";
    }

    GDParameterFactory() {
        this.initFieldsGDParameterFactory();
    }
    

    static GDParameterFactory getInstance() {
        return GDParameterFactory.instance;
    }
    

    String get(dynamic parameterType) {
        if (parameterType.compareTo(this.OBJECT) == 0) {
            return this.OBJECT;
        } else if (parameterType.compareTo(this.OBJECT_PTR) == 0) {
            return this.OBJECT_PTR;
        } else if (parameterType.compareTo(this.OBJECT_LIST) == 0) {
            return this.OBJECT_LIST;
        } else if (parameterType.compareTo(this.OBJECT_LIST_WITHOUT_PICKING) == 0) {
            return this.OBJECT_LIST_WITHOUT_PICKING;
        } else if (parameterType.compareTo(this.BEHAVIOR) == 0) {
            return this.BEHAVIOR;
        } else if (parameterType.compareTo(this.NUMBER) == 0) {
            return this.NUMBER;
        } else if (parameterType.compareTo(this.EXPRESSION) == 0) {
            return this.EXPRESSION;
        } else if (parameterType.compareTo(this.CAMERA) == 0) {
            return this.CAMERA;
        } else if (parameterType.compareTo(this.FORCE_MULTIPLIER) == 0) {
            return this.FORCE_MULTIPLIER;
        } else if (parameterType.compareTo(this.STRING) == 0) {
            return this.STRING;
        } else if (parameterType.compareTo(this.LAYER) == 0) {
            return this.LAYER;
        } else if (parameterType.compareTo(this.COLOR) == 0) {
            return this.COLOR;
        } else if (parameterType.compareTo(this.FILE) == 0) {
            return this.FILE;
        } else if (parameterType.compareTo(this.JOY_AXIS) == 0) {
            return this.JOY_AXIS;
        } else if (parameterType.compareTo(this.STRING_WITH_SELECTOR) == 0) {
            return this.STRING_WITH_SELECTOR;
        } else if (parameterType.compareTo(this.SCENE_NAME) == 0) {
            return this.SCENE_NAME;
        } else if (parameterType.compareTo(this.OBJECT_POINT_NAME) == 0) {
            return this.OBJECT_POINT_NAME;
        } else if (parameterType.compareTo(this.OBJECT_ANIMATION_NAME) == 0) {
            return this.OBJECT_ANIMATION_NAME;
        } else if (parameterType.compareTo(this.VARIABLE) == 0) {
            return this.VARIABLE;
        } else if (parameterType.compareTo(this.OBJECT_VAR) == 0) {
            return this.OBJECT_VAR;
        } else if (parameterType.compareTo(this.GLOBAL_VAR) == 0) {
            return this.GLOBAL_VAR;
        } else if (parameterType.compareTo(this.SCENE_VAR) == 0) {
            return this.SCENE_VAR;
        } else if (parameterType.compareTo(this.RELATIONAL_OPERATOR) == 0) {
            return this.RELATIONAL_OPERATOR;
        } else {
            throw JException('RuntimeException', '');
        }
    }
    

    bool isObject(String parameterType) {
        return parameterType == this.OBJECT || parameterType == this.OBJECT_PTR || parameterType == this.OBJECT_LIST || parameterType == this.OBJECT_LIST_WITHOUT_PICKING;
    }
    

    bool isBehavior(String parameterType) {
        return parameterType == this.BEHAVIOR;
    }
    

    bool isExpression(String type, String parameterType) {
        if (type == this.NUMBER) {
            return parameterType == this.EXPRESSION || parameterType == this.CAMERA || parameterType == this.FORCE_MULTIPLIER;
        } else if (type == "string") {
            return parameterType == this.STRING || parameterType == this.LAYER || parameterType == this.COLOR || parameterType == this.FILE || parameterType == this.JOY_AXIS || parameterType == this.STRING_WITH_SELECTOR || parameterType == this.SCENE_NAME || parameterType == this.OBJECT_POINT_NAME || parameterType == this.OBJECT_ANIMATION_NAME;
        } else if (type == this.VARIABLE) {
            return parameterType == this.OBJECT_VAR || parameterType == this.GLOBAL_VAR || parameterType == this.SCENE_VAR;
        }
        return false;
    }
}

