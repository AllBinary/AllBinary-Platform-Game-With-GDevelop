// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::Arrays::Arrays;
use crate::javax::microedition::lcdui::Graphics::Graphics;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Screen controls and outline for a primitive drawing object. 
pub struct GDViewControl {
    pub width: i32,
    pub size: i32,
    pub color: i32,
    pub trackHeight: i32,
    pub low: f64,
    pub high: f64,
    pub spacing: f64,
    pub value: f64,
    pub checkbox: bool,
    pub checked: bool,
    pub readOnly: bool,
    pub topAligned: bool,
    pub border: bool,
    pub left: i32,
    pub top: i32,
    pub right: i32,
    pub bottom: i32,
    pub outline: i32,
    pub thickness: i32,
    pub drawBorder: bool,
    pub pixels: Vec<i32>,
    pub lineColor: i32,
    pub filledWidth: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDViewControl
impl crate::java::lang::JavaCycles::JavaTrace for GDViewControl {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}

pub static GDViewControl_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDViewControl>>>> = crate::JavaStatic::new(|| GDViewControl::new());

impl GDViewControl {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            width: 0,
            size: 0,
            color: 0,
            trackHeight: 0,
            low: 0.0,
            high: 0.0,
            spacing: 0.0,
            value: 0.0,
            checkbox: false,
            checked: false,
            readOnly: false,
            topAligned: false,
            border: false,
            left: 0,
            top: 0,
            right: 0,
            bottom: 0,
            outline: 0,
            thickness: 0,
            drawBorder: false,
            pixels: Vec::new(),
            lineColor: 0,
            filledWidth: 0,
        };
        this.thickness = 1;
        this.pixels = vec![0; (0) as usize];
        this.filledWidth = -1;
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn meter(&mut self, mut width: i32, mut height: i32, mut maximum: f64, mut value: f64) {
        if width < 1 || height < 1 || width > 4096 || height > 4096 || width * height > 4194304 {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Invalid continuous bar dimensions"))));
        }
        self.slider(width.clone(), height.clone(), 1, 0x1877d3, 0.0, maximum.clone(), 0.0, value.clone());
        self.readOnly = true;
        self.topAligned = true;
    }
    

    pub fn maximum(&mut self) -> f64 {
        return self.high.clone();
    }
    

    pub fn isMeter(&mut self) -> bool {
        return self.topAligned.clone();
    }
    

    pub fn parseColor(&mut self, mut tint: String) -> i32 {
        return GDRichText::GDRichText::rgb(tint.replace(&(String::from(" ")).to_string(), &(String::from("")).to_string()));
    }
    

    pub fn slider(&mut self, mut length: i32, mut height: i32, mut thumb: i32, mut tint: i32, mut minimum: f64, mut maximum: f64, mut interval: f64, mut initial: f64) {
        self.width = { let java_value = ((1).max(length)).clone(); java_value };
        self.trackHeight = { let java_value = ((1).max(height)).clone(); java_value };
        self.size = { let java_value = ((1).max(thumb)).clone(); java_value };
        self.color = tint.clone();
        self.low = minimum.clone();
        self.high = maximum.clone();
        self.spacing = interval.clone();
        self.setValue(initial.clone());
    }
    

    pub fn checkbox(&mut self, mut side: i32, mut tint: i32, mut initial: bool) {
        self.checkbox = true;
        self.color = tint.clone();
        self.size = side.clone();
        self.checked = initial.clone();
    }
    

    pub fn setChecked(&mut self, mut value: bool) {
        self.checked = value.clone();
    }
    

    pub fn setReadOnly(&mut self, mut readOnly: bool) {
        self.readOnly = readOnly.clone();
    }
    

    pub fn checked(&mut self) -> bool {
        return self.checked.clone();
    }
    

    pub fn setValue(&mut self, mut next: f64) {
        self.value = { let java_value = ((self.high).min((self.low).max(next))).clone(); java_value };
    }
    

