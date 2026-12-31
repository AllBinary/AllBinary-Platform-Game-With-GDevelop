// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::HashSet::HashSet;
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

// Tracks the drag preview independently of the committed selection. 
pub struct GDRtsSelection {
    pub selected: Option<Rc<RefCell<HashSet<crate::JavaObject>>>>,
    pub preview: Option<Rc<RefCell<HashSet<crate::JavaObject>>>>,
    pub startX: i32,
    pub startY: i32,
    pub dragging: bool,
    pub additive: bool,
    pub subtractive: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDRtsSelection
impl crate::java::lang::JavaCycles::JavaTrace for GDRtsSelection {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.selected, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.preview, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.selected);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.preview);
    }
}


impl GDRtsSelection {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            selected: None,
            preview: None,
            startX: 0,
            startY: 0,
            dragging: false,
            additive: false,
            subtractive: false,
        };
        this.selected = HashSet::new();
        this.preview = HashSet::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn reset(&mut self) {
        jcall!(self.selected).clear();
        jcall!(self.preview).clear();
        self.dragging = false;
    }
    

    pub fn contains(&mut self, mut unit: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut pending: bool) -> bool {
        return jcall!(((if pending { self.preview.clone() } else { self.selected.clone() }))).contains(unit.clone());
    }
    

    // throws Exception
    pub fn update(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut units: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>, mut painter: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32, mut button: String, mut add: String, mut subtract: String, mut color: i32) {
        jcall!(jcall!(painter).control()).beginFrame();
        let mut pressed: bool = jcall!(state).pointerDown1(button.clone());
        if pressed && !self.dragging {
            self.dragging = true;
            self.startX = x.clone();
            self.startY = y.clone();
            self.additive = { let java_value = (jcall!(state).held(add.clone())).clone(); java_value };
            self.subtractive = { let java_value = (jcall!(state).held(subtract.clone())).clone(); java_value };
            if !self.additive && !self.subtractive {
                jcall!(self.selected).clear();
            }
        }
        if !self.dragging {
            return;
        }
        let mut left: i32 = (self.startX).min(x);
        let mut right: i32 = (self.startX).max(x);
        let mut top: i32 = (self.startY).min(y);
        let mut bottom: i32 = (self.startY).max(y);
        let mut r#box: bool = left != right && top != bottom;
        if pressed && r#box {
            jcall!(jcall!(painter).control()).rectangle(left.clone(), top.clone(), right.clone(), bottom.clone(), color.clone());
        }
        jcall!(self.preview).clear();
        {
            let java_list = (units).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut unit: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(unit)) } {
                jcall!(self.selected).remove(crate::java::lang::JavaSelf::java_box_reference(unit.clone()));
                continue;
            }
            let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(unit).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            let mut centerX: i32 = ({ let java_value = jcall!(anyType).CenterX(); java_value }) - jcall!(unit).spriteOriginX();
            let mut centerY: i32 = ({ let java_value = jcall!(anyType).CenterY(); java_value }) - jcall!(unit).spriteOriginY();
            let mut contains: bool = (if r#box { centerX >= left && centerX <= right && centerY >= top && centerY <= bottom } else { jcall!(unit).pathContains(x.clone(), y.clone()) });
            if contains {
                jcall!(self.preview).add(crate::java::lang::JavaSelf::java_box_reference(unit.clone()));
            }
            }
        }
        if !pressed {
            if self.subtractive {
                jcall!(self.selected).removeAll(self.preview.clone());
            } else {
                jcall!(self.selected).addAll(self.preview.clone());
            }
            jcall!(self.preview).clear();
            self.dragging = false;
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            selected: None,
            preview: None,
            startX: 0,
            startY: 0,
            dragging: false,
            additive: false,
            subtractive: false,
        }
    }
}

