// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
pub struct GDAbilityBar {
    pub slots: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub icons: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub startX: i32,
    pub startY: i32,
    pub stepX: i32,
    pub stepY: i32,
    pub size: i32,
    pub width: i32,
    pub height: i32,
    pub stride: i32,
    pub pixels: Vec<i32>,
    pub useKeys: bool,
    pub time: i64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDAbilityBar
impl crate::java::lang::JavaCycles::JavaTrace for GDAbilityBar {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.slots, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.icons, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.slots);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.icons);
    }
}

pub static GDAbilityBar_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDAbilityBar>>>> = crate::JavaStatic::new(|| GDAbilityBar::new());

impl GDAbilityBar {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct() -> Self {
        let mut this = Self {
            slots: None,
            icons: None,
            startX: 0,
            startY: 0,
            stepX: 0,
            stepY: 0,
            size: 0,
            width: 0,
            height: 0,
            stride: 0,
            pixels: Vec::new(),
            useKeys: false,
            time: 0_i64,
        };
        this.slots = ArrayList::new();
        this.icons = ArrayList::new();
        this.pixels = vec![0; (0) as usize];
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn new_struct10(mut atlas: String, mut names: String, mut width: i32, mut height: i32, mut x: i32, mut y: i32, mut size: i32, mut spacing: i32, mut vertical: bool, mut keys: bool) -> Self {
        let mut this = Self {
            slots: None,
            icons: None,
            startX: 0,
            startY: 0,
            stepX: 0,
            stepY: 0,
            size: 0,
            width: 0,
            height: 0,
            stride: 0,
            pixels: Vec::new(),
            useKeys: false,
            time: 0_i64,
        };
        this.slots = ArrayList::new();
        this.icons = ArrayList::new();
        this.pixels = vec![0; (0) as usize];
        this.width = width.clone();
        this.height = height.clone();
        this.startX = x.clone();
        this.startY = y.clone();
        this.size = size.clone();
        this.stepX = (if vertical { 0 } else { size + spacing });
        this.stepY = (if vertical { size + spacing } else { 0 });
        this.useKeys = keys.clone();
        for mut icon in (names.split(&String::from(",")).map(String::from).collect::<Vec<String>>()).clone() {
            jcall!(this.icons).add(crate::java_into_object(icon.clone()));
        }
        let mut image: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> = GDWorldImage::GDWorldImage::load(atlas.clone());
        this.stride = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }).clone(); java_value };
        this.pixels = { let java_value = (vec![0; (this.stride * { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }) as usize]).clone(); java_value };
        { let java_receiver = image.clone(); let java_arguments = (this.pixels.clone(), 0, this.stride.clone(), 0, 0, this.stride.clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }; java_argument },); jcall!(java_receiver).getRGB(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
        this
    }

    pub fn new10(mut atlas: String, mut names: String, mut width: i32, mut height: i32, mut x: i32, mut y: i32, mut size: i32, mut spacing: i32, mut vertical: bool, mut keys: bool) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct10(atlas, names, width, height, x, y, size, spacing, vertical, keys))))
    }
    

    pub fn slot(&mut self, mut id: String) -> Option<Rc<RefCell<Slot>>> {
        {
            let java_list = (self.slots).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut slot: Option<Rc<RefCell<Slot>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if (({ let java_field = jcall!(slot).id.clone(); java_field }) == id.clone()) {
                return slot.clone();
            }
            }
        }
        panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Unknown ability "), id))));
    }
    

    pub fn add(&mut self, mut id: String, mut name: String, mut icon: String, mut key: String, mut seconds: f64, mut maximum: i32) {
        if match &(GDAbilityBar_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } {
            panic!("{:?}", format!("{}: {:?}", "IllegalStateException", (String::from("Uninitialized ability bar"))));
        }
        let mut found: bool = false;
        {
            let java_list = (self.slots).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut existing: Option<Rc<RefCell<Slot>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if (({ let java_field = jcall!(existing).id.clone(); java_field }) == id.clone()) {
                found = true;
                break;
            }
            }
        }
        let mut slot: Option<Rc<RefCell<Slot>>> = (if found { self.slot(id.clone()) } else { Slot::new() });
        jcall!(slot).id = id.clone();
        jcall!(slot).name = name.clone();
        jcall!(slot).key = key.clone();
        jcall!(slot).icon = jcall!(self.icons).indexOf(crate::java_into_object(icon.clone()));
        if ({ let java_field = jcall!(slot).icon.clone(); java_field }) < 0 {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Missing ability icon "), icon))));
        }
        jcall!(slot).interval = (0_i64).max(((seconds * 1000.0) as f64).round() as i64);
        jcall!(slot).maximum = (0).max(maximum);
        jcall!(slot).reset();
        if !found {
            jcall!(self.slots).add(crate::java::lang::JavaSelf::java_box_reference(slot.clone()));
        }
    }
    

    pub fn reset(&mut self) {
        {
            let java_list = (self.slots).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut item: Option<Rc<RefCell<Slot>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            jcall!(item).reset();
            }
        }
    }
    

    pub fn lock(&mut self, mut id: String, mut locked: bool) {
        jcall!(self.slot(id.clone())).locked = locked.clone();
    }
    

    pub fn highlight(&mut self, mut id: String, mut active: bool) {
        jcall!(self.slot(id.clone())).highlighted = active.clone();
    }
    

    pub fn triggered(&mut self, mut id: String) -> bool {
        return ({ let java_field = jcall!(self.slot(id.clone())).triggered.clone(); java_field }).clone();
    }
    

    pub fn locked(&mut self, mut id: String) -> bool {
        return ({ let java_field = jcall!(self.slot(id.clone())).locked.clone(); java_field }).clone();
    }
    

    pub fn charges(&mut self, mut id: String) -> i32 {
        return ({ let java_field = jcall!(self.slot(id.clone())).charges.clone(); java_field }).clone();
    }
    

    pub fn count(&mut self) -> i32 {
        return jcall!(self.slots).size();
    }
    

    pub fn key(&mut self, mut index: i32) -> String {
        return ({ let java_field = jcall!(jcall!(self.slots).get(index.clone())).key.clone(); java_field }).clone();
    }
    

    pub fn keys(&mut self) -> bool {
        return self.useKeys.clone();
    }
    

    pub fn remaining(&mut self, mut id: String) -> i64 {
        return ((0) as i64).max((({ let java_field = jcall!(self.slot(id.clone())).deadline.clone(); java_field }) - self.time) as i64);
    }
    

    pub fn begin(&mut self, mut now: i64) {
        self.time = now.clone();
        {
            let java_list = (self.slots).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut item: Option<Rc<RefCell<Slot>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            jcall!(item).advance(now.clone());
            }
        }
    }
    

    pub fn input(&mut self, mut index: i32, mut held: bool, mut pressed: bool) {
        let mut slot: Option<Rc<RefCell<Slot>>> = { let java_object = (jcall!(self.slots).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Slot>>>>().cloned().expect("ClassCastException")) };
        if pressed || (held && !({ let java_field = jcall!(slot).held.clone(); java_field })) {
            jcall!(slot).trigger(self.time.clone());
        }
        jcall!(slot).held = held.clone();
    }
    

    pub fn at(&mut self, mut x: i32, mut y: i32) -> i32 {
        for index in (0..{ let java_bound = jcall!(self.slots).size(); java_bound }) {
            let mut dx: i32 = x - self.startX - index * self.stepX;
            let mut dy: i32 = y - self.startY - index * self.stepY;
            if dx >= 0 && dx < self.size && dy >= 0 && dy < self.size {
                return index.clone();
            }
        }
        return -1;
    }
    

    pub fn click(&mut self, mut x1: i32, mut y1: i32, mut x2: i32, mut y2: i32) {
        let mut index: i32 = self.at(x1.clone(), y1.clone());
        if index >= 0 && index == self.at(x2.clone(), y2.clone()) {
            jcall!({ let receiver = jcall!(self.slots).get(index.clone()); receiver }).trigger(self.time.clone());
        }
    }
    

    pub fn draw(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut index: i32, mut x: i32, mut y: i32, mut rows: i32) {
        let mut start: i32 = self.size - rows;
        if rows > 0 {
            let mut offset: i32 = (self.height + index / 4 * self.size + start) * self.stride + index % 4 * self.size;
            jcall!(graphics).drawRGB(self.pixels.clone(), offset.clone(), self.stride.clone(), x.clone(), y + start, self.size.clone(), rows.clone(), true);
        }
    }
    

    pub fn label(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut value: String, mut kind: i32, mut x: i32, mut y: i32) {
        let mut first: i32 = self.height + self.size * ((jcall!(self.icons).size() + 6) / 4);
        for i in (0..(value.chars().count() as i32)) {
            let mut glyph: i32 = String::from("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ").find(&(value.chars().nth((i.clone()) as usize).unwrap()).to_ascii_uppercase()).map(|index| index as i32).unwrap_or(-1);
            if glyph < 0 {
                continue;
            }
            let mut offset: i32 = (first + (kind + glyph / 10) * 30) * self.stride + glyph % 10 * 28;
            jcall!(graphics).drawRGB(self.pixels.clone(), offset.clone(), self.stride.clone(), x + i * 16, y.clone(), 28, 30, true);
        }
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
        jcall!(graphics).drawRGB(self.pixels.clone(), 0, self.stride.clone(), x.clone(), y.clone(), self.width.clone(), self.height.clone(), true);
        for index in (0..{ let java_bound = jcall!(self.slots).size(); java_bound }) {
            let mut slot: Option<Rc<RefCell<Slot>>> = { let java_object = (jcall!(self.slots).get(index.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Slot>>>>().cloned().expect("ClassCastException")) };
            let mut left: i32 = x + self.startX + index * self.stepX;
            let mut top: i32 = y + self.startY + index * self.stepY;
            { let java_arguments = (graphics.clone(), ({ let java_field = jcall!(slot).icon.clone(); java_field }).clone(), left.clone(), top.clone(), self.size.clone(),); self.draw(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
            if ({ let java_field = jcall!(slot).highlighted.clone(); java_field }) {
                { let java_arguments = (graphics.clone(), jcall!(self.icons).size() + 1, left.clone(), top.clone(), self.size.clone(),); self.draw(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
            }
            if ({ let java_field = jcall!(slot).locked.clone(); java_field }) {
                { let java_arguments = (graphics.clone(), jcall!(self.icons).size(), left.clone(), top.clone(), self.size.clone(),); self.draw(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
            }
            let mut remaining: i64 = ((0) as i64).max((({ let java_field = jcall!(slot).deadline.clone(); java_field }) - self.time) as i64);
            if remaining > 0_i64 && ({ let java_field = jcall!(slot).interval.clone(); java_field }) > 0_i64 {
                { let java_arguments = (graphics.clone(), { let java_argument = jcall!(self.icons).size() + 2; java_argument }, left.clone(), top.clone(), ((((self.size) as i64).min((remaining * ((self.size) as i64) / ({ let java_field = jcall!(slot).interval.clone(); java_field })) as i64)) as i32),); self.draw(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
                { let java_arguments = (graphics.clone(), ((remaining + 999_i64) / 1000_i64).to_string(), 5, left + self.size / 2 - 14, top + self.size / 2 - 12,); self.label(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
            }
            if self.useKeys {
                { let java_arguments = (graphics.clone(), ({ let java_field = jcall!(slot).key.clone(); java_field }).clone(), 0, left.clone(), top - 3,); self.label(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
            }
            if ({ let java_field = jcall!(slot).maximum.clone(); java_field }) > 0 {
                { let java_arguments = (graphics.clone(), (({ let java_field = jcall!(slot).charges.clone(); java_field }).clone()).to_string(), 4, left + self.size - 29, top + self.size - 31,); self.label(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
            }
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            slots: None,
            icons: None,
            startX: 0,
            startY: 0,
            stepX: 0,
            stepY: 0,
            size: 0,
            width: 0,
            height: 0,
            stride: 0,
            pixels: Vec::new(),
            useKeys: false,
            time: 0_i64,
        }
    }
}

pub struct Slot {
    pub id: String,
    pub name: String,
    pub key: String,
    pub icon: i32,
    pub interval: i64,
    pub deadline: i64,
    pub maximum: i32,
    pub charges: i32,
    pub locked: bool,
    pub highlighted: bool,
    pub triggered: bool,
    pub held: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Slot
impl crate::java::lang::JavaCycles::JavaTrace for Slot {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Slot {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            id: String::new(),
            name: String::new(),
            key: String::new(),
            icon: 0,
            interval: 0_i64,
            deadline: 0_i64,
            maximum: 0,
            charges: 0,
            locked: false,
            highlighted: false,
            triggered: false,
            held: false,
        };
        this.id = String::from("");
        this.name = String::from("");
        this.key = String::from("");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
        

        pub fn reset(&mut self) {
            self.deadline = 0_i64;
            self.charges = self.maximum.clone();
        }
        

        pub fn advance(&mut self, mut now: i64) {
            self.triggered = false;
            if self.deadline == 0_i64 || self.deadline > now {
                return;
            }
            if self.maximum > 0 && self.charges < self.maximum {
                self.charges += 1;
            }
            self.deadline = (if self.charges < self.maximum { now + self.interval } else { ((0) as i64) });
        }
        

        pub fn trigger(&mut self, mut now: i64) {
            if self.locked || self.triggered || ((if self.maximum == 0 { self.deadline > now } else { self.charges == 0 })) {
                return;
            }
            if self.maximum > 0 {
                self.charges -= 1;
            }
            if self.interval > 0_i64 && self.deadline == 0_i64 {
                self.deadline = now + self.interval;
            }
            self.triggered = true;
        }
}

