// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
// Generated Code Do Not Modify
// package org.allbinary.game.layout
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use crate::Date;
use super::*;
// use crate::java::util::Date::Date;
use crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobals;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::canvas::GameGlobalsFactory::GameGlobalsFactory;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDUtil {
    pub commonSeps: Option<Rc<RefCell<CommonSeps>>>,
    pub smallIntegerSingletonFactory: Option<Rc<RefCell<SmallIntegerSingletonFactory>>>,
    pub randomFactory: Option<Rc<RefCell<MyRandomFactory>>>,
    pub gameGlobalsFactory: Option<Rc<RefCell<GameGlobalsFactory>>>,
    pub gameTickDisplayInfoSingleton: Option<Rc<RefCell<GameTickDisplayInfoSingleton>>>,
    pub globalsGameTickTimeDelayHelper: Option<Rc<RefCell<GameTickTimeDelayHelper>>>,
    pub adaptResolution: bool,
    pub resizeMode: String,
    pub resolutionWidth: i32,
    pub resolutionHeight: i32,
    pub currentSceneName: String,
    pub fStringMaker: Option<Rc<RefCell<StringMaker>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDUtil
impl crate::java::lang::JavaCycles::JavaTrace for GDUtil {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.commonSeps, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.smallIntegerSingletonFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.randomFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.gameGlobalsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.gameTickDisplayInfoSingleton, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.globalsGameTickTimeDelayHelper, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.fStringMaker, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.commonSeps);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.smallIntegerSingletonFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.randomFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.gameGlobalsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.gameTickDisplayInfoSingleton);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.globalsGameTickTimeDelayHelper);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.fStringMaker);
    }
}

pub static GDUtil_instance: crate::JavaStatic<Option<Rc<RefCell<GDUtil>>>> = crate::JavaStatic::new(|| GDUtil::new());