    pub fn setMaximum(&mut self, mut maximum: f64) {
        self.high = { let java_value = ((self.low).max(maximum)).clone(); java_value };
        { let java_arguments = (self.value.clone(),); self.setValue(java_arguments.0) };
    }
    

    pub fn value(&mut self) -> f64 {
        return self.value.clone();
    }
    

    pub fn contains(&mut self, mut x: i32, mut y: i32) -> bool {
        if self.readOnly {
            return false;
        }
        if self.checkbox {
            return x >= 0 && y >= 0 && x < self.size && y < self.size;
        }
        return !self.border && x >= -self.size / 2 && x <= self.width + self.size / 2 && (y.clone()).abs() <= self.size;
    }
    

    pub fn input(&mut self, mut x: i32, mut press: bool) {
        if self.readOnly {
            return;
        }
        if self.checkbox {
            if press {
                self.checked = !self.checked;
            }
            return;
        }
        let mut offset: f64 = ((x) as f64) * (self.high - self.low) / ((self.width) as f64);
        if self.spacing > 0.0 {
            let mut ticks: i64 = ((offset / self.spacing) as f64).round() as i64;
            let mut inverse: f64 = 1.0 / self.spacing;
            { let java_arguments = (self.low + ((if inverse == ((inverse.clone()) as f64).round_ties_even() { ((ticks) as f64) / inverse } else { ((ticks) as f64) * self.spacing })),); self.setValue(java_arguments.0) };
        } else {
            { let java_arguments = (self.low + offset,); self.setValue(java_arguments.0) };
        }
    }
    

    pub fn rectangle(&mut self, mut x1: i32, mut y1: i32, mut x2: i32, mut y2: i32, mut tint: i32) {
        self.border = true;
        self.drawBorder = true;
        self.left = x1.clone();
        self.top = y1.clone();
        self.right = x2.clone();
        self.bottom = y2.clone();
        self.color = tint.clone();
    }
    

    pub fn beginFrame(&mut self) {
        self.drawBorder = false;
    }
    

