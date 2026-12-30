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
use super::*;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::layer::SWTUtil::SWTUtil;
use crate::org::allbinary::graphics::opengles::OpenGLFeatureFactory::OpenGLFeatureFactory;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDConfig {
    pub fingerControls: bool,
    pub exactText: bool,
}

pub static GDConfig_instance: crate::JavaStatic<Option<Rc<RefCell<GDConfig>>>> = crate::JavaStatic::new(|| GDConfig::new());

impl GDConfig {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            fingerControls: false,
            exactText: false,
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDConfig>>> {
        return GDConfig_instance.with(Clone::clone).clone();
    }
    

    pub fn getScale(&mut self) -> f32 {
        if AndroidUtil::isAndroid() {
            return 0.75_f32;
        } else {
            return 1.0_f32;
        }
    }
    

    pub fn getScale2(&mut self) -> f32 {
        if AndroidUtil::isAndroid() {
            return 0.75_f32;
        } else {
            return 2.0_f32;
        }
    }
    

    pub fn getInverseScale(&mut self) -> f32 {
        if AndroidUtil::isAndroid() {
            return 1.0_f32;
        } else {
            return 0.75_f32;
        }
    }
    

    pub fn getScaleHack(&mut self) -> i32 {
        if unsafe { crate::org::allbinary::game::layer::SWTUtil::SWTUtil_isSWT.clone() } || AndroidUtil::isAndroid() {
            return 2;
        } else {
            return 3;
        }
    }
    

    pub fn getFontScale(&mut self, mut fontSize: f32) -> f32 {
        if AndroidUtil::isAndroid() {
            return fontSize.clone();
        } else {
            return fontSize / 2.0_f32;
        }
    }
    

    pub fn getGameScale(&mut self, mut androidScale: f32, mut htmlScale: f32, mut j2seScale: f32) -> f32 {
        if AndroidUtil::isAndroid() {
            return androidScale.clone();
        } else {
            if J2MEUtil::isHTML() {
                return htmlScale.clone();
            } else {
                return j2seScale.clone();
            }
        }
    }
    

    pub fn setFingerControls(&mut self, mut fingerControls: bool) {
        self.fingerControls = fingerControls.clone();
    }
    

    pub fn isFingerControls(&mut self) -> bool {
        return self.fingerControls.clone();
    }
    

    pub fn setExactText(&mut self, mut exactText: bool) {
        self.exactText = exactText.clone();
    }
    

    pub fn getTextScale(&mut self, mut layoutScale: f32) -> f32 {
        return (if self.exactText { 1.0_f32 } else { self.getScaleThreed(layoutScale.clone()) });
    }
    

    pub fn getScaleThreed(&mut self, mut layoutScale: f32) -> f32 {
        let mut features: Option<Rc<RefCell<Features>>> = Features::getInstance();
        let mut openGLFeatureFactory: Option<Rc<RefCell<OpenGLFeatureFactory>>> = OpenGLFeatureFactory::getInstance();
        let mut isThreed: bool = false;
        if ({ let java_value = jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_2D_AND_3D.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)); java_value }) || jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_3D.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)) {
            isThreed = true;
        }
        if AndroidUtil::isAndroid() && isThreed {
            return layoutScale.clone();
        } else {
            return 1.0_f32;
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            fingerControls: false,
            exactText: false,
        }
    }
}

