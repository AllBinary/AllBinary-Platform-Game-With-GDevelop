// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::java::lang::Exception::*;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// State for the RoomBasedCameraMovement extension in one scene. 
pub struct GDRoomCamera {
    pub active: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub centerX: f64,
    pub centerY: f64,
    pub changed: bool,
    pub moving: bool,
    pub zooming: bool,
}


impl GDRoomCamera {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            active: None,
            centerX: 0.0,
            centerY: 0.0,
            changed: false,
            moving: false,
            zooming: false,
        };
        this.active = ArrayList::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn reset(&mut self) {
        jcall!(self.active).clear();
        self.changed = false;
        self.moving = false;
        self.zooming = false;
    }
    

    pub fn target(mut position: f64, mut start: i32, mut size: i32, mut view: i32, mut margin: f64) -> f64 {
        if ((size) as f64) + 2.0 * margin <= ((view) as f64) {
            return ((start) as f64) + ((size) as f64) * 0.5;
        }
        return (((start) as f64) - margin + ((view) as f64) * 0.5).max((position).min(((start + size) as f64) + margin - ((view) as f64) * 0.5));
    }
    

    // throws Exception
    pub fn follow(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut rooms: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>, mut trigger: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut camera: String, mut speed: f64, mut maxZoom: f64, mut minZoom: f64, mut margin: f64, mut width: i32, mut height: i32) {
        self.changed = false;
        self.moving = false;
        self.zooming = false;
        let mut x: i32 = jcall!(trigger).CenterX();
        let mut y: i32 = jcall!(trigger).CenterY();
        {
            let java_list = (rooms).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            let mut room: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            if ({ let java_value = ({ let java_value = ({ let java_value = ({ let java_value = { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) }; java_value }) || x < jcall!(room).X(); java_value }) || x >= jcall!(room).X() + ({ let java_field = jcall!(room).as_GDObject_mut().width.clone(); java_field }); java_value }) || y < jcall!(room).Y(); java_value }) || y >= jcall!(room).Y() + ({ let java_field = jcall!(room).as_GDObject_mut().height.clone(); java_field }) {
                continue;
            }
            if jcall!(self.active).isEmpty() {
                self.centerX = { let java_value = (((jcall!(state).cameraLeft(camera.clone())) as f64) + ((width) as f64) * 0.5).clone(); java_value };
                self.centerY = { let java_value = (((jcall!(state).cameraTop(camera.clone())) as f64) + ((height) as f64) * 0.5).clone(); java_value };
            } else if !match (&jcall!(self.active).get(0), &layer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                self.changed = true;
            }
            jcall!(self.active).clear();
            jcall!(self.active).add(crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
            let mut goalX: f64 = GDRoomCamera::target(((x) as f64).clone(), jcall!(room).X(), ({ let java_field = jcall!(room).as_GDObject_mut().width.clone(); java_field }).clone(), width.clone(), margin.clone());
            let mut goalY: f64 = GDRoomCamera::target(((y) as f64).clone(), jcall!(room).Y(), ({ let java_field = jcall!(room).as_GDObject_mut().height.clone(); java_field }).clone(), height.clone(), margin.clone());
            let mut fit: f64 = (((width) as f64) / (((({ let java_field = jcall!(room).as_GDObject_mut().width.clone(); java_field })) as f64) + 2.0 * margin)).min(((height) as f64) / (((({ let java_field = jcall!(room).as_GDObject_mut().height.clone(); java_field })) as f64) + 2.0 * margin));
            let mut goalZoom: f64 = (minZoom).max(((if maxZoom > 0.0 { maxZoom.clone() } else { ((1) as f64) })).min(fit));
            let mut ratio: f64 = (if speed > 0.0 { speed.clone() } else { 0.1 });
            let mut zoom: f64 = jcall!(state).cameraZoom(camera.clone());
            let mut nextZoom: f64 = (((zoom + (goalZoom - zoom) * ratio) * 1000.0) as f64).ceil() / 1000.0;
            let mut nextX: f64 = (((self.centerX + (goalX - self.centerX) * ratio) * 100.0) as f64).ceil() / 100.0;
            let mut nextY: f64 = (((self.centerY + (goalY - self.centerY) * ratio) * 100.0) as f64).ceil() / 100.0;
            self.moving = nextX != self.centerX || nextY != self.centerY;
            self.zooming = nextZoom != zoom;
            self.centerX = nextX.clone();
            self.centerY = nextY.clone();
            jcall!(state).easeView(camera.clone(), nextX - ((width) as f64) * 0.5, nextY - ((height) as f64) * 0.5, nextZoom.clone(), 1.0);
            return;
            }
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            active: None,
            centerX: 0.0,
            centerY: 0.0,
            changed: false,
            moving: false,
            zooming: false,
        }
    }
}

