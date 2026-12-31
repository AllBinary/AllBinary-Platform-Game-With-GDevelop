// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::HashMap::HashMap;
use crate::java::util::WeakHashMap::WeakHashMap;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::java::lang::Exception::*;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Top-down controls integrated in seconds, retaining subpixel motion between frames. 
pub struct GDTopDownMotion {
    pub motions: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<Motion>>>>>>>,
    pub bounds: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDTopDownMotion
impl crate::java::lang::JavaCycles::JavaTrace for GDTopDownMotion {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.motions, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.bounds, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.motions);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.bounds);
    }
}


impl GDTopDownMotion {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            motions: None,
            bounds: None,
        };
        this.motions = WeakHashMap::new();
        this.bounds = HashMap::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn reset(&mut self) {
        jcall!(self.motions).clear();
        jcall!(self.bounds).clear();
    }
    

    pub fn grid(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut cellSize: i32, mut offsetX: i32, mut offsetY: i32) {
        let mut motion: Option<Rc<RefCell<Motion>>> = self.motion(layer.clone());
        jcall!(motion).cellSize = cellSize.clone();
        jcall!(motion).offsetX = offsetX.clone();
        jcall!(motion).offsetY = offsetY.clone();
    }
    

    pub fn usesGrid(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return jcall!(self.motions).containsKey(layer.clone()) && ({ let java_field = jcall!(jcall!(self.motions).get(layer.clone())).cellSize.clone(); java_field }) > 0;
    }
    

    pub fn velocity(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut horizontal: bool) -> f64 {
        let mut motion: Option<Rc<RefCell<Motion>>> = self.motion(layer.clone());
        return (if horizontal { ({ let java_field = jcall!(motion).vx.clone(); java_field }).clone() } else { ({ let java_field = jcall!(motion).vy.clone(); java_field }).clone() });
    }
    

    pub fn angle(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        return ({ let java_field = jcall!(self.motion(layer.clone())).movementAngle.clone(); java_field }).clone();
    }
    

    pub fn stoppingCell(mut position: i32, mut speed: f64, mut deceleration: f64, mut cellSize: i32, mut offset: i32) -> i32 {
        let mut distance: f64 = (if deceleration > 0.0 { speed * (speed.clone()).abs() / (2.0 * deceleration) } else { ((0) as f64) });
        let mut index: f64 = (((position - offset) as f64) + distance) / ((cellSize) as f64);
        return offset + cellSize * ((((if speed < 0.0 { ((index.clone()) as f64).floor() } else { ((index.clone()) as f64).ceil() }))) as i32);
    }
    

    pub fn arrivalVelocity(mut distance: i32, mut limit: f64, mut deceleration: f64, mut dt: f64) -> f64 {
        if dt <= 0.0 {
            return 0.0;
        }
        let mut speed: f64 = (if deceleration > 0.0 { (limit).min(((2.0 * deceleration * (((distance.clone()).abs()) as f64)) as f64).sqrt()) } else { limit.clone() });
        return (((speed).min((((distance.clone()).abs()) as f64) / dt)) as f64).copysign((distance) as f64);
    }
    

    // throws Exception
    pub fn animateDirection(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut prefix: String, mut directions: i32, mut offset: f64) {
        let mut body: Option<Rc<RefCell<Motion>>> = self.motion(layer.clone());
        if directions < 1 || !self.moving(layer.clone()) {
            return;
        }
        let mut degrees: f64 = ((((({ let java_field = jcall!(body).vy.clone(); java_field })) as f64).atan2((({ let java_field = jcall!(body).vx.clone(); java_field })) as f64)) as f64).to_degrees() - offset;
        let mut heading: i32 = { let x = (((((degrees * ((directions) as f64) / 360.0) as f64).round() as i64) as i32)) as i32; let y = (directions) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; (if adjust { r + y } else { r }) };
        let mut animation: String = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).getAnimation(format!("{}{}", prefix, heading));
        if { let java_arguments = (animation.clone(),); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::setAnimation(jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })), java_arguments.0) } {
            jcall!(layer).resetAnimation();
        }
    }
    

    pub fn active(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut behavior: String) -> bool {
        if jcall!(state).enabled(layer.clone(), behavior.clone()) {
            return true;
        }
        let mut body: Option<Rc<RefCell<Motion>>> = self.motion(layer.clone());
        jcall!(body).controls = 0;
        jcall!(body).vx = 0.0;
        jcall!(body).vy = 0.0;
        jcall!(body).remainderX = 0.0;
        jcall!(body).remainderY = 0.0;
        jcall!(body).brakingX = false;
        jcall!(body).brakingY = false;
        jcall!(({ let java_field = jcall!(body).barriers.clone(); java_field })).clear();
        return false;
    }
    

    pub fn usePixelIsometry(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(self.motion(layer.clone())).pixelIsometric = true;
    }
    

    pub fn needsBounds(&mut self) -> bool {
        return jcall!(self.bounds).isEmpty();
    }
    

    pub fn registerBounds(&mut self, mut name: String, mut animation: i32, mut originX: f64, mut originY: f64, mut polygons: Vec<Vec<f64>>) {
        let mut rectangles: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        for mut points in (polygons).clone() {
            if (points.len() as i32) < 6 {
                continue;
            }
            let mut left: f64 = points[(0) as usize].clone();
            let mut right: f64 = left.clone();
            let mut top: f64 = points[(1) as usize].clone();
            let mut bottom: f64 = top.clone();
            for i in (2..(points.len() as i32)).step_by((2) as usize) {
                left = { let java_value = ((left).min(points[(i) as usize])).clone(); java_value };
                right = { let java_value = ((right).max(points[(i) as usize])).clone(); java_value };
                top = { let java_value = ((top).min(points[(i + 1) as usize])).clone(); java_value };
                bottom = { let java_value = ((bottom).max(points[(i + 1) as usize])).clone(); java_value };
            }
            if right > left && bottom > top {
                { let java_receiver = rectangles.clone(); let java_arguments = (crate::java_into_object(vec![((((left - originX) as f64).floor()) as i32), ((((top - originY) as f64).floor()) as i32), ((((right - originX) as f64).ceil()) as i32), ((((bottom - originY) as f64).ceil()) as i32)]),); jcall!(java_receiver).add(java_arguments.0); };
            }
        }
        { let java_receiver = self.bounds.clone(); let java_arguments = (crate::java_into_object(format!("{}{}", format!("{}{}", name, String::from("/")), animation)), crate::java_into_object(jcall!(rectangles).toArray(vec![Vec::new(); (0) as usize])),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
    }
    

    pub fn motion(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Option<Rc<RefCell<Motion>>> {
        if !jcall!(self.motions).containsKey(layer.clone()) {
            jcall!(self.motions).put(layer.clone(), Motion::new());
        }
        return jcall!(self.motions).get(layer.clone());
    }
    

    pub fn movingAround(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut center: f64, mut tolerance: f64) -> bool {
        if !self.moving(layer.clone()) {
            return false;
        }
        let mut body: Option<Rc<RefCell<Motion>>> = self.motion(layer.clone());
        let mut delta: f64 = ((((({ let java_field = jcall!(body).vy.clone(); java_field })) as f64).atan2((({ let java_field = jcall!(body).vx.clone(); java_field })) as f64)) as f64).to_degrees() - center;
        return ({ let x = (delta) as f64; let d = ((360.0) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } }).abs() <= tolerance;
    }
    

    pub fn moving(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        let mut body: Option<Rc<RefCell<Motion>>> = jcall!(self.motions).get(layer.clone());
        return !crate::java::lang::JavaSelf::java_is_null(&(body)) && (({ let java_field = jcall!(body).vx.clone(); java_field }) != 0.0 || ({ let java_field = jcall!(body).vy.clone(); java_field }) != 0.0);
    }
    

    pub fn remappedControls(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut behavior: String, mut up: String, mut left: String, mut down: String, mut right: String) {
        if !jcall!(state).enabled(layer.clone(), behavior.clone()) {
            return;
        }
        if ({ let java_value = !up.is_empty(); java_value }) && jcall!(state).held(up.clone()) {
            self.control(layer.clone(), String::from("Up"));
        }
        if ({ let java_value = !left.is_empty(); java_value }) && jcall!(state).held(left.clone()) {
            self.control(layer.clone(), String::from("Left"));
        }
        if ({ let java_value = !down.is_empty(); java_value }) && jcall!(state).held(down.clone()) {
            self.control(layer.clone(), String::from("Down"));
        }
        if ({ let java_value = !right.is_empty(); java_value }) && jcall!(state).held(right.clone()) {
            self.control(layer.clone(), String::from("Right"));
        }
    }
    

    pub fn control(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String) {
        let mut body: Option<Rc<RefCell<Motion>>> = self.motion(layer.clone());
        if String::from("Left").eq_ignore_ascii_case(&name.clone()) {
            jcall!(body).controls |= 1;
        }
        if String::from("Right").eq_ignore_ascii_case(&name.clone()) {
            jcall!(body).controls |= 2;
        }
        if String::from("Up").eq_ignore_ascii_case(&name.clone()) {
            jcall!(body).controls |= 4;
        }
        if String::from("Down").eq_ignore_ascii_case(&name.clone()) {
            jcall!(body).controls |= 8;
        }
    }
    

    pub fn useNavigationCollision(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(self.motion(layer.clone())).navigationCollision = true;
    }
    

    pub fn separate(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut obstacle: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        let mut body: Option<Rc<RefCell<Motion>>> = self.motion(layer.clone());
        if !jcall!(({ let java_field = jcall!(body).barriers.clone(); java_field })).contains(crate::java::lang::JavaSelf::java_box_reference(obstacle.clone())) {
            jcall!(({ let java_field = jcall!(body).barriers.clone(); java_field })).add(crate::java::lang::JavaSelf::java_box_reference(obstacle.clone()));
        }
        self.pushOut(layer.clone(), obstacle.clone(), body.clone());
    }
    

    pub fn pushOut(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut obstacle: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut body: Option<Rc<RefCell<Motion>>>) {
        let mut surfaces: Vec<i32> = ({ let java_field = jcall!(obstacle).as_GDGameLayer_mut().tileSurfaces.clone(); java_field }).clone();
        if !crate::java::lang::Object::java_array_same(&surfaces, &crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer_NO_TILE_SURFACES.with(Clone::clone)) {
            for i in (0..(surfaces.len() as i32)).step_by((4) as usize) {
                { let java_arguments = (layer.clone(), body.clone(), { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(obstacle)) }) + surfaces[(i) as usize]; java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(obstacle)) }) + surfaces[(i + 1) as usize]; java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(obstacle)) }) + surfaces[(i + 2) as usize]; java_argument }, ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(obstacle)) }) + surfaces[(i + 3) as usize],); self.separateRectangle(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
            }
            return;
        }
        let mut key: String = format!("{}{}", format!("{}{}", ({ let java_field = jcall!(({ let java_field = jcall!(obstacle).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }), String::from("/")), ({ let java_field = jcall!(({ let java_field = jcall!(obstacle).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().animation.clone(); java_field }));
        if jcall!(self.bounds).containsKey(crate::java_into_object(key.clone())) {
            {
                let java_iterable = (jcall!(self.bounds).get(crate::java_into_object(key.clone()))).clone();
                let java_iterator = jcall!(java_iterable).iterator();
                while jcall!(java_iterator).hasNext() {
                    let mut rectangle: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                { let java_arguments = (layer.clone(), body.clone(), { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(obstacle)) }) + rectangle[(0) as usize]; java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(obstacle)) }) + rectangle[(1) as usize]; java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(obstacle)) }) + rectangle[(2) as usize]; java_argument }, ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(obstacle)) }) + rectangle[(3) as usize],); self.separateRectangle(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
                }
            }
        } else {
            { let java_arguments = (layer.clone(), body.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(obstacle)) }; java_argument }, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(obstacle)) }; java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(obstacle)) }) + ({ let java_field = jcall!(({ let java_field = jcall!(obstacle).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }); java_argument }, ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(obstacle)) }) + ({ let java_field = jcall!(({ let java_field = jcall!(obstacle).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }),); self.separateRectangle(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
        }
    }
    

    pub fn separateRectangle(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut body: Option<Rc<RefCell<Motion>>>, mut minX: i32, mut minY: i32, mut maxX: i32, mut maxY: i32) {
        let mut x: i32 = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) };
        let mut y: i32 = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) };
        let mut key: String = format!("{}{}", format!("{}{}", ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }), String::from("/")), ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().animation.clone(); java_field }));
        let mut shapes: Vec<Vec<i32>> = jcall!(self.bounds).get(crate::java_into_object(key.clone()));
        if !shapes.is_empty() {
            for mut shape in (shapes).clone() {
                { let java_arguments = (layer.clone(), body.clone(), { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) + shape[(2) as usize] - minX; java_argument }, { let java_argument = maxX - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) } - shape[(0) as usize]; java_argument }, { let java_argument = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) + shape[(3) as usize] - minY; java_argument }, maxY - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) } - shape[(1) as usize],); self.resolveOverlap(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
            }
        } else {
            { let java_arguments = (layer.clone(), body.clone(), x + ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) - minX, maxX - x, y + ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) - minY, maxY - y,); self.resolveOverlap(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
        }
    }
    

    pub fn resolveOverlap(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut body: Option<Rc<RefCell<Motion>>>, mut left: i32, mut right: i32, mut top: i32, mut bottom: i32) {
        let mut x: i32 = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) };
        let mut y: i32 = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) };
        if left <= 0 || right <= 0 || top <= 0 || bottom <= 0 {
            return;
        }
        if ({ let java_value = (left).min(right); java_value }) < (top).min(bottom) {
            { let java_arguments = (x + ((if left < right { -left } else { right.clone() })), y.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
            jcall!(body).vx = 0.0;
            jcall!(body).remainderX = 0.0;
        } else {
            { let java_arguments = (x.clone(), y + ((if top < bottom { -top } else { bottom.clone() })), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
            jcall!(body).vy = 0.0;
            jcall!(body).remainderY = 0.0;
        }
        jcall!(layer).updateGDObject(0_i64.clone());
    }
    

    pub fn ignoreDefaultControls(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut ignore: bool) {
        jcall!(self.motion(layer.clone())).defaultControls = (if ignore { 0 } else { 1 });
    }
    

    pub fn setting(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut speed: bool, mut initial: f64) -> f64 {
        let mut motion: Option<Rc<RefCell<Motion>>> = self.motion(layer.clone());
        let mut setting: f64 = (if speed { ({ let java_field = jcall!(motion).speedSetting.clone(); java_field }).clone() } else { ({ let java_field = jcall!(motion).decelerationSetting.clone(); java_field }).clone() });
        return (if setting < 0.0 { initial.clone() } else { setting.clone() });
    }
    

    pub fn configure(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut speed: bool, mut value: f64) {
        if speed {
            jcall!(self.motion(layer.clone())).speedSetting = ((0) as f64).max((value) as f64);
        } else {
            jcall!(self.motion(layer.clone())).decelerationSetting = ((0) as f64).max((value) as f64);
        }
    }
    

    // throws Exception
    pub fn step(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut elapsed: i64, mut initialControls: bool, mut diagonals: bool, mut defaultSpeed: f64, mut acceleration: f64, mut defaultDeceleration: f64, mut rotate: bool, mut turnRate: f64, mut offset: f64, mut movementOffset: f64) {
        let mut body: Option<Rc<RefCell<Motion>>> = self.motion(layer.clone());
        let mut speed: f64 = (if ({ let java_field = jcall!(body).speedSetting.clone(); java_field }) < 0.0 { defaultSpeed.clone() } else { ({ let java_field = jcall!(body).speedSetting.clone(); java_field }).clone() });
        let mut defaults: bool = (if ({ let java_field = jcall!(body).defaultControls.clone(); java_field }) < 0 { initialControls.clone() } else { ({ let java_field = jcall!(body).defaultControls.clone(); java_field }) == 1 });
        let mut deceleration: f64 = (if ({ let java_field = jcall!(body).decelerationSetting.clone(); java_field }) < 0.0 { defaultDeceleration.clone() } else { ({ let java_field = jcall!(body).decelerationSetting.clone(); java_field }).clone() });
        let mut dt: f64 = ((((0) as i64).max((elapsed) as i64)) as f64) * 0.001;
        let mut keys: i32 = ({ let java_field = jcall!(body).controls.clone(); java_field }).clone();
        jcall!(body).controls = 0;
        let mut x: i32 = ({ let java_value = ((if (keys & 2) != 0 || defaults && jcall!(state).held(String::from("Right")) { 1 } else { 0 })); java_value }) - ((if (keys & 1) != 0 || defaults && jcall!(state).held(String::from("Left")) { 1 } else { 0 }));
        let mut y: i32 = (if !diagonals && x != 0 { 0 } else { ({ let java_value = ((if (keys & 8) != 0 || defaults && jcall!(state).held(String::from("Down")) { 1 } else { 0 })); java_value }) - ((if (keys & 4) != 0 || defaults && jcall!(state).held(String::from("Up")) { 1 } else { 0 })) });
        let mut grid: bool = ({ let java_field = jcall!(body).cellSize.clone(); java_field }) > 0 && movementOffset == 0.0;
        let mut brakeX: bool = grid && x == 0 && (({ let java_field = jcall!(body).vx.clone(); java_field }).clone()).abs() > 0.00001;
        let mut brakeY: bool = grid && y == 0 && (({ let java_field = jcall!(body).vy.clone(); java_field }).clone()).abs() > 0.00001;
        if brakeX && !({ let java_field = jcall!(body).brakingX.clone(); java_field }) {
            jcall!(body).targetX = { let assigned = GDTopDownMotion::stoppingCell({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, ({ let java_field = jcall!(body).vx.clone(); java_field }).clone(), deceleration.clone(), ({ let java_field = jcall!(body).cellSize.clone(); java_field }).clone(), ({ let java_field = jcall!(body).offsetX.clone(); java_field }).clone()); assigned };
        }
        if brakeY && !({ let java_field = jcall!(body).brakingY.clone(); java_field }) {
            jcall!(body).targetY = { let assigned = GDTopDownMotion::stoppingCell({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }; java_argument }, ({ let java_field = jcall!(body).vy.clone(); java_field }).clone(), deceleration.clone(), ({ let java_field = jcall!(body).cellSize.clone(); java_field }).clone(), ({ let java_field = jcall!(body).offsetY.clone(); java_field }).clone()); assigned };
        }
        jcall!(body).brakingX = brakeX.clone();
        jcall!(body).brakingY = brakeY.clone();
        let mut active: bool = x != 0 || y != 0;
        let mut heading: f64 = ({ let java_value = ((y) as f64).atan2((x) as f64); java_value }) + ((movementOffset.clone()) as f64).to_radians();
        let mut goalX: f64 = (if active { speed * ((heading.clone()) as f64).cos() } else { ((0) as f64) });
        let mut goalY: f64 = (if active { speed * ((heading.clone()) as f64).sin() } else { ((0) as f64) });
        let mut difference: f64 = ((goalX - ({ let java_field = jcall!(body).vx.clone(); java_field })) as f64).hypot((goalY - ({ let java_field = jcall!(body).vy.clone(); java_field })) as f64);
        let mut limit: f64 = dt * ((if active { acceleration.clone() } else { deceleration.clone() }));
        if difference <= limit {
            jcall!(body).vx = goalX.clone();
            jcall!(body).vy = goalY.clone();
        } else {
            jcall!(body).vx += (goalX - ({ let java_field = jcall!(body).vx.clone(); java_field })) * limit / difference;
            jcall!(body).vy += (goalY - ({ let java_field = jcall!(body).vy.clone(); java_field })) * limit / difference;
        }
        if brakeX {
            jcall!(body).vx = { let assigned = GDTopDownMotion::arrivalVelocity(({ let java_field = jcall!(body).targetX.clone(); java_field }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }, speed.clone(), deceleration.clone(), dt.clone()); assigned };
            if !diagonals {
                jcall!(body).vy = 0.0;
            }
        }
        if brakeY {
            jcall!(body).vy = { let assigned = GDTopDownMotion::arrivalVelocity(({ let java_field = jcall!(body).targetY.clone(); java_field }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }, speed.clone(), deceleration.clone(), dt.clone()); assigned };
            if !diagonals {
                jcall!(body).vx = 0.0;
            }
        }
        if !self.moving(layer.clone()) {
            jcall!(({ let java_field = jcall!(body).barriers.clone(); java_field })).clear();
            return;
        }
        jcall!(body).movementAngle = { let assigned = ((((({ let java_field = jcall!(body).vy.clone(); java_field })) as f64).atan2((({ let java_field = jcall!(body).vx.clone(); java_field })) as f64)) as f64).to_degrees(); assigned };
        if ({ let java_field = jcall!(body).pixelIsometric.clone(); java_field }) {
            let mut projected: f64 = ((0.5) as f64).sqrt() * dt;
            jcall!(body).remainderX += (({ let java_field = jcall!(body).vx.clone(); java_field }) - ({ let java_field = jcall!(body).vy.clone(); java_field })) * projected;
            jcall!(body).remainderY += (({ let java_field = jcall!(body).vx.clone(); java_field }) + ({ let java_field = jcall!(body).vy.clone(); java_field })) * projected * 0.5;
        } else {
            jcall!(body).remainderX += ({ let java_field = jcall!(body).vx.clone(); java_field }) * dt;
            jcall!(body).remainderY += ({ let java_field = jcall!(body).vy.clone(); java_field }) * dt;
        }
        let mut dx: i32 = ((({ let java_field = jcall!(body).remainderX.clone(); java_field })) as i32);
        let mut dy: i32 = ((({ let java_field = jcall!(body).remainderY.clone(); java_field })) as i32);
        jcall!(body).remainderX -= ((dx) as f64).clone();
        jcall!(body).remainderY -= ((dy) as f64).clone();
        if rotate {
            let mut diff: f64 = { let x = (({ let java_value = ((((({ let java_field = jcall!(body).vy.clone(); java_field })) as f64).atan2((({ let java_field = jcall!(body).vx.clone(); java_field })) as f64)) as f64).to_degrees() + offset; java_value }) - ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as f64)) as f64; let d = ((360) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } };
            jcall!(body).remainderAngle += (-turnRate * dt).max((diff).min(turnRate * dt));
            let mut change: i32 = ((({ let java_field = jcall!(body).remainderAngle.clone(); java_field })) as i32);
            jcall!(body).remainderAngle -= ((change) as f64).clone();
            if change != 0 {
                { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = ((((((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as i32) + change)) as i16), layer.clone(),); jcall!(java_receiver).setAngle2(java_arguments.0, java_arguments.1); };
            }
        }
        if brakeX && ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) + dx == ({ let java_field = jcall!(body).targetX.clone(); java_field }) {
            jcall!(body).vx = 0.0;
            jcall!(body).remainderX = 0.0;
        }
        if brakeY && ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) + dy == ({ let java_field = jcall!(body).targetY.clone(); java_field }) {
            jcall!(body).vy = 0.0;
            jcall!(body).remainderY = 0.0;
        }
        let mut nextX: i32 = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }) + dx;
        let mut nextY: i32 = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }) + dy;
        if ({ let java_field = jcall!(body).navigationCollision.clone(); java_field }) && !jcall!(({ let java_field = jcall!(state).navigation.clone(); java_field })).traversable(nextX.clone(), nextY.clone()) {
            if { let java_receiver = ({ let java_field = jcall!(state).navigation.clone(); java_field }).clone(); let java_arguments = (nextX.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }; java_argument },); let java_result = jcall!(java_receiver).traversable(java_arguments.0, java_arguments.1); java_result } {
                nextY = { let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }).clone(); java_value };
            } else if { let java_receiver = ({ let java_field = jcall!(state).navigation.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_argument }, nextY.clone(),); let java_result = jcall!(java_receiver).traversable(java_arguments.0, java_arguments.1); java_result } {
                nextX = { let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }).clone(); java_value };
            } else {
                nextX = { let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }).clone(); java_value };
                nextY = { let java_value = ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }).clone(); java_value };
            }
        }
        jcall!(body).navigationCollision = false;
        { let java_arguments = (nextX.clone(), nextY.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
        jcall!(layer).updateGDObject(elapsed.clone());
        {
            let java_iterable = (({ let java_field = jcall!(body).barriers.clone(); java_field })).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut barrier: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(barrier)) } {
                self.pushOut(layer.clone(), barrier.clone(), body.clone());
            }
            }
        }
        jcall!(({ let java_field = jcall!(body).barriers.clone(); java_field })).clear();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            motions: None,
            bounds: None,
        }
    }
}

