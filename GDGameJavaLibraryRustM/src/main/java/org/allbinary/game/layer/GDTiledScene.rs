// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::HashMap::HashMap;
use crate::java::util::Arrays::Arrays;
use crate::javax::microedition::lcdui::Image::Image;
use crate::java::lang::Exception::*;
use super::GDWorldImage::GDWorldImage;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Projects the imported Tiled layers and per-cell animation sequences. 
pub struct GDTiledScene {
    pub maps: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub atlas: Vec<i32>,
    pub frame: Vec<i32>,
    pub stride: i32,
    pub width: i32,
    pub height: i32,
    pub fps: f64,
    pub elapsed: f64,
    pub lastIndex: i32,
    pub lastMode: String,
    pub lastFile: String,
    pub lastFrame: i32,
    pub tick: i32,
    pub file: String,
    pub mode: String,
    pub index: i32,
    pub speed: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDTiledScene
impl crate::java::lang::JavaCycles::JavaTrace for GDTiledScene {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.maps, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.maps);
    }
}

pub static GDTiledScene_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDTiledScene>>>> = crate::JavaStatic::new(|| GDTiledScene::new());

impl GDTiledScene {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct() -> Self {
        let mut this = Self {
            maps: None,
            atlas: Vec::new(),
            frame: Vec::new(),
            stride: 0,
            width: 0,
            height: 0,
            fps: 0.0,
            elapsed: 0.0,
            lastIndex: 0,
            lastMode: String::new(),
            lastFile: String::new(),
            lastFrame: 0,
            tick: 0,
            file: String::new(),
            mode: String::new(),
            index: 0,
            speed: 0.0,
        };
        this.maps = HashMap::new();
        this.atlas = vec![0; (0) as usize];
        this.frame = vec![0; (0) as usize];
        this.lastIndex = -1;
        this.lastMode = String::from("");
        this.lastFile = String::from("");
        this.lastFrame = -1;
        this.file = String::from("");
        this.mode = String::from("");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn new_struct5(mut file: String, mut mode: String, mut index: i32, mut fps: f64, mut speed: f64) -> Self {
        let mut this = Self {
            maps: None,
            atlas: Vec::new(),
            frame: Vec::new(),
            stride: 0,
            width: 0,
            height: 0,
            fps: 0.0,
            elapsed: 0.0,
            lastIndex: 0,
            lastMode: String::new(),
            lastFile: String::new(),
            lastFrame: 0,
            tick: 0,
            file: String::new(),
            mode: String::new(),
            index: 0,
            speed: 0.0,
        };
        this.maps = HashMap::new();
        this.atlas = vec![0; (0) as usize];
        this.frame = vec![0; (0) as usize];
        this.lastIndex = -1;
        this.lastMode = String::from("");
        this.lastFile = String::from("");
        this.lastFrame = -1;
        this.file = String::from("");
        this.mode = String::from("");
        this.file = file.clone();
        this.mode = mode.clone();
        this.index = index.clone();
        this.fps = fps.clone();
        this.speed = speed.clone();
        this
    }