impl GDUtil {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            commonSeps: None,
            smallIntegerSingletonFactory: None,
            randomFactory: None,
            gameGlobalsFactory: None,
            gameTickDisplayInfoSingleton: None,
            globalsGameTickTimeDelayHelper: None,
            adaptResolution: false,
            resizeMode: String::new(),
            resolutionWidth: 0,
            resolutionHeight: 0,
            currentSceneName: String::new(),
            fStringMaker: None,
        };
        this.commonSeps = CommonSeps::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.randomFactory = MyRandomFactory::getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.globalsGameTickTimeDelayHelper = GameTickTimeDelayHelper::new({ let java_argument = (std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as i64); java_argument });
        this.resizeMode = String::from("");
        this.currentSceneName = String::from("");
        this.fStringMaker = StringMaker::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDUtil>>> {
        return GDUtil_instance.with(Clone::clone).clone();
    }
    

    pub fn TimeDelta(&mut self) -> f64 {
        return ((({ let java_field = jcall!(self.globalsGameTickTimeDelayHelper).timeDelta.clone(); java_field })) as f64) * 0.001;
    }
    

    pub fn setAdaptResolution(&mut self, mut enabled: bool, mut projectWidth: i32, mut projectHeight: i32) {
        if enabled && self.resolutionWidth == 0 {
            self.setResolution(projectWidth.clone(), projectHeight.clone());
        }
        self.adaptResolution = enabled.clone();
    }
    

    pub fn setResizeMode(&mut self, mut mode: String) {
        self.resizeMode = mode.clone();
    }
    

    pub fn mouseInsideCanvas(&mut self) -> bool {
        let mut x: i32 = self.MouseX();
        let mut y: i32 = self.MouseY();
        return ({ let java_value = x >= 0 && y >= 0 && x < self.ScreenWidth(); java_value }) && y < jcall!(self.gameTickDisplayInfoSingleton).getLastHeight();
    }
    

    pub fn setResolution(&mut self, mut width: i32, mut height: i32) {
        if width > 0 && height > 0 {
            self.resolutionWidth = width.clone();
            self.resolutionHeight = height.clone();
        }
    }
    

    pub fn resetResolution(&mut self) {
        self.adaptResolution = false;
        self.resizeMode = String::from("");
        self.resolutionWidth = 0;
        self.resolutionHeight = 0;
    }
    

    pub fn ScreenWidth(&mut self) -> i32 {
        return jcall!(self.gameTickDisplayInfoSingleton).getLastWidth();
    }
    

    pub fn setCurrentSceneName(&mut self, mut name: String) {
        self.currentSceneName = name.clone();
    }
    

    pub fn CurrentSceneName(&mut self) -> String {
        return self.currentSceneName.clone();
    }
    

    pub fn SceneWindowWidth(&mut self) -> i32 {
        let mut physical: i32 = jcall!(self.gameTickDisplayInfoSingleton).getLastWidth();
        let mut other: i32 = jcall!(self.gameTickDisplayInfoSingleton).getLastHeight();
        if self.adaptResolution && self.resolutionHeight > 0 && physical > 0 && other > 0 && ((String::from("adaptWidth") == self.resizeMode.clone()) || ((String::from("scaleOuter") == self.resizeMode.clone()) && ((physical) as i64) * ((self.resolutionHeight) as i64) > ((other) as i64) * ((self.resolutionWidth) as i64))) {
            return (((((self.resolutionHeight) as i64) * ((physical) as i64) / ((other) as i64))) as i32);
        }
        return (if self.resolutionWidth > 0 { self.resolutionWidth.clone() } else { physical.clone() });
    }
    

    pub fn getWindowHeightScale(&mut self, mut designHeight: i32) -> f32 {
        let mut height: i32 = jcall!(self.gameTickDisplayInfoSingleton).getLastHeight();
        return (if height > 0 { (((height) as f32)) / ((designHeight) as f32) } else { 1.0_f32 });
    }
    

    pub fn SceneWindowHeight(&mut self) -> i32 {
        let mut physical: i32 = jcall!(self.gameTickDisplayInfoSingleton).getLastHeight();
        let mut other: i32 = jcall!(self.gameTickDisplayInfoSingleton).getLastWidth();
        if self.adaptResolution && self.resolutionWidth > 0 && physical > 0 && other > 0 && ((String::from("adaptHeight") == self.resizeMode.clone()) || ((String::from("scaleOuter") == self.resizeMode.clone()) && ((physical) as i64) * ((self.resolutionWidth) as i64) > ((other) as i64) * ((self.resolutionHeight) as i64))) {
            return (((((self.resolutionWidth) as i64) * ((physical) as i64) / ((other) as i64))) as i32);
        }
        return (if self.resolutionHeight > 0 { self.resolutionHeight.clone() } else { physical.clone() });
    }
    

    pub fn createTint(&mut self, mut argb: i32) -> Option<Rc<RefCell<BasicColor>>> {
        return jcall!(BasicColorFactory::getInstance()).createInstanceA(argb & 0xff000000_u32 as i32, argb & 0xffffff);
    }
    

    pub fn RandomInRange(&mut self, mut a: i32, mut b: i32) -> i32 {
        return ({ let java_value = ((a) as i32).min((b) as i32); java_value }) + { let java_arguments = ((b - a).abs(),); self.Random(java_arguments.0) };
    }
    

    pub fn CameraBorderLeft(&mut self) -> i32 {
        return ({ let java_value = self.CameraX2(String::from(""), 0); java_value }) - self.SceneWindowWidth() / 2;
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraBorderLeft1(&mut self, mut layer: String) -> i32 {
        return self.CameraBorderLeft2(layer.clone(), 0);
    }
    

    pub fn CameraBorderTop1(&mut self, mut layer: String) -> i32 {
        return self.CameraBorderTop2(layer.clone(), 0);
    }
    

    pub fn CameraBorderBottom1(&mut self, mut layer: String) -> i32 {
        return self.CameraBorderBottom2(layer.clone(), 0);
    }
    

    pub fn CameraZoom(&mut self, mut layer: String, mut camera: i32) -> f64 {
        return (if GDSceneGlobals::hasCurrent() { jcall!(({ let java_field = jcall!(GDSceneGlobals::current()).as_GDSceneGlobals_mut().instructions.clone(); java_field })).cameraZoom(layer.clone()) } else { 1.0 });
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraBorderLeft2(&mut self, mut layer: String, mut camera: i32) -> i32 {
        return ({ let java_value = self.CameraX2(layer.clone(), camera.clone()); java_value }) - self.SceneWindowWidth() / 2;
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraBorderTop2(&mut self, mut layer: String, mut camera: i32) -> i32 {
        return ({ let java_value = self.CameraY(layer.clone(), camera.clone()); java_value }) - self.SceneWindowHeight() / 2;
    }
    

    pub fn CameraBorderRight2(&mut self, mut layer: String, mut camera: i32) -> i32 {
        return ({ let java_value = self.CameraBorderLeft2(layer.clone(), camera.clone()); java_value }) + self.SceneWindowWidth();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraBorderBottom2(&mut self, mut layer: String, mut camera: i32) -> i32 {
        return ({ let java_value = self.CameraBorderTop2(layer.clone(), camera.clone()); java_value }) + self.SceneWindowHeight();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraBorderTop(&mut self) -> i32 {
        return ({ let java_value = self.CameraY(String::from(""), 0); java_value }) - self.SceneWindowHeight() / 2;
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraBorderRight(&mut self) -> i32 {
        return ({ let java_value = self.CameraBorderLeft(); java_value }) + self.SceneWindowWidth();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraBorderRight1(&mut self, mut layer: String) -> i32 {
        let mut width: i32 = self.SceneWindowWidth();
        return self.CameraX2(layer.clone(), 0) - width / 2 + width;
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraBorderBottom(&mut self) -> i32 {
        return ({ let java_value = self.CameraBorderTop(); java_value }) + self.SceneWindowHeight();
    }
    

    pub fn CursorX(&mut self) -> i32 {
        return ({ let java_value = self.MouseX(); java_value }) + self.CameraBorderLeft();
    }
    

    pub fn CursorY(&mut self) -> i32 {
        return ({ let java_value = self.MouseY(); java_value }) + self.CameraBorderTop();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CursorX2(&mut self, mut layer: String, mut camera: i32) -> i32 {
        return ({ let java_value = self.MouseX(); java_value }) + self.CameraBorderLeft2(layer.clone(), camera.clone());
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CursorY2(&mut self, mut layer: String, mut camera: i32) -> i32 {
        return ({ let java_value = self.MouseY(); java_value }) + self.CameraBorderTop2(layer.clone(), camera.clone());
    }
    

    pub fn Random(&mut self, mut range: i32) -> i32 {
        return jcall!(self.randomFactory).getAbsoluteNextInt(range + 1);
    }
    

    pub fn DistanceBetweenPositions(&mut self, mut x: f64, mut y: f64, mut otherX: f64, mut otherY: f64) -> f64 {
        let mut dx: f64 = otherX - x;
        let mut dy: f64 = otherY - y;
        return ((dx * dx + dy * dy) as f64).sqrt();
    }
    

    pub fn lerp(&mut self, mut start: i32, mut end: i32, mut fraction: f64) -> i32 {
        return ((((((start) as f64) + (((end) as f64) - ((start) as f64)) * fraction) as f64).round() as i64) as i32);
    }
    

    pub fn RandomWithStep(&mut self, mut min: f64, mut max: f64, mut step: f64) -> f64 {
        if max <= min || step <= 0.0 {
            return min.clone();
        }
        let mut intervals: f64 = (max - min) / step;
        let mut choices: f64 = ((intervals + { let x = ((intervals.clone()) as f64).abs(); if !x.is_finite() { x } else if x == f64::MAX { x - f64::from_bits(x.to_bits()-1) } else { f64::from_bits(x.to_bits()+1) - x } }) as f64).floor() + 1.0;
        return ((max) as f64).min((min + ((crate::java::lang::Number::java_random() * choices) as f64).floor() * step) as f64);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn RandomWithStep_int_int_int(&mut self, mut min: i32, mut max: i32, mut step: i32) -> i32 {
        if max <= min {
            return min.clone();
        }
        let mut stride: i64 = ((((1) as i32).max((step) as i32)) as i64);
        let mut choices: i64 = (((max) as i64) - ((min) as i64)) / stride + 1_i64;
        if choices <= ((i32::MAX) as i64) {
            return (((((min) as i64) + ((self.Random(((choices) as i32) - 1)) as i64) * stride)) as i32);
        }
        return (((((min) as i64) + (((crate::java::lang::Number::java_random() * ((choices) as f64))) as i64) * stride)) as i32);
    }
    

    pub fn RandomFloat(&mut self, mut range: f64) -> f32 {
        if range <= 0.0 {
            return 0.0_f32;
        }
        return ((self.Random_double(range.clone())) as f32);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn Random_double(&mut self, mut range: f64) -> f32 {
        return (((jcall!(self.randomFactory).getAbsoluteNextInt((((range * 1000.0)) as i32))) as f32)) / 1000.0_f32;
    }
    

    pub fn RandomFloatInRange(&mut self, mut min: f64, mut max: f64) -> f32 {
        let mut next: f64 = (max - min);
        let mut nextF: f32 = ((next) as f32) * 1000.0_f32;
        let mut nextI: i32 = ((nextF.clone()) as f32).round() as i32;
        let mut random: i32 = jcall!(self.randomFactory).getAbsoluteNextInt(nextI.clone());
        let mut randomF: f32 = ((random) as f32);
        let mut result: f32 = ((min) as f32) + (randomF / 1000.0_f32);
        return result.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn RandomFloatInRange_float_float(&mut self, mut min: f32, mut max: f32) -> f32 {
        let mut nextF: f32 = (max - min) * 1000.0_f32;
        let mut nextI: i32 = ((nextF.clone()) as f32).round() as i32;
        let mut random: i32 = jcall!(self.randomFactory).getAbsoluteNextInt(nextI.clone());
        let mut randomF: f32 = ((random) as f32);
        let mut result: f32 = min + (randomF / 1000.0_f32);
        return result.clone();
    }
    

    pub fn Variable(&mut self, mut value: i32) -> i32 {
        return value.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn Variable_float(&mut self, mut value: f32) -> f32 {
        return value.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn Variable_double(&mut self, mut value: f64) -> f64 {
        return value.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn Variable_String(&mut self, mut value: String) -> String {
        return value.clone();
    }
    

    pub fn VariableString(&mut self, mut string: String) -> String {
        return string.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn VariableString_Any(&mut self, mut anyType: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> String {
        return { let java_object = (anyType).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn VariableString_int(&mut self, mut value: i32) -> i32 {
        return value.clone();
    }
    

    pub fn VariableChildCount(&mut self, mut array: Vec<String>) -> i32 {
        return (array.len() as i32).clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn VariableChildCount_intArray(&mut self, mut array: Vec<i32>) -> i32 {
        return (array.len() as i32).clone();
    }
    

    pub fn GlobalVariable(&mut self, mut value: String) -> String {
        return value.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn GlobalVariable_float(&mut self, mut value: f32) -> f32 {
        return value.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn GlobalVariable_long(&mut self, mut value: i64) -> i64 {
        return value.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn GlobalVariable_int(&mut self, mut value: i32) -> i32 {
        return value.clone();
    }
    

    pub fn GlobalVariableString(&mut self, mut value: i32) -> String {
        return (value.clone()).to_string();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn GlobalVariableString_long(&mut self, mut value: i64) -> String {
        return (value.clone()).to_string();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn GlobalVariableString_String(&mut self, mut value: String) -> String {
        return value.clone();
    }
    

    pub fn GlobalVariableChildCount(&mut self, mut array: Vec<String>) -> i32 {
        return (array.len() as i32).clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn GlobalVariableChildCount_intArray(&mut self, mut array: Vec<i32>) -> i32 {
        return (array.len() as i32).clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn GlobalVariableChildCount_longArray(&mut self, mut array: Vec<i64>) -> i32 {
        return (array.len() as i32).clone();
    }
    

    pub fn GlobalVarToJSON(&mut self, mut value: String) -> String {
        return value.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn GlobalVarToJSON_int(&mut self, mut value: i32) -> String {
        return (value.clone()).to_string();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn GlobalVarToJSON_long(&mut self, mut value: i64) -> String {
        return (value.clone()).to_string();
    }
    

    pub fn ToJSONType(&mut self, mut value: Option<Rc<RefCell<GDStructure>>>) -> i32 {
        return jcall!(value).getJSONType();
    }
    

    pub fn ToJSON(&mut self, mut value: Option<Rc<RefCell<GDStructure>>>) -> String {
        return jcall!(value).toJSONAsString();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn ToJSON_String(&mut self, mut value: String) -> String {
        return value.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn ToJSON_int(&mut self, mut value: i32) -> String {
        return (value.clone()).to_string();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn ToJSON_long(&mut self, mut value: i64) -> String {
        return (value.clone()).to_string();
    }
    

    pub fn SceneInstancesCount(&mut self, mut size: i32) -> i32 {
        return size.clone();
    }
    

    pub fn MouseX(&mut self) -> i32 {
        return jcall!(({ let java_field = jcall!(self.gameGlobalsFactory).point.clone(); java_field })).getX();
    }
    

    pub fn MouseY(&mut self) -> i32 {
        return jcall!(({ let java_field = jcall!(self.gameGlobalsFactory).point.clone(); java_field })).getY();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn MouseX2(&mut self, mut layer: String, mut camera: i32) -> i32 {
        let mut zoom: f64 = (if GDSceneGlobals::hasCurrent() { jcall!(({ let java_field = jcall!(GDSceneGlobals::current()).as_GDSceneGlobals_mut().instructions.clone(); java_field })).cameraZoom(layer.clone()) } else { 1.0 });
        let mut offset: i32 = ({ let java_value = self.MouseX(); java_value }) - self.SceneWindowWidth() / 2;
        return ({ let java_value = self.CameraX2(layer.clone(), camera.clone()); java_value }) + ((((((offset) as f64) / zoom) as f64).round() as i64) as i32);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn MouseY2(&mut self, mut layer: String, mut camera: i32) -> i32 {
        let mut zoom: f64 = (if GDSceneGlobals::hasCurrent() { jcall!(({ let java_field = jcall!(GDSceneGlobals::current()).as_GDSceneGlobals_mut().instructions.clone(); java_field })).cameraZoom(layer.clone()) } else { 1.0 });
        let mut offset: i32 = ({ let java_value = self.MouseY(); java_value }) - self.SceneWindowHeight() / 2;
        return ({ let java_value = self.CameraY(layer.clone(), camera.clone()); java_value }) + ((((((offset) as f64) / zoom) as f64).round() as i64) as i32);
    }
    

    pub fn CameraCenterX(&mut self) -> i32 {
        return self.CameraX2(String::from(""), 0);
    }
    

    pub fn CameraCenterY(&mut self) -> i32 {
        return self.CameraY(String::from(""), 0);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraCenterX1(&mut self, mut layer: String) -> i32 {
        return self.CameraX2(layer.clone(), 0);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraCenterY1(&mut self, mut layer: String) -> i32 {
        return self.CameraY(layer.clone(), 0);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraCenterX2(&mut self, mut layer: String, mut camera: i32) -> i32 {
        return self.CameraX2(layer.clone(), camera.clone());
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraCenterY2(&mut self, mut layer: String, mut camera: i32) -> i32 {
        return self.CameraY(layer.clone(), camera.clone());
    }
    

    pub fn CameraX(&mut self) -> i32 {
        return self.CameraX2(String::from(""), 0);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraX2(&mut self, mut layer: String, mut camera: i32) -> i32 {
        return ({ let java_value = ((if GDSceneGlobals::hasCurrent() { jcall!(({ let java_field = jcall!(GDSceneGlobals::current()).as_GDSceneGlobals_mut().instructions.clone(); java_field })).cameraLeft(layer.clone()) } else { 0 })); java_value }) + self.SceneWindowWidth() / 2;
    }
    

    pub fn CameraY(&mut self, mut layer: String, mut camera: i32) -> i32 {
        return ({ let java_value = ((if GDSceneGlobals::hasCurrent() { jcall!(({ let java_field = jcall!(GDSceneGlobals::current()).as_GDSceneGlobals_mut().instructions.clone(); java_field })).cameraTop(layer.clone()) } else { 0 })); java_value }) + self.SceneWindowHeight() / 2;
    }
    

    pub fn CameraWidth(&mut self) -> i32 {
        return self.CameraWidth2(String::from(""), 0);
    }
    

    pub fn CameraHeight(&mut self) -> i32 {
        return self.CameraHeight2(String::from(""), 0);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraWidth2(&mut self, mut layer: String, mut camera: i32) -> i32 {
        return self.SceneWindowWidth();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn CameraHeight2(&mut self, mut layer: String, mut camera: i32) -> i32 {
        return self.SceneWindowHeight();
    }
    

    pub fn TimerElapsedTime(&mut self, mut timeDelayHelper: Option<Rc<RefCell<dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn>>>) -> i64 {
        return jcall!(timeDelayHelper).getElapsed(({ let java_field = jcall!(self.globalsGameTickTimeDelayHelper).lastStartTime.clone(); java_field }).clone()) / 1000_i64;
    }
    

    pub fn GetArgumentAsNumber(&mut self, mut value: i32) -> i32 {
        return value.clone();
    }
    

    pub fn trunc(&mut self, mut value: f64) -> i32 {
        return ((value) as i32);
    }
    

    pub fn floor(&mut self, mut value: i32) -> i32 {
        return value.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn floor_long(&mut self, mut value: i64) -> f32 {
        return ((value) as f32);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn floor_float(&mut self, mut value: f32) -> f32 {
        return ((((((value) as f64)) as f64).floor()) as f32);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn floor_double(&mut self, mut value: f64) -> i32 {
        return ((((value.clone()) as f64).floor()) as i32);
    }
    

    pub fn r#mod(&mut self, mut value: f64, mut r#mod: f64) -> f32 {
        return (((value % r#mod)) as f32);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn r#mod_int_int(&mut self, mut value: i32, mut r#mod: i32) -> i32 {
        return value % r#mod;
    }
    

    pub fn XFromAngleAndDistance(&mut self, mut degrees: f64, mut distance: f64) -> f64 {
        return distance * ((((degrees.clone()) as f64).to_radians()) as f64).cos();
    }
    

    pub fn YFromAngleAndDistance(&mut self, mut degrees: f64, mut distance: f64) -> f64 {
        return distance * ((((degrees.clone()) as f64).to_radians()) as f64).sin();
    }
    

    pub fn AngleDifference(&mut self, mut first: f64, mut second: f64) -> f64 {
        return { let x = (first - second) as f64; let d = ((360.0) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } };
    }
    

    pub fn AngleBetweenPositions(&mut self, mut x1: f64, mut y1: f64, mut x2: f64, mut y2: f64) -> f64 {
        return ((((y2 - y1) as f64).atan2((x2 - x1) as f64)) as f64).to_degrees();
    }
    

    pub fn clamp(&mut self, mut value: i32, mut minimum: i32, mut maximum: i32) -> i32 {
        return ((maximum) as i32).min((((minimum) as i32).max((value) as i32)) as i32);
    }
    

    pub fn round(&mut self, mut value: i32) -> i32 {
        return value.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn round_long(&mut self, mut value: i64) -> i64 {
        return value.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn round_double(&mut self, mut value: f64) -> i64 {
        return ((value.clone()) as f64).round() as i64;
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn round_float(&mut self, mut value: f32) -> f32 {
        return ((((value.clone()) as f32).round() as i32) as f32);
    }
    

    pub fn abs(&mut self, mut value: i32) -> i32 {
        return (value.clone()).abs();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn abs_double(&mut self, mut value: f64) -> f64 {
        return (value.clone()).abs();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn abs_float(&mut self, mut value: f32) -> f32 {
        return (value.clone()).abs();
    }
    

    pub fn log2(&mut self, mut value: i32) -> f64 {
        return ((((value) as f64)) as f64).ln();
    }
    

    pub fn sqrt(&mut self, mut value: f64) -> f64 {
        return ((value.clone()) as f64).sqrt();
    }
    

    pub fn sin(&mut self, mut angle: f64) -> f64 {
        return ((angle.clone()) as f64).sin();
    }
    

    pub fn cos(&mut self, mut angle: f64) -> f64 {
        return ((angle.clone()) as f64).cos();
    }
    

    pub fn min(&mut self, mut first: f64, mut second: f64) -> f64 {
        return ((first) as f64).min((second) as f64);
    }
    

    pub fn max(&mut self, mut first: f64, mut second: f64) -> f64 {
        return ((first) as f64).max((second) as f64);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn min_int_int(&mut self, mut min: i32, mut max: i32) -> i32 {
        return ((min) as i32).min((max) as i32);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn max_int_int(&mut self, mut min: i32, mut max: i32) -> i32 {
        return ((min) as i32).max((max) as i32);
    }
    

    pub fn ceil(&mut self, mut value: f64) -> i32 {
        return ((((value.clone()) as f64).ceil()) as i32);
    }
    

    pub fn ToRad(&mut self, mut angdeg: f64) -> f64 {
        return angdeg.clone();
    }
    

    pub fn Time(&mut self, mut field: String) -> i64 {
        let mut now: Option<Rc<RefCell<Date>>> = Date::new();
        match field {
            switch_value if switch_value == String::from("timestamp") => {
                return jcall!(now).getTime();
            }
            switch_value if switch_value == String::from("hour") => {
                return (({ let mut java_date = crate::java::util::Calendar::Calendar::new_struct(); java_date.setTime((now).clone()); java_date.get(unsafe { crate::java::util::Calendar::Calendar_HOUR_OF_DAY }) }) as i64);
            }
            switch_value if switch_value == String::from("min") => {
                return (({ let mut java_date = crate::java::util::Calendar::Calendar::new_struct(); java_date.setTime((now).clone()); java_date.get(unsafe { crate::java::util::Calendar::Calendar_MINUTE }) }) as i64);
            }
            switch_value if switch_value == String::from("sec") => {
                return (({ let mut java_date = crate::java::util::Calendar::Calendar::new_struct(); java_date.setTime((now).clone()); java_date.get(unsafe { crate::java::util::Calendar::Calendar_SECOND }) }) as i64);
            }
            switch_value if switch_value == String::from("mday") => {
                return (({ let mut java_date = crate::java::util::Calendar::Calendar::new_struct(); java_date.setTime((now).clone()); java_date.get(unsafe { crate::java::util::Calendar::Calendar_DATE }) }) as i64);
            }
            switch_value if switch_value == String::from("mon") => {
                return (({ let mut java_date = crate::java::util::Calendar::Calendar::new_struct(); java_date.setTime((now).clone()); java_date.get(unsafe { crate::java::util::Calendar::Calendar_MONTH }) }) as i64);
            }
            switch_value if switch_value == String::from("year") => {
                return (({ let mut java_date = crate::java::util::Calendar::Calendar::new_struct(); java_date.setTime((now).clone()); java_date.get(unsafe { crate::java::util::Calendar::Calendar_YEAR }) - 1900 }) as i64);
            }
            switch_value if switch_value == String::from("wday") => {
                return (({ let mut java_date = crate::java::util::Calendar::Calendar::new_struct(); java_date.setTime((now).clone()); java_date.get(unsafe { crate::java::util::Calendar::Calendar_DAY_OF_WEEK }) - 1 }) as i64);
            }
            switch_value if switch_value == String::from("yday") => {
                return (jcall!(now).getTime() - jcall!({ let mut java_date = crate::java::util::Calendar::Calendar::new_struct(); java_date.set6(({ let mut java_date = crate::java::util::Calendar::Calendar::new_struct(); java_date.setTime((now).clone()); java_date.get(unsafe { crate::java::util::Calendar::Calendar_YEAR }) - 1900 }) + 1900, 0, 0, 0, 0, 0); java_date.set(unsafe { crate::java::util::Calendar::Calendar_MILLISECOND }, 0); java_date.getTime() }).getTime()) / 86400000_i64;
            }
            _ => {
                return 0_i64;
            }
        }
    }
    

    pub fn TimeFromStart(&mut self) -> i64 {
        return jcall!(self.globalsGameTickTimeDelayHelper).getTimeFromStart() / 100_i64;
    }
    

    pub fn NewLine(&mut self) -> String {
        return ({ let java_field = jcall!(self.commonSeps).NEW_LINE.clone(); java_field }).clone();
    }
    

    pub fn LastTouchId(&mut self) -> i32 {
        return 0;
    }
    

    pub fn LastEndedTouchId(&mut self) -> i32 {
        return 0;
    }
    

    pub fn StartedTouchCount(&mut self) -> i32 {
        return jcall!(({ let java_field = jcall!(GDSceneGlobals::current()).as_GDSceneGlobals_mut().instructions.clone(); java_field })).startedTouches();
    }
    

    pub fn StartedTouchId(&mut self, mut index: i32) -> i32 {
        return jcall!(({ let java_field = jcall!(GDSceneGlobals::current()).as_GDSceneGlobals_mut().instructions.clone(); java_field })).startedId(index.clone());
    }
    

    pub fn TouchX(&mut self, mut touchId: i32) -> i32 {
        return jcall!(({ let java_field = jcall!(GDSceneGlobals::current()).as_GDSceneGlobals_mut().instructions.clone(); java_field })).touchCoordinate(touchId.clone(), true);
    }
    

    pub fn TouchY(&mut self, mut touchId: i32) -> i32 {
        return jcall!(({ let java_field = jcall!(GDSceneGlobals::current()).as_GDSceneGlobals_mut().instructions.clone(); java_field })).touchCoordinate(touchId.clone(), false);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn TouchX3(&mut self, mut touchId: i32, mut name: String, mut unknown: i32) -> i32 {
        return ({ let java_value = self.TouchX(touchId.clone()); java_value }) + ({ let java_value = jcall!(({ let java_field = jcall!(GDSceneGlobals::current()).as_GDSceneGlobals_mut().instructions.clone(); java_field })).cameraLeft(name.clone()); java_value });
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn TouchY3(&mut self, mut touchId: i32, mut name: String, mut unknown: i32) -> i32 {
        return ({ let java_value = self.TouchY(touchId.clone()); java_value }) + ({ let java_value = jcall!(({ let java_field = jcall!(GDSceneGlobals::current()).as_GDSceneGlobals_mut().instructions.clone(); java_field })).cameraTop(name.clone()); java_value });
    }
    

    pub fn ToNumber(&mut self, mut string: String) -> f32 {
        return string.clone().parse::<f32>().unwrap();
    }
    

    pub fn StrLength(&mut self, mut string: String) -> i32 {
        return (string.chars().count() as i32);
    }
    

    pub fn StrFind(&mut self, mut string: String, mut key: String) -> i32 {
        return string.find(&key.clone()).map(|index| index as i32).unwrap_or(-1);
    }
    

    pub fn StrReplaceAll(&mut self, mut string: String, mut find: String, mut replace: String) -> String {
        return string.replace(&(find).to_string(), &(replace).to_string());
    }
    

    pub fn SubStr(&mut self, mut string: String, mut startIndex: i32, mut endIndex: i32) -> String {
        return string[(startIndex) as usize..(endIndex) as usize].to_string();
    }
    

    pub fn ToString(&mut self, mut value: String) -> String {
        return value.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn ToString_int(&mut self, mut value: i32) -> String {
        if self.abs(value.clone()) > 499 {
            return (value.clone()).to_string();
        } else {
            return jcall!(self.smallIntegerSingletonFactory).getString(value.clone());
        }
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn ToString_long(&mut self, mut value: i64) -> String {
        return (value.clone()).to_string();
    }
    

    pub fn LargeNumberToString(&mut self, mut value: i64) -> String {
        return (value.clone()).to_string();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn LargeNumberToString_float(&mut self, mut value: f32) -> String {
        return (((value) as i64)).to_string();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn ToString_float(&mut self, mut value: f32) -> String {
        { let java_receiver = self.fStringMaker.clone(); let java_arguments = (0, jcall!(self.fStringMaker).length(),); jcall!(java_receiver).delete(java_arguments.0, java_arguments.1); };
        return jcall!(self.fStringMaker).appendfloat(value.clone()).toString();
    }
    

    pub fn ToNotString(&mut self, mut value: i32) -> i32 {
        return value.clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            commonSeps: None,
            smallIntegerSingletonFactory: None,
            randomFactory: None,
            gameGlobalsFactory: None,
            gameTickDisplayInfoSingleton: None,
            globalsGameTickTimeDelayHelper: None,
            adaptResolution: false,
            resizeMode: String::new(),
            resolutionWidth: 0,
            resolutionHeight: 0,
            currentSceneName: String::new(),
            fStringMaker: None,
        }
    }
}

