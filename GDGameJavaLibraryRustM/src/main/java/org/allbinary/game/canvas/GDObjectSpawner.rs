// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::java::lang::Exception::*;
use super::GDInstructionState::GDInstructionState;
use super::GDExtensionObjectList::GDExtensionObjectList;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
pub struct GDObjectSpawner {
    pub children: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub maximum: i32,
    pub offsetX: i32,
    pub offsetY: i32,
    pub last: i64,
    pub full: bool,
    pub unlimited: bool,
    pub capacity: i32,
    pub period: f64,
    pub spawned: bool,
}


impl GDObjectSpawner {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            children: None,
            maximum: 0,
            offsetX: 0,
            offsetY: 0,
            last: 0_i64,
            full: false,
            unlimited: false,
            capacity: 0,
            period: 0.0,
            spawned: false,
        };
        this.children = ArrayList::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn configure(&mut self, mut period: f64, mut capacity: i32, mut maximum: i32, mut offsetX: i32, mut offsetY: i32, mut unlimited: bool) {
        self.period = period.clone();
        self.capacity = capacity.clone();
        self.maximum = maximum.clone();
        self.offsetX = offsetX.clone();
        self.offsetY = offsetY.clone();
        self.unlimited = unlimited.clone();
    }
    

    pub fn capacity(&mut self) -> i32 {
        return self.capacity.clone();
    }
    

    pub fn period(&mut self) -> f64 {
        return self.period.clone();
    }
    

    pub fn active(&mut self) -> i32 {
        return jcall!(self.children).size();
    }
    

    // throws Exception
    pub fn spawn(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut target: Option<Rc<RefCell<GDExtensionObjectList>>>) {
        self.spawned = false;
        let mut now: i64 = jcall!(state).sceneTime();
        for i in (0..={ let java_bound = jcall!(self.children).size() - 1; java_bound }).rev() {
            let mut child: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.children).get(i.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if ({ let java_value = { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(child)) }; java_value }) || !jcall!(({ let java_field = jcall!(target).instances.clone(); java_field })).contains(crate::java::lang::JavaSelf::java_box_reference(child.clone())) {
                jcall!(self.children).removeIndex(i);
            }
        }
        if self.maximum > 0 && jcall!(self.children).size() >= self.maximum {
            self.full = true;
            return;
        }
        if self.full || now < self.last {
            self.last = now.clone();
            self.full = false;
        }
        if (!self.unlimited && self.capacity <= 0) || ((now - self.last) as f64) <= 1000.0 * self.period {
            return;
        }
        let mut child: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_receiver = target.clone(); let java_arguments = (state.clone(), { let java_argument = jcall!(({ let java_field = jcall!(owner).as_GDGameLayer_mut().gdObject.clone(); java_field })).BoundingBoxCenterX() + self.offsetX; java_argument }, jcall!(({ let java_field = jcall!(owner).as_GDGameLayer_mut().gdObject.clone(); java_field })).BoundingBoxCenterY() + self.offsetY, ({ let java_field = jcall!(({ let java_field = jcall!(owner).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().gdLayerName.clone(); java_field }).clone(),); let java_result = jcall!(java_receiver).create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); java_result };
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(owner.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(child).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })), java_arguments.0) };
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(child.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(({ let java_field = jcall!(owner).as_GDGameLayer_mut().linkedGDGameLayerList.clone(); java_field })), java_arguments.0) };
        jcall!(self.children).add(crate::java::lang::JavaSelf::java_box_reference(child.clone()));
        if !self.unlimited {
            self.capacity -= 1;
        }
        self.last = now.clone();
        self.spawned = true;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            children: None,
            maximum: 0,
            offsetX: 0,
            offsetY: 0,
            last: 0_i64,
            full: false,
            unlimited: false,
            capacity: 0,
            period: 0.0,
            spawned: false,
        }
    }
}

