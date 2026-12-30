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

// A vertical ScrollableText surface with a fixed track and a draggable thumb. 
pub struct GDScrollView {
    pub width: i32,
    pub height: i32,
    pub track: i32,
    pub thumb: i32,
    pub stride: i32,
    pub limit: i32,
    pub pixels: Vec<i32>,
    pub view: Vec<i32>,
    pub pointer: i32,
    pub start: i32,
    pub initial: i32,
    pub thumbDrag: bool,
    pub page: bool,
    pub offset: i32,
}

pub static GDScrollView_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDScrollView>>>> = crate::JavaStatic::new(|| GDScrollView::new());

impl GDScrollView {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct() -> Self {
        let mut this = Self {
            width: 0,
            height: 0,
            track: 0,
            thumb: 0,
            stride: 0,
            limit: 0,
            pixels: Vec::new(),
            view: Vec::new(),
            pointer: 0,
            start: 0,
            initial: 0,
            thumbDrag: false,
            page: false,
            offset: 0,
        };
        this.pixels = vec![0; (0) as usize];
        this.view = vec![0; (0) as usize];
        this.pointer = -1;
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn new_struct5(mut asset: String, mut width: i32, mut height: i32, mut track: i32, mut thumb: i32) -> Self {
        let mut this = Self {
            width: 0,
            height: 0,
            track: 0,
            thumb: 0,
            stride: 0,
            limit: 0,
            pixels: Vec::new(),
            view: Vec::new(),
            pointer: 0,
            start: 0,
            initial: 0,
            thumbDrag: false,
            page: false,
            offset: 0,
        };
        this.pixels = vec![0; (0) as usize];
        this.view = vec![0; (0) as usize];
        this.pointer = -1;
        let mut atlas: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> = GDWorldImage::GDWorldImage::load(asset.clone());
        this.width = width.clone();
        this.height = height.clone();
        this.track = track.clone();
        this.thumb = thumb.clone();
        this.stride = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(atlas)) }).clone(); java_value };
        this.limit = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(atlas)) } - height).clone(); java_value };
        if this.limit < 0 || this.stride < width + track || thumb > height {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (asset.clone())));
        }
        this.pixels = { let java_value = (vec![0; (this.stride * { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(atlas)) }) as usize]).clone(); java_value };
        this.view = vec![0; (width * height) as usize];
        { let java_receiver = atlas.clone(); let java_arguments = (this.pixels.clone(), 0, this.stride.clone(), 0, 0, this.stride.clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(atlas)) }; java_argument },); jcall!(java_receiver).getRGB(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
        this
    }

    pub fn new5(mut asset: String, mut width: i32, mut height: i32, mut track: i32, mut thumb: i32) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct5(asset, width, height, track, thumb))))
    }
    

    pub fn position(&mut self) -> i32 {
        return self.offset.clone();
    }
    

    pub fn range(&mut self) -> i32 {
        return self.limit.clone();
    }
    

    pub fn thumbY(&mut self, mut position: i32) -> i32 {
        return (if self.limit == 0 { 0 } else { ((((position) as f32) * (((self.height - self.thumb)) as f32) / ((self.limit) as f32)) as f32).round() as i32 });
    }
    

    pub fn drag(&mut self, mut id: i32, mut x: i32, mut y: i32, mut currentY: i32, mut released: bool) {
        if self.limit == 0 || x < 0 || y < 0 || x >= self.width || y >= self.height {
            return;
        }
        if self.pointer == -1 {
            self.pointer = id.clone();
            self.initial = self.offset.clone();
            self.start = y.clone();
            self.thumbDrag = self.track > 0 && x >= self.width - self.track;
            let mut top: i32 = { let java_arguments = (self.offset.clone(),); self.thumbY(java_arguments.0) };
            self.page = self.thumbDrag && (y < top || y >= top + self.thumb);
        }
        if self.pointer != id {
            return;
        }
        if self.page {
            if released {
                self.offset = (if currentY < { let java_arguments = (self.initial.clone(),); self.thumbY(java_arguments.0) } { 0 } else { self.limit.clone() });
            }
        } else {
            let mut delta: i32 = currentY - self.start;
            let mut change: i32 = (if self.thumbDrag { ((((delta) as f32) * ((self.limit) as f32) / (((1).max(self.height - self.thumb)) as f32)) as f32).round() as i32 } else { -delta });
            self.offset = { let java_value = ((0).max((self.limit).min(self.initial + change))).clone(); java_value };
        }
        if released {
            self.pointer = -1;
        }
    }
    

    pub fn end(&mut self) {
        self.pointer = -1;
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
        let mut position: i32 = self.offset.clone();
        let mut top: i32 = self.thumbY(position.clone());
        let mut textWidth: i32 = self.width - self.track;
        for row in (0..self.height) {
            let mut dest: i32 = row * self.width;
            
                { let java_copy_source = self.pixels[((position + row) * self.stride) as usize..((position + row) * self.stride + textWidth) as usize].to_vec(); let java_copy_start = (dest) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); self.view[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
            if self.track == 0 {
                continue;
            }
            
                { let java_copy_source = self.pixels[(row * self.stride + textWidth) as usize..(row * self.stride + textWidth + self.track) as usize].to_vec(); let java_copy_start = (dest + textWidth) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); self.view[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
            if row >= top && row < top + self.thumb {
                let mut start: i32 = (row - top) * self.stride + self.width;
                for col in (0..self.track) {
                    let mut color: i32 = self.pixels[(start + col) as usize].clone();
                    if (((((color) as u32) >> (24)) as i32)) > 127 {
                        { let java_index = (dest + textWidth + col) as usize; self.view[java_index] = color.clone(); };
                    }
                }
            }
        }
        jcall!(graphics).drawRGB(self.view.clone(), 0, self.width.clone(), x.clone(), y.clone(), self.width.clone(), self.height.clone(), true);
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            width: 0,
            height: 0,
            track: 0,
            thumb: 0,
            stride: 0,
            limit: 0,
            pixels: Vec::new(),
            view: Vec::new(),
            pointer: 0,
            start: 0,
            initial: 0,
            thumbDrag: false,
            page: false,
            offset: 0,
        }
    }
}

