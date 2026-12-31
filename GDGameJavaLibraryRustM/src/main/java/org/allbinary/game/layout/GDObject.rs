//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDWorldImage::GDWorldImage;
use crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehavior;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::GraphicsStrings::GraphicsStrings;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::graphics::opengles::OpenGLFeatureFactory::OpenGLFeatureFactory;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::math::NoDecimalTrigTable::NoDecimalTrigTable;
use crate::org::allbinary::math::PositionStrings::PositionStrings;
use crate::org::allbinary::string::CommonLabels::CommonLabels;
use crate::java::lang::RuntimeException::*;
use super::GDInitialVariables::GDInitialVariables;
use super::BaseOffsetBehavior::BaseOffsetBehavior;
use super::GDVideoTimeline::GDVideoTimeline;
use super::GDTurret::GDTurret;
use super::GDObjectStrings::GDObjectStrings;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

fn java_string_hash(text: &str) -> i32 {
    text.chars().fold(0i32, |hash, character| hash.wrapping_mul(31).wrapping_add(character as i32))
}

pub struct GDObject {
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub noDecimalTrigTable: Option<Rc<RefCell<NoDecimalTrigTable>>>,
    pub initialVariables: Option<Rc<RefCell<GDInitialVariables>>>,
    pub name: String,
    pub r#type: String,
    pub behaviorArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn>>>>,
    pub isBehaviorEnabledArray: Vec<bool>,
    pub hasBehaviorArray: Vec<bool>,
    pub offsetBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::BaseOffsetBehavior::BaseOffsetBehaviorDyn>>>,
    pub xP: i32,
    pub yP: i32,
    pub zOrder: i32,
    pub placementDepthBase: i32,
    pub gdLayerName: String,
    pub sharedFrame: Vec<Option<Rc<RefCell<GDWorldImage>>>>,
    pub rotationP: f32,
    pub rotationZP: f32,
    pub angleP: i16,
    pub movement_angle: i32,
    pub scaleX: f32,
    pub scaleY: f32,
    pub initScaleX: f32,
    pub initScaleY: f32,
    pub customScale: f32,
    pub maskAnchorX: f64,
    pub maskAnchorY: f64,
    pub animation: i32,
    pub video: Option<Rc<RefCell<GDVideoTimeline>>>,
    pub turrets: Vec<Option<Rc<RefCell<GDTurret>>>>,
    pub timeScale: f32,
    pub animationMixingDuration: f32,
    pub opacity: f32,
    pub basicColor: Option<Rc<RefCell<BasicColor>>>,
    pub widthAtInitialScale: i32,
    pub heightAtInitialScale: i32,
    pub width: i32,
    pub height: i32,
    pub halfWidth: i32,
    pub halfHeight: i32,
    pub updateSinceSetAngle: bool,
    pub forceAngle: i32,
    pub remainderX: f64,
    pub remainderY: f64,
    pub centeredParts: Vec<Vec<f64>>,
    pub animationParts: Vec<Vec<Vec<f64>>>,
    pub orbitSurface: bool,
    pub boxOriginX: f64,
    pub boxOriginY: f64,
    pub centerAtOrigin: bool,
    pub offsetX: f32,
    pub offsetY: f32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDObject
impl crate::java::lang::JavaCycles::JavaTrace for GDObject {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.noDecimalTrigTable, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.initialVariables, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.behaviorArray, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.offsetBehavior, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.sharedFrame, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.video, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.turrets, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.basicColor, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.noDecimalTrigTable);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.initialVariables);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.behaviorArray);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.offsetBehavior);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.sharedFrame);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.video);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.turrets);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.basicColor);
    }
}

pub static GDObject_NO_SHARED_FRAME: crate::JavaStatic<Vec<Option<Rc<RefCell<GDWorldImage>>>>> = crate::JavaStatic::new(|| vec![None; (0) as usize]);
pub static GDObject_NO_TURRETS: crate::JavaStatic<Vec<Option<Rc<RefCell<GDTurret>>>>> = crate::JavaStatic::new(|| vec![None; (0) as usize]);
pub static GDObject_NO_PARTS: crate::JavaStatic<Vec<Vec<f64>>> = crate::JavaStatic::new(|| vec![Vec::new(); (0) as usize]);
pub static GDObject_NO_ANIMATION_PARTS: crate::JavaStatic<Vec<Vec<Vec<f64>>>> = crate::JavaStatic::new(|| vec![Vec::new(); (0) as usize]);

impl GDObject {
    

