// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::java::util::IdentityHashMap::IdentityHashMap;
use crate::org::jbox2d::dynamics::Body::Body;
use crate::org::jbox2d::dynamics::contacts::ContactEdge::ContactEdge;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Preserve contacts that begin and end between two GDevelop event passes. 
pub struct GDPhysicsContacts {
    pub previous: Option<Rc<RefCell<IdentityHashMap<Option<Rc<RefCell<Body>>>, Option<bool>>>>>,
    pub current: Option<Rc<RefCell<IdentityHashMap<Option<Rc<RefCell<Body>>>, Option<bool>>>>>,
}


impl GDPhysicsContacts {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            previous: None,
            current: None,
        };
        this.previous = IdentityHashMap::new();
        this.current = IdentityHashMap::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn begin(&mut self, mut body: Option<Rc<RefCell<Body>>>) {
        jcall!(self.previous).clear();
        {
            let mut edge: Option<Rc<RefCell<ContactEdge>>> = jcall!(body).getContactList();
            while !crate::java::lang::JavaSelf::java_is_null(&(edge)) {
            if jcall!(({ let java_field = jcall!(edge).contact.clone(); java_field })).isTouching() {
                jcall!(self.previous).put(({ let java_field = jcall!(edge).other.clone(); java_field }).clone(), true);
            }
            edge = { let java_value = (({ let java_field = jcall!(edge).next.clone(); java_field })).clone(); java_value }.clone();
            }
        }
        jcall!(self.current).clear();
    }
    

    pub fn sample(&mut self, mut body: Option<Rc<RefCell<Body>>>) {
        {
            let mut edge: Option<Rc<RefCell<ContactEdge>>> = jcall!(body).getContactList();
            while !crate::java::lang::JavaSelf::java_is_null(&(edge)) {
            if jcall!(({ let java_field = jcall!(edge).contact.clone(); java_field })).isTouching() {
                jcall!(self.current).put(({ let java_field = jcall!(edge).other.clone(); java_field }).clone(), true);
            }
            edge = { let java_value = (({ let java_field = jcall!(edge).next.clone(); java_field })).clone(); java_value }.clone();
            }
        }
    }
    

    pub fn touching(&mut self, mut other: Option<Rc<RefCell<Body>>>, mut started: bool) -> bool {
        return jcall!(self.current).containsKey(other.clone()) && (!started || !jcall!(self.previous).containsKey(other.clone()));
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            previous: None,
            current: None,
        }
    }
}

