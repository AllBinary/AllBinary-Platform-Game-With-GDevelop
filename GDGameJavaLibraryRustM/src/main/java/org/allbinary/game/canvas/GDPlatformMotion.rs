// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::IdentityHashMap::IdentityHashMap;
use crate::java::util::WeakHashMap::WeakHashMap;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDMutableGrid::GDMutableGrid;
use crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing;
use crate::org::allbinary::game::layer::GDMarchingField::GDMarchingField;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::java::lang::Exception::*;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
pub struct GDPlatformMotion {
    pub bodies: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<Body>>>>>>>,
    pub bounds: Option<Rc<RefCell<IdentityHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, Vec<i32>>>>>,
    pub surfaces: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub ladders: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDPlatformMotion
impl crate::java::lang::JavaCycles::JavaTrace for GDPlatformMotion {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.bodies, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.bounds, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.surfaces, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.ladders, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.bodies);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.bounds);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.surfaces);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.ladders);
    }
}

pub static GDPlatformMotion_WHOLE_OBJECT: crate::JavaStatic<Vec<i32>> = crate::JavaStatic::new(|| vec![0; (0) as usize]);

impl GDPlatformMotion {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            bodies: None,
            bounds: None,
            surfaces: None,
            ladders: None,
        };
        this.bodies = WeakHashMap::new();
        this.bounds = IdentityHashMap::new();
        this.surfaces = ArrayList::new();
        this.ladders = ArrayList::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn body(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Option<Rc<RefCell<Body>>> {
        if !jcall!(self.bodies).containsKey(layer.clone()) {
            jcall!(self.bodies).put(layer.clone(), Body::new());
        }
        return jcall!(self.bodies).get(layer.clone());
    }
    

    pub fn reset(&mut self) {
        jcall!(self.surfaces).clear();
        jcall!(self.ladders).clear();
        jcall!(self.bodies).clear();
        jcall!(self.bounds).clear();
    }
    

    pub fn beginFrame(&mut self) {
        jcall!(self.surfaces).clear();
        jcall!(self.ladders).clear();
    }
    

    pub fn addLadders(&mut self, mut platforms: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) {
        jcall!(self.ladders).add(crate::java::lang::JavaSelf::java_box_reference(platforms.clone()));
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn addLadders2(&mut self, mut platforms: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut rectangles: Vec<i32>) {
        self.addLadders(platforms.clone());
        jcall!(self.bounds).put(platforms.clone(), rectangles.clone());
    }
    

    // throws Exception
    pub fn addJumpThroughTiles(&mut self, mut platforms: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut rectangles: Vec<i32>) {
        self.addSurfaces2(platforms.clone(), rectangles.clone());
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(platforms)) }; java_bound }) {
            { let java_arguments = ({ let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(platforms), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) }, true,); self.jumpThrough(java_arguments.0, java_arguments.1) };
        }
    }
    

    pub fn onLadder(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return ({ let java_field = jcall!(self.body(layer.clone())).climbing.clone(); java_field }).clone();
    }
    

    // throws Exception
    pub fn nearLadder(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        let mut mid: i32 = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) + ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) / 2;
        {
            let java_list = (self.ladders).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut list: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(list)) }; java_bound }) {
                let mut ladder: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(list), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
                if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(ladder)) } {
                    continue;
                }
                if jcall!(self.bounds).containsKey(list.clone()) {
                    let mut rectangles: Vec<i32> = jcall!(self.bounds).get(list.clone());
                    for r in (0..(rectangles.len() as i32)).step_by((4) as usize) {
                        let mut left: i32 = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(ladder)) }) + rectangles[(r) as usize];
                        let mut top: i32 = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(ladder)) }) + rectangles[(r + 1) as usize];
                        if ({ let java_value = mid >= left && mid < left + rectangles[(r + 2) as usize] && ({ let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(layer)) }) > top; java_value }) && ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) < top + rectangles[(r + 3) as usize] {
                            return true;
                        }
                    }
                    continue;
                }
                if ({ let java_value = ({ let java_value = ({ let java_value = mid >= { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(ladder)) }; java_value }) && mid < { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(ladder)) }; java_value }) && ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(layer)) }; java_value }) > { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(ladder)) }; java_value }) && ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }; java_value }) < { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(ladder)) } {
                    return true;
                }
            }
            }
        }
        return false;
    }
    

    pub fn addSurfaces(&mut self, mut platforms: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) {
        jcall!(self.surfaces).add(crate::java::lang::JavaSelf::java_box_reference(platforms.clone()));
    }
    

    pub fn contains(&mut self, mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32) -> bool {
        {
            let java_iterable = (jcall!(self.bounds).keySet()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut list: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if !jcall!(list).contains(crate::java::lang::JavaSelf::java_box_reference(target.clone())) {
                continue;
            }
            let mut rectangles: Vec<i32> = jcall!(self.bounds).get(list.clone());
            for r in (0..(rectangles.len() as i32)).step_by((4) as usize) {
                let mut left: i32 = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(target)) }) + rectangles[(r) as usize];
                let mut top: i32 = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(target)) }) + rectangles[(r + 1) as usize];
                if x >= left && x < left + rectangles[(r + 2) as usize] && y >= top && y < top + rectangles[(r + 3) as usize] {
                    return true;
                }
            }
            return false;
            }
        }
        return ({ let java_value = ({ let java_value = ({ let java_value = x >= { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(target)) }; java_value }) && x < { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(target)) }; java_value }) && y >= { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(target)) }; java_value }) && y < { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(target)) };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn addSurfaces2(&mut self, mut platforms: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut rectangles: Vec<i32>) {
        self.addSurfaces(platforms.clone());
        jcall!(self.bounds).put(platforms.clone(), rectangles.clone());
    }
    

    pub fn falling(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return ({ let java_field = jcall!(self.body(layer.clone())).vy.clone(); java_field }) > 0.0;
    }
    

    pub fn grounded(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return ({ let java_field = jcall!(self.body(layer.clone())).grounded.clone(); java_field }).clone();
    }
    

    pub fn markFootOrigin(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(self.body(layer.clone())).footOrigin = true;
    }
    

    pub fn canJump(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        return !({ let java_field = jcall!(body).paused.clone(); java_field }) && (({ let java_field = jcall!(body).canJump.clone(); java_field }) || ({ let java_field = jcall!(body).remainingMillis.clone(); java_field }) > 0_i64);
    }
    

    pub fn allowJump(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(self.body(layer.clone())).canJump = true;
    }
    

    pub fn jumpSpeed(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        return ({ let java_field = jcall!(self.body(layer.clone())).jumpSpeed.clone(); java_field }).clone();
    }
    

    // throws Exception
    pub fn configureEvaluator(&mut self, mut characters: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut gravity: f64, mut maxFall: f64, mut maxSpeed: f64, mut sustain: f64, mut height: f64) {
        for index in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(characters)) }; java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(characters), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
            if ({ let java_field = jcall!(body).evaluator.clone(); java_field }) {
                continue;
            }
            jcall!(body).evaluator = true;
            jcall!(body).gravity = gravity.clone();
            jcall!(body).maxFall = maxFall.clone();
            jcall!(body).maxSpeed = maxSpeed.clone();
            self.setJumpSustain(layer.clone(), sustain.clone());
            self.jumpHeight(layer.clone(), height.clone());
        }
    }
    

    pub fn gravity(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        return ({ let java_field = jcall!(self.body(layer.clone())).gravity.clone(); java_field }).clone();
    }
    

    pub fn maxFall(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        return ({ let java_field = jcall!(self.body(layer.clone())).maxFall.clone(); java_field }).clone();
    }
    

    pub fn sustain(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        return ({ let java_field = jcall!(self.body(layer.clone())).sustainDuration.clone(); java_field }).clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn gravity2(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut value: f64) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        jcall!(body).gravity = ((0) as f64).max((value) as f64);
        jcall!(body).customGravity = true;
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn maxFall2(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut value: f64) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        jcall!(body).maxFall = ((0) as f64).max((value) as f64);
        jcall!(body).customMaxFall = true;
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn sustain2(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut value: f64) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        jcall!(body).sustainDuration = ((0) as f64).max((value) as f64);
        jcall!(body).customSustain = true;
    }
    

    pub fn jumpHeight(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut height: f64) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        { let java_arguments = (layer.clone(), GDPlatformerTrajectory::GDPlatformerTrajectory::speedForHeight(height.clone(), ({ let java_field = jcall!(body).sustainDuration.clone(); java_field }).clone(), ({ let java_field = jcall!(body).gravity.clone(); java_field }).clone(), ({ let java_field = jcall!(body).maxFall.clone(); java_field }).clone()),); self.jumpSpeed2(java_arguments.0, java_arguments.1) };
    }
    

    pub fn drawJump(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut painter: Option<Rc<RefCell<GDPrimitiveDrawing>>>) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        let mut frequency: i32 = 30;
        let mut samples: i32 = 3 * frequency;
        let mut x: Vec<i32> = vec![0; (samples) as usize];
        let mut held: Vec<i32> = vec![0; (samples) as usize];
        let mut released: Vec<i32> = vec![0; (samples) as usize];
        let mut speed: f64 = self.maximumSpeed(layer.clone());
        for index in (0..samples) {
            let mut time: f64 = ((index) as f64) / ((frequency) as f64);
            x[(index) as usize] = ((((speed * time) as f64).round() as i64) as i32);
            held[(index) as usize] = ((((GDPlatformerTrajectory::GDPlatformerTrajectory::jumpY(time.clone(), ({ let java_field = jcall!(body).sustainDuration.clone(); java_field }).clone(), ({ let java_field = jcall!(body).jumpSpeed.clone(); java_field }).clone(), ({ let java_field = jcall!(body).gravity.clone(); java_field }).clone(), ({ let java_field = jcall!(body).maxFall.clone(); java_field }).clone())) as f64).round() as i64) as i32);
            released[(index) as usize] = ((((GDPlatformerTrajectory::GDPlatformerTrajectory::jumpY(time.clone(), 0.0, ({ let java_field = jcall!(body).jumpSpeed.clone(); java_field }).clone(), ({ let java_field = jcall!(body).gravity.clone(); java_field }).clone(), ({ let java_field = jcall!(body).maxFall.clone(); java_field }).clone())) as f64).round() as i64) as i32);
        }
        jcall!(painter).drawBand(x.clone(), held.clone(), released.clone());
    }
    

    pub fn evaluateJump(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut property: String, mut value: f64, mut sustain: f64) -> f64 {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        let mut speed: f64 = ({ let java_field = jcall!(body).jumpSpeed.clone(); java_field }).clone();
        if (property == String::from("JumpY")) {
            return GDPlatformerTrajectory::GDPlatformerTrajectory::jumpY(value.clone(), sustain.clone(), speed.clone(), ({ let java_field = jcall!(body).gravity.clone(); java_field }).clone(), ({ let java_field = jcall!(body).maxFall.clone(); java_field }).clone());
        }
        if (property == String::from("JumpPeakTime")) || (property == String::from("JumpPeakY")) {
            let mut peak: f64 = GDPlatformerTrajectory::GDPlatformerTrajectory::peakTime(sustain.clone(), speed.clone(), ({ let java_field = jcall!(body).gravity.clone(); java_field }).clone(), ({ let java_field = jcall!(body).maxFall.clone(); java_field }).clone());
            return (if (property == String::from("JumpPeakTime")) { peak.clone() } else { GDPlatformerTrajectory::GDPlatformerTrajectory::jumpY(peak.clone(), sustain.clone(), speed.clone(), ({ let java_field = jcall!(body).gravity.clone(); java_field }).clone(), ({ let java_field = jcall!(body).maxFall.clone(); java_field }).clone()) });
        }
        return GDPlatformerTrajectory::GDPlatformerTrajectory::crossingTime(value.clone(), (property == String::from("JumpDownTime")), sustain.clone(), speed.clone(), ({ let java_field = jcall!(body).gravity.clone(); java_field }).clone(), ({ let java_field = jcall!(body).maxFall.clone(); java_field }).clone());
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn jumpSpeed2(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut value: f64) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        jcall!(body).jumpSpeed = ((0) as f64).max((value) as f64);
        jcall!(body).customJumpSpeed = true;
    }
    

    pub fn coyoteTime(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut seconds: f64) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        if ({ let java_field = jcall!(body).initialStep.clone(); java_field }) {
            jcall!(body).canJump = false;
        }
        jcall!(body).graceMillis = (0_i64).max(((seconds * 1000.0) as f64).round() as i64);
    }
    

    pub fn canCoyoteJump(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return ({ let java_field = jcall!(self.body(layer.clone())).remainingMillis.clone(); java_field }) > 0_i64;
    }
    

    pub fn jumping(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return ({ let java_value = !self.onLadder(layer.clone()); java_value }) && ({ let java_field = jcall!(self.body(layer.clone())).vy.clone(); java_field }) < 0.0;
    }
    

    pub fn hasBodies(&mut self) -> bool {
        return !jcall!(self.bodies).isEmpty();
    }
    

    pub fn usesLayerBounds(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return ({ let java_value = jcall!(self.bodies).containsKey(layer.clone()); java_value }) && ({ let java_field = jcall!(self.body(layer.clone())).maxSpeed.clone(); java_field }) > 0.0;
    }
    

    pub fn horizontalSpeed(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        return ({ let java_field = jcall!(self.body(layer.clone())).vx.clone(); java_field }).clone();
    }
    

    pub fn moving(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        return ({ let java_field = jcall!(body).vx.clone(); java_field }) != 0.0 || ({ let java_field = jcall!(body).vy.clone(); java_field }) != 0.0 || ({ let java_field = jcall!(body).r#move.clone(); java_field }) != 0;
    }
    

    pub fn movingEvenALittle(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        return ({ let java_field = jcall!(body).vx.clone(); java_field }) != 0.0 || ({ let java_field = jcall!(body).vy.clone(); java_field }) != 0.0;
    }
    

    pub fn setMaximumSpeed(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut value: f64) {
        jcall!(self.body(layer.clone())).speedLimit = ((0) as f64).max((value) as f64);
    }
    

    pub fn maximumSpeed(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        return (if ({ let java_field = jcall!(body).speedLimit.clone(); java_field }) >= 0.0 { ({ let java_field = jcall!(body).speedLimit.clone(); java_field }).clone() } else { ({ let java_field = jcall!(body).maxSpeed.clone(); java_field }).clone() });
    }
    

    pub fn ignoreControls(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut ignore: bool) {
        jcall!(self.body(layer.clone())).ignoreControls = ignore.clone();
    }
    

    pub fn jumpThrough(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut jumpThrough: bool) {
        jcall!(self.body(layer.clone())).jumpThrough = jumpThrough.clone();
    }
    

    pub fn active(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut active: bool) {
        jcall!(self.body(layer.clone())).paused = !active;
    }
    

    pub fn configureDive(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut speed: f64, mut gravity: f64, mut limit: f64) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        jcall!(body).diveSpeed = speed.clone();
        jcall!(body).diveGravity = gravity.clone();
        jcall!(body).diveLimit = limit.clone();
    }
    

    pub fn configureDash(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut initial: f64, mut acceleration: f64, mut maximum: f64, mut gravity: f64, mut minimumTime: f64, mut maximumTime: f64) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        jcall!(body).dashInitial = initial.clone();
        jcall!(body).dashAcceleration = acceleration.clone();
        jcall!(body).dashMax = maximum.clone();
        jcall!(body).dashGravity = gravity.clone();
        jcall!(body).minDuration = minimumTime.clone();
        jcall!(body).maxDuration = maximumTime.clone();
    }
    

    pub fn dash(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(self.body(layer.clone())).dashHeld = true;
    }
    

    pub fn dive(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        if !({ let java_field = jcall!(body).paused.clone(); java_field }) && !({ let java_field = jcall!(body).grounded.clone(); java_field }) && !({ let java_field = jcall!(body).diving.clone(); java_field }) && ({ let java_field = jcall!(body).vy.clone(); java_field }) != 0.0 {
            jcall!(body).requestDive = true;
        }
    }
    

    pub fn setJumpSustain(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut seconds: f64) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        if !({ let java_field = jcall!(body).customSustain.clone(); java_field }) {
            jcall!(body).sustainDuration = ((0) as f64).max((seconds) as f64);
        }
    }
    

    pub fn mapControls(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut up: String, mut left: String, mut down: String, mut right: String, mut jump: String) {
        jcall!(self.body(layer.clone())).controls = vec![up.clone(), left.clone(), down.clone(), right.clone(), jump.clone()];
    }
    

    pub fn remappedControls(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut defaults: bool) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        if (({ let java_field = jcall!(body).controls.clone(); java_field }).len() as i32) == 0 {
            if defaults {
                self.defaultControls(layer.clone(), state.clone());
            }
            return;
        }
        if ({ let java_field = jcall!(body).ignoreControls.clone(); java_field }) || ({ let java_field = jcall!(body).paused.clone(); java_field }) {
            return;
        }
        if jcall!(state).held(jcall!(body).controls[(0) as usize].clone()) {
            self.control(layer.clone(), String::from("Up"));
        }
        if jcall!(state).held(jcall!(body).controls[(1) as usize].clone()) {
            self.control(layer.clone(), String::from("Left"));
        }
        if jcall!(state).held(jcall!(body).controls[(2) as usize].clone()) {
            self.control(layer.clone(), String::from("Down"));
        }
        if jcall!(state).held(jcall!(body).controls[(3) as usize].clone()) {
            self.control(layer.clone(), String::from("Right"));
        }
        jcall!(body).jumpHeld = { let assigned = jcall!(state).held(jcall!(body).controls[(4) as usize].clone()); assigned };
        if jcall!(state).justPressed(jcall!(body).controls[(4) as usize].clone()) {
            self.control(layer.clone(), String::from("Jump"));
        }
    }
    

    pub fn defaultControls(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut state: Option<Rc<RefCell<GDInstructionState>>>) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        if ({ let java_field = jcall!(body).ignoreControls.clone(); java_field }) || ({ let java_field = jcall!(body).paused.clone(); java_field }) {
            return;
        }
        if !jcall!(self.ladders).isEmpty() {
            if jcall!(state).held(String::from("Up")) {
                self.control(layer.clone(), String::from("Up"));
            }
            if jcall!(state).held(String::from("Down")) {
                self.control(layer.clone(), String::from("Down"));
            }
        }
        if jcall!(state).held(String::from("Left")) {
            self.control(layer.clone(), String::from("Left"));
        }
        if jcall!(state).held(String::from("Right")) {
            self.control(layer.clone(), String::from("Right"));
        }
        jcall!(body).jumpHeld = ({ let java_value = ({ let java_value = jcall!(state).held(String::from("Space")); java_value }) || jcall!(state).held(String::from("Up")); java_value }) || jcall!(state).held(String::from("LShift"));
        if ({ let java_value = ({ let java_value = jcall!(state).justPressed(String::from("Space")); java_value }) || jcall!(state).justPressed(String::from("Up")); java_value }) || jcall!(state).justPressed(String::from("LShift")) {
            self.control(layer.clone(), String::from("Jump"));
        }
    }
    

    pub fn touchControls(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut mapper: String, mut sticks: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut buttons: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        if ({ let java_field = jcall!(body).paused.clone(); java_field }) || !jcall!(state).enabled(layer.clone(), mapper.clone()) {
            jcall!(body).touchJumpHeld = false;
            return;
        }
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(sticks)) }; java_bound }) {
            let mut stick: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(sticks), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if jcall!(state).joystick(stick.clone(), false) <= 0.2 {
                continue;
            }
            let mut direction: f64 = jcall!(state).joystick(stick.clone(), true);
            let mut angle: f64 = (direction.clone()).abs();
            if angle < 67.5 {
                self.control(layer.clone(), String::from("Right"));
            }
            if angle > 112.5 {
                self.control(layer.clone(), String::from("Left"));
            }
            if !jcall!(self.ladders).isEmpty() && angle > 22.5 && angle < 157.5 {
                self.control(layer.clone(), (if direction < 0.0 { String::from("Up") } else { String::from("Down") }));
            }
            break;
        }
        let mut pressed: bool = jcall!(state).pressingAny(buttons.clone());
        if pressed && !({ let java_field = jcall!(body).touchJumpHeld.clone(); java_field }) {
            self.control(layer.clone(), String::from("Jump"));
        }
        jcall!(body).touchJumpHeld = pressed.clone();
        jcall!(body).jumpHeld |= pressed.clone();
    }
    

    pub fn control(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut command: String) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        if String::from("Jump").eq_ignore_ascii_case(&command.clone()) {
            jcall!(body).jump = true;
            jcall!(body).jumpHeld = true;
        }
        if String::from("Ladder").eq_ignore_ascii_case(&command.clone()) {
            jcall!(body).grabLadder = true;
        }
        if String::from("Up").eq_ignore_ascii_case(&command.clone()) {
            jcall!(body).climb = -1;
        }
        if String::from("Down").eq_ignore_ascii_case(&command.clone()) {
            jcall!(body).climb = 1;
        }
        if String::from("Right").eq_ignore_ascii_case(&command.clone()) {
            jcall!(body).r#move += 1;
        }
        if String::from("Left").eq_ignore_ascii_case(&command.clone()) {
            jcall!(body).r#move -= 1;
        }
    }
    

    // throws Exception
    pub fn step(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut elapsed: i64, mut gravity: f64, mut maxFall: f64, mut jump: f64, mut maxSpeed: f64, mut acceleration: f64, mut deceleration: f64) {
        if elapsed <= 0_i64 || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
            return;
        }
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        if !({ let java_field = jcall!(body).customJumpSpeed.clone(); java_field }) {
            jcall!(body).jumpSpeed = jump.clone();
        }
        if !({ let java_field = jcall!(body).customGravity.clone(); java_field }) {
            jcall!(body).gravity = gravity.clone();
        }
        if !({ let java_field = jcall!(body).customMaxFall.clone(); java_field }) {
            jcall!(body).maxFall = maxFall.clone();
        }
        if ({ let java_field = jcall!(body).paused.clone(); java_field }) {
            return;
        }
        jcall!(body).maxSpeed = maxSpeed.clone();
        let mut limit: f64 = self.maximumSpeed(layer.clone());
        let mut seconds: f64 = (((elapsed).min(100_i64)) as f64) / 1000.0;
        if ({ let java_field = jcall!(body).remainingMillis.clone(); java_field }) > 0_i64 {
            jcall!(body).remainingMillis = { let assigned = (0_i64).max(({ let java_field = jcall!(body).remainingMillis.clone(); java_field }) - elapsed); assigned };
        }
        let mut ladder: bool = ({ let java_value = (!jcall!(self.ladders).isEmpty() && (({ let java_field = jcall!(body).climbing.clone(); java_field }) || ({ let java_field = jcall!(body).grabLadder.clone(); java_field }) || ({ let java_field = jcall!(body).climb.clone(); java_field }) != 0)); java_value }) && self.nearLadder(layer.clone());
        jcall!(body).climbing = { let assigned = ladder && (!({ let java_field = jcall!(body).jump.clone(); java_field }) || ({ let java_field = jcall!(body).climb.clone(); java_field }) != 0); assigned };
        jcall!(body).grabLadder = false;
        if ({ let java_field = jcall!(body).climbing.clone(); java_field }) {
            jcall!(body).jump = false;
            jcall!(body).canJump = true;
            jcall!(body).sustainLeft = 0.0;
        }
        let mut takingOff: bool = (({ let java_field = jcall!(body).canJump.clone(); java_field }) || ({ let java_field = jcall!(body).remainingMillis.clone(); java_field }) > 0_i64) && ({ let java_field = jcall!(body).jump.clone(); java_field });
        if takingOff {
            jcall!(body).remainingMillis = 0_i64;
            jcall!(body).vy = { let assigned = -({ let java_field = jcall!(body).jumpSpeed.clone(); java_field }); assigned };
            if ({ let java_field = jcall!(body).evaluator.clone(); java_field }) {
                jcall!(body).flightTime = 0.0;
                jcall!(body).flightSpeed = { let assigned = ({ let java_field = jcall!(body).jumpSpeed.clone(); java_field }).clone(); assigned };
                jcall!(body).flightSustain = { let assigned = ({ let java_field = jcall!(body).sustainDuration.clone(); java_field }).clone(); assigned };
            }
            jcall!(body).sustainLeft = { let assigned = ({ let java_field = jcall!(body).sustainDuration.clone(); java_field }).clone(); assigned };
            jcall!(body).canJump = false;
        }
        jcall!(body).jump = false;
        if !({ let java_field = jcall!(body).dashing.clone(); java_field }) && ({ let java_field = jcall!(body).r#move.clone(); java_field }) != 0 {
            jcall!(body).facing = { let assigned = (if ({ let java_field = jcall!(body).r#move.clone(); java_field }) < 0 { -1 } else { 1 }); assigned };
        }
        if ({ let java_field = jcall!(body).dashHeld.clone(); java_field }) && ({ let java_field = jcall!(body).dashReady.clone(); java_field }) && ({ let java_field = jcall!(body).maxDuration.clone(); java_field }) > 0.0 {
            jcall!(body).dashReady = false;
            jcall!(body).dashing = true;
            jcall!(body).dashTime = 0.0;
            jcall!(body).vx = { let assigned = ((({ let java_field = jcall!(body).facing.clone(); java_field })) as f64) * ({ let java_field = jcall!(body).dashInitial.clone(); java_field }); assigned };
            jcall!(body).vy = 0.0;
            jcall!(body).remainderY = 0.0;
        }
        if ({ let java_field = jcall!(body).dashing.clone(); java_field }) && (({ let java_field = jcall!(body).requestDive.clone(); java_field }) || ({ let java_field = jcall!(body).dashTime.clone(); java_field }) >= ({ let java_field = jcall!(body).maxDuration.clone(); java_field }) || (!({ let java_field = jcall!(body).dashHeld.clone(); java_field }) && ({ let java_field = jcall!(body).dashTime.clone(); java_field }) >= ({ let java_field = jcall!(body).minDuration.clone(); java_field }))) {
            jcall!(body).dashing = false;
        }
        if !({ let java_field = jcall!(body).dashHeld.clone(); java_field }) && ({ let java_field = jcall!(body).grounded.clone(); java_field }) && !({ let java_field = jcall!(body).dashing.clone(); java_field }) {
            jcall!(body).dashReady = true;
        }
        jcall!(body).dashHeld = false;
        if ({ let java_field = jcall!(body).dashing.clone(); java_field }) {
            jcall!(body).dashTime += seconds.clone();
            jcall!(body).vx = { let assigned = ((({ let java_field = jcall!(body).facing.clone(); java_field })) as f64) * (({ let java_field = jcall!(body).dashMax.clone(); java_field })).min((({ let java_field = jcall!(body).vx.clone(); java_field }).clone()).abs() + ({ let java_field = jcall!(body).dashAcceleration.clone(); java_field }) * seconds); assigned };
        } else if ({ let java_field = jcall!(body).r#move.clone(); java_field }) != 0 {
            jcall!(body).vx = { let assigned = (-limit).max((limit).min(({ let java_field = jcall!(body).vx.clone(); java_field }) + ((({ let java_field = jcall!(body).r#move.clone(); java_field }).clone()) as f64).signum() * acceleration * seconds)); assigned };
        } else {
            jcall!(body).vx = { let assigned = ({ let java_value = ((({ let java_field = jcall!(body).vx.clone(); java_field }).clone()) as f64).signum(); java_value }) * ((0) as f64).max(((({ let java_field = jcall!(body).vx.clone(); java_field }).clone()).abs() - deceleration * seconds) as f64); assigned };
        }
        jcall!(body).r#move = 0;
        if ({ let java_field = jcall!(body).requestDive.clone(); java_field }) && ({ let java_field = jcall!(body).diveLimit.clone(); java_field }) > 0.0 {
            jcall!(body).diving = true;
            jcall!(body).remainingMillis = 0_i64;
            jcall!(body).canJump = false;
            jcall!(body).vy = { let assigned = ({ let java_field = jcall!(body).diveSpeed.clone(); java_field }).clone(); assigned };
            jcall!(body).remainderY = 0.0;
        }
        jcall!(body).requestDive = false;
        if !({ let java_field = jcall!(body).jumpHeld.clone(); java_field }) && ({ let java_field = jcall!(body).evaluator.clone(); java_field }) {
            jcall!(body).flightSustain = { let assigned = (({ let java_field = jcall!(body).flightTime.clone(); java_field })).min(({ let java_field = jcall!(body).flightSustain.clone(); java_field })); assigned };
        }
        if !({ let java_field = jcall!(body).jumpHeld.clone(); java_field }) || ({ let java_field = jcall!(body).vy.clone(); java_field }) >= 0.0 || ({ let java_field = jcall!(body).dashing.clone(); java_field }) || ({ let java_field = jcall!(body).diving.clone(); java_field }) {
            jcall!(body).sustainLeft = 0.0;
        }
        jcall!(body).jumpHeld = false;
        let mut sustained: f64 = (seconds).min(({ let java_field = jcall!(body).sustainLeft.clone(); java_field }));
        jcall!(body).sustainLeft -= sustained.clone();
        jcall!(body).remainderX += ({ let java_field = jcall!(body).vx.clone(); java_field }) * seconds;
        if ({ let java_field = jcall!(body).evaluator.clone(); java_field }) && ({ let java_field = jcall!(body).flightSpeed.clone(); java_field }) > 0.0 && !({ let java_field = jcall!(body).diving.clone(); java_field }) && !({ let java_field = jcall!(body).dashing.clone(); java_field }) && !({ let java_field = jcall!(body).climbing.clone(); java_field }) {
            let mut before: f64 = GDPlatformerTrajectory::GDPlatformerTrajectory::jumpY(({ let java_field = jcall!(body).flightTime.clone(); java_field }).clone(), ({ let java_field = jcall!(body).flightSustain.clone(); java_field }).clone(), ({ let java_field = jcall!(body).flightSpeed.clone(); java_field }).clone(), ({ let java_field = jcall!(body).gravity.clone(); java_field }).clone(), ({ let java_field = jcall!(body).maxFall.clone(); java_field }).clone());
            jcall!(body).flightTime += seconds.clone();
            let mut after: f64 = GDPlatformerTrajectory::GDPlatformerTrajectory::jumpY(({ let java_field = jcall!(body).flightTime.clone(); java_field }).clone(), ({ let java_field = jcall!(body).flightSustain.clone(); java_field }).clone(), ({ let java_field = jcall!(body).flightSpeed.clone(); java_field }).clone(), ({ let java_field = jcall!(body).gravity.clone(); java_field }).clone(), ({ let java_field = jcall!(body).maxFall.clone(); java_field }).clone());
            jcall!(body).vy = (after - before) / seconds;
            jcall!(body).remainderY += after - before;
        } else {
            jcall!(body).flightSpeed = 0.0;
            jcall!(body).vy = { let assigned = (if ({ let java_field = jcall!(body).diving.clone(); java_field }) { (({ let java_field = jcall!(body).diveLimit.clone(); java_field })).min(({ let java_field = jcall!(body).vy.clone(); java_field }) + ({ let java_field = jcall!(body).diveGravity.clone(); java_field }) * seconds) } else { (({ let java_field = jcall!(body).maxFall.clone(); java_field })).min(({ let java_field = jcall!(body).vy.clone(); java_field }) + ((if ({ let java_field = jcall!(body).dashing.clone(); java_field }) { ({ let java_field = jcall!(body).dashGravity.clone(); java_field }).clone() } else { ({ let java_field = jcall!(body).gravity.clone(); java_field }).clone() })) * (seconds - sustained)) }); assigned };
            if ({ let java_field = jcall!(body).climbing.clone(); java_field }) {
                jcall!(body).vy = { let assigned = ((({ let java_field = jcall!(body).climb.clone(); java_field })) as f64) * limit; assigned };
            }
            jcall!(body).remainderY += ({ let java_field = jcall!(body).vy.clone(); java_field }) * seconds;
        }
        jcall!(body).climb = 0;
        let mut dx: i32 = ((({ let java_field = jcall!(body).remainderX.clone(); java_field })) as i32);
        let mut dy: i32 = ((({ let java_field = jcall!(body).remainderY.clone(); java_field })) as i32);
        jcall!(body).remainderX -= ((dx) as f64).clone();
        jcall!(body).remainderY -= ((dy) as f64).clone();
        let mut x: i32 = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) + dx;
        let mut y: i32 = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) + dy;
        let mut height: i32 = ({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(layer)) }; java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) };
        let mut wasGrounded: bool = ({ let java_field = jcall!(body).grounded.clone(); java_field }).clone();
        jcall!(body).grounded = false;
        {
            let java_list = (self.surfaces).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut platforms: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            let mut fixed: Vec<i32> = jcall!(self.bounds).getOrDefault(platforms.clone(), GDPlatformMotion_WHOLE_OBJECT.with(Clone::clone).clone());
            for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(platforms)) }; java_bound }) {
                let mut platform: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(platforms), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
                if match (&platform, &layer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(platform)) } {
                    continue;
                }
                let mut field: bool = !match (&({ let java_field = jcall!(platform).as_GDGameLayer_mut().field.clone(); java_field }), &crate::org::allbinary::game::layer::GDMarchingField::GDMarchingField_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false };
                let mut grid: bool = !match (&({ let java_field = jcall!(platform).as_GDGameLayer_mut().grid.clone(); java_field }), &crate::org::allbinary::game::layer::GDMutableGrid::GDMutableGrid_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false };
                let mut rectangles: Vec<i32> = (if field { jcall!(({ let java_field = jcall!(platform).as_GDGameLayer_mut().field.clone(); java_field })).hitboxes() } else { (if grid { ({ let java_field = jcall!(({ let java_field = jcall!(platform).as_GDGameLayer_mut().grid.clone(); java_field })).bounds.clone(); java_field }).clone() } else { fixed.clone() }) });
                let mut whole: bool = (rectangles.len() as i32) == 0;
                if (field || grid) && whole {
                    continue;
                }
                for r in (0..(4).max((rectangles.len() as i32))).step_by((4) as usize) {
                    let mut left: i32 = ((if field { 0 } else { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(platform)) } })) + ((if whole { 0 } else { rectangles[(r) as usize].clone() }));
                    let mut right: i32 = (if whole { { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(platform)) } } else { left + rectangles[(r + 2) as usize] });
                    if x >= right || ({ let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getX2(jcall!(layer)) }) + dx <= left {
                        continue;
                    }
                    let mut top: i32 = ((if field { 0 } else { { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(platform)) } })) + ((if whole { 0 } else { rectangles[(r + 1) as usize].clone() }));
                    let mut bottom: i32 = (if whole { { let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(platform)) } } else { top + rectangles[(r + 3) as usize] });
                    let mut footAtTop: bool = ({ let java_field = jcall!(body).initialStep.clone(); java_field }) && ({ let java_field = jcall!(body).footOrigin.clone(); java_field }) && ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) == top;
                    let mut startsOnFloor: bool = ({ let java_value = ({ let java_value = (({ let java_field = jcall!(body).initialStep.clone(); java_field }) || grid) && !({ let java_field = jcall!(self.body(platform.clone())).jumpThrough.clone(); java_field }); java_value }) && (footAtTop || ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) + height / 2 <= top); java_value }) && ({ let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(layer)) }) > top;
                    if ({ let java_field = jcall!(body).vy.clone(); java_field }) >= 0.0 && (({ let java_arguments = (); crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn::getY2(jcall!(layer)) }) <= top || startsOnFloor) && y + height >= top {
                        y = top - height;
                        jcall!(body).flightSpeed = 0.0;
                        jcall!(body).grounded = true;
                        jcall!(body).diving = false;
                        jcall!(body).canJump = true;
                        jcall!(body).vy = 0.0;
                        jcall!(body).remainderY = 0.0;
                    } else if ({ let java_value = !({ let java_field = jcall!(self.body(platform.clone())).jumpThrough.clone(); java_field }) && ({ let java_field = jcall!(body).vy.clone(); java_field }) < 0.0; java_value }) && ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) >= bottom && y <= bottom {
                        y = bottom.clone();
                        jcall!(body).flightSpeed = 0.0;
                        jcall!(body).vy = 0.0;
                        jcall!(body).remainderY = 0.0;
                    }
                }
            }
            }
        }
        if ({ let java_field = jcall!(body).grounded.clone(); java_field }) {
            jcall!(body).remainingMillis = 0_i64;
        } else if wasGrounded && !takingOff && ({ let java_field = jcall!(body).graceMillis.clone(); java_field }) >= 0_i64 {
            jcall!(body).canJump = false;
            jcall!(body).remainingMillis = { let assigned = ({ let java_field = jcall!(body).graceMillis.clone(); java_field }).clone(); assigned };
        }
        jcall!(body).initialStep = false;
        { let java_arguments = (x.clone(), y.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
        jcall!(layer).updateGDObject(elapsed.clone());
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            bodies: None,
            bounds: None,
            surfaces: None,
            ladders: None,
        }
    }
}

