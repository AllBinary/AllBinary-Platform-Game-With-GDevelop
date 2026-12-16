// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

class GDParameterFactory : JObjectBase
{
    string OBJECT;
    string OBJECT_PTR;
    string OBJECT_LIST;
    string OBJECT_LIST_WITHOUT_PICKING;
    string BEHAVIOR;
    string NUMBER;
    string EXPRESSION;
    string CAMERA;
    string FORCE_MULTIPLIER;
    string STRING;
    string LAYER;
    string COLOR;
    string FILE;
    string JOY_AXIS;
    string STRING_WITH_SELECTOR;
    string SCENE_NAME;
    string OBJECT_POINT_NAME;
    string OBJECT_ANIMATION_NAME;
    string VARIABLE;
    string OBJECT_VAR;
    string GLOBAL_VAR;
    string SCENE_VAR;
    string RELATIONAL_OPERATOR;
    string OPERATOR;
    string TRUE_OR_FALSE;
    string YES_OR_NO;

    // Java field initializers run after the super constructor
    void jfields_GDParameterFactory()
    {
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

    GDParameterFactory@ jinit_GDParameterFactory()
    {
        this.jfields_GDParameterFactory();
        return this;
    }
    

    string get(string parameterType)
    {
        if (String::compareTo(parameterType, this.OBJECT) == 0) {
            return this.OBJECT;
        } else if (String::compareTo(parameterType, this.OBJECT_PTR) == 0) {
            return this.OBJECT_PTR;
        } else if (String::compareTo(parameterType, this.OBJECT_LIST) == 0) {
            return this.OBJECT_LIST;
        } else if (String::compareTo(parameterType, this.OBJECT_LIST_WITHOUT_PICKING) == 0) {
            return this.OBJECT_LIST_WITHOUT_PICKING;
        } else if (String::compareTo(parameterType, this.BEHAVIOR) == 0) {
            return this.BEHAVIOR;
        } else if (String::compareTo(parameterType, this.NUMBER) == 0) {
            return this.NUMBER;
        } else if (String::compareTo(parameterType, this.EXPRESSION) == 0) {
            return this.EXPRESSION;
        } else if (String::compareTo(parameterType, this.CAMERA) == 0) {
            return this.CAMERA;
        } else if (String::compareTo(parameterType, this.FORCE_MULTIPLIER) == 0) {
            return this.FORCE_MULTIPLIER;
        } else if (String::compareTo(parameterType, this.STRING) == 0) {
            return this.STRING;
        } else if (String::compareTo(parameterType, this.LAYER) == 0) {
            return this.LAYER;
        } else if (String::compareTo(parameterType, this.COLOR) == 0) {
            return this.COLOR;
        } else if (String::compareTo(parameterType, this.FILE) == 0) {
            return this.FILE;
        } else if (String::compareTo(parameterType, this.JOY_AXIS) == 0) {
            return this.JOY_AXIS;
        } else if (String::compareTo(parameterType, this.STRING_WITH_SELECTOR) == 0) {
            return this.STRING_WITH_SELECTOR;
        } else if (String::compareTo(parameterType, this.SCENE_NAME) == 0) {
            return this.SCENE_NAME;
        } else if (String::compareTo(parameterType, this.OBJECT_POINT_NAME) == 0) {
            return this.OBJECT_POINT_NAME;
        } else if (String::compareTo(parameterType, this.OBJECT_ANIMATION_NAME) == 0) {
            return this.OBJECT_ANIMATION_NAME;
        } else if (String::compareTo(parameterType, this.VARIABLE) == 0) {
            return this.VARIABLE;
        } else if (String::compareTo(parameterType, this.OBJECT_VAR) == 0) {
            return this.OBJECT_VAR;
        } else if (String::compareTo(parameterType, this.GLOBAL_VAR) == 0) {
            return this.GLOBAL_VAR;
        } else if (String::compareTo(parameterType, this.SCENE_VAR) == 0) {
            return this.SCENE_VAR;
        } else if (String::compareTo(parameterType, this.RELATIONAL_OPERATOR) == 0) {
            return this.RELATIONAL_OPERATOR;
        } else {
            jthrow(RuntimeException().jinit_RuntimeException());
        }
        return "";
    }
    

    bool isObject(string parameterType)
    {
        return parameterType == this.OBJECT || parameterType == this.OBJECT_PTR || parameterType == this.OBJECT_LIST || parameterType == this.OBJECT_LIST_WITHOUT_PICKING;
    }
    

    bool isBehavior(string parameterType)
    {
        return parameterType == this.BEHAVIOR;
    }
    

    bool isExpression(string type, string parameterType)
    {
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

namespace GDParameterFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDParameterFactory().jinit_GDParameterFactory();
    }

    GDParameterFactory@ jcell_instance;
    GDParameterFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDParameterFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDParameterFactory@ getInstance()
    {
        return GDParameterFactory::instance;
    }
}

