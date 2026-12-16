// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h"


static GDParameterFactory* GDParameterFactory_instance;






void GDParameterFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDParameterFactory_instance = GDParameterFactory_new();
}

void GDParameterFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDParameterFactory", nullptr);
    java_register_method("GDParameterFactory", "<new>", (void*) GDParameterFactory_new);
    java_register_method("GDParameterFactory", "get", (void*) GDParameterFactory_get);
    java_register_method("GDParameterFactory", "get(String|)", (void*) GDParameterFactory_get);
    java_register_method("GDParameterFactory", "get@2", (void*) GDParameterFactory_get);
    java_register_method("GDParameterFactory", "isObject", (void*) GDParameterFactory_isObject);
    java_register_method("GDParameterFactory", "isObject(String|)", (void*) GDParameterFactory_isObject);
    java_register_method("GDParameterFactory", "isObject@2", (void*) GDParameterFactory_isObject);
    java_register_method("GDParameterFactory", "isBehavior", (void*) GDParameterFactory_isBehavior);
    java_register_method("GDParameterFactory", "isBehavior(String|)", (void*) GDParameterFactory_isBehavior);
    java_register_method("GDParameterFactory", "isBehavior@2", (void*) GDParameterFactory_isBehavior);
    java_register_method("GDParameterFactory", "isExpression", (void*) GDParameterFactory_isExpression);
    java_register_method("GDParameterFactory", "isExpression(String|String|)", (void*) GDParameterFactory_isExpression);
    java_register_method("GDParameterFactory", "isExpression@3", (void*) GDParameterFactory_isExpression);
}

static void GDParameterFactory_initFields(GDParameterFactory* this) {
    this->OBJECT = "anyType";
    this->OBJECT_PTR = "objectPtr";
    this->OBJECT_LIST = "objectList";
    this->OBJECT_LIST_WITHOUT_PICKING = "objectListWithoutPicking";
    this->BEHAVIOR = "behavior";
    this->NUMBER = "number";
    this->EXPRESSION = "expression";
    this->CAMERA = "camera";
    this->FORCE_MULTIPLIER = "forceMultiplier";
    this->STRING = "string";
    this->LAYER = "layer";
    this->COLOR = "color";
    this->FILE = "file";
    this->JOY_AXIS = "joyaxis";
    this->STRING_WITH_SELECTOR = "stringWithSelector";
    this->SCENE_NAME = "sceneName";
    this->OBJECT_POINT_NAME = "objectPointName";
    this->OBJECT_ANIMATION_NAME = "objectAnimationName";
    this->VARIABLE = "variable";
    this->OBJECT_VAR = "objectvar";
    this->GLOBAL_VAR = "globalvar";
    this->SCENE_VAR = "scenevar";
    this->RELATIONAL_OPERATOR = "relationalOperator";
    this->OPERATOR = "operator";
    this->TRUE_OR_FALSE = "trueorfale";
    this->YES_OR_NO = "yesorno";
}

void GDParameterFactory_init(GDParameterFactory* this) {
    GDParameterFactory_register();
    GDParameterFactory_staticInit();
    GDParameterFactory_initFields(this);
}

GDParameterFactory* GDParameterFactory_new(void) {
    GDParameterFactory* this = java_object_alloc(sizeof(GDParameterFactory), "GDParameterFactory");
    GDParameterFactory_init(this);
    return this;
}


GDParameterFactory* GDParameterFactory_getInstance(void) {
    GDParameterFactory_staticInit();
        return (GDParameterFactory_staticInit(), GDParameterFactory_instance);
}


