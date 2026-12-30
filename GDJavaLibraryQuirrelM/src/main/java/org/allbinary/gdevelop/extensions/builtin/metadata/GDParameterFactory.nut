// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

::GDParameterFactory <- class(::JObject) {
    static jclassname = "GDParameterFactory";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.metadata";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDParameterFactory"];
    OBJECT = null;
    OBJECT_PTR = null;
    OBJECT_LIST = null;
    OBJECT_LIST_WITHOUT_PICKING = null;
    BEHAVIOR = null;
    NUMBER = null;
    EXPRESSION = null;
    CAMERA = null;
    FORCE_MULTIPLIER = null;
    STRING = null;
    LAYER = null;
    COLOR = null;
    FILE = null;
    JOY_AXIS = null;
    STRING_WITH_SELECTOR = null;
    SCENE_NAME = null;
    OBJECT_POINT_NAME = null;
    OBJECT_ANIMATION_NAME = null;
    VARIABLE = null;
    OBJECT_VAR = null;
    GLOBAL_VAR = null;
    SCENE_VAR = null;
    RELATIONAL_OPERATOR = null;
    OPERATOR = null;
    TRUE_OR_FALSE = null;
    YES_OR_NO = null;

    function initFields_GDParameterFactory() {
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

    function jinit_GDParameterFactory_0() {
        if (::GDParameterFactory.jclinitstate[0] != 3) ::jclinit(::GDParameterFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDParameterFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDParameterFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDParameterFactory);
            if (!("GDParameterFactory.instance" in ::jstatic)) {
                ::jstatic["GDParameterFactory.instance"] <- null;
                ::jstatic["GDParameterFactory.instance"] <- ::GDParameterFactory().jinit_GDParameterFactory_0();
            }
        }
        return ::jstatic["GDParameterFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDParameterFactory.jclinitstate[0] != 3) ::jclinit(::GDParameterFactory);
        ::jstatic["GDParameterFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDParameterFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDParameterFactory.staticGet_instance();
    }
    

    function get_1(parameterType) {
        if ((::jcall(parameterType, "compareTo_1", this.OBJECT) == 0)) {
            return this.OBJECT;
        } else if ((::jcall(parameterType, "compareTo_1", this.OBJECT_PTR) == 0)) {
            return this.OBJECT_PTR;
        } else if ((::jcall(parameterType, "compareTo_1", this.OBJECT_LIST) == 0)) {
            return this.OBJECT_LIST;
        } else if ((::jcall(parameterType, "compareTo_1", this.OBJECT_LIST_WITHOUT_PICKING) == 0)) {
            return this.OBJECT_LIST_WITHOUT_PICKING;
        } else if ((::jcall(parameterType, "compareTo_1", this.BEHAVIOR) == 0)) {
            return this.BEHAVIOR;
        } else if ((::jcall(parameterType, "compareTo_1", this.NUMBER) == 0)) {
            return this.NUMBER;
        } else if ((::jcall(parameterType, "compareTo_1", this.EXPRESSION) == 0)) {
            return this.EXPRESSION;
        } else if ((::jcall(parameterType, "compareTo_1", this.CAMERA) == 0)) {
            return this.CAMERA;
        } else if ((::jcall(parameterType, "compareTo_1", this.FORCE_MULTIPLIER) == 0)) {
            return this.FORCE_MULTIPLIER;
        } else if ((::jcall(parameterType, "compareTo_1", this.STRING) == 0)) {
            return this.STRING;
        } else if ((::jcall(parameterType, "compareTo_1", this.LAYER) == 0)) {
            return this.LAYER;
        } else if ((::jcall(parameterType, "compareTo_1", this.COLOR) == 0)) {
            return this.COLOR;
        } else if ((::jcall(parameterType, "compareTo_1", this.FILE) == 0)) {
            return this.FILE;
        } else if ((::jcall(parameterType, "compareTo_1", this.JOY_AXIS) == 0)) {
            return this.JOY_AXIS;
        } else if ((::jcall(parameterType, "compareTo_1", this.STRING_WITH_SELECTOR) == 0)) {
            return this.STRING_WITH_SELECTOR;
        } else if ((::jcall(parameterType, "compareTo_1", this.SCENE_NAME) == 0)) {
            return this.SCENE_NAME;
        } else if ((::jcall(parameterType, "compareTo_1", this.OBJECT_POINT_NAME) == 0)) {
            return this.OBJECT_POINT_NAME;
        } else if ((::jcall(parameterType, "compareTo_1", this.OBJECT_ANIMATION_NAME) == 0)) {
            return this.OBJECT_ANIMATION_NAME;
        } else if ((::jcall(parameterType, "compareTo_1", this.VARIABLE) == 0)) {
            return this.VARIABLE;
        } else if ((::jcall(parameterType, "compareTo_1", this.OBJECT_VAR) == 0)) {
            return this.OBJECT_VAR;
        } else if ((::jcall(parameterType, "compareTo_1", this.GLOBAL_VAR) == 0)) {
            return this.GLOBAL_VAR;
        } else if ((::jcall(parameterType, "compareTo_1", this.SCENE_VAR) == 0)) {
            return this.SCENE_VAR;
        } else if ((::jcall(parameterType, "compareTo_1", this.RELATIONAL_OPERATOR) == 0)) {
            return this.RELATIONAL_OPERATOR;
        } else {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
    }
    

    function isObject_1(parameterType) {
        return ((((parameterType == this.OBJECT) || (parameterType == this.OBJECT_PTR)) || (parameterType == this.OBJECT_LIST)) || (parameterType == this.OBJECT_LIST_WITHOUT_PICKING));
    }
    

    function isBehavior_1(parameterType) {
        return (parameterType == this.BEHAVIOR);
    }
    

    function isExpression_2(type_, parameterType) {
        if ((type_ == this.NUMBER)) {
            return (((parameterType == this.EXPRESSION) || (parameterType == this.CAMERA)) || (parameterType == this.FORCE_MULTIPLIER));
        } else if ((type_ == "string")) {
            return (((((((((parameterType == this.STRING) || (parameterType == this.LAYER)) || (parameterType == this.COLOR)) || (parameterType == this.FILE)) || (parameterType == this.JOY_AXIS)) || (parameterType == this.STRING_WITH_SELECTOR)) || (parameterType == this.SCENE_NAME)) || (parameterType == this.OBJECT_POINT_NAME)) || (parameterType == this.OBJECT_ANIMATION_NAME));
        } else if ((type_ == this.VARIABLE)) {
            return (((parameterType == this.OBJECT_VAR) || (parameterType == this.GLOBAL_VAR)) || (parameterType == this.SCENE_VAR));
        }
        return false;
    }
}


