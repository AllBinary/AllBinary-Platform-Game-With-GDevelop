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

// Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
pub struct GDStrokeSurface {
    pub stride: i32,
    pub rows: i32,
    pub pixels: Vec<i32>,
    pub left: i32,
    pub top: i32,
    pub right: i32,
    pub bottom: i32,
    pub color: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDStrokeSurface
impl crate::java::lang::JavaCycles::JavaTrace for GDStrokeSurface {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}

pub static GDStrokeSurface_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDStrokeSurface>>>> = crate::JavaStatic::new(|| GDStrokeSurface::new(0, 0));

impl GDStrokeSurface {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut width: i32, mut height: i32) -> Self {
        let mut this = Self {
            stride: 0,
            rows: 0,
            pixels: Vec::new(),
            left: 0,
            top: 0,
            right: 0,
            bottom: 0,
            color: 0,
        };
        this.color = 0xff000000_u32 as i32;
        this.stride = width.clone();
        this.rows = height.clone();
        this.pixels = vec![0; (width * height) as usize];
        this.left = width.clone();
        this.top = height.clone();
        this
    }

    pub fn new(mut width: i32, mut height: i32) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(width, height))))
    }
    

    pub fn width(&mut self) -> i32 {
        return ((0) as i32).max((self.right - self.left) as i32);
    }
    

    pub fn height(&mut self) -> i32 {
        return ((0) as i32).max((self.bottom - self.top) as i32);
    }
    

    pub fn left(&mut self) -> i32 {
        return self.left.clone();
    }
    

    pub fn top(&mut self) -> i32 {
        return self.top.clone();
    }
    

    pub fn setColor(&mut self, mut rgb: i32) {
        if !match &(GDStrokeSurface_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } {
            self.color = 0xff000000_u32 as i32 | rgb;
        }
    }
    

    pub fn clear(&mut self) {
        if self.width() == 0 {
            return;
        }
        for y in (self.top..self.bottom) {
            { let java_from = y * self.stride + self.left; let java_to = y * self.stride + self.right; let java_fill = (0).clone(); self.pixels[java_from as usize..java_to as usize].fill(java_fill); };
        }
        self.left = self.stride.clone();
        self.right = 0;
        self.top = self.rows.clone();
        self.bottom = 0;
    }
    

    pub fn stroke(&mut self, mut x1: f64, mut y1: f64, mut x2: f64, mut y2: f64, mut diameter: f64) {
        if diameter <= 0.0 || match &(GDStrokeSurface_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } {
            return;
        }
        let mut radius: f64 = ((0.5) as f64).max((diameter / 2.0) as f64);
        let mut minX: i32 = ((0) as i32).max((((((((x1) as f64).min((x2) as f64) - radius) as f64).floor()) as i32)) as i32);
        let mut minY: i32 = ((0) as i32).max((((((((y1) as f64).min((y2) as f64) - radius) as f64).floor()) as i32)) as i32);
        let mut maxX: i32 = ((self.stride - 1) as i32).min((((((((x1) as f64).max((x2) as f64) + radius) as f64).ceil()) as i32)) as i32);
        let mut maxY: i32 = ((self.rows - 1) as i32).min((((((((y1) as f64).max((y2) as f64) + radius) as f64).ceil()) as i32)) as i32);
        let mut dx: f64 = x2 - x1;
        let mut dy: f64 = y2 - y1;
        let mut squared: f64 = dx * dx + dy * dy;
        for y in (minY..=maxY) {
            for x in (minX..=maxX) {
                let mut t: f64 = (if squared == 0.0 { ((0) as f64) } else { ((0) as f64).max((((1) as f64).min((((((x) as f64) - x1) * dx + (((y) as f64) - y1) * dy) / squared) as f64)) as f64) });
                let mut rx: f64 = ((x) as f64) - x1 - t * dx;
                let mut ry: f64 = ((y) as f64) - y1 - t * dy;
                if rx * rx + ry * ry <= radius * radius {
                    { let java_index = (y * self.stride + x) as usize; self.pixels[java_index] = self.color.clone(); };
                    self.left = { let java_value = (((self.left) as i32).min((x) as i32)).clone(); java_value };
                    self.top = { let java_value = (((self.top) as i32).min((y) as i32)).clone(); java_value };
                    self.right = { let java_value = (((self.right) as i32).max((x + 1) as i32)).clone(); java_value };
                    self.bottom = { let java_value = (((self.bottom) as i32).max((y + 1) as i32)).clone(); java_value };
                }
            }
        }
    }
    

    pub fn pixel(&mut self, mut x: i32, mut y: i32) -> i32 {
        if x < self.left || x >= self.right || y < self.top || y >= self.bottom {
            return 0;
        }
        return self.pixels[(y * self.stride + x) as usize].clone();
    }
    

    pub fn snapshot(&mut self) -> Option<Rc<RefCell<GDStrokeSurface>>> {
        if self.width() == 0 {
            return GDStrokeSurface_EMPTY.with(Clone::clone).clone();
        }
        let mut image: Option<Rc<RefCell<GDStrokeSurface>>> = GDStrokeSurface::new({ let java_argument = self.width(); java_argument }, { let java_argument = self.height(); java_argument });
        jcall!(image).left = 0;
        jcall!(image).top = 0;
        jcall!(image).right = { let assigned = ({ let java_field = jcall!(image).stride.clone(); java_field }).clone(); assigned };
        jcall!(image).bottom = { let assigned = ({ let java_field = jcall!(image).rows.clone(); java_field }).clone(); assigned };
        for row in (0..{ let java_bound = ({ let java_field = jcall!(image).rows.clone(); java_field }); java_bound }) {
            
                { let java_copy_source = self.pixels[((row + self.top) * self.stride + self.left) as usize..((row + self.top) * self.stride + self.left + ({ let java_field = jcall!(image).stride.clone(); java_field })) as usize].to_vec(); let java_copy_start = (row * ({ let java_field = jcall!(image).stride.clone(); java_field })) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); (jcall!(image).pixels)[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
        }
        return image.clone();
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
        if ({ let java_value = self.width() > 0; java_value }) && self.height() > 0 {
            { let java_receiver = graphics.clone(); let java_arguments = (self.pixels.clone(), self.top * self.stride + self.left, self.stride.clone(), x + self.left, y + self.top, { let java_argument = self.width(); java_argument }, self.height(), true,); jcall!(java_receiver).drawRGB(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7); };
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            stride: 0,
            rows: 0,
            pixels: Vec::new(),
            left: 0,
            top: 0,
            right: 0,
            bottom: 0,
            color: 0,
        }
    }
}