const char* GDParameterFactory_get(GDParameterFactory* this, const char* parameterType) {
        if (strcmp(parameterType, this->OBJECT) == 0) {
            return this->OBJECT;
        } else if (strcmp(parameterType, this->OBJECT_PTR) == 0) {
            return this->OBJECT_PTR;
        } else if (strcmp(parameterType, this->OBJECT_LIST) == 0) {
            return this->OBJECT_LIST;
        } else if (strcmp(parameterType, this->OBJECT_LIST_WITHOUT_PICKING) == 0) {
            return this->OBJECT_LIST_WITHOUT_PICKING;
        } else if (strcmp(parameterType, this->BEHAVIOR) == 0) {
            return this->BEHAVIOR;
        } else if (strcmp(parameterType, this->NUMBER) == 0) {
            return this->NUMBER;
        } else if (strcmp(parameterType, this->EXPRESSION) == 0) {
            return this->EXPRESSION;
        } else if (strcmp(parameterType, this->CAMERA) == 0) {
            return this->CAMERA;
        } else if (strcmp(parameterType, this->FORCE_MULTIPLIER) == 0) {
            return this->FORCE_MULTIPLIER;
        } else if (strcmp(parameterType, this->STRING) == 0) {
            return this->STRING;
        } else if (strcmp(parameterType, this->LAYER) == 0) {
            return this->LAYER;
        } else if (strcmp(parameterType, this->COLOR) == 0) {
            return this->COLOR;
        } else if (strcmp(parameterType, this->FILE) == 0) {
            return this->FILE;
        } else if (strcmp(parameterType, this->JOY_AXIS) == 0) {
            return this->JOY_AXIS;
        } else if (strcmp(parameterType, this->STRING_WITH_SELECTOR) == 0) {
            return this->STRING_WITH_SELECTOR;
        } else if (strcmp(parameterType, this->SCENE_NAME) == 0) {
            return this->SCENE_NAME;
        } else if (strcmp(parameterType, this->OBJECT_POINT_NAME) == 0) {
            return this->OBJECT_POINT_NAME;
        } else if (strcmp(parameterType, this->OBJECT_ANIMATION_NAME) == 0) {
            return this->OBJECT_ANIMATION_NAME;
        } else if (strcmp(parameterType, this->VARIABLE) == 0) {
            return this->VARIABLE;
        } else if (strcmp(parameterType, this->OBJECT_VAR) == 0) {
            return this->OBJECT_VAR;
        } else if (strcmp(parameterType, this->GLOBAL_VAR) == 0) {
            return this->GLOBAL_VAR;
        } else if (strcmp(parameterType, this->SCENE_VAR) == 0) {
            return this->SCENE_VAR;
        } else if (strcmp(parameterType, this->RELATIONAL_OPERATOR) == 0) {
            return this->RELATIONAL_OPERATOR;
        } else {
            java_throw(java_exception_new("RuntimeException", ""));
        }
}


bool GDParameterFactory_isObject(GDParameterFactory* this, const char* parameterType) {
        return parameterType == this->OBJECT || parameterType == this->OBJECT_PTR || parameterType == this->OBJECT_LIST || parameterType == this->OBJECT_LIST_WITHOUT_PICKING;
}


bool GDParameterFactory_isBehavior(GDParameterFactory* this, const char* parameterType) {
        return parameterType == this->BEHAVIOR;
}


bool GDParameterFactory_isExpression(GDParameterFactory* this, const char* type, const char* parameterType) {
        if (type == this->NUMBER) {
            return parameterType == this->EXPRESSION || parameterType == this->CAMERA || parameterType == this->FORCE_MULTIPLIER;
        } else if (type == "string") {
            return parameterType == this->STRING || parameterType == this->LAYER || parameterType == this->COLOR || parameterType == this->FILE || parameterType == this->JOY_AXIS || parameterType == this->STRING_WITH_SELECTOR || parameterType == this->SCENE_NAME || parameterType == this->OBJECT_POINT_NAME || parameterType == this->OBJECT_ANIMATION_NAME;
        } else if (type == this->VARIABLE) {
            return parameterType == this->OBJECT_VAR || parameterType == this->GLOBAL_VAR || parameterType == this->SCENE_VAR;
        }
        return false;
}

