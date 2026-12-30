// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::lang::RuntimeException::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDParameterFactory {
    pub OBJECT: String,
    pub OBJECT_PTR: String,
    pub OBJECT_LIST: String,
    pub OBJECT_LIST_WITHOUT_PICKING: String,
    pub BEHAVIOR: String,
    pub NUMBER: String,
    pub EXPRESSION: String,
    pub CAMERA: String,
    pub FORCE_MULTIPLIER: String,
    pub STRING: String,
    pub LAYER: String,
    pub COLOR: String,
    pub FILE: String,
    pub JOY_AXIS: String,
    pub STRING_WITH_SELECTOR: String,
    pub SCENE_NAME: String,
    pub OBJECT_POINT_NAME: String,
    pub OBJECT_ANIMATION_NAME: String,
    pub VARIABLE: String,
    pub OBJECT_VAR: String,
    pub GLOBAL_VAR: String,
    pub SCENE_VAR: String,
    pub RELATIONAL_OPERATOR: String,
    pub OPERATOR: String,
    pub TRUE_OR_FALSE: String,
    pub YES_OR_NO: String,
}

pub static GDParameterFactory_instance: crate::JavaStatic<Option<Rc<RefCell<GDParameterFactory>>>> = crate::JavaStatic::new(|| GDParameterFactory::new());

