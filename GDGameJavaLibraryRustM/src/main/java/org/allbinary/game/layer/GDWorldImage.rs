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

// Unscaled single-frame scene images, projected around the sprite center. 
pub struct GDWorldImage {
    pub source: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>,
    pub width: i32,
    pub height: i32,
    pub original: Vec<i32>,
    pub suppliedFrame: bool,
    pub rotated: Vec<i32>,
    pub lastWidth: i32,
    pub lastHeight: i32,
    pub lastAngle: i32,
    pub panelPixels: Vec<i32>,
    pub panelWidth: i32,
    pub panelHeight: i32,
    pub panelBorders: Vec<i32>,
    pub tiledPanel: bool,
    pub lastAlpha: i32,
    pub translucent: Vec<Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>>,
    pub repeated: Vec<Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>>,
    pub lastTint: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDWorldImage
impl crate::java::lang::JavaCycles::JavaTrace for GDWorldImage {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.source, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.translucent, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.repeated, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.source);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.translucent);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.repeated);
    }
}

pub static mut GDWorldImage_loader: std::cell::LazyCell<Option<Rc<RefCell<Source>>>> = std::cell::LazyCell::new(|| Source::new());

impl GDWorldImage {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    // synchronized
    pub fn setFrame(&mut self, mut pixels: Vec<i32>) {
        if (pixels.len() as i32) != self.width * self.height {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Incorrect frame dimensions"))));
        }
        if (self.original.len() as i32) != (pixels.len() as i32) {
            self.original = { let java_value = (vec![0; ((pixels.len() as i32)) as usize]).clone(); java_value };
        }
        
                { let java_copy_source = pixels[(0) as usize..(0 + (pixels.len() as i32)) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); self.original[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
        self.suppliedFrame = true;
        self.lastAngle = -1;
    }
    

    pub fn install(mut loader: Option<Rc<RefCell<Source>>>) {
        unsafe { *GDWorldImage_loader = loader.clone() };
    }
    

    // throws Exception
    pub fn load(mut resource: String) -> Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> {
        return jcall!(unsafe { GDWorldImage_loader.clone() }).load(resource.clone());
    }
    

    pub fn new_struct1(mut resource: String) -> Self {
        let mut this = Self {
            source: None,
            width: 0,
            height: 0,
            original: Vec::new(),
            suppliedFrame: false,
            rotated: Vec::new(),
            lastWidth: 0,
            lastHeight: 0,
            lastAngle: 0,
            panelPixels: Vec::new(),
            panelWidth: 0,
            panelHeight: 0,
            panelBorders: Vec::new(),
            tiledPanel: false,
            lastAlpha: 0,
            translucent: Vec::new(),
            repeated: Vec::new(),
            lastTint: 0,
        };
        this.original = vec![0; (0) as usize];
        this.rotated = vec![0; (0) as usize];
        this.lastAngle = -1;
        this.panelPixels = vec![0; (0) as usize];
        this.panelBorders = vec![0; (0) as usize];
        this.lastAlpha = 255;
        this.translucent = vec![None; (0) as usize];
        this.repeated = vec![None; (0) as usize];
        this.lastTint = 0xffffffff_u32 as i32;
        this.source = { let java_value = (GDWorldImage::load(resource.clone())).clone(); java_value };
        this.width = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(this.source)) }).clone(); java_value };
        this.height = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(this.source)) }).clone(); java_value };
        this
    }

    pub fn new1(mut resource: String) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct1(resource))))
    }
    

    pub fn getSource(&mut self) -> Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> {
        return self.source.clone();
    }
    

    pub fn new_struct1_Image(mut image: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>) -> Self {
        let mut this = Self {
            source: None,
            width: 0,
            height: 0,
            original: Vec::new(),
            suppliedFrame: false,
            rotated: Vec::new(),
            lastWidth: 0,
            lastHeight: 0,
            lastAngle: 0,
            panelPixels: Vec::new(),
            panelWidth: 0,
            panelHeight: 0,
            panelBorders: Vec::new(),
            tiledPanel: false,
            lastAlpha: 0,
            translucent: Vec::new(),
            repeated: Vec::new(),
            lastTint: 0,
        };
        this.original = vec![0; (0) as usize];
        this.rotated = vec![0; (0) as usize];
        this.lastAngle = -1;
        this.panelPixels = vec![0; (0) as usize];
        this.panelBorders = vec![0; (0) as usize];
        this.lastAlpha = 255;
        this.translucent = vec![None; (0) as usize];
        this.repeated = vec![None; (0) as usize];
        this.lastTint = 0xffffffff_u32 as i32;
        this.source = image.clone();
        this.width = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }).clone(); java_value };
        this.height = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }).clone(); java_value };
        this
    }

    pub fn new1_Image(mut image: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct1_Image(image))))
    }
    

    pub fn filter(&mut self, mut r#type: String, mut amount: i32, mut color: i32) -> Option<Rc<RefCell<GDWorldImage>>> {
        let mut pixels: Vec<i32> = vec![0; (self.width * self.height) as usize];
        let mut result: Vec<i32> = vec![0; ((pixels.len() as i32)) as usize];
        jcall!(self.source).getRGB(pixels.clone(), 0, self.width.clone(), 0, 0, self.width.clone(), self.height.clone());
        let mut size: i32 = (1).max((amount).min((self.width).max(self.height)));
        let mut pixelate: bool = (r#type == String::from("Pixelate"));
        for y in (0..self.height) {
            for x in (0..self.width) {
                let mut index: i32 = y * self.width + x;
                if pixelate {
                    let mut sx: i32 = (self.width - 1).min(x / size * size + size / 2);
                    let mut sy: i32 = (self.height - 1).min(y / size * size + size / 2);
                    result[(index) as usize] = { let java_value = (pixels[(sy * self.width + sx) as usize]).clone(); java_value }.clone();
                } else {
                    result[(index) as usize] = { let java_value = (pixels[(index) as usize]).clone(); java_value }.clone();
                    if (((((pixels[(index) as usize]) as u32) >> (24)) as i32)) > 0 {
                        continue;
                    }
                    for row in ((0).max(y - size)..=(self.height - 1).min(y + size)) {
                        for col in ((0).max(x - size)..=(self.width - 1).min(x + size)) {
                            if (col - x) * (col - x) + (row - y) * (row - y) <= size * size && (((((pixels[(row * self.width + col) as usize]) as u32) >> (24)) as i32)) > 0 {
                                result[(index) as usize] = color.clone();
                                break;
                            }
                        }
                        if result[(index) as usize] == color {
                            break;
                        }
                    }
                }
            }
        }
        return GDWorldImage::new1_Image({ let java_argument = Image::createRGBImage(result.clone(), self.width.clone(), self.height.clone(), true); java_argument });
    }
    

    pub fn panelCoordinate(mut position: i32, mut span: i32, mut sourceSpan: i32, mut start: i32, mut end: i32, mut tiled: bool) -> i32 {
        let mut first: i32 = (0).max((start).min((sourceSpan).min(span)));
        let mut last: i32 = (0).max((end).min((sourceSpan).min(span) - first));
        if position < first {
            return position.clone();
        }
        if position >= span - last {
            return sourceSpan - (span - position);
        }
        let mut center: i32 = sourceSpan - first - last;
        if center <= 0 {
            return (first).min(sourceSpan - 1);
        }
        return first + ((if tiled { (position - first) % center } else { (position - first) * center / (span - first - last) }));
    }
    

    pub fn panel(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut w: i32, mut h: i32, mut borders: Vec<i32>, mut tiled: bool) {
        if w <= 0 || h <= 0 || ((w) as i64) * ((h) as i64) > 4194304_i64 {
            return;
        }
        if self.panelWidth != w || self.panelHeight != h || !crate::java::lang::Object::java_array_same(&self.panelBorders, &borders) || self.tiledPanel != tiled {
            if (self.original.len() as i32) == 0 {
                self.original = vec![0; (self.width * self.height) as usize];
                jcall!(self.source).getRGB(self.original.clone(), 0, self.width.clone(), 0, 0, self.width.clone(), self.height.clone());
            }
            if (self.panelPixels.len() as i32) != w * h {
                self.panelPixels = vec![0; (w * h) as usize];
            }
            for row in (0..h) {
                let mut sy: i32 = GDWorldImage::panelCoordinate(row.clone(), h.clone(), self.height.clone(), borders[(1) as usize].clone(), borders[(3) as usize].clone(), tiled.clone());
                for col in (0..w) {
                    let mut sx: i32 = GDWorldImage::panelCoordinate(col.clone(), w.clone(), self.width.clone(), borders[(0) as usize].clone(), borders[(2) as usize].clone(), tiled.clone());
                    { let java_index = (row * w + col) as usize; self.panelPixels[java_index] = { let java_value = (self.original[(sy * self.width + sx) as usize]).clone(); java_value }.clone(); };
                }
            }
            self.panelWidth = w.clone();
            self.panelHeight = h.clone();
            self.panelBorders = borders.clone();
            self.tiledPanel = tiled.clone();
        }
        jcall!(graphics).drawRGB(self.panelPixels.clone(), 0, w.clone(), x.clone(), y.clone(), w.clone(), h.clone(), true);
    }
    

    pub fn tileImage(&mut self, mut opacity: i32) -> Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> {
        if opacity >= 255 {
            return self.source.clone();
        }
        if self.lastAlpha != opacity {
            let mut tinted: Vec<i32> = vec![0; (self.width * self.height) as usize];
            jcall!(self.source).getRGB(tinted.clone(), 0, self.width.clone(), 0, 0, self.width.clone(), self.height.clone());
            for i in (0..(tinted.len() as i32)) {
                let mut alpha: i32 = (((((tinted[(i) as usize]) as u32) >> (24)) as i32)) * opacity / 255;
                tinted[(i) as usize] = (tinted[(i) as usize] & 0xffffff) | (alpha << 24);
            }
            self.translucent = { let java_value = (vec![Image::createRGBImage(tinted.clone(), self.width.clone(), self.height.clone(), true)]).clone(); java_value };
            self.lastAlpha = opacity.clone();
        }
        return self.translucent[(0) as usize].clone();
    }
    

    pub fn repeatedTile(&mut self) -> Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> {
        if (self.repeated.len() as i32) == 0 {
            let mut width: i32 = 256 / self.width * self.width;
            let mut height: i32 = 256 / self.height * self.height;
            let mut sourcePixels: Vec<i32> = vec![0; (self.width * self.height) as usize];
            jcall!(self.source).getRGB(sourcePixels.clone(), 0, self.width.clone(), 0, 0, self.width.clone(), self.height.clone());
            let mut pixels: Vec<i32> = vec![0; (width * height) as usize];
            for y in (0..height) {
                for x in (0..width).step_by((self.width) as usize) {
                    
                { let java_copy_source = sourcePixels[((y % self.height) * self.width) as usize..((y % self.height) * self.width + self.width) as usize].to_vec(); let java_copy_start = (y * width + x) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); pixels[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
                }
            }
            self.repeated = { let java_value = (vec![Image::createRGBImage(pixels.clone(), width.clone(), height.clone(), true)]).clone(); java_value };
        }
        return self.repeated[(0) as usize].clone();
    }
    

    pub fn tile(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut w: i32, mut h: i32, mut offsetX: i32, mut offsetY: i32, mut opacity: i32) {
        if opacity <= 0 {
            return;
        }
        let mut repeat: bool = !self.suppliedFrame && opacity >= 255 && self.width > 0 && self.height > 0 && self.width <= 128 && self.height <= 128 && ((w) as i64) * ((h) as i64) > 256_i64 * 256_i64;
        let mut tile: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> = (if self.suppliedFrame { self.source.clone().map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>) } else { ((if repeat { self.repeatedTile() } else { self.tileImage(opacity.clone()) })).map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>) });
        let mut tileWidth: i32 = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(tile)) };
        let mut tileHeight: i32 = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(tile)) };
        let mut left: i32 = (x).max(jcall!(graphics).getClipX());
        let mut top: i32 = (y).max(jcall!(graphics).getClipY());
        let mut right: i32 = (x + w).min(({ let java_value = jcall!(graphics).getClipX(); java_value }) + jcall!(graphics).getClipWidth());
        let mut bottom: i32 = (y + h).min(({ let java_value = jcall!(graphics).getClipY(); java_value }) + jcall!(graphics).getClipHeight());
        {
            let mut row: i32 = top.clone();
            while row < bottom {
            let mut sy: i32 = { let x = (row - y + offsetY) as i32; let y = (tileHeight) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; (if adjust { r + y } else { r }) };
            let mut rows: i32 = (tileHeight - sy).min(bottom - row);
            {
                let mut col: i32 = left.clone();
                while col < right {
                let mut sx: i32 = { let x = (col - x + offsetX) as i32; let y = (tileWidth) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; (if adjust { r + y } else { r }) };
                let mut columns: i32 = (tileWidth - sx).min(right - col);
                if self.suppliedFrame {
                    jcall!(graphics).drawRGB(self.original.clone(), sy * tileWidth + sx, tileWidth.clone(), col.clone(), row.clone(), columns.clone(), rows.clone(), true);
                } else {
                    jcall!(graphics).drawRegion(tile.clone(), sx.clone(), sy.clone(), columns.clone(), rows.clone(), 0, col.clone(), row.clone(), crate::javax::microedition::lcdui::Graphics::Graphics_LEFT.with(Clone::clone) | crate::javax::microedition::lcdui::Graphics::Graphics_TOP.with(Clone::clone));
                }
                col += columns.clone();
                }
            }
            row += rows.clone();
            }
        }
    }
    

    pub fn region(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut maskX: i32, mut maskY: i32, mut maskWidth: i32, mut maskHeight: i32) {
        let mut left: i32 = (x).max(maskX);
        let mut top: i32 = (y).max(maskY);
        let mut right: i32 = (x + self.width).min(maskX + maskWidth);
        let mut bottom: i32 = (y + self.height).min(maskY + maskHeight);
        if left < right && top < bottom {
            jcall!(graphics).drawRegion(self.source.clone(), left - x, top - y, right - left, bottom - top, 0, left.clone(), top.clone(), crate::javax::microedition::lcdui::Graphics::Graphics_LEFT.with(Clone::clone) | crate::javax::microedition::lcdui::Graphics::Graphics_TOP.with(Clone::clone));
        }
    }
    

    pub fn tint(mut pixel: i32, mut tint: i32) -> i32 {
        if tint == 0xffffffff_u32 as i32 {
            return pixel.clone();
        }
        let mut alpha: i32 = (((((pixel) as u32) >> (24)) as i32)) * (((((tint) as u32) >> (24)) as i32)) / 255;
        let mut red: i32 = (pixel >> 16 & 255) * (tint >> 16 & 255) / 255;
        let mut green: i32 = (pixel >> 8 & 255) * (tint >> 8 & 255) / 255;
        let mut blue: i32 = (pixel & 255) * (tint & 255) / 255;
        return alpha << 24 | red << 16 | green << 8 | blue;
    }
    

    pub fn draw(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut angle: i32, mut w: i32, mut h: i32) {
        self.draw7(graphics.clone(), x.clone(), y.clone(), angle.clone(), w.clone(), h.clone(), 0xffffffff_u32 as i32);
    }
    

    // Java overloaded method: Rust needs a different name
    // synchronized
    pub fn draw7(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut angle: i32, mut w: i32, mut h: i32, mut tint: i32) {
        if w <= 0 || h <= 0 {
            return;
        }
        let mut heading: i32 = { let x = (angle) as i32; let y = (360) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; (if adjust { r + y } else { r }) };
        if self.suppliedFrame && heading == 0 && w == self.width && h == self.height && tint == 0xffffffff_u32 as i32 {
            jcall!(graphics).drawRGB(self.original.clone(), 0, w.clone(), x.clone(), y.clone(), w.clone(), h.clone(), true);
            return;
        }
        if !self.suppliedFrame && ((tint == 0xffffffff_u32 as i32 && heading == 0 && w == self.width && h == self.height) || ((w) as i64) * ((h) as i64) > 1048576_i64) {
            let mut left: i32 = (x).max(jcall!(graphics).getClipX());
            let mut top: i32 = (y).max(jcall!(graphics).getClipY());
            let mut right: i32 = (x + self.width).min(({ let java_value = jcall!(graphics).getClipX(); java_value }) + jcall!(graphics).getClipWidth());
            let mut bottom: i32 = (y + self.height).min(({ let java_value = jcall!(graphics).getClipY(); java_value }) + jcall!(graphics).getClipHeight());
            if left < right && top < bottom {
                jcall!(graphics).drawRegion(self.source.clone(), left - x, top - y, right - left, bottom - top, 0, left.clone(), top.clone(), crate::javax::microedition::lcdui::Graphics::Graphics_LEFT.with(Clone::clone) | crate::javax::microedition::lcdui::Graphics::Graphics_TOP.with(Clone::clone));
            }
            return;
        }
        let mut columns: i32 = (if heading == 0 { w.clone() } else { ((((((w) as f64).hypot((h) as f64)) as f64).ceil()) as i32) });
        let mut rows: i32 = (if heading == 0 { h.clone() } else { columns.clone() });
        let mut drawX: i32 = x + (w - columns) / 2;
        let mut drawY: i32 = y + (h - rows) / 2;
        if ({ let java_value = ({ let java_value = ({ let java_value = drawX + columns <= jcall!(graphics).getClipX(); java_value }) || drawY + rows <= jcall!(graphics).getClipY(); java_value }) || drawX >= ({ let java_value = jcall!(graphics).getClipX(); java_value }) + jcall!(graphics).getClipWidth(); java_value }) || drawY >= ({ let java_value = jcall!(graphics).getClipY(); java_value }) + jcall!(graphics).getClipHeight() {
            return;
        }
        if (self.original.len() as i32) == 0 {
            self.original = vec![0; (self.width * self.height) as usize];
            jcall!(self.source).getRGB(self.original.clone(), 0, self.width.clone(), 0, 0, self.width.clone(), self.height.clone());
        }
        if (self.rotated.len() as i32) != columns * rows {
            self.rotated = vec![0; (columns * rows) as usize];
        }
        if self.lastAngle != heading || self.lastWidth != w || self.lastHeight != h || self.lastTint != tint {
            let mut cos: f64 = ((((heading.clone()) as f64).to_radians()) as f64).cos();
            let mut sin: f64 = ((((heading.clone()) as f64).to_radians()) as f64).sin();
            for row in (0..rows) {
                let mut dy: f64 = ((row) as f64) + 0.5 - ((rows) as f64) * 0.5;
                for col in (0..columns) {
                    let mut dx: f64 = ((col) as f64) + 0.5 - ((columns) as f64) * 0.5;
                    let mut sx: i32 = ((((((self.width) as f64) * 0.5 + (cos * dx + sin * dy) * ((self.width) as f64) / ((w) as f64)) as f64).floor()) as i32);
                    let mut sy: i32 = ((((((self.height) as f64) * 0.5 + (-sin * dx + cos * dy) * ((self.height) as f64) / ((h) as f64)) as f64).floor()) as i32);
                    { let java_index = (row * columns + col) as usize; self.rotated[java_index] = (if sx < 0 || sy < 0 || sx >= self.width || sy >= self.height { 0 } else { GDWorldImage::tint(self.original[(sy * self.width + sx) as usize].clone(), tint.clone()) }); };
                }
            }
            self.lastWidth = w.clone();
            self.lastHeight = h.clone();
            self.lastAngle = heading.clone();
            self.lastTint = tint.clone();
        }
        jcall!(graphics).drawRGB(self.rotated.clone(), 0, columns.clone(), drawX.clone(), drawY.clone(), columns.clone(), rows.clone(), true);
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            source: None,
            width: 0,
            height: 0,
            original: Vec::new(),
            suppliedFrame: false,
            rotated: Vec::new(),
            lastWidth: 0,
            lastHeight: 0,
            lastAngle: 0,
            panelPixels: Vec::new(),
            panelWidth: 0,
            panelHeight: 0,
            panelBorders: Vec::new(),
            tiledPanel: false,
            lastAlpha: 0,
            translucent: Vec::new(),
            repeated: Vec::new(),
            lastTint: 0,
        }
    }
}

pub struct Source {
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Source
impl crate::java::lang::JavaCycles::JavaTrace for Source {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Source {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
        

        // throws Exception
        pub fn load(&mut self, mut resource: String) -> Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> {
            return Image::createImage(format!("{}{}", String::from("/"), resource));
        }
}

