// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

@global export class GDParameterFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDParameterFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDParameterFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDParameterFactory.jclinitDone = true;
        GDParameterFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDParameterFactory | null = null;
    static get instance(): GDParameterFactory | null {
        GDParameterFactory.jclinit();
        return GDParameterFactory.jv_instance;
    }
    static set instance(value: GDParameterFactory | null) {
        GDParameterFactory.jclinit();
        GDParameterFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDParameterFactory.jv_instance = new GDParameterFactory().jinit_GDParameterFactory_0();
    }
    OBJECT: string | null = null;
    OBJECT_PTR: string | null = null;
    OBJECT_LIST: string | null = null;
    OBJECT_LIST_WITHOUT_PICKING: string | null = null;
    BEHAVIOR: string | null = null;
    NUMBER: string | null = null;
    EXPRESSION: string | null = null;
    CAMERA: string | null = null;
    FORCE_MULTIPLIER: string | null = null;
    STRING: string | null = null;
    LAYER: string | null = null;
    COLOR: string | null = null;
    FILE: string | null = null;
    JOY_AXIS: string | null = null;
    STRING_WITH_SELECTOR: string | null = null;
    SCENE_NAME: string | null = null;
    OBJECT_POINT_NAME: string | null = null;
    OBJECT_ANIMATION_NAME: string | null = null;
    VARIABLE: string | null = null;
    OBJECT_VAR: string | null = null;
    GLOBAL_VAR: string | null = null;
    SCENE_VAR: string | null = null;
    RELATIONAL_OPERATOR: string | null = null;
    OPERATOR: string | null = null;
    TRUE_OR_FALSE: string | null = null;
    YES_OR_NO: string | null = null;

    jfields_GDParameterFactory(): void {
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

    jinit_GDParameterFactory_0(): GDParameterFactory {
        super.jinit_JObject_0();
        this.jfields_GDParameterFactory();
        return this;
    }
    

    static getInstance(): GDParameterFactory | null {
        return GDParameterFactory.instance;
    }
    

    get(parameterType: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        if (JString.compareTo1(parameterType, this.OBJECT) == 0) { if (JThrowable.pending !== null) return null;
            return this.OBJECT;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.OBJECT_PTR) == 0) { if (JThrowable.pending !== null) return null;
            return this.OBJECT_PTR;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.OBJECT_LIST) == 0) { if (JThrowable.pending !== null) return null;
            return this.OBJECT_LIST;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.OBJECT_LIST_WITHOUT_PICKING) == 0) { if (JThrowable.pending !== null) return null;
            return this.OBJECT_LIST_WITHOUT_PICKING;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.BEHAVIOR) == 0) { if (JThrowable.pending !== null) return null;
            return this.BEHAVIOR;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.NUMBER) == 0) { if (JThrowable.pending !== null) return null;
            return this.NUMBER;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.EXPRESSION) == 0) { if (JThrowable.pending !== null) return null;
            return this.EXPRESSION;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.CAMERA) == 0) { if (JThrowable.pending !== null) return null;
            return this.CAMERA;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.FORCE_MULTIPLIER) == 0) { if (JThrowable.pending !== null) return null;
            return this.FORCE_MULTIPLIER;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.STRING) == 0) { if (JThrowable.pending !== null) return null;
            return this.STRING;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.LAYER) == 0) { if (JThrowable.pending !== null) return null;
            return this.LAYER;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.COLOR) == 0) { if (JThrowable.pending !== null) return null;
            return this.COLOR;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.FILE) == 0) { if (JThrowable.pending !== null) return null;
            return this.FILE;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.JOY_AXIS) == 0) { if (JThrowable.pending !== null) return null;
            return this.JOY_AXIS;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.STRING_WITH_SELECTOR) == 0) { if (JThrowable.pending !== null) return null;
            return this.STRING_WITH_SELECTOR;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.SCENE_NAME) == 0) { if (JThrowable.pending !== null) return null;
            return this.SCENE_NAME;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.OBJECT_POINT_NAME) == 0) { if (JThrowable.pending !== null) return null;
            return this.OBJECT_POINT_NAME;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.OBJECT_ANIMATION_NAME) == 0) { if (JThrowable.pending !== null) return null;
            return this.OBJECT_ANIMATION_NAME;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.VARIABLE) == 0) { if (JThrowable.pending !== null) return null;
            return this.VARIABLE;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.OBJECT_VAR) == 0) { if (JThrowable.pending !== null) return null;
            return this.OBJECT_VAR;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.GLOBAL_VAR) == 0) { if (JThrowable.pending !== null) return null;
            return this.GLOBAL_VAR;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.SCENE_VAR) == 0) { if (JThrowable.pending !== null) return null;
            return this.SCENE_VAR;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(parameterType, this.RELATIONAL_OPERATOR) == 0) { if (JThrowable.pending !== null) return null;
            return this.RELATIONAL_OPERATOR;
        } else { if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return null; }
        } } } } } } } } } } } } } } } } } } } } } } } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    isObject(parameterType: string | null): bool {
        return parameterType == this.OBJECT || parameterType == this.OBJECT_PTR || parameterType == this.OBJECT_LIST || parameterType == this.OBJECT_LIST_WITHOUT_PICKING;
    }
    

    isBehavior(parameterType: string | null): bool {
        return parameterType == this.BEHAVIOR;
    }
    

    isExpression(type: string | null, parameterType: string | null): bool {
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

