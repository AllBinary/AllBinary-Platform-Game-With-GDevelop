// Generated Code Do Not Modify

using System;
using System.Linq;

namespace org.allbinary.gdevelop.extensions.builtin.metadata;

public class GDParameterFactory
{
    private static readonly GDParameterFactory instance = new GDParameterFactory();
    public static GDParameterFactory getInstance()
    {
        return GDParameterFactory.instance;
    }

    public readonly string OBJECT = "anyType";
    public readonly string OBJECT_PTR = "objectPtr";
    public readonly string OBJECT_LIST = "objectList";
    public readonly string OBJECT_LIST_WITHOUT_PICKING = "objectListWithoutPicking";
    public readonly string BEHAVIOR = "behavior";
    public readonly string NUMBER = "number";
    public readonly string EXPRESSION = "expression";
    public readonly string CAMERA = "camera";
    public readonly string FORCE_MULTIPLIER = "forceMultiplier";
    public readonly string STRING = "string";
    public readonly string LAYER = "layer";
    public readonly string COLOR = "color";
    public readonly string FILE = "file";
    public readonly string JOY_AXIS = "joyaxis";
    public readonly string STRING_WITH_SELECTOR = "stringWithSelector";
    public readonly string SCENE_NAME = "sceneName";
    public readonly string OBJECT_POINT_NAME = "objectPointName";
    public readonly string OBJECT_ANIMATION_NAME = "objectAnimationName";
    public readonly string VARIABLE = "variable";
    public readonly string OBJECT_VAR = "objectvar";
    public readonly string GLOBAL_VAR = "globalvar";
    public readonly string SCENE_VAR = "scenevar";
    public readonly string RELATIONAL_OPERATOR = "relationalOperator";
    public readonly string OPERATOR = "operator";
    public readonly string TRUE_OR_FALSE = "trueorfale";
    public readonly string YES_OR_NO = "yesorno";
    public string get(string parameterType)
    {
        if (string.CompareOrdinal(parameterType, this.OBJECT) == 0) {
            return this.OBJECT;
        } else if (string.CompareOrdinal(parameterType, this.OBJECT_PTR) == 0) {
            return this.OBJECT_PTR;
        } else if (string.CompareOrdinal(parameterType, this.OBJECT_LIST) == 0) {
            return this.OBJECT_LIST;
        } else if (string.CompareOrdinal(parameterType, this.OBJECT_LIST_WITHOUT_PICKING) == 0) {
            return this.OBJECT_LIST_WITHOUT_PICKING;
        } else if (string.CompareOrdinal(parameterType, this.BEHAVIOR) == 0) {
            return this.BEHAVIOR;
        } else if (string.CompareOrdinal(parameterType, this.NUMBER) == 0) {
            return this.NUMBER;
        } else if (string.CompareOrdinal(parameterType, this.EXPRESSION) == 0) {
            return this.EXPRESSION;
        } else if (string.CompareOrdinal(parameterType, this.CAMERA) == 0) {
            return this.CAMERA;
        } else if (string.CompareOrdinal(parameterType, this.FORCE_MULTIPLIER) == 0) {
            return this.FORCE_MULTIPLIER;
        } else if (string.CompareOrdinal(parameterType, this.STRING) == 0) {
            return this.STRING;
        } else if (string.CompareOrdinal(parameterType, this.LAYER) == 0) {
            return this.LAYER;
        } else if (string.CompareOrdinal(parameterType, this.COLOR) == 0) {
            return this.COLOR;
        } else if (string.CompareOrdinal(parameterType, this.FILE) == 0) {
            return this.FILE;
        } else if (string.CompareOrdinal(parameterType, this.JOY_AXIS) == 0) {
            return this.JOY_AXIS;
        } else if (string.CompareOrdinal(parameterType, this.STRING_WITH_SELECTOR) == 0) {
            return this.STRING_WITH_SELECTOR;
        } else if (string.CompareOrdinal(parameterType, this.SCENE_NAME) == 0) {
            return this.SCENE_NAME;
        } else if (string.CompareOrdinal(parameterType, this.OBJECT_POINT_NAME) == 0) {
            return this.OBJECT_POINT_NAME;
        } else if (string.CompareOrdinal(parameterType, this.OBJECT_ANIMATION_NAME) == 0) {
            return this.OBJECT_ANIMATION_NAME;
        } else if (string.CompareOrdinal(parameterType, this.VARIABLE) == 0) {
            return this.VARIABLE;
        } else if (string.CompareOrdinal(parameterType, this.OBJECT_VAR) == 0) {
            return this.OBJECT_VAR;
        } else if (string.CompareOrdinal(parameterType, this.GLOBAL_VAR) == 0) {
            return this.GLOBAL_VAR;
        } else if (string.CompareOrdinal(parameterType, this.SCENE_VAR) == 0) {
            return this.SCENE_VAR;
        } else if (string.CompareOrdinal(parameterType, this.RELATIONAL_OPERATOR) == 0) {
            return this.RELATIONAL_OPERATOR;
        } else {
            throw new SystemException();
        }
    }

    public virtual bool isObject(string parameterType)
    {
        return parameterType == this.OBJECT || parameterType == this.OBJECT_PTR || parameterType == this.OBJECT_LIST || parameterType == this.OBJECT_LIST_WITHOUT_PICKING;
    }

    public virtual bool isBehavior(string parameterType)
    {
        return parameterType == this.BEHAVIOR;
    }

    public virtual bool isExpression(string type, string parameterType)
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