    pub fn configureTurret(&mut self, mut name: String, mut minimum: f64, mut maximum: f64, mut speedMax: f64, mut acceleration: f64, mut deceleration: f64, mut rotate: bool) {
        let mut configured: Vec<Option<Rc<RefCell<GDTurret>>>> = vec![None; ((self.turrets.len() as i32) + 1) as usize];
        
                { let java_copy_source = self.turrets[(0) as usize..(0 + (self.turrets.len() as i32)) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); configured[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
        configured[((self.turrets.len() as i32)) as usize] = GDTurret::new(name.clone(), minimum.clone(), maximum.clone(), speedMax.clone(), acceleration.clone(), deceleration.clone(), rotate.clone());
        self.turrets = configured.clone();
    }
    

    pub fn turret(&mut self, mut name: String) -> Option<Rc<RefCell<GDTurret>>> {
        for mut turret in (self.turrets).clone() {
            if (({ let java_field = jcall!(turret).name.clone(); java_field }) == name.clone()) {
                return turret.clone();
            }
        }
        panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Unknown turret "), name))));
    }
    

    pub fn configureClip(&mut self, mut frames: i32, mut strip: i32, mut rate: f64, mut r#loop: bool, mut volume: f64) {
        self.video = GDVideoTimeline::new(frames.clone(), strip.clone(), rate.clone(), r#loop.clone(), volume.clone());
    }
    

    pub fn new_struct(mut width: i32, mut height: i32, mut name: String, mut r#type: String) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(width, height, name, r#type);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut width: i32, mut height: i32, mut name: String, mut r#type: String) {
        let this: &mut Self = self;
        this.logUtil = LogUtil::getInstance();
        this.noDecimalTrigTable = NoDecimalTrigTable::getInstance();
        this.initialVariables = GDInitialVariables::getInstance();
        this.behaviorArray = vec![None; (({ let java_field = jcall!(GDBehaviorUtil::getInstance()).MAX.clone(); java_field })) as usize];
        this.isBehaviorEnabledArray = vec![false; (10) as usize];
        this.hasBehaviorArray = vec![false; (10) as usize];
        this.gdLayerName = String::from("");
        this.sharedFrame = GDObject_NO_SHARED_FRAME.with(Clone::clone).clone();
        this.scaleX = 1.0_f32;
        this.scaleY = 1.0_f32;
        this.initScaleX = 1.0_f32;
        this.initScaleY = 1.0_f32;
        this.customScale = 1.0_f32;
        this.video = crate::org::allbinary::game::layout::GDVideoTimeline::GDVideoTimeline_EMPTY.with(Clone::clone).clone();
        this.turrets = GDObject_NO_TURRETS.with(Clone::clone).clone();
        this.timeScale = 1.0_f32;
        this.opacity = 255.0_f32;
        this.basicColor = ({ let java_field = jcall!(BasicColorFactory::getInstance()).NULL_COLOR.clone(); java_field }).clone();
        this.forceAngle = 0;
        this.centeredParts = GDObject_NO_PARTS.with(Clone::clone).clone();
        this.animationParts = GDObject_NO_ANIMATION_PARTS.with(Clone::clone).clone();
        this.offsetX = jcall!(GDConfig::GDConfig::getInstance()).getInverseScale();
        this.offsetY = 1.00_f32;
        this.name = name.clone();
        this.r#type = r#type.clone();
        { let java_arguments = (width.clone(), height.clone(),); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::updateSize(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*this), this), java_arguments.0, java_arguments.1) };
        let mut features: Option<Rc<RefCell<Features>>> = Features::getInstance();
        let mut openGLFeatureFactory: Option<Rc<RefCell<OpenGLFeatureFactory>>> = OpenGLFeatureFactory::getInstance();
        if ({ let java_value = jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_2D_AND_3D.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)); java_value }) || jcall!(features).isFeature(({ let java_field = jcall!(openGLFeatureFactory).OPENGL_3D.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)) {
            this.offsetBehavior = { let java_value = (BaseOffsetBehavior::getInstance()).clone(); java_value };
        } else {
            this.offsetBehavior = { let java_value = (OffsetBehavior::OffsetBehavior::getInstance()).clone(); java_value }.map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layout::BaseOffsetBehavior::BaseOffsetBehaviorDyn>>);
        }
    }

    pub fn new(mut width: i32, mut height: i32, mut name: String, mut r#type: String) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(width, height, name, r#type);
        this
    }
    

    pub fn set(&mut self, mut unknown: String, mut x: f64, mut y: f64, mut zOrder: i32) {
        self.set_String_int_int_int(unknown.clone(), ((x) as i32), ((y) as i32), zOrder.clone());
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn set_String_int_int_int(&mut self, mut unknown: String, mut x: i32, mut y: i32, mut zOrder: i32) {
        self.xP = x.clone();
        self.yP = y.clone();
        self.remainderX = 0.0;
        self.remainderY = 0.0;
        self.zOrder = zOrder.clone();
        self.placementDepthBase = 0;
    }
    

    pub fn updateScale(&mut self, mut scaleX: f32, mut scaleY: f32) {
        self.initScaleX = scaleX.clone();
        self.initScaleY = scaleY.clone();
        { let java_arguments = ((((((self.width) as f32) * scaleX)) as i32), (((((self.height) as f32) * scaleY)) as i32),); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::updateSize(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
    }
    

    pub fn updateSize(&mut self, mut width: i32, mut height: i32) {
        self.width = width.clone();
        self.height = height.clone();
        self.halfWidth = width / 2;
        self.halfHeight = height / 2;
    }
    

    pub fn hasEffect(&mut self, mut name: String) -> bool {
        return false;
    }
    

    pub fn usesMultipleDirections(&mut self) -> bool {
        return false;
    }
    

    pub fn Direction(&mut self) -> i32 {
        return { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::directionOrAngle(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
    }
    

    pub fn Animation(&mut self) -> i32 {
        return self.animation.clone();
    }
    

    pub fn directionOrAngle(&mut self) -> i32 {
        let mut angle: i32 = (({ let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::Angle(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) as i32);
        if { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::usesMultipleDirections(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) } {
            let mut normalized: i32 = ((angle % 360) + 360) % 360;
            return ((normalized + 22) / 45) % 8;
        }
        return angle.clone();
    }
    

    pub fn ForceAngle(&mut self) -> i32 {
        return self.forceAngle.clone();
    }
    

    pub fn animationFrameCount(&mut self) -> i32 {
        return 0;
    }
    

    pub fn setAnimationByIndex(&mut self, mut index: i32) -> bool {
        return { let java_arguments = ({ let java_argument = { let java_arguments = (index.clone(),); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::getAnimationFromIndex(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) }; java_argument },); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::setAnimation(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
    }
    

    pub fn getAnimationFromIndex(&mut self, mut index: i32) -> String {
        return ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
    }
    

    pub fn getAnimation(&mut self, mut animationName: String) -> String {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }
    

    pub fn setAnimation(&mut self, mut animationName: String) -> bool {
        return false;
    }
    

    pub fn Width(&mut self, mut graphicsCanBeNull: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) -> i32 {
        return self.width.clone();
    }
    

    pub fn Height(&mut self, mut graphicsCanBeNull: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) -> i32 {
        return self.height.clone();
    }
    

    pub fn addX(&mut self, mut change: f64) {
        self.remainderX += change.clone();
        let mut delta: i32 = ((((self.remainderX.clone()) as f64).round() as i64) as i32);
        self.remainderX -= ((delta) as f64).clone();
        self.xP += delta.clone();
    }
    

    pub fn setX(&mut self, mut x: f64) {
        self.setX_int(((x) as i32));
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn setX_int(&mut self, mut x: i32) {
        self.xP = x.clone();
    }
    

    pub fn addY(&mut self, mut change: f64) {
        self.remainderY += change.clone();
        let mut delta: i32 = ((((self.remainderY.clone()) as f64).round() as i64) as i32);
        self.remainderY -= ((delta) as f64).clone();
        self.yP += delta.clone();
    }
    

    pub fn setY(&mut self, mut y: f64) {
        self.setY_int(((y) as i32));
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn setY_int(&mut self, mut y: i32) {
        self.yP = y.clone();
    }
    

    pub fn X(&mut self) -> i32 {
        return self.xP.clone();
    }
    

    pub fn Y(&mut self) -> i32 {
        return self.yP.clone();
    }
    

    pub fn AngleToObject(&mut self, mut other: Option<Rc<RefCell<dyn GDObjectDyn>>>) -> i32 {
        return { let java_arguments = ({ let java_argument = jcall!(other).CenterX(); java_argument }, jcall!(other).CenterY(),); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::AngleToPosition(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
    }
    

    pub fn AngleToPosition(&mut self, mut x: i32, mut y: i32) -> i32 {
        return (((({ let java_argument = (({ let java_argument = ((y - { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::CenterY(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) as f64).atan2((x - { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::CenterX(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) as f64); java_argument }) as f64).to_degrees(); java_argument }) as f64).round() as i64) as i32);
    }
    

    pub fn BoundingBoxLeft(&mut self) -> i32 {
        return { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::X(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
    }
    

    pub fn BoundingBoxBottom(&mut self) -> i32 {
        return { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::Y2(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
    }
    

    pub fn BoundingBoxTop(&mut self) -> i32 {
        return { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::Y(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
    }
    

    pub fn XFromAngleAndDistance(&mut self, mut degrees: f64, mut distance: f64) -> f64 {
        return ({ let java_value = (({ let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::CenterX(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) as f64); java_value }) + distance * ((((degrees.clone()) as f64).to_radians()) as f64).cos();
    }
    

    pub fn YFromAngleAndDistance(&mut self, mut degrees: f64, mut distance: f64) -> f64 {
        return ({ let java_value = (({ let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::CenterY(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) as f64); java_value }) + distance * ((((degrees.clone()) as f64).to_radians()) as f64).sin();
    }
    

    pub fn BoundingBoxCenterX(&mut self) -> i32 {
        return { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::CenterX(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
    }
    

    pub fn BoundingBoxCenterY(&mut self) -> i32 {
        return { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::CenterY(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
    }
    

    pub fn BoundingBoxRight(&mut self) -> i32 {
        return { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::X2(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
    }
    

    pub fn ScaleX(&mut self) -> f32 {
        return self.scaleX.clone();
    }
    

    pub fn ScaleY(&mut self) -> f32 {
        return self.scaleY.clone();
    }
    

    pub fn collisionParts(&mut self) -> Vec<Vec<f64>> {
        return (if self.animation >= 0 && self.animation < (self.animationParts.len() as i32) { self.animationParts[(self.animation) as usize].clone() } else { self.centeredParts.clone() });
    }
    

    pub fn intersectsCenteredParts(&mut self, mut r#box: Option<Rc<RefCell<dyn GDObjectDyn>>>) -> bool {
        if self.scaleX == 0.0_f32 || self.scaleY == 0.0_f32 {
            return false;
        }
        let mut cx: f64 = (({ let java_value = ({ let java_value = ((jcall!(r#box).X()) as f64) + ((({ let java_field = jcall!(r#box).as_GDObject_mut().width.clone(); java_field })) as f64) * 0.5; java_value }) - ({ let java_field = jcall!(r#box).as_GDObject_mut().boxOriginX.clone(); java_field }) * (((({ let java_field = jcall!(r#box).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f64); java_value }) - (({ let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::X(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) as f64)) / ((self.scaleX) as f64);
        let mut cy: f64 = (({ let java_value = ({ let java_value = ((jcall!(r#box).Y()) as f64) + ((({ let java_field = jcall!(r#box).as_GDObject_mut().height.clone(); java_field })) as f64) * 0.5; java_value }) - ({ let java_field = jcall!(r#box).as_GDObject_mut().boxOriginY.clone(); java_field }) * (((({ let java_field = jcall!(r#box).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f64); java_value }) - (({ let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::Y(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) as f64)) / ((self.scaleY) as f64);
        let mut halfWidth: f64 = (((({ let java_field = jcall!(r#box).as_GDObject_mut().width.clone(); java_field })) as f64) * 0.5 / ((self.scaleX) as f64)).abs();
        let mut halfHeight: f64 = (((({ let java_field = jcall!(r#box).as_GDObject_mut().height.clone(); java_field })) as f64) * 0.5 / ((self.scaleY) as f64)).abs();
        {
            let java_iterable = ({ let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::collisionParts(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut vertices: Vec<f64> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            let mut separated: bool = false;
            for edge in (-4..(vertices.len() as i32)).step_by((2) as usize) {
                let mut next: i32 = (if edge + 2 == (vertices.len() as i32) { 0 } else { edge + 2 });
                let mut nx: f64 = (if edge < 0 { ((((if edge == -4 { 1 } else { 0 }))) as f64) } else { vertices[(next + 1) as usize] - vertices[(edge + 1) as usize] });
                let mut ny: f64 = (if edge < 0 { ((((if edge == -2 { 1 } else { 0 }))) as f64) } else { vertices[(edge) as usize] - vertices[(next) as usize] });
                if nx == 0.0 && ny == 0.0 {
                    continue;
                }
                let mut radius: f64 = ({ let java_value = halfWidth * (nx.clone()).abs(); java_value }) + halfHeight * (ny.clone()).abs();
                let mut min: f64 = f64::INFINITY.clone();
                let mut max: f64 = f64::NEG_INFINITY.clone();
                for point in (0..(vertices.len() as i32)).step_by((2) as usize) {
                    let mut distance: f64 = (vertices[(point) as usize] - cx) * nx + (vertices[(point + 1) as usize] - cy) * ny;
                    min = { let java_value = ((min).min(distance)).clone(); java_value };
                    max = { let java_value = ((max).max(distance)).clone(); java_value };
                }
                if min > radius || max < -radius {
                    separated = true;
                    break;
                }
            }
            if !separated {
                return true;
            }
            }
        }
        return false;
    }
    

    pub fn rotateAboutOrigin(&mut self, mut originX: f64, mut originY: f64) {
        self.centerAtOrigin = true;
        let mut radians: f64 = (({ let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::Angle(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) as f64).to_radians();
        let mut cosine: f64 = ((radians.clone()) as f64).cos();
        let mut sine: f64 = ((radians.clone()) as f64).sin();
        let mut x: f64 = ((self.width) as f64) * 0.5 - originX;
        let mut y: f64 = ((self.height) as f64) * 0.5 - originY;
        self.boxOriginX = ((self.width) as f64) * 0.5 - (x * cosine - y * sine);
        self.boxOriginY = ((self.height) as f64) * 0.5 - (x * sine + y * cosine);
    }
    

    pub fn CenterX(&mut self) -> i32 {
        return (if self.centerAtOrigin { { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::X(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) } } else { ({ let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::X(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) + self.width / 2 - (((((self.width) as f64) * self.maskAnchorX)) as i32) });
    }
    

    pub fn CenterY(&mut self) -> i32 {
        return (if self.centerAtOrigin { { let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::Y(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) } } else { ({ let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::Y(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }) + self.height / 2 - (((((self.height) as f64) * self.maskAnchorY)) as i32) });
    }
    

    pub fn X2(&mut self) -> i32 {
        return self.xP + self.width;
    }
    

    pub fn Y2(&mut self) -> i32 {
        return self.yP + self.height;
    }
    

    pub fn PointX(&mut self, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>) -> i32 {
        let mut adjustedAngle: i32 = ((self.angleP) as i32).clone();
        while adjustedAngle > 359 {
            adjustedAngle -= 360;
        }
        while adjustedAngle < 0 {
            adjustedAngle += 360;
        }
        let mut x: i32 = (((({ let java_value = jcall!(self.noDecimalTrigTable).cos(adjustedAngle.clone()); java_value }) * (((jcall!(point).getX() - self.halfWidth - (self.halfWidth / 2))) as i64))) as i32) / ({ let java_field = jcall!(self.noDecimalTrigTable).SCALE.clone(); java_field });
        return (((((self.xP) as f32) + (((x) as f32) * self.offsetX) + ((jcall!(self.offsetBehavior).PointX(self.halfWidth.clone())) as f32))) as i32);
    }
    

    pub fn PointY(&mut self, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>) -> i32 {
        let mut adjustedAngle: i32 = ((self.angleP) as i32).clone();
        while adjustedAngle > 359 {
            adjustedAngle -= 360;
        }
        while adjustedAngle < 0 {
            adjustedAngle += 360;
        }
        if jcall!(point).getX() > self.halfWidth {
            let mut y: i32 = (((({ let java_value = jcall!(self.noDecimalTrigTable).sin(adjustedAngle.clone()); java_value }) * (((jcall!(point).getY() - (self.halfHeight / 2))) as i64))) as i32) / ({ let java_field = jcall!(self.noDecimalTrigTable).SCALE.clone(); java_field });
            return (((((self.yP) as f32) + (((y) as f32) * self.offsetY) + ((jcall!(self.offsetBehavior).PointY(self.halfHeight.clone())) as f32))) as i32);
        } else {
            let mut y: i32 = (((({ let java_value = jcall!(self.noDecimalTrigTable).sin(adjustedAngle.clone()); java_value }) * ((-(jcall!(point).getY() - (self.halfHeight / 2))) as i64))) as i32) / ({ let java_field = jcall!(self.noDecimalTrigTable).SCALE.clone(); java_field });
            return (((((self.yP) as f32) + (((y) as f32) * self.offsetY) + ((jcall!(self.offsetBehavior).PointY(self.halfHeight.clone())) as f32))) as i32);
        }
    }
    

    pub fn setAngle(&mut self, mut angle: i16) {
        self.angleP = angle.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn setAngle2(&mut self, mut angle: i16, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        self.updateSinceSetAngle = false;
        let mut adjustedAngle: i16 = angle.clone();
        while ((adjustedAngle) as i32) > 359 {
            adjustedAngle = ((((adjustedAngle) as i32) - 360) as i16);
        }
        while ((adjustedAngle) as i32) < 0 {
            adjustedAngle = ((((adjustedAngle) as i32) + 360) as i16);
        }
        let mut change: i16 = (((((adjustedAngle) as i32) - ((self.angleP) as i32))) as i16);
        self.angleP = adjustedAngle.clone();
        jcall!(gameLayer).setRotation(change.clone());
    }
    

    pub fn Angle1(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> i16 {
        return self.angleP.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn Angle(&mut self) -> i16 {
        return self.angleP.clone();
    }
    

    pub fn Variable(&mut self, mut value: i32) -> i32 {
        return value.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn Variable_float(&mut self, mut value: f32) -> f32 {
        return value.clone();
    }
    

    pub fn VariableChildCount(&mut self, mut array: Vec<i32>) -> i32 {
        return (array.len() as i32).clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn VariableChildCount_StringArray(&mut self, mut array: Vec<String>) -> i32 {
        return (array.len() as i32).clone();
    }
    

    pub fn ObjectName(&mut self) -> String {
        return self.name.clone();
    }
    

    pub fn reset(&mut self) {
    }
    

    pub fn getBehavior(&mut self, mut index: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn>>> {
        return { let reference = (self.behaviorArray[(index) as usize]).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn, _>(&reference).expect("ClassCastException: GDBehavior")) };
    }
    

    pub fn toShortString(&mut self) -> String {
        let mut commonSeps: Option<Rc<RefCell<CommonSeps>>> = CommonSeps::getInstance();
        let mut gdObjectStrings: Option<Rc<RefCell<GDObjectStrings>>> = GDObjectStrings::getInstance();
        let mut positionStrings: Option<Rc<RefCell<PositionStrings>>> = PositionStrings::getInstance();
        let mut commonLabels: Option<Rc<RefCell<CommonLabels>>> = CommonLabels::getInstance();
        let mut stringBuilder: Option<Rc<RefCell<StringMaker>>> = StringMaker::new();
        return jcall!(stringBuilder).append(({ let java_field = jcall!(gdObjectStrings).GDOBJECT.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).COLON.clone(); java_field }).clone()).append(self.name.clone()).append(({ let java_field = jcall!(commonSeps).SPACE.clone(); java_field }).clone()).append(({ let java_field = jcall!(positionStrings).X_LABEL.clone(); java_field }).clone()).appendint(self.xP.clone()).append(({ let java_field = jcall!(positionStrings).Y_LABEL.clone(); java_field }).clone()).appendint(self.yP.clone()).append(({ let java_field = jcall!(commonLabels).WIDTH_LABEL.clone(); java_field }).clone()).appendint(self.width.clone()).append(({ let java_field = jcall!(commonLabels).HEIGHT_LABEL.clone(); java_field }).clone()).appendint(self.height.clone()).toString();
    }
    

    pub fn toString(&mut self) -> String {
        let mut commonSeps: Option<Rc<RefCell<CommonSeps>>> = CommonSeps::getInstance();
        let mut graphicsStrings: Option<Rc<RefCell<GraphicsStrings>>> = GraphicsStrings::getInstance();
        let mut positionStrings: Option<Rc<RefCell<PositionStrings>>> = PositionStrings::getInstance();
        let mut commonLabels: Option<Rc<RefCell<CommonLabels>>> = CommonLabels::getInstance();
        let mut gdObjectStrings: Option<Rc<RefCell<GDObjectStrings>>> = GDObjectStrings::getInstance();
        let mut stringBuilder: Option<Rc<RefCell<StringMaker>>> = StringMaker::new();
        return jcall!(stringBuilder).append(({ let java_field = jcall!(gdObjectStrings).GDOBJECT.clone(); java_field }).clone()).append(({ let java_field = jcall!(CommonSeps::getInstance()).COLON.clone(); java_field }).clone()).append(self.name.clone()).appendint(self.hashCode()).append(({ let java_field = jcall!(commonSeps).SPACE.clone(); java_field }).clone()).append(({ let java_field = jcall!(positionStrings).X_LABEL.clone(); java_field }).clone()).appendint(self.xP.clone()).append(({ let java_field = jcall!(positionStrings).Y_LABEL.clone(); java_field }).clone()).appendint(self.yP.clone()).append(({ let java_field = jcall!(commonSeps).SPACE.clone(); java_field }).clone()).append(({ let java_field = jcall!(positionStrings).Z_LABEL.clone(); java_field }).clone()).appendint(self.zOrder.clone()).append(({ let java_field = jcall!(commonSeps).SPACE.clone(); java_field }).clone()).append(({ let java_field = jcall!(commonLabels).WIDTH_LABEL.clone(); java_field }).clone()).appendint(self.width.clone()).append(({ let java_field = jcall!(commonSeps).SPACE.clone(); java_field }).clone()).append(({ let java_field = jcall!(commonLabels).HEIGHT_LABEL.clone(); java_field }).clone()).appendint(self.height.clone()).append(({ let java_field = jcall!(commonSeps).SPACE.clone(); java_field }).clone()).append(({ let java_field = jcall!(commonLabels).WIDTH_LABEL.clone(); java_field }).clone()).appendint(self.halfWidth.clone()).append(({ let java_field = jcall!(commonSeps).SPACE.clone(); java_field }).clone()).append(({ let java_field = jcall!(commonLabels).HEIGHT_LABEL.clone(); java_field }).clone()).appendint(self.halfHeight.clone()).append(({ let java_field = jcall!(commonSeps).SPACE.clone(); java_field }).clone()).append(({ let java_field = jcall!(graphicsStrings).ANIMATION.clone(); java_field }).clone()).appendint(self.animation.clone()).append(({ let java_field = jcall!(commonSeps).SPACE.clone(); java_field }).clone()).append(({ let java_field = jcall!(graphicsStrings).ANGLE.clone(); java_field }).clone()).append(({ let java_field = jcall!(commonSeps).COLON.clone(); java_field }).clone()).appendint(((self.angleP) as i32).clone()).append(({ let java_field = jcall!(commonSeps).SPACE.clone(); java_field }).clone()).append(({ let java_field = jcall!(graphicsStrings).MOVEMENT_ANGLE.clone(); java_field }).clone()).append(({ let java_field = jcall!(commonSeps).COLON.clone(); java_field }).clone()).appendint(self.movement_angle.clone()).append(({ let java_field = jcall!(commonSeps).SPACE.clone(); java_field }).clone()).append(({ let java_field = jcall!(graphicsStrings).ROTATION.clone(); java_field }).clone()).append(({ let java_field = jcall!(commonSeps).COLON.clone(); java_field }).clone()).appendfloat(self.rotationP.clone()).append(({ let java_field = jcall!(commonSeps).SPACE.clone(); java_field }).clone()).append(({ let java_field = jcall!(graphicsStrings).OPACITY.clone(); java_field }).clone()).append(({ let java_field = jcall!(commonSeps).COLON.clone(); java_field }).clone()).appendfloat(self.opacity.clone()).toString();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDObject ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            logUtil: None,
            noDecimalTrigTable: None,
            initialVariables: None,
            name: String::new(),
            r#type: String::new(),
            behaviorArray: Vec::new(),
            isBehaviorEnabledArray: Vec::new(),
            hasBehaviorArray: Vec::new(),
            offsetBehavior: None,
            xP: 0,
            yP: 0,
            zOrder: 0,
            placementDepthBase: 0,
            gdLayerName: String::new(),
            sharedFrame: Vec::new(),
            rotationP: 0.0_f32,
            rotationZP: 0.0_f32,
            angleP: 0,
            movement_angle: 0,
            scaleX: 0.0_f32,
            scaleY: 0.0_f32,
            initScaleX: 0.0_f32,
            initScaleY: 0.0_f32,
            customScale: 0.0_f32,
            maskAnchorX: 0.0,
            maskAnchorY: 0.0,
            animation: 0,
            video: None,
            turrets: Vec::new(),
            timeScale: 0.0_f32,
            animationMixingDuration: 0.0_f32,
            opacity: 0.0_f32,
            basicColor: None,
            widthAtInitialScale: 0,
            heightAtInitialScale: 0,
            width: 0,
            height: 0,
            halfWidth: 0,
            halfHeight: 0,
            updateSinceSetAngle: false,
            forceAngle: 0,
            remainderX: 0.0,
            remainderY: 0.0,
            centeredParts: Vec::new(),
            animationParts: Vec::new(),
            orbitSurface: false,
            boxOriginX: 0.0,
            boxOriginY: 0.0,
            centerAtOrigin: false,
            offsetX: 0.0_f32,
            offsetY: 0.0_f32,
        }
    }
}
pub trait GDObjectDyn: std::any::Any {
    fn as_GDObject(&self) -> &GDObject;
    fn as_GDObject_mut(&mut self) -> &mut GDObject;
    fn configureTurret(&mut self, mut name: String, mut minimum: f64, mut maximum: f64, mut speedMax: f64, mut acceleration: f64, mut deceleration: f64, mut rotate: bool) { GDObject::configureTurret(self.as_GDObject_mut(), name, minimum, maximum, speedMax, acceleration, deceleration, rotate) }
    fn turret(&mut self, mut name: String) -> Option<Rc<RefCell<GDTurret>>> { GDObject::turret(self.as_GDObject_mut(), name) }
    fn configureClip(&mut self, mut frames: i32, mut strip: i32, mut rate: f64, mut r#loop: bool, mut volume: f64) { GDObject::configureClip(self.as_GDObject_mut(), frames, strip, rate, r#loop, volume) }
    fn updateScale(&mut self, mut scaleX: f32, mut scaleY: f32) { GDObject::updateScale(self.as_GDObject_mut(), scaleX, scaleY) }
    fn updateSize(&mut self, mut width: i32, mut height: i32) { GDObject::updateSize(self.as_GDObject_mut(), width, height) }
    fn hasEffect(&mut self, mut name: String) -> bool { GDObject::hasEffect(self.as_GDObject_mut(), name) }
    fn usesMultipleDirections(&mut self) -> bool { GDObject::usesMultipleDirections(self.as_GDObject_mut()) }
    fn Direction(&mut self) -> i32 { GDObject::Direction(self.as_GDObject_mut()) }
    fn Animation(&mut self) -> i32 { GDObject::Animation(self.as_GDObject_mut()) }
    fn directionOrAngle(&mut self) -> i32 { GDObject::directionOrAngle(self.as_GDObject_mut()) }
    fn ForceAngle(&mut self) -> i32 { GDObject::ForceAngle(self.as_GDObject_mut()) }
    fn animationFrameCount(&mut self) -> i32 { GDObject::animationFrameCount(self.as_GDObject_mut()) }
    fn setAnimationByIndex(&mut self, mut index: i32) -> bool { GDObject::setAnimationByIndex(self.as_GDObject_mut(), index) }
    fn getAnimationFromIndex(&mut self, mut index: i32) -> String { GDObject::getAnimationFromIndex(self.as_GDObject_mut(), index) }
    fn getAnimation(&mut self, mut animationName: String) -> String { GDObject::getAnimation(self.as_GDObject_mut(), animationName) }
    fn setAnimation(&mut self, mut animationName: String) -> bool { GDObject::setAnimation(self.as_GDObject_mut(), animationName) }
    fn Width(&mut self, mut graphicsCanBeNull: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) -> i32 { GDObject::Width(self.as_GDObject_mut(), graphicsCanBeNull) }
    fn Height(&mut self, mut graphicsCanBeNull: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) -> i32 { GDObject::Height(self.as_GDObject_mut(), graphicsCanBeNull) }
    fn addX(&mut self, mut change: f64) { GDObject::addX(self.as_GDObject_mut(), change) }
    fn addY(&mut self, mut change: f64) { GDObject::addY(self.as_GDObject_mut(), change) }
    fn X(&mut self) -> i32 { GDObject::X(self.as_GDObject_mut()) }
    fn Y(&mut self) -> i32 { GDObject::Y(self.as_GDObject_mut()) }
    fn AngleToObject(&mut self, mut other: Option<Rc<RefCell<dyn GDObjectDyn>>>) -> i32 { GDObject::AngleToObject(self.as_GDObject_mut(), other) }
    fn AngleToPosition(&mut self, mut x: i32, mut y: i32) -> i32 { GDObject::AngleToPosition(self.as_GDObject_mut(), x, y) }
    fn BoundingBoxLeft(&mut self) -> i32 { GDObject::BoundingBoxLeft(self.as_GDObject_mut()) }
    fn BoundingBoxBottom(&mut self) -> i32 { GDObject::BoundingBoxBottom(self.as_GDObject_mut()) }
    fn BoundingBoxTop(&mut self) -> i32 { GDObject::BoundingBoxTop(self.as_GDObject_mut()) }
    fn XFromAngleAndDistance(&mut self, mut degrees: f64, mut distance: f64) -> f64 { GDObject::XFromAngleAndDistance(self.as_GDObject_mut(), degrees, distance) }
    fn YFromAngleAndDistance(&mut self, mut degrees: f64, mut distance: f64) -> f64 { GDObject::YFromAngleAndDistance(self.as_GDObject_mut(), degrees, distance) }
    fn BoundingBoxCenterX(&mut self) -> i32 { GDObject::BoundingBoxCenterX(self.as_GDObject_mut()) }
    fn BoundingBoxCenterY(&mut self) -> i32 { GDObject::BoundingBoxCenterY(self.as_GDObject_mut()) }
    fn BoundingBoxRight(&mut self) -> i32 { GDObject::BoundingBoxRight(self.as_GDObject_mut()) }
    fn ScaleX(&mut self) -> f32 { GDObject::ScaleX(self.as_GDObject_mut()) }
    fn ScaleY(&mut self) -> f32 { GDObject::ScaleY(self.as_GDObject_mut()) }
    fn collisionParts(&mut self) -> Vec<Vec<f64>> { GDObject::collisionParts(self.as_GDObject_mut()) }
    fn intersectsCenteredParts(&mut self, mut r#box: Option<Rc<RefCell<dyn GDObjectDyn>>>) -> bool { GDObject::intersectsCenteredParts(self.as_GDObject_mut(), r#box) }
    fn rotateAboutOrigin(&mut self, mut originX: f64, mut originY: f64) { GDObject::rotateAboutOrigin(self.as_GDObject_mut(), originX, originY) }
    fn CenterX(&mut self) -> i32 { GDObject::CenterX(self.as_GDObject_mut()) }
    fn CenterY(&mut self) -> i32 { GDObject::CenterY(self.as_GDObject_mut()) }
    fn X2(&mut self) -> i32 { GDObject::X2(self.as_GDObject_mut()) }
    fn Y2(&mut self) -> i32 { GDObject::Y2(self.as_GDObject_mut()) }
    fn PointX(&mut self, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>) -> i32 { GDObject::PointX(self.as_GDObject_mut(), point) }
    fn PointY(&mut self, mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>>) -> i32 { GDObject::PointY(self.as_GDObject_mut(), point) }
    fn setAngle(&mut self, mut angle: i16) { GDObject::setAngle(self.as_GDObject_mut(), angle) }
    fn setAngle2(&mut self, mut angle: i16, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) { GDObject::setAngle2(self.as_GDObject_mut(), angle, gameLayer) }
    fn Angle1(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> i16 { GDObject::Angle1(self.as_GDObject_mut(), gameLayer) }
    fn Angle(&mut self) -> i16 { GDObject::Angle(self.as_GDObject_mut()) }
    fn ObjectName(&mut self) -> String { GDObject::ObjectName(self.as_GDObject_mut()) }
    fn reset(&mut self) { GDObject::reset(self.as_GDObject_mut()) }
    fn getBehavior(&mut self, mut index: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn>>> { GDObject::getBehavior(self.as_GDObject_mut(), index) }
    fn toShortString(&mut self) -> String { GDObject::toShortString(self.as_GDObject_mut()) }
    fn toString(&mut self) -> String { GDObject::toString(self.as_GDObject_mut()) }
}
impl GDObjectDyn for GDObject {
    fn as_GDObject(&self) -> &GDObject { self }
    fn as_GDObject_mut(&mut self) -> &mut GDObject { self }
}


