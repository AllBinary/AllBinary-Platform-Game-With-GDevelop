// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Font::Font;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use super::GDRichText::GDRichText;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Screen-space speech bubble with a multiline label and optional name tag. 
pub struct GDChatBubble {
    pub background: i32,
    pub tag: i32,
    pub message: String,
    pub title: String,
    pub lines: Vec<String>,
    pub x: i32,
    pub y: i32,
    pub width: i32,
    pub height: i32,
    pub style: Option<Rc<RefCell<GDRichText>>>,
    pub nameStyle: Option<Rc<RefCell<GDRichText>>>,
    pub nameLayers: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>,
    pub pixels: Vec<i32>,
    pub heading: Vec<i32>,
}

pub static GDChatBubble_NONE: crate::JavaStatic<Option<Rc<RefCell<GDChatBubble>>>> = crate::JavaStatic::new(|| GDChatBubble::new(String::from("255;255;255"), String::from("")));

impl GDChatBubble {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut background: String, mut tag: String) -> Self {
        let mut this = Self {
            background: 0,
            tag: 0,
            message: String::new(),
            title: String::new(),
            lines: Vec::new(),
            x: 0,
            y: 0,
            width: 0,
            height: 0,
            style: None,
            nameStyle: None,
            nameLayers: Vec::new(),
            pixels: Vec::new(),
            heading: Vec::new(),
        };
        this.message = String::from("");
        this.title = String::from("");
        this.lines = vec![String::new(); (0) as usize];
        this.style = GDRichText::new();
        this.nameStyle = GDRichText::new();
        this.nameLayers = vec![None; (0) as usize];
        this.pixels = vec![0; (0) as usize];
        this.heading = vec![0; (0) as usize];
        this.background = { let java_value = (GDRichText::rgb(background.clone())).clone(); java_value };
        this.tag = { let java_value = ((if tag.is_empty() { this.background.clone() } else { GDRichText::rgb(tag.clone()) })).clone(); java_value };
        this
    }

    pub fn new(mut background: String, mut tag: String) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(background, tag))))
    }
    

    pub fn update(&mut self, mut x: i32, mut y: i32, mut message: String, mut title: String) {
        self.x = x.clone();
        self.y = y.clone();
        self.title = title.clone();
        if !(self.message == message.clone()) {
            self.message = message.clone();
            self.lines = { let java_value = (message.split(&String::from("\n")).map(String::from).collect::<Vec<String>>()).clone(); java_value };
        }
    }
    

    pub fn nameLayer(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if (self.nameLayers.len() as i32) == 0 || !match (&self.nameLayers[(0) as usize], &layer) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            self.nameLayers = vec![layer.clone()];
        }
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(self.style).size = (if (self.lines.len() as i32) > 4 { 16 } else { 20 });
        jcall!(self.style).color = 0;
        let mut w: i32 = (100).max(({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) + 48);
        let mut h: i32 = (60).max(({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) + 36);
        let mut px: i32 = self.x - 32;
        let mut py: i32 = self.y - 24 - h;
        if w != self.width || h != self.height {
            self.width = w.clone();
            self.height = h.clone();
            self.pixels = vec![0; (w * (h + 24)) as usize];
            for row in (0..h + 24) {
                let mut radius: i32 = (0).max(10 - (row).min(h - 1 - row));
                let mut inset: i32 = (if row < h { 10 - ((((100 - radius * radius) as f64).sqrt()) as i32) } else { 0 });
                let mut start: i32 = (if row < h { inset.clone() } else { 32 });
                let mut end: i32 = (if row < h { w - inset } else { 32 + h + 24 - row });
                for col in (start..end) {
                    { let java_index = (row * w + col) as usize; self.pixels[java_index] = 0xff000000_u32 as i32 | self.background; };
                }
            }
        }
        jcall!(graphics).drawRGB(self.pixels.clone(), 0, w.clone(), px.clone(), py.clone(), w.clone(), h + 24, true);
        if !self.title.is_empty() {
            let mut labelWidth: i32 = 15 + (self.title.chars().count() as i32) * 10;
            if (self.heading.len() as i32) != labelWidth * 24 {
                self.heading = vec![0; (labelWidth * 24) as usize];
                for i in (0..(self.heading.len() as i32)) {
                    { let java_index = (i) as usize; self.heading[java_index] = 0xff000000_u32 as i32 | self.tag; };
                }
            }
            jcall!(graphics).drawRGB(self.heading.clone(), 0, labelWidth.clone(), px - 3, py - 15, labelWidth.clone(), 24, true);
            if (self.nameLayers.len() as i32) != 0 {
                jcall!(self.nameStyle).size = 15;
                jcall!(self.nameStyle).color = 0xffffff;
                jcall!(self.nameStyle).paint(graphics.clone(), self.nameLayers[(0) as usize].clone(), px + 4, py - 12);
            }
        }
        if !jcall!(self.style).paint(graphics.clone(), layer.clone(), px + 24, py + 18) {
            self.fallback(graphics.clone());
        }
    }
    

    pub fn fallback(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) {
        let mut font: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = { let java_arguments = (); crate::javax::microedition::lcdui::Graphics::GraphicsDyn::getFont(jcall!(graphics)) };
        let mut row: i32 = crate::javax::microedition::lcdui::Font::Font::getHeightOnReference((font).clone());
        let mut longest: i32 = crate::javax::microedition::lcdui::Font::Font::stringWidthOnReference((font).clone(), self.title.clone());
        for mut line in (self.lines).clone() {
            longest = { let java_value = ((longest).max(crate::javax::microedition::lcdui::Font::Font::stringWidthOnReference((font).clone(), line.clone()))).clone(); java_value };
        }
        let mut left: i32 = self.x - 32;
        let mut top: i32 = self.y - 24 - self.height;
        let mut previous: i32 = jcall!(graphics).getColor();
        jcall!(graphics).setColor(self.background.clone());
        jcall!(graphics).fillRoundRect(left.clone(), top.clone(), longest + 48, row * (self.lines.len() as i32) + 36, 20, 20);
        for index in (0..25) {
            jcall!(graphics).drawLine(self.x.clone(), self.y - index, self.x + index, self.y - index);
        }
        jcall!(graphics).setColor(0);
        for index in (0..(self.lines.len() as i32)) {
            jcall!(graphics).drawString(self.lines[(index) as usize].clone(), left + 24, top + 18 + index * row, crate::javax::microedition::lcdui::Graphics::Graphics_LEFT.with(Clone::clone) | crate::javax::microedition::lcdui::Graphics::Graphics_TOP.with(Clone::clone));
        }
        if !self.title.is_empty() {
            jcall!(graphics).setColor(self.tag.clone());
            { let java_receiver = graphics.clone(); let java_arguments = (left - 3, top - row / 2, crate::javax::microedition::lcdui::Font::Font::stringWidthOnReference((font).clone(), self.title.clone()) + 16, row + 6, 10, 10,); jcall!(java_receiver).fillRoundRect(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
            jcall!(graphics).setColor(0xffffff);
            jcall!(graphics).drawString(self.title.clone(), left + 4, top - row / 2 + 3, crate::javax::microedition::lcdui::Graphics::Graphics_LEFT.with(Clone::clone) | crate::javax::microedition::lcdui::Graphics::Graphics_TOP.with(Clone::clone));
        }
        jcall!(graphics).setColor(previous.clone());
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            background: 0,
            tag: 0,
            message: String::new(),
            title: String::new(),
            lines: Vec::new(),
            x: 0,
            y: 0,
            width: 0,
            height: 0,
            style: None,
            nameStyle: None,
            nameLayers: Vec::new(),
            pixels: Vec::new(),
            heading: Vec::new(),
        }
    }
}

