// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterFactory;

import jall;

class GDParameterFactory : JObjectBase
{
    string OBJECT = "anyType";
    string OBJECT_PTR = "objectPtr";
    string OBJECT_LIST = "objectList";
    string OBJECT_LIST_WITHOUT_PICKING = "objectListWithoutPicking";
    string BEHAVIOR = "behavior";
    string NUMBER = "number";
    string EXPRESSION = "expression";
    string CAMERA = "camera";
    string FORCE_MULTIPLIER = "forceMultiplier";
    string STRING = "string";
    string LAYER = "layer";
    string COLOR = "color";
    string FILE = "file";
    string JOY_AXIS = "joyaxis";
    string STRING_WITH_SELECTOR = "stringWithSelector";
    string SCENE_NAME = "sceneName";
    string OBJECT_POINT_NAME = "objectPointName";
    string OBJECT_ANIMATION_NAME = "objectAnimationName";
    string VARIABLE = "variable";
    string OBJECT_VAR = "objectvar";
    string GLOBAL_VAR = "globalvar";
    string SCENE_VAR = "scenevar";
    string RELATIONAL_OPERATOR = "relationalOperator";
    string OPERATOR = "operator";
    string TRUE_OR_FALSE = "trueorfale";
    string YES_OR_NO = "yesorno";
    private static __gshared GDParameterFactory jcell_instance;
    private static ref GDParameterFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDParameterFactory();
}
    

    static GDParameterFactory getInstance()
    {
        return GDParameterFactory.instance;
    }
    

    string get(string parameterType)
    {
        if (jstring_compareTo(parameterType, this.OBJECT) == 0) {
            return this.OBJECT;
        } else if (jstring_compareTo(parameterType, this.OBJECT_PTR) == 0) {
            return this.OBJECT_PTR;
        } else if (jstring_compareTo(parameterType, this.OBJECT_LIST) == 0) {
            return this.OBJECT_LIST;
        } else if (jstring_compareTo(parameterType, this.OBJECT_LIST_WITHOUT_PICKING) == 0) {
            return this.OBJECT_LIST_WITHOUT_PICKING;
        } else if (jstring_compareTo(parameterType, this.BEHAVIOR) == 0) {
            return this.BEHAVIOR;
        } else if (jstring_compareTo(parameterType, this.NUMBER) == 0) {
            return this.NUMBER;
        } else if (jstring_compareTo(parameterType, this.EXPRESSION) == 0) {
            return this.EXPRESSION;
        } else if (jstring_compareTo(parameterType, this.CAMERA) == 0) {
            return this.CAMERA;
        } else if (jstring_compareTo(parameterType, this.FORCE_MULTIPLIER) == 0) {
            return this.FORCE_MULTIPLIER;
        } else if (jstring_compareTo(parameterType, this.STRING) == 0) {
            return this.STRING;
        } else if (jstring_compareTo(parameterType, this.LAYER) == 0) {
            return this.LAYER;
        } else if (jstring_compareTo(parameterType, this.COLOR) == 0) {
            return this.COLOR;
        } else if (jstring_compareTo(parameterType, this.FILE) == 0) {
            return this.FILE;
        } else if (jstring_compareTo(parameterType, this.JOY_AXIS) == 0) {
            return this.JOY_AXIS;
        } else if (jstring_compareTo(parameterType, this.STRING_WITH_SELECTOR) == 0) {
            return this.STRING_WITH_SELECTOR;
        } else if (jstring_compareTo(parameterType, this.SCENE_NAME) == 0) {
            return this.SCENE_NAME;
        } else if (jstring_compareTo(parameterType, this.OBJECT_POINT_NAME) == 0) {
            return this.OBJECT_POINT_NAME;
        } else if (jstring_compareTo(parameterType, this.OBJECT_ANIMATION_NAME) == 0) {
            return this.OBJECT_ANIMATION_NAME;
        } else if (jstring_compareTo(parameterType, this.VARIABLE) == 0) {
            return this.VARIABLE;
        } else if (jstring_compareTo(parameterType, this.OBJECT_VAR) == 0) {
            return this.OBJECT_VAR;
        } else if (jstring_compareTo(parameterType, this.GLOBAL_VAR) == 0) {
            return this.GLOBAL_VAR;
        } else if (jstring_compareTo(parameterType, this.SCENE_VAR) == 0) {
            return this.SCENE_VAR;
        } else if (jstring_compareTo(parameterType, this.RELATIONAL_OPERATOR) == 0) {
            return this.RELATIONAL_OPERATOR;
        } else {
            throw jthrowable(new JRuntimeException());
        }
        return null;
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

