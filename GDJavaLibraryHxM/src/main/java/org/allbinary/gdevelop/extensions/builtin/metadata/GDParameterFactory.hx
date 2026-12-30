// Generated Code Do Not Modify
package org.allbinary.gdevelop.extensions.builtin.metadata;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDParameterFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDParameterFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDParameterFactory;
    private static function get_instance() : GDParameterFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDParameterFactory
    #else
    private static final instance : GDParameterFactory = new GDParameterFactory()
    #end
    ;
    public static function getInstance() : GDParameterFactory {
        return GDParameterFactory.instance;
    }

    public final OBJECT : String = "anyType";
    public final OBJECT_PTR : String = "objectPtr";
    public final OBJECT_LIST : String = "objectList";
    public final OBJECT_LIST_WITHOUT_PICKING : String = "objectListWithoutPicking";
    public final BEHAVIOR : String = "behavior";
    public final NUMBER : String = "number";
    public final EXPRESSION : String = "expression";
    public final CAMERA : String = "camera";
    public final FORCE_MULTIPLIER : String = "forceMultiplier";
    public final STRING : String = "string";
    public final LAYER : String = "layer";
    public final COLOR : String = "color";
    public final FILE : String = "file";
    public final JOY_AXIS : String = "joyaxis";
    public final STRING_WITH_SELECTOR : String = "stringWithSelector";
    public final SCENE_NAME : String = "sceneName";
    public final OBJECT_POINT_NAME : String = "objectPointName";
    public final OBJECT_ANIMATION_NAME : String = "objectAnimationName";
    public final VARIABLE : String = "variable";
    public final OBJECT_VAR : String = "objectvar";
    public final GLOBAL_VAR : String = "globalvar";
    public final SCENE_VAR : String = "scenevar";
    public final RELATIONAL_OPERATOR : String = "relationalOperator";
    public final OPERATOR : String = "operator";
    public final TRUE_OR_FALSE : String = "trueorfale";
    public final YES_OR_NO : String = "yesorno";
    public function get(parameterType : String) : String {
        if (Reflect.compare(parameterType, this.OBJECT) == 0) {
            return this.OBJECT;
        } else if (Reflect.compare(parameterType, this.OBJECT_PTR) == 0) {
            return this.OBJECT_PTR;
        } else if (Reflect.compare(parameterType, this.OBJECT_LIST) == 0) {
            return this.OBJECT_LIST;
        } else if (Reflect.compare(parameterType, this.OBJECT_LIST_WITHOUT_PICKING) == 0) {
            return this.OBJECT_LIST_WITHOUT_PICKING;
        } else if (Reflect.compare(parameterType, this.BEHAVIOR) == 0) {
            return this.BEHAVIOR;
        } else if (Reflect.compare(parameterType, this.NUMBER) == 0) {
            return this.NUMBER;
        } else if (Reflect.compare(parameterType, this.EXPRESSION) == 0) {
            return this.EXPRESSION;
        } else if (Reflect.compare(parameterType, this.CAMERA) == 0) {
            return this.CAMERA;
        } else if (Reflect.compare(parameterType, this.FORCE_MULTIPLIER) == 0) {
            return this.FORCE_MULTIPLIER;
        } else if (Reflect.compare(parameterType, this.STRING) == 0) {
            return this.STRING;
        } else if (Reflect.compare(parameterType, this.LAYER) == 0) {
            return this.LAYER;
        } else if (Reflect.compare(parameterType, this.COLOR) == 0) {
            return this.COLOR;
        } else if (Reflect.compare(parameterType, this.FILE) == 0) {
            return this.FILE;
        } else if (Reflect.compare(parameterType, this.JOY_AXIS) == 0) {
            return this.JOY_AXIS;
        } else if (Reflect.compare(parameterType, this.STRING_WITH_SELECTOR) == 0) {
            return this.STRING_WITH_SELECTOR;
        } else if (Reflect.compare(parameterType, this.SCENE_NAME) == 0) {
            return this.SCENE_NAME;
        } else if (Reflect.compare(parameterType, this.OBJECT_POINT_NAME) == 0) {
            return this.OBJECT_POINT_NAME;
        } else if (Reflect.compare(parameterType, this.OBJECT_ANIMATION_NAME) == 0) {
            return this.OBJECT_ANIMATION_NAME;
        } else if (Reflect.compare(parameterType, this.VARIABLE) == 0) {
            return this.VARIABLE;
        } else if (Reflect.compare(parameterType, this.OBJECT_VAR) == 0) {
            return this.OBJECT_VAR;
        } else if (Reflect.compare(parameterType, this.GLOBAL_VAR) == 0) {
            return this.GLOBAL_VAR;
        } else if (Reflect.compare(parameterType, this.SCENE_VAR) == 0) {
            return this.SCENE_VAR;
        } else if (Reflect.compare(parameterType, this.RELATIONAL_OPERATOR) == 0) {
            return this.RELATIONAL_OPERATOR;
        } else {
            throw new jre.lang.JavaException();
        }
    }

    public function isObject(parameterType : String) : Bool {
        return parameterType == this.OBJECT || parameterType == this.OBJECT_PTR || parameterType == this.OBJECT_LIST || parameterType == this.OBJECT_LIST_WITHOUT_PICKING;
    }

    public function isBehavior(parameterType : String) : Bool {
        return parameterType == this.BEHAVIOR;
    }

    public function isExpression(type : String, parameterType : String) : Bool {
        if (type == this.NUMBER) {
            return parameterType == this.EXPRESSION || parameterType == this.CAMERA || parameterType == this.FORCE_MULTIPLIER;
        } else if (type == "string") {
            return parameterType == this.STRING || parameterType == this.LAYER || parameterType == this.COLOR || parameterType == this.FILE || parameterType == this.JOY_AXIS || parameterType == this.STRING_WITH_SELECTOR || parameterType == this.SCENE_NAME || parameterType == this.OBJECT_POINT_NAME || parameterType == this.OBJECT_ANIMATION_NAME;
        } else if (type == this.VARIABLE) {
            return parameterType == this.OBJECT_VAR || parameterType == this.GLOBAL_VAR || parameterType == this.SCENE_VAR;
        }
        return false;
    }

    public function new() {
    }
}

