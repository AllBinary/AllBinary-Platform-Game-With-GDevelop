// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Grid and map buttons use the authored tile order, including snake layouts. 
pub struct GDLevelSelector {
    pub positions: Vec<i32>,
    pub total: i32,
    pub slots: i32,
    pub atlas: Vec<Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>>,
    pub showStars: bool,
    pub stars: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>>,
    pub unlocked: i32,
    pub chosen: i32,
    pub page: i32,
}

pub static GDLevelSelector_NONE: crate::JavaStatic<Option<Rc<RefCell<GDLevelSelector>>>> = crate::JavaStatic::new(|| GDLevelSelector::new());

impl GDLevelSelector {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct() -> Self {
        let mut this = Self {
            positions: Vec::new(),
            total: 0,
            slots: 0,
            atlas: Vec::new(),
            showStars: false,
            stars: Vec::new(),
            unlocked: 0,
            chosen: 0,
            page: 0,
        };
        this.stars = vec![None; (0) as usize];
        this.positions = vec![0; (0) as usize];
        this.total = 0;
        this.slots = 0;
        this.atlas = vec![None; (0) as usize];
        this.showStars = false;
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn new_struct5(mut resource: String, mut count: i32, mut available: i32, mut showStars: bool, mut positions: Vec<i32>) -> Self {
        let mut this = Self {
            positions: Vec::new(),
            total: 0,
            slots: 0,
            atlas: Vec::new(),
            showStars: false,
            stars: Vec::new(),
            unlocked: 0,
            chosen: 0,
            page: 0,
        };
        this.stars = vec![None; (0) as usize];
        this.positions = positions.clone();
        this.total = count.clone();
        this.unlocked = available.clone();
        this.slots = { let java_value = ((positions.len() as i32) / 2 - 3).clone(); java_value };
        this.showStars = showStars.clone();
        this.atlas = { let java_value = (vec![GDWorldImage::GDWorldImage::load(resource.clone())]).clone(); java_value };
        this
    }

    pub fn new5(mut resource: String, mut count: i32, mut available: i32, mut showStars: bool, mut positions: Vec<i32>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct5(resource, count, available, showStars, positions))))
    }
    

    pub fn setStars(&mut self, mut values: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>>) {
        self.stars = values.clone();
    }
    

    pub fn goToLevel(&mut self, mut level: i32) {
        if self.slots > 0 {
            self.page = { let java_value = ((0).max((level).min(self.total) - 1) / self.slots).clone(); java_value };
        }
    }
    

    pub fn click(&mut self, mut x: i32, mut y: i32) {
        for i in (0..self.slots + 2) {
            let mut dx: i32 = x - self.positions[(i * 2) as usize];
            let mut dy: i32 = y - self.positions[(i * 2 + 1) as usize];
            let mut size: i32 = (if i < self.slots { 96 } else { 64 });
            if dx < 0 || dy < 0 || dx >= size || dy >= size {
                continue;
            }
            if i == self.slots {
                self.page = { let java_value = ((0).max(self.page - 1)).clone(); java_value };
            } else if i > self.slots {
                if (self.page + 1) * self.slots < self.total {
                    self.page += 1;
                }
            } else {
                let mut level: i32 = self.page * self.slots + i + 1;
                if level <= self.unlocked && level <= self.total {
                    self.chosen = level.clone();
                }
            }
            return;
        }
    }
    

    pub fn region(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut index: i32, mut width: i32, mut height: i32, mut x: i32, mut y: i32) {
        jcall!(graphics).drawRegion(self.atlas[(0) as usize].clone(), index % 10 * 96, index / 10 * 96, width.clone(), height.clone(), 0, x.clone(), y.clone(), crate::javax::microedition::lcdui::Graphics::Graphics_TOP.with(Clone::clone) | crate::javax::microedition::lcdui::Graphics::Graphics_LEFT.with(Clone::clone));
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
        for i in (0..self.slots) {
            let mut level: i32 = self.page * self.slots + i + 1;
            if level > self.total {
                break;
            }
            let mut left: i32 = x + self.positions[(2 * i) as usize];
            let mut top: i32 = y + self.positions[(2 * i + 1) as usize];
            { let java_arguments = (graphics.clone(), (if level <= self.unlocked { level.clone() } else { 0 }), 96, 96, left.clone(), top.clone(),); self.region(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
            if self.showStars {
                let mut score: i32 = (if level <= (self.stars.len() as i32) && crate::java::lang::Number::java_is_number(&(self.stars[(level - 1) as usize])) { crate::java::lang::Number::java_number_int(&(((self.stars[(level - 1) as usize]).clone() /* as Number */))) } else { 0 });
                { let java_arguments = (graphics.clone(), self.total + 1 + (0).max((3).min(score)), 91, 35, left + 2, top + 98,); self.region(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
            }
        }
        if self.total > self.slots {
            { let java_arguments = (graphics.clone(), self.total + 7 + self.page, 96, 40, x + self.positions[((self.positions.len() as i32) - 2) as usize], y + self.positions[((self.positions.len() as i32) - 1) as usize],); self.region(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
            for i in (0..2) {
                let mut offset: i32 = 2 * (self.slots + i);
                { let java_arguments = (graphics.clone(), self.total + 5 + i, 64, 64, x + self.positions[(offset) as usize], y + self.positions[(offset + 1) as usize],); self.region(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
            }
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            positions: Vec::new(),
            total: 0,
            slots: 0,
            atlas: Vec::new(),
            showStars: false,
            stars: Vec::new(),
            unlocked: 0,
            chosen: 0,
            page: 0,
        }
    }
}