    pub fn new5(mut file: String, mut mode: String, mut index: i32, mut fps: f64, mut speed: f64) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct5(file, mode, index, fps, speed))))
    }
    

    // throws Exception
    pub fn add(&mut self, mut file: String, mut texture: String, mut w: i32, mut h: i32, mut tileSize: i32, mut animated: bool, mut layers: Vec<String>) {
        if (self.atlas.len() as i32) == 0 {
            let mut source: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> = GDWorldImage::load(texture.clone());
            self.stride = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(source)) }).clone(); java_value };
            self.atlas = { let java_value = (vec![0; (self.stride * { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(source)) }) as usize]).clone(); java_value };
            { let java_receiver = source.clone(); let java_arguments = (self.atlas.clone(), 0, self.stride.clone(), 0, 0, self.stride.clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(source)) }; java_argument },); jcall!(java_receiver).getRGB(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
            self.width = w.clone();
            self.height = h.clone();
            self.frame = vec![0; (w * h) as usize];
        }
        if self.width != w || self.height != h {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Inconsistent map size "), file))));
        }
        jcall!(self.maps).put(crate::java_into_object(file.clone()), crate::java::lang::JavaSelf::java_box_reference(MapData::new(tileSize.clone(), animated.clone(), layers.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDTiledScene::MapDataDyn>>)));
    }
    

    pub fn update(&mut self, mut image: Option<Rc<RefCell<GDWorldImage>>>, mut milliseconds: i64) {
        let mut map: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDTiledScene::MapDataDyn>>> = { let java_object = (jcall!(self.maps).get(crate::java_into_object(self.file.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDTiledScene::MapDataDyn>>>>().cloned().expect("ClassCastException")) };
        if crate::java::lang::JavaSelf::java_is_null(&(map)) {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Unknown Tiled map "), self.file))));
        }
        if ({ let java_field = jcall!(map).as_MapData_mut().animated.clone(); java_field }) && self.speed > 0.0 && self.fps > 0.0 {
            self.elapsed += ((milliseconds) as f64) * 0.001 * self.fps * self.speed;
            let mut frames: i32 = ((self.elapsed) as i32);
            self.tick += frames.clone();
            self.elapsed -= ((frames) as f64).clone();
        }
        if ({ let java_value = self.tick == self.lastFrame && self.index == self.lastIndex && (self.mode == self.lastMode.clone()); java_value }) && (self.file == self.lastFile.clone()) {
            return;
        }
        Arrays::fill(self.frame.clone(), 0);
        for i in (0..{ let java_bound = (({ let java_field = jcall!(map).as_MapData_mut().layers.clone(); java_field }).len() as i32); java_bound }) {
            let mut layer: Vec<i32> = jcall!(map).as_MapData_mut().layers[(i) as usize].clone();
            if (if (String::from("index") == self.mode.clone()) { i != self.index } else { (String::from("visible") == self.mode.clone()) && layer[(0) as usize] == 0 }) {
                continue;
            }
            let mut size: i32 = ({ let java_field = jcall!(map).as_MapData_mut().tileSize.clone(); java_field }).clone();
            let mut offset: i32 = 1;
            while offset < (layer.len() as i32) {
                let mut x: i32 = layer[({ let value = offset; offset += 1; value }) as usize].clone();
                let mut y: i32 = layer[({ let value = offset; offset += 1; value }) as usize].clone();
                let mut flags: i32 = layer[({ let value = offset; offset += 1; value }) as usize].clone();
                let mut count: i32 = layer[({ let value = offset; offset += 1; value }) as usize].clone();
                let mut sample: i32 = offset + ({ let x = (self.tick) as i32; let y = (count) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; (if adjust { r + y } else { r }) }) * 2;
                let mut u: i32 = layer[(sample) as usize].clone();
                let mut v: i32 = layer[(sample + 1) as usize].clone();
                offset += count * 2;
                for dy in (0..size) {
                    if y + dy < 0 || y + dy >= self.height {
                        continue;
                    }
                    let mut iy: i32 = (if (flags & 2) == 0 { dy.clone() } else { size - 1 - dy });
                    for dx in (0..size) {
                        if x + dx < 0 || x + dx >= self.width {
                            continue;
                        }
                        let mut ix: i32 = (if (flags & 4) == 0 { dx.clone() } else { size - 1 - dx });
                        let mut pixel: i32 = (if (flags & 1) == 0 { self.atlas[((v + iy) * self.stride + u + ix) as usize].clone() } else { self.atlas[((v + ix) * self.stride + u + iy) as usize].clone() });
                        if ((((pixel) as u32) >> (24)) as i32) != 0 {
                            { let java_index = ((y + dy) * self.width + x + dx) as usize; self.frame[java_index] = pixel.clone(); };
                        }
                    }
                }
            }
        }
        self.lastFrame = self.tick.clone();
        self.lastIndex = self.index.clone();
        self.lastMode = self.mode.clone();
        self.lastFile = self.file.clone();
        jcall!(image).setFrame(self.frame.clone());
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            maps: None,
            atlas: Vec::new(),
            frame: Vec::new(),
            stride: 0,
            width: 0,
            height: 0,
            fps: 0.0,
            elapsed: 0.0,
            lastIndex: 0,
            lastMode: String::new(),
            lastFile: String::new(),
            lastFrame: 0,
            tick: 0,
            file: String::new(),
            mode: String::new(),
            index: 0,
            speed: 0.0,
        }
    }
}

pub struct MapData {
    pub layers: Vec<Vec<i32>>,
    pub animated: bool,
    pub tileSize: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of MapData
impl crate::java::lang::JavaCycles::JavaTrace for MapData {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl MapData {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut tileSize: i32, mut animated: bool, mut layers: Vec<String>) -> Self {
            let mut this = Self {
            layers: Vec::new(),
            animated: false,
            tileSize: 0,
            };
            this.tileSize = tileSize.clone();
            this.animated = animated.clone();
            this.layers = { let java_value = (vec![Vec::new(); ((layers.len() as i32)) as usize]).clone(); java_value };
            for i in (0..(layers.len() as i32)) {
                let mut tokens: Vec<String> = layers[(i) as usize].split(&String::from(",")).map(String::from).collect::<Vec<String>>();
                { let java_index = (i) as usize; this.layers[java_index] = vec![0; ((tokens.len() as i32)) as usize]; };
                for k in (0..(tokens.len() as i32)) {
                    { let java_index0 = (i) as usize; { let java_index = (k) as usize; this.layers[java_index0][java_index] = tokens[(k) as usize].clone().parse::<i32>().unwrap(); } };
                }
            }
            this
        }

        pub fn new(mut tileSize: i32, mut animated: bool, mut layers: Vec<String>) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(tileSize, animated, layers))))
        }
}
pub trait MapDataDyn: std::any::Any {
    fn as_MapData(&self) -> &MapData;
    fn as_MapData_mut(&mut self) -> &mut MapData;
}
impl MapDataDyn for MapData {
    fn as_MapData(&self) -> &MapData { self }
    fn as_MapData_mut(&mut self) -> &mut MapData { self }
}


