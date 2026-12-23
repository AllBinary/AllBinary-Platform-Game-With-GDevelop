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

    public readonly string OBJECT = "object";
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
            throw new SystemException();
        }
    }

    public virtual bool isObject(string parameterType)
    {
        return (object) parameterType == (object) this.OBJECT || (object) parameterType == (object) this.OBJECT_PTR || (object) parameterType == (object) this.OBJECT_LIST || (object) parameterType == (object) this.OBJECT_LIST_WITHOUT_PICKING;
    }

    public virtual bool isBehavior(string parameterType)
    {
        return (object) parameterType == (object) this.BEHAVIOR;
    }

    public virtual bool isExpression(string type, string parameterType)
    {
        if ((object) type == (object) this.NUMBER) {
            return (object) parameterType == (object) this.EXPRESSION || (object) parameterType == (object) this.CAMERA || (object) parameterType == (object) this.FORCE_MULTIPLIER;
        } else if ((object) type == (object) "string") {
            return (object) parameterType == (object) this.STRING || (object) parameterType == (object) this.LAYER || (object) parameterType == (object) this.COLOR || (object) parameterType == (object) this.FILE || (object) parameterType == (object) this.JOY_AXIS || (object) parameterType == (object) this.STRING_WITH_SELECTOR || (object) parameterType == (object) this.SCENE_NAME || (object) parameterType == (object) this.OBJECT_POINT_NAME || (object) parameterType == (object) this.OBJECT_ANIMATION_NAME;
        } else if ((object) type == (object) this.VARIABLE) {
            return (object) parameterType == (object) this.OBJECT_VAR || (object) parameterType == (object) this.GLOBAL_VAR || (object) parameterType == (object) this.SCENE_VAR;
        }
        return false;
    }

}