impl GDParameterFactory {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            OBJECT: String::new(),
            OBJECT_PTR: String::new(),
            OBJECT_LIST: String::new(),
            OBJECT_LIST_WITHOUT_PICKING: String::new(),
            BEHAVIOR: String::new(),
            NUMBER: String::new(),
            EXPRESSION: String::new(),
            CAMERA: String::new(),
            FORCE_MULTIPLIER: String::new(),
            STRING: String::new(),
            LAYER: String::new(),
            COLOR: String::new(),
            FILE: String::new(),
            JOY_AXIS: String::new(),
            STRING_WITH_SELECTOR: String::new(),
            SCENE_NAME: String::new(),
            OBJECT_POINT_NAME: String::new(),
            OBJECT_ANIMATION_NAME: String::new(),
            VARIABLE: String::new(),
            OBJECT_VAR: String::new(),
            GLOBAL_VAR: String::new(),
            SCENE_VAR: String::new(),
            RELATIONAL_OPERATOR: String::new(),
            OPERATOR: String::new(),
            TRUE_OR_FALSE: String::new(),
            YES_OR_NO: String::new(),
        };
        this.OBJECT = String::from("anyType");
        this.OBJECT_PTR = String::from("objectPtr");
        this.OBJECT_LIST = String::from("objectList");
        this.OBJECT_LIST_WITHOUT_PICKING = String::from("objectListWithoutPicking");
        this.BEHAVIOR = String::from("behavior");
        this.NUMBER = String::from("number");
        this.EXPRESSION = String::from("expression");
        this.CAMERA = String::from("camera");
        this.FORCE_MULTIPLIER = String::from("forceMultiplier");
        this.STRING = String::from("string");
        this.LAYER = String::from("layer");
        this.COLOR = String::from("color");
        this.FILE = String::from("file");
        this.JOY_AXIS = String::from("joyaxis");
        this.STRING_WITH_SELECTOR = String::from("stringWithSelector");
        this.SCENE_NAME = String::from("sceneName");
        this.OBJECT_POINT_NAME = String::from("objectPointName");
        this.OBJECT_ANIMATION_NAME = String::from("objectAnimationName");
        this.VARIABLE = String::from("variable");
        this.OBJECT_VAR = String::from("objectvar");
        this.GLOBAL_VAR = String::from("globalvar");
        this.SCENE_VAR = String::from("scenevar");
        this.RELATIONAL_OPERATOR = String::from("relationalOperator");
        this.OPERATOR = String::from("operator");
        this.TRUE_OR_FALSE = String::from("trueorfale");
        this.YES_OR_NO = String::from("yesorno");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDParameterFactory>>> {
        return GDParameterFactory_instance.with(Clone::clone).clone();
    }
    

    pub fn get(&mut self, mut parameterType: String) -> String {
        if (parameterType.cmp(&self.OBJECT.clone()) as i32) == 0 {
            return self.OBJECT.clone();
        } else if (parameterType.cmp(&self.OBJECT_PTR.clone()) as i32) == 0 {
            return self.OBJECT_PTR.clone();
        } else if (parameterType.cmp(&self.OBJECT_LIST.clone()) as i32) == 0 {
            return self.OBJECT_LIST.clone();
        } else if (parameterType.cmp(&self.OBJECT_LIST_WITHOUT_PICKING.clone()) as i32) == 0 {
            return self.OBJECT_LIST_WITHOUT_PICKING.clone();
        } else if (parameterType.cmp(&self.BEHAVIOR.clone()) as i32) == 0 {
            return self.BEHAVIOR.clone();
        } else if (parameterType.cmp(&self.NUMBER.clone()) as i32) == 0 {
            return self.NUMBER.clone();
        } else if (parameterType.cmp(&self.EXPRESSION.clone()) as i32) == 0 {
            return self.EXPRESSION.clone();
        } else if (parameterType.cmp(&self.CAMERA.clone()) as i32) == 0 {
            return self.CAMERA.clone();
        } else if (parameterType.cmp(&self.FORCE_MULTIPLIER.clone()) as i32) == 0 {
            return self.FORCE_MULTIPLIER.clone();
        } else if (parameterType.cmp(&self.STRING.clone()) as i32) == 0 {
            return self.STRING.clone();
        } else if (parameterType.cmp(&self.LAYER.clone()) as i32) == 0 {
            return self.LAYER.clone();
        } else if (parameterType.cmp(&self.COLOR.clone()) as i32) == 0 {
            return self.COLOR.clone();
        } else if (parameterType.cmp(&self.FILE.clone()) as i32) == 0 {
            return self.FILE.clone();
        } else if (parameterType.cmp(&self.JOY_AXIS.clone()) as i32) == 0 {
            return self.JOY_AXIS.clone();
        } else if (parameterType.cmp(&self.STRING_WITH_SELECTOR.clone()) as i32) == 0 {
            return self.STRING_WITH_SELECTOR.clone();
        } else if (parameterType.cmp(&self.SCENE_NAME.clone()) as i32) == 0 {
            return self.SCENE_NAME.clone();
        } else if (parameterType.cmp(&self.OBJECT_POINT_NAME.clone()) as i32) == 0 {
            return self.OBJECT_POINT_NAME.clone();
        } else if (parameterType.cmp(&self.OBJECT_ANIMATION_NAME.clone()) as i32) == 0 {
            return self.OBJECT_ANIMATION_NAME.clone();
        } else if (parameterType.cmp(&self.VARIABLE.clone()) as i32) == 0 {
            return self.VARIABLE.clone();
        } else if (parameterType.cmp(&self.OBJECT_VAR.clone()) as i32) == 0 {
            return self.OBJECT_VAR.clone();
        } else if (parameterType.cmp(&self.GLOBAL_VAR.clone()) as i32) == 0 {
            return self.GLOBAL_VAR.clone();
        } else if (parameterType.cmp(&self.SCENE_VAR.clone()) as i32) == 0 {
            return self.SCENE_VAR.clone();
        } else if (parameterType.cmp(&self.RELATIONAL_OPERATOR.clone()) as i32) == 0 {
            return self.RELATIONAL_OPERATOR.clone();
        } else {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
    }
    

    pub fn isObject(&mut self, mut parameterType: String) -> bool {
        return parameterType == self.OBJECT || parameterType == self.OBJECT_PTR || parameterType == self.OBJECT_LIST || parameterType == self.OBJECT_LIST_WITHOUT_PICKING;
    }
    

    pub fn isBehavior(&mut self, mut parameterType: String) -> bool {
        return parameterType == self.BEHAVIOR;
    }
    

    pub fn isExpression(&mut self, mut r#type: String, mut parameterType: String) -> bool {
        if r#type == self.NUMBER {
            return parameterType == self.EXPRESSION || parameterType == self.CAMERA || parameterType == self.FORCE_MULTIPLIER;
        } else if r#type == String::from("string") {
            return parameterType == self.STRING || parameterType == self.LAYER || parameterType == self.COLOR || parameterType == self.FILE || parameterType == self.JOY_AXIS || parameterType == self.STRING_WITH_SELECTOR || parameterType == self.SCENE_NAME || parameterType == self.OBJECT_POINT_NAME || parameterType == self.OBJECT_ANIMATION_NAME;
        } else if r#type == self.VARIABLE {
            return parameterType == self.OBJECT_VAR || parameterType == self.GLOBAL_VAR || parameterType == self.SCENE_VAR;
        }
        return false;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            OBJECT: String::new(),
            OBJECT_PTR: String::new(),
            OBJECT_LIST: String::new(),
            OBJECT_LIST_WITHOUT_PICKING: String::new(),
            BEHAVIOR: String::new(),
            NUMBER: String::new(),
            EXPRESSION: String::new(),
            CAMERA: String::new(),
            FORCE_MULTIPLIER: String::new(),
            STRING: String::new(),
            LAYER: String::new(),
            COLOR: String::new(),
            FILE: String::new(),
            JOY_AXIS: String::new(),
            STRING_WITH_SELECTOR: String::new(),
            SCENE_NAME: String::new(),
            OBJECT_POINT_NAME: String::new(),
            OBJECT_ANIMATION_NAME: String::new(),
            VARIABLE: String::new(),
            OBJECT_VAR: String::new(),
            GLOBAL_VAR: String::new(),
            SCENE_VAR: String::new(),
            RELATIONAL_OPERATOR: String::new(),
            OPERATOR: String::new(),
            TRUE_OR_FALSE: String::new(),
            YES_OR_NO: String::new(),
        }
    }
}