pub struct Body {
    pub controls: Vec<String>,
    pub vx: f64,
    pub vy: f64,
    pub remainderX: f64,
    pub remainderY: f64,
    pub grounded: bool,
    pub footOrigin: bool,
    pub graceMillis: i64,
    pub remainingMillis: i64,
    pub initialStep: bool,
    pub paused: bool,
    pub canJump: bool,
    pub jump: bool,
    pub jumpHeld: bool,
    pub touchJumpHeld: bool,
    pub jumpSpeed: f64,
    pub customJumpSpeed: bool,
    pub evaluator: bool,
    pub customSustain: bool,
    pub gravity: f64,
    pub maxFall: f64,
    pub customGravity: bool,
    pub customMaxFall: bool,
    pub flightTime: f64,
    pub flightSpeed: f64,
    pub flightSustain: f64,
    pub sustainLeft: f64,
    pub sustainDuration: f64,
    pub diving: bool,
    pub requestDive: bool,
    pub dashHeld: bool,
    pub dashing: bool,
    pub dashReady: bool,
    pub facing: i32,
    pub dashTime: f64,
    pub dashInitial: f64,
    pub dashAcceleration: f64,
    pub dashMax: f64,
    pub dashGravity: f64,
    pub minDuration: f64,
    pub maxDuration: f64,
    pub diveSpeed: f64,
    pub diveGravity: f64,
    pub diveLimit: f64,
    pub r#move: i32,
    pub speedLimit: f64,
    pub maxSpeed: f64,
    pub ignoreControls: bool,
    pub jumpThrough: bool,
    pub climbing: bool,
    pub grabLadder: bool,
    pub climb: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Body
impl crate::java::lang::JavaCycles::JavaTrace for Body {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Body {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            controls: Vec::new(),
            vx: 0.0,
            vy: 0.0,
            remainderX: 0.0,
            remainderY: 0.0,
            grounded: false,
            footOrigin: false,
            graceMillis: 0_i64,
            remainingMillis: 0_i64,
            initialStep: false,
            paused: false,
            canJump: false,
            jump: false,
            jumpHeld: false,
            touchJumpHeld: false,
            jumpSpeed: 0.0,
            customJumpSpeed: false,
            evaluator: false,
            customSustain: false,
            gravity: 0.0,
            maxFall: 0.0,
            customGravity: false,
            customMaxFall: false,
            flightTime: 0.0,
            flightSpeed: 0.0,
            flightSustain: 0.0,
            sustainLeft: 0.0,
            sustainDuration: 0.0,
            diving: false,
            requestDive: false,
            dashHeld: false,
            dashing: false,
            dashReady: false,
            facing: 0,
            dashTime: 0.0,
            dashInitial: 0.0,
            dashAcceleration: 0.0,
            dashMax: 0.0,
            dashGravity: 0.0,
            minDuration: 0.0,
            maxDuration: 0.0,
            diveSpeed: 0.0,
            diveGravity: 0.0,
            diveLimit: 0.0,
            r#move: 0,
            speedLimit: 0.0,
            maxSpeed: 0.0,
            ignoreControls: false,
            jumpThrough: false,
            climbing: false,
            grabLadder: false,
            climb: 0,
        };
        this.controls = vec![String::new(); (0) as usize];
        this.graceMillis = ((-1) as i64);
        this.initialStep = true;
        this.canJump = true;
        this.gravity = 1000.0;
        this.maxFall = 700.0;
        this.dashReady = true;
        this.facing = 1;
        this.speedLimit = ((-1) as f64);
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
}