pub struct Motion {
    pub vx: f64,
    pub vy: f64,
    pub remainderX: f64,
    pub remainderY: f64,
    pub remainderAngle: f64,
    pub movementAngle: f64,
    pub speedSetting: f64,
    pub decelerationSetting: f64,
    pub defaultControls: i32,
    pub controls: i32,
    pub cellSize: i32,
    pub offsetX: i32,
    pub offsetY: i32,
    pub brakingX: bool,
    pub brakingY: bool,
    pub pixelIsometric: bool,
    pub navigationCollision: bool,
    pub targetX: i32,
    pub targetY: i32,
    pub barriers: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Motion
impl crate::java::lang::JavaCycles::JavaTrace for Motion {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.barriers, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.barriers);
    }
}


impl Motion {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            vx: 0.0,
            vy: 0.0,
            remainderX: 0.0,
            remainderY: 0.0,
            remainderAngle: 0.0,
            movementAngle: 0.0,
            speedSetting: 0.0,
            decelerationSetting: 0.0,
            defaultControls: 0,
            controls: 0,
            cellSize: 0,
            offsetX: 0,
            offsetY: 0,
            brakingX: false,
            brakingY: false,
            pixelIsometric: false,
            navigationCollision: false,
            targetX: 0,
            targetY: 0,
            barriers: None,
        };
        this.speedSetting = ((-1) as f64);
        this.decelerationSetting = ((-1) as f64);
        this.defaultControls = -1;
        this.barriers = ArrayList::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
}