    pub fn paintMeter(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
        let mut filled: i32 = (if self.high > self.low { ((((((self.width) as f64) * (self.value - self.low) / (self.high - self.low)) as f64).round() as i64) as i32) } else { 0 });
        let mut length: i32 = self.width * self.trackHeight;
        if length != (self.pixels.len() as i32) || filled != self.filledWidth || self.lineColor != self.color {
            if (self.pixels.len() as i32) != length {
                self.pixels = vec![0; (length) as usize];
            }
            self.lineColor = self.color.clone();
            self.filledWidth = filled.clone();
            let mut paint: i32 = 0xff000000_u32 as i32 | self.color;
            for column in (0..self.width) {
                { let java_index = (column) as usize; self.pixels[java_index] = (if column < filled { paint.clone() } else { 0x609ba9b8 }); };
            }
            for offset in (self.width..length).step_by((self.width) as usize) {
                
                { let java_copy_source = self.pixels[(0) as usize..(0 + self.width) as usize].to_vec(); let java_copy_start = (offset) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); self.pixels[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
            }
        }
        jcall!(graphics).drawRGB(self.pixels.clone(), 0, self.width.clone(), x.clone(), (if self.topAligned { y.clone() } else { y - self.trackHeight / 2 }), self.width.clone(), self.trackHeight.clone(), true);
    }
    

    pub fn edge(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut width: i32, mut height: i32) {
        let mut left: i32 = (x).max(jcall!(graphics).getClipX());
        let mut top: i32 = (y).max(jcall!(graphics).getClipY());
        let mut right: i32 = (x + width).min(({ let java_value = jcall!(graphics).getClipX(); java_value }) + jcall!(graphics).getClipWidth());
        let mut bottom: i32 = (y + height).min(({ let java_value = jcall!(graphics).getClipY(); java_value }) + jcall!(graphics).getClipHeight());
        if left >= right || top >= bottom {
            return;
        }
        let mut length: i32 = (right - left) * (bottom - top);
        if length > (self.pixels.len() as i32) || self.lineColor != self.color {
            self.pixels = vec![0; (length) as usize];
            self.lineColor = self.color.clone();
            Arrays::fill(self.pixels.clone(), 0xff000000_u32 as i32 | self.color);
        }
        jcall!(graphics).drawRGB(self.pixels.clone(), 0, right - left, left.clone(), top.clone(), right - left, bottom - top, true);
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
        if self.border {
            if self.drawBorder {
                let mut width: i32 = self.right - self.left;
                let mut height: i32 = self.bottom - self.top;
                { let java_arguments = (graphics.clone(), x + self.left, y + self.top, width.clone(), self.thickness.clone(),); self.edge(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
                { let java_arguments = (graphics.clone(), x + self.left, y + self.bottom - self.thickness, width.clone(), self.thickness.clone(),); self.edge(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
                { let java_arguments = (graphics.clone(), x + self.left, y + self.top, self.thickness.clone(), height.clone(),); self.edge(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
                { let java_arguments = (graphics.clone(), x + self.right - self.thickness, y + self.top, self.thickness.clone(), height.clone(),); self.edge(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
            }
            return;
        }
        if self.readOnly && !self.checkbox && (self.topAligned || self.trackHeight >= self.size) {
            self.paintMeter(graphics.clone(), x.clone(), y.clone());
            return;
        }
        let mut radius: i32 = self.size / 2;
        let mut width: i32 = (if self.checkbox { self.size.clone() } else { self.width + self.size });
        if width <= 0 || self.size <= 0 {
            return;
        }
        if (self.pixels.len() as i32) != width * self.size {
            self.pixels = vec![0; (width * self.size) as usize];
        }
        let mut thumb: i32 = radius + ((if self.high > self.low { ((((((self.width) as f64) * (self.value - self.low) / (self.high - self.low)) as f64).round() as i64) as i32) } else { 0 }));
        let mut ink: i32 = 0xff000000_u32 as i32 | self.color;
        for row in (0..self.size) {
            for column in (0..width) {
                let mut pixel: i32 = 0;
                if self.checkbox {
                    let mut edge: bool = row < 2 || column < 2 || row >= self.size - 2 || column >= self.size - 2;
                    let mut tick: bool = (row + (column - self.size / 3).abs() - self.size * 2 / 3).abs() <= 1 && column >= self.size / 6 && column < self.size * 5 / 6;
                    pixel = (if edge || (self.checked && !tick) { ink.clone() } else { 0xffffffff_u32 as i32 });
                } else {
                    let mut dx: i32 = column - thumb;
                    let mut dy: i32 = row - radius;
                    if dx * dx + dy * dy <= radius * radius {
                        pixel = ink.clone();
                    } else if column >= radius && column < width - radius && row >= radius - self.trackHeight / 2 && row < radius - self.trackHeight / 2 + self.trackHeight {
                        pixel = (if column < thumb { ink.clone() } else { 0xff9ba9b8_u32 as i32 });
                    }
                }
                { let java_index = (row * width + column) as usize; self.pixels[java_index] = pixel.clone(); };
            }
        }
        jcall!(graphics).drawRGB(self.pixels.clone(), 0, width.clone(), (if self.checkbox { x.clone() } else { x - radius }), (if self.checkbox { y.clone() } else { y - radius }), width.clone(), self.size.clone(), true);
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            width: 0,
            size: 0,
            color: 0,
            trackHeight: 0,
            low: 0.0,
            high: 0.0,
            spacing: 0.0,
            value: 0.0,
            checkbox: false,
            checked: false,
            readOnly: false,
            topAligned: false,
            border: false,
            left: 0,
            top: 0,
            right: 0,
            bottom: 0,
            outline: 0,
            thickness: 0,
            drawBorder: false,
            pixels: Vec::new(),
            lineColor: 0,
            filledWidth: 0,
        }
    }
}

