// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::HashMap::HashMap;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
pub struct GDBitmapText {
    pub glyphs: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub lineHeight: i32,
    pub wrap: i32,
    pub atlasWidth: i32,
    pub scale: f64,
    pub atlas: Vec<i32>,
    pub pixels: Vec<i32>,
    pub mask: Vec<i32>,
    pub width: i32,
    pub height: i32,
    pub tint: i32,
    pub text: String,
    pub recolor: bool,
    pub outlined: String,
    pub buttonThickness: i32,
    pub buttonColor: i32,
    pub buttonPixels: Vec<i32>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDBitmapText
impl crate::java::lang::JavaCycles::JavaTrace for GDBitmapText {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.glyphs, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.glyphs);
    }
}

pub static GDBitmapText_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDBitmapText>>>> = crate::JavaStatic::new(|| GDBitmapText::new());

impl GDBitmapText {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn buttonOutline(&mut self, mut thickness: i32, mut color: String) {
        if match &(GDBitmapText_EMPTY.with(Clone::clone)) { Some(reference) => crate::java::lang::JavaSelf::java_self_object_address(crate::java::lang::JavaSelf::java_self_address(&*self)) == crate::java::lang::JavaSelf::java_self_object_address(reference.as_ptr() as *const u8 as usize), None => false } {
            return;
        }
        let mut edge: i32 = (if thickness > 0 && !color.is_empty() { GDRichText::GDRichText::rgb(color.clone()) } else { 0 });
        if self.buttonThickness == thickness && self.buttonColor == edge {
            return;
        }
        self.buttonThickness = thickness.clone();
        self.buttonColor = edge.clone();
        self.recolor = true;
    }
    

    pub fn new_struct() -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self) {
        let this: &mut Self = self;
        this.glyphs = HashMap::new();
        this.atlas = vec![0; (0) as usize];
        this.pixels = vec![0; (0) as usize];
        this.mask = vec![0; (0) as usize];
        this.text = String::from("");
        this.recolor = true;
        this.outlined = String::from("");
        this.buttonPixels = vec![0; (0) as usize];
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }
    

    pub fn new_struct6(mut asset: String, mut metrics: String, mut scale: f64, mut wrap: i32, mut tint: i32, mut initial: String) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct6(asset, metrics, scale, wrap, tint, initial);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct6(&mut self, mut asset: String, mut metrics: String, mut scale: f64, mut wrap: i32, mut tint: i32, mut initial: String) {
        let this: &mut Self = self;
        this.glyphs = HashMap::new();
        this.atlas = vec![0; (0) as usize];
        this.pixels = vec![0; (0) as usize];
        this.mask = vec![0; (0) as usize];
        this.text = String::from("");
        this.recolor = true;
        this.outlined = String::from("");
        this.buttonPixels = vec![0; (0) as usize];
        let mut image: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> = GDWorldImage::GDWorldImage::load(asset.clone());
        this.atlasWidth = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }).clone(); java_value };
        this.atlas = { let java_value = (vec![0; (this.atlasWidth * { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }) as usize]).clone(); java_value };
        { let java_receiver = image.clone(); let java_arguments = (this.atlas.clone(), 0, this.atlasWidth.clone(), 0, 0, this.atlasWidth.clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }; java_argument },); jcall!(java_receiver).getRGB(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
        this.scale = scale.clone();
        this.wrap = wrap.clone();
        this.tint = tint.clone();
        let mut fields: Vec<String> = metrics.split(&String::from(",")).map(String::from).collect::<Vec<String>>();
        this.lineHeight = { let java_value = (fields[(0) as usize].clone().parse::<i32>().unwrap()).clone(); java_value };
        {
            let mut i: i32 = 1;
            while i + 7 < (fields.len() as i32) {
            let mut glyph: Vec<i32> = vec![0; (7) as usize];
            for k in (0..7) {
                glyph[(k) as usize] = fields[(i + k + 1) as usize].clone().parse::<i32>().unwrap();
            }
            { let java_receiver = this.glyphs.clone(); let java_arguments = (crate::java_into_object(fields[(i) as usize].clone().parse::<i32>().unwrap()), crate::java_into_object(glyph.clone()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
            i += 8;
            }
        }
        let mut value: String = String::new();
        if !initial.is_empty() {
            for mut code in (initial.split(&String::from(",")).map(String::from).collect::<Vec<String>>()).clone() {
                { let java_builder = &mut value; java_builder.push_str(&format!("{}", char::from_u32((code.clone().parse::<i32>().unwrap()) as u32).unwrap_or('\0'))); };
            }
        }
        { let java_arguments = ((value).clone(),); this.setText(java_arguments.0) };
    }

    pub fn new6(mut asset: String, mut metrics: String, mut scale: f64, mut wrap: i32, mut tint: i32, mut initial: String) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct6(asset, metrics, scale, wrap, tint, initial);
        this
    }
    

    pub fn text(&mut self) -> String {
        return self.text.clone();
    }
    

    pub fn tint(&mut self) -> i32 {
        return self.tint.clone();
    }
    

    pub fn width(&mut self) -> i32 {
        return self.width.clone();
    }
    

    pub fn height(&mut self) -> i32 {
        return self.height.clone();
    }
    

    pub fn setTint(&mut self, mut color: i32) {
        if !match &(GDBitmapText_EMPTY.with(Clone::clone)) { Some(reference) => crate::java::lang::JavaSelf::java_self_object_address(crate::java::lang::JavaSelf::java_self_address(&*self)) == crate::java::lang::JavaSelf::java_self_object_address(reference.as_ptr() as *const u8 as usize), None => false } && self.tint != color {
            self.tint = color.clone();
            self.recolor = true;
        }
    }
    

    pub fn wordWidth(&mut self, mut start: i32) -> i32 {
        let mut length: i32 = 0;
        {
            let mut i: i32 = start.clone();
            while ({ let java_value = i < (self.text.chars().count() as i32); java_value }) && !(self.text.chars().nth((i.clone()) as usize).unwrap()).is_whitespace() {
            let mut glyph: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>({ let java_receiver = self.glyphs.clone(); let java_arguments = (crate::java_into_object(((self.text.chars().nth((i.clone()) as usize).unwrap()) as i32)),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result });
            if !glyph.is_empty() {
                length += glyph[(6) as usize].clone();
            }
            i += 1;
            }
        }
        return length.clone();
    }
    

    pub fn colorGlyphs(&mut self, mut symbols: String, mut rgb: i32) {
        self.outlined = (if (rgb & 0xffffff) == 0xffffff { symbols.clone() } else { String::from("") });
        for i in (0..(symbols.chars().count() as i32)) {
            let mut glyph: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>({ let java_receiver = self.glyphs.clone(); let java_arguments = (crate::java_into_object(((symbols.chars().nth((i.clone()) as usize).unwrap()) as i32)),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result });
            if glyph.is_empty() {
                continue;
            }
            for y in (0..glyph[(3) as usize]) {
                let mut start: i32 = (glyph[(1) as usize] + y) * self.atlasWidth + glyph[(0) as usize];
                for x in (0..glyph[(2) as usize]) {
                    { let java_index = (start + x) as usize; self.atlas[java_index] = (self.atlas[(start + x) as usize] & 0xff000000_u32 as i32) | (rgb & 0xffffff); };
                }
            }
        }
    }
    

    pub fn setText(&mut self, mut value: String) {
        if match &(GDBitmapText_EMPTY.with(Clone::clone)) { Some(reference) => crate::java::lang::JavaSelf::java_self_object_address(crate::java::lang::JavaSelf::java_self_address(&*self)) == crate::java::lang::JavaSelf::java_self_object_address(reference.as_ptr() as *const u8 as usize), None => false } || (self.text == value.clone()) {
            return;
        }
        self.text = value.clone();
        let mut maxWidth: i32 = 0;
        for pass in (0..2) {
            let mut x: i32 = 0;
            let mut y: i32 = 0;
            for i in (0..(value.chars().count() as i32)) {
                let mut letter: char = value.chars().nth((i.clone()) as usize).unwrap();
                if letter == '\n' {
                    x = 0;
                    y += self.lineHeight.clone();
                    continue;
                }
                let mut glyph: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>(jcall!(self.glyphs).get(crate::java_into_object(((letter) as i32))));
                if glyph.is_empty() {
                    continue;
                }
                if ({ let java_value = self.wrap > 0 && x > 0 && i > 0 && (value.chars().nth((i - 1) as usize).unwrap()).is_whitespace(); java_value }) && (((x + self.wordWidth(i.clone()))) as f64) * self.scale > ((self.wrap) as f64) {
                    x = 0;
                    y += self.lineHeight.clone();
                }
                if pass == 1 {
                    if self.outlined.find(letter.clone()).map(|index| index as i32).unwrap_or(-1) >= 0 {
                        self.outline(glyph.clone(), x + glyph[(4) as usize], y + glyph[(5) as usize]);
                    }
                    self.drawGlyph(glyph.clone(), x + glyph[(4) as usize], y + glyph[(5) as usize]);
                }
                maxWidth = { let java_value = (((maxWidth) as i32).max((x + glyph[(4) as usize] + glyph[(2) as usize]) as i32)).clone(); java_value };
                x += glyph[(6) as usize].clone();
            }
            if pass == 0 {
                self.width = { let java_value = (((1) as i32).max((((((((maxWidth) as f64) * self.scale) as f64).ceil()) as i32)) as i32)).clone(); java_value };
                self.height = { let java_value = (((1) as i32).max(((((((((y + self.lineHeight)) as f64) * self.scale) as f64).ceil()) as i32)) as i32)).clone(); java_value };
                self.mask = vec![0; (self.width * self.height) as usize];
                self.pixels = { let java_value = (vec![0; ((self.mask.len() as i32)) as usize]).clone(); java_value };
            }
        }
        self.recolor = true;
    }
    

    pub fn drawGlyph(&mut self, mut glyph: Vec<i32>, mut dx: i32, mut dy: i32) {
        let mut left: i32 = ((((((dx) as f64) * self.scale) as f64).round() as i64) as i32);
        let mut top: i32 = ((((((dy) as f64) * self.scale) as f64).round() as i64) as i32);
        {
            let mut y: i32 = 0;
            while ((y) as f64) < ((glyph[(3) as usize]) as f64) * self.scale && top + y < self.height {
                'java_next_N68913: {
            if top + y < 0 {
                break 'java_next_N68913;
            }
            {
                let mut x: i32 = 0;
                while ((x) as f64) < ((glyph[(2) as usize]) as f64) * self.scale && left + x < self.width {
                    'java_next_N68944: {
                if left + x < 0 {
                    break 'java_next_N68944;
                }
                let mut pixel: i32 = self.atlas[((glyph[(1) as usize] + (((((y) as f64) / self.scale)) as i32)) * self.atlasWidth + glyph[(0) as usize] + (((((x) as f64) / self.scale)) as i32)) as usize].clone();
                if (((((pixel) as u32) >> (24)) as i32)) != 0 {
                    { let java_index = ((top + y) * self.width + left + x) as usize; self.mask[java_index] = pixel.clone(); };
                }
                    }
                x += 1;
                }
            }
                }
            y += 1;
            }
        }
    }
    

    pub fn outline(&mut self, mut glyph: Vec<i32>, mut dx: i32, mut dy: i32) {
        let mut left: i32 = (((((dx) as f64) * self.scale)) as i32);
        let mut top: i32 = (((((dy) as f64) * self.scale)) as i32);
        for y in (0..((glyph[(3) as usize]) as f64) * self.scale) {
            for x in (0..((glyph[(2) as usize]) as f64) * self.scale) {
                let mut pixel: i32 = self.atlas[((glyph[(1) as usize] + (((((y) as f64) / self.scale)) as i32)) * self.atlasWidth + glyph[(0) as usize] + (((((x) as f64) / self.scale)) as i32)) as usize].clone();
                if (((((pixel) as u32) >> (24)) as i32)) < 128 {
                    continue;
                }
                for row in (((0) as i32).max((top + y - 1) as i32)..=((self.height - 1) as i32).min((top + y + 1) as i32)) {
                    for col in (((0) as i32).max((left + x - 1) as i32)..=((self.width - 1) as i32).min((left + x + 1) as i32)) {
                        let mut index: i32 = row * self.width + col;
                        if self.mask[(index) as usize] == 0 {
                            { let java_index = (index) as usize; self.mask[java_index] = 0xff202020_u32 as i32; };
                        }
                    }
                }
            }
        }
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
        if (self.pixels.len() as i32) == 0 {
            return;
        }
        if self.recolor {
            if self.buttonThickness > 0 && (self.buttonPixels.len() as i32) != (self.mask.len() as i32) {
                self.buttonPixels = { let java_value = (vec![0; ((self.mask.len() as i32)) as usize]).clone(); java_value };
            }
            for i in (0..(self.mask.len() as i32)) {
                let mut pixel: i32 = self.mask[(i) as usize].clone();
                if self.buttonThickness > 0 {
                    { let java_index = (i) as usize; self.buttonPixels[java_index] = (pixel & 0xff000000_u32 as i32) | (self.buttonColor & 0xffffff); };
                }
                let mut red: i32 = ((((((pixel) as u32) >> (16)) as i32)) & 255) * ((((((self.tint) as u32) >> (16)) as i32)) & 255) / 255;
                let mut green: i32 = ((((((pixel) as u32) >> (8)) as i32)) & 255) * ((((((self.tint) as u32) >> (8)) as i32)) & 255) / 255;
                let mut blue: i32 = (pixel & 255) * (self.tint & 255) / 255;
                { let java_index = (i) as usize; self.pixels[java_index] = (pixel & 0xff000000_u32 as i32) | (red << 16) | (green << 8) | blue; };
            }
            self.recolor = false;
        }
        if self.buttonThickness > 0 {
            for step in (0..16) {
                let mut dx: i32 = ((((((self.buttonThickness) as f64) * ((((step) as f64) * std::f64::consts::PI / 8.0) as f64).cos()) as f64).round() as i64) as i32);
                let mut dy: i32 = ((((((self.buttonThickness) as f64) * ((((step) as f64) * std::f64::consts::PI / 8.0) as f64).sin()) as f64).round() as i64) as i32);
                jcall!(graphics).drawRGB(self.buttonPixels.clone(), 0, self.width.clone(), x + dx, y + dy, self.width.clone(), self.height.clone(), true);
            }
        }
        jcall!(graphics).drawRGB(self.pixels.clone(), 0, self.width.clone(), x.clone(), y.clone(), self.width.clone(), self.height.clone(), true);
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDBitmapText ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            glyphs: None,
            lineHeight: 0,
            wrap: 0,
            atlasWidth: 0,
            scale: 0.0,
            atlas: Vec::new(),
            pixels: Vec::new(),
            mask: Vec::new(),
            width: 0,
            height: 0,
            tint: 0,
            text: String::new(),
            recolor: false,
            outlined: String::new(),
            buttonThickness: 0,
            buttonColor: 0,
            buttonPixels: Vec::new(),
        }
    }
}

