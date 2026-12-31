// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::Arrays::Arrays;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::java::lang::Exception::*;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Additive colored lights with a polar depth buffer for polygon shadows. 
pub struct GDLightMap {
    pub lights: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub obstacles: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub pixels: Vec<i32>,
    pub colors: Vec<i32>,
    pub width: i32,
    pub height: i32,
    pub ambient: i32,
    pub ready: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDLightMap
impl crate::java::lang::JavaCycles::JavaTrace for GDLightMap {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.lights, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.obstacles, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.lights);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.obstacles);
    }
}

pub static GDLightMap_NONE: crate::JavaStatic<Option<Rc<RefCell<GDLightMap>>>> = crate::JavaStatic::new(|| GDLightMap::new());
pub static GDLightMap_RAYS: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 1024);
pub static GDLightMap_ANGLE: crate::JavaStatic<f64> = crate::JavaStatic::new(|| 2.0 * std::f64::consts::PI / ((GDLightMap_RAYS.with(Clone::clone)) as f64));

impl GDLightMap {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            lights: None,
            obstacles: None,
            pixels: Vec::new(),
            colors: Vec::new(),
            width: 0,
            height: 0,
            ambient: 0,
            ready: false,
        };
        this.lights = ArrayList::new();
        this.obstacles = ArrayList::new();
        this.pixels = vec![0; (0) as usize];
        this.colors = vec![0; (0) as usize];
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    // synchronized
    pub fn reset(&mut self) {
        self.ready = false;
        jcall!(self.lights).clear();
        jcall!(self.obstacles).clear();
        self.width = 0;
    }
    

    pub fn initialized(&mut self) -> bool {
        return self.width > 0;
    }
    

    pub fn begin(&mut self, mut width: i32, mut height: i32, mut red: i32, mut green: i32, mut blue: i32) {
        self.width = width.clone();
        self.height = height.clone();
        self.ambient = (red << 16) | (green << 8) | blue;
        self.pixels = vec![0; (width * height) as usize];
        self.colors = vec![0; (width * height) as usize];
    }
    

    // throws Exception
    pub fn addLight(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut radius: i32, mut red: i32, mut green: i32, mut blue: i32, mut texture: String) {
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }; java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if jcall!(self.lights).isEmpty() {
                jcall!(layer).as_GDGameLayer_mut().lightMap = None /* Java this: a &mut self method has no Rc of itself */;
            }
            jcall!(self.lights).add(crate::java::lang::JavaSelf::java_box_reference(Light::new(layer.clone(), radius.clone(), red.clone(), green.clone(), blue.clone(), texture.clone())));
        }
    }
    

    pub fn addObstacle(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut width: f64, mut height: f64, mut points: Vec<f64>) {
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }; java_bound }) {
            { let java_receiver = self.obstacles.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(Obstacle::new({ let java_argument = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) }; java_argument }, width.clone(), height.clone(), points.clone())),); jcall!(java_receiver).add(java_arguments.0); };
        }
    }
    

    pub fn finish(&mut self) {
        self.ready = true;
    }
    

    // synchronized
    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) {
        if !self.ready || self.width == 0 || !jcall!(GDCameraProjection::GDCameraProjection::getInstance()).readFrame(graphics.clone(), self.pixels.clone(), self.width.clone(), self.height.clone()) {
            return;
        }
        Arrays::fill(self.colors.clone(), self.ambient.clone());
        {
            let java_list = (self.obstacles).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut obstacle: Option<Rc<RefCell<Obstacle>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            jcall!(obstacle).update();
            }
        }
        {
            let java_list = (self.lights).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut light: Option<Rc<RefCell<Light>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(({ let java_field = jcall!(light).layer.clone(); java_field }))) } || !({ let java_field = jcall!(({ let java_field = jcall!(light).layer.clone(); java_field })).as_GDGameLayer_mut().sceneLayerVisible.clone(); java_field }) {
                continue;
            }
            let mut radius: i32 = ({ let java_field = jcall!(light).radius.clone(); java_field }).clone();
            Arrays::fill(({ let java_field = jcall!(light).reach.clone(); java_field }).clone(), radius * radius);
            {
                let java_list = (self.obstacles).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut obstacle: Option<Rc<RefCell<Obstacle>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(({ let java_field = jcall!(obstacle).layer.clone(); java_field }))) }) && ({ let java_field = jcall!(({ let java_field = jcall!(obstacle).layer.clone(); java_field })).as_GDGameLayer_mut().sceneLayerVisible.clone(); java_field }) {
                    jcall!(light).shadow(({ let java_field = jcall!(obstacle).world.clone(); java_field }).clone());
                }
                }
            }
            let mut cx: i32 = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(({ let java_field = jcall!(light).layer.clone(); java_field }))) };
            let mut cy: i32 = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(({ let java_field = jcall!(light).layer.clone(); java_field }))) };
            let mut angle: i32 = (if ({ let java_field = jcall!(light).textured.clone(); java_field }) { ((jcall!(({ let java_field = jcall!(({ let java_field = jcall!(light).layer.clone(); java_field })).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as i32) } else { 0 });
            let mut cos: f64 = ((((angle.clone()) as f64).to_radians()) as f64).cos();
            let mut sin: f64 = ((((angle.clone()) as f64).to_radians()) as f64).sin();
            let mut right: i32 = (cx + radius).min(self.width);
            let mut bottom: i32 = (cy + radius).min(self.height);
            let mut left: i32 = (0).max(cx - radius);
            for y in ((0).max(cy - radius)..bottom) {
                let mut dy: i32 = y - cy;
                let mut index: i32 = y * self.width + left;
                let mut sample: i32 = (dy + radius) * radius * 2 + left - cx + radius;
                {
                    let mut x: i32 = left.clone();
                    while x < right {
                        'java_next_N67597: {
                    let mut dx: i32 = x - cx;
                    let mut rgb: i32 = 0;
                    if angle == 0 {
                        rgb = { let java_value = (jcall!(light).tint[(sample) as usize]).clone(); java_value }.clone();
                    } else {
                        let mut u: i32 = radius + ((((((dx) as f64) * cos + ((dy) as f64) * sin) as f64).round() as i64) as i32);
                        let mut v: i32 = radius + ((((((dy) as f64) * cos - ((dx) as f64) * sin) as f64).round() as i64) as i32);
                        if u < 0 || v < 0 || u >= radius * 2 || v >= radius * 2 {
                            break 'java_next_N67597;
                        }
                        rgb = { let java_value = (jcall!(light).tint[(v * radius * 2 + u) as usize]).clone(); java_value }.clone();
                    }
                    if rgb == 0 || ((dx * dx + dy * dy) as f64) > jcall!(light).reach[(jcall!(light).ray[(sample) as usize]) as usize] {
                        break 'java_next_N67597;
                    }
                    let mut old: i32 = self.colors[(index) as usize].clone();
                    { let java_index = (index) as usize; self.colors[java_index] = ({ let java_value = ({ let java_value = ((255).min((old >> 16) + (rgb >> 16)) << 16); java_value }) | ((255).min(((old >> 8) & 255) + ((rgb >> 8) & 255)) << 8); java_value }) | (255).min((old & 255) + (rgb & 255)); };
                        }
                    x += 1;
                    index += 1;
                    sample += 1;
                    }
                }
            }
            }
        }
        for index in (0..(self.pixels.len() as i32)) {
            let mut pixel: i32 = self.pixels[(index) as usize].clone();
            let mut color: i32 = self.colors[(index) as usize].clone();
            { let java_index = (index) as usize; self.pixels[java_index] = 0xff000000_u32 as i32 | (((pixel >> 16 & 255) * (color >> 16) / 255) << 16) | (((pixel >> 8 & 255) * (color >> 8 & 255) / 255) << 8) | (pixel & 255) * (color & 255) / 255; };
        }
        jcall!(graphics).drawRGB(self.pixels.clone(), 0, self.width.clone(), 0, 0, self.width.clone(), self.height.clone(), false);
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            lights: None,
            obstacles: None,
            pixels: Vec::new(),
            colors: Vec::new(),
            width: 0,
            height: 0,
            ambient: 0,
            ready: false,
        }
    }
}

pub struct Light {
    pub layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>,
    pub textured: bool,
    pub radius: i32,
    pub tint: Vec<i32>,
    pub ray: Vec<i16>,
    pub reach: Vec<f64>,
    pub dx: Vec<f64>,
    pub dy: Vec<f64>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Light
impl crate::java::lang::JavaCycles::JavaTrace for Light {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.layer, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.layer);
    }
}


impl Light {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut radius: i32, mut red: i32, mut green: i32, mut blue: i32, mut texture: String) -> Self {
            let mut this = Self {
            layer: None,
            textured: false,
            radius: 0,
            tint: Vec::new(),
            ray: Vec::new(),
            reach: Vec::new(),
            dx: Vec::new(),
            dy: Vec::new(),
            };
        this.reach = vec![0.0; (GDLightMap_RAYS.with(Clone::clone)) as usize];
        this.dx = vec![0.0; (GDLightMap_RAYS.with(Clone::clone)) as usize];
        this.dy = vec![0.0; (GDLightMap_RAYS.with(Clone::clone)) as usize];
            this.layer = layer.clone();
            this.textured = { let java_value = (!texture.is_empty()).clone(); java_value };
            this.radius = radius.clone();
            let mut side: i32 = radius * 2;
            this.tint = vec![0; (side * side) as usize];
            this.ray = vec![0; (side * side) as usize];
            let mut width: i32 = 1;
            let mut height: i32 = 1;
            let mut source: Vec<i32> = vec![-1];
            if !texture.is_empty() {
                let mut image: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> = GDWorldImage::GDWorldImage::load(texture.clone());
                width = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }).clone(); java_value };
                height = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }).clone(); java_value };
                source = vec![0; (width * height) as usize];
                jcall!(image).getRGB(source.clone(), 0, width.clone(), 0, 0, width.clone(), height.clone());
            }
            for i in (0..GDLightMap_RAYS.with(Clone::clone)) {
                { let java_index = (i) as usize; this.dx[java_index] = ((((i) as f64) * GDLightMap_ANGLE.with(Clone::clone)) as f64).cos(); };
                { let java_index = (i) as usize; this.dy[java_index] = ((((i) as f64) * GDLightMap_ANGLE.with(Clone::clone)) as f64).sin(); };
            }
            for y in (0..side) {
                for x in (0..side) {
                    let mut index: i32 = y * side + x;
                    let mut distance: f64 = ((x - radius) as f64).hypot((y - radius) as f64);
                    if distance >= ((radius) as f64) {
                        continue;
                    }
                    let mut angle: f64 = ((y - radius) as f64).atan2((x - radius) as f64);
                    { let java_index = (index) as usize; this.ray[java_index] = (((((((angle / GDLightMap_ANGLE.with(Clone::clone)) as f64).round() as i64) as i32) & (GDLightMap_RAYS.with(Clone::clone) - 1))) as i16); };
                    let mut pixel: i32 = source[((y * height / side) * width + x * width / side) as usize].clone();
                    let mut strength: f64 = (1.0 - distance / ((radius) as f64)) * (((((((pixel) as u32) >> (24)) as i32))) as f64) * (((pixel & 255)) as f64) / 65025.0;
                    { let java_index = (index) as usize; this.tint[java_index] = ((((((red) as f64) * strength)) as i32) << 16) | ((((((green) as f64) * strength)) as i32) << 8) | (((((blue) as f64) * strength)) as i32); };
                }
            }
            this
        }

        pub fn new(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut radius: i32, mut red: i32, mut green: i32, mut blue: i32, mut texture: String) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(layer, radius, red, green, blue, texture))))
        }
        

        pub fn shadow(&mut self, mut points: Vec<f64>) {
            let mut x: i32 = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(self.layer)) };
            let mut y: i32 = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(self.layer)) };
            for i in (0..(points.len() as i32)).step_by((2) as usize) {
                let mut j: i32 = (i + 2) % (points.len() as i32);
                let mut ax: f64 = points[(i) as usize] - ((x) as f64);
                let mut ay: f64 = points[(i + 1) as usize] - ((y) as f64);
                let mut ex: f64 = points[(j) as usize] - points[(i) as usize];
                let mut ey: f64 = points[(j + 1) as usize] - points[(i + 1) as usize];
                let mut cross: f64 = ax * ey - ay * ex;
                for rayIndex in (0..GDLightMap_RAYS.with(Clone::clone)) {
                    let mut determinant: f64 = self.dx[(rayIndex) as usize] * ey - self.dy[(rayIndex) as usize] * ex;
                    if (determinant.clone()).abs() < 0.000001 {
                        continue;
                    }
                    let mut distance: f64 = cross / determinant;
                    if distance < 0.0 || distance * distance >= self.reach[(rayIndex) as usize] {
                        continue;
                    }
                    let mut position: f64 = (ax * self.dy[(rayIndex) as usize] - ay * self.dx[(rayIndex) as usize]) / determinant;
                    if position >= 0.0 && position <= 1.0 {
                        { let java_index = (rayIndex) as usize; self.reach[java_index] = distance * distance; };
                    }
                }
            }
        }
}

pub struct Obstacle {
    pub layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>,
    pub vertices: Vec<f64>,
    pub world: Vec<f64>,
    pub width: f64,
    pub height: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Obstacle
impl crate::java::lang::JavaCycles::JavaTrace for Obstacle {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.layer, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.layer);
    }
}


impl Obstacle {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut width: f64, mut height: f64, mut vertices: Vec<f64>) -> Self {
            let mut this = Self {
            layer: None,
            vertices: Vec::new(),
            world: Vec::new(),
            width: 0.0,
            height: 0.0,
            };
            this.layer = layer.clone();
            this.width = width.clone();
            this.height = height.clone();
            this.vertices = vertices.clone();
            this.world = { let java_value = (vec![0.0; ((vertices.len() as i32)) as usize]).clone(); java_value };
            this
        }

        pub fn new(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut width: f64, mut height: f64, mut vertices: Vec<f64>) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(layer, width, height, vertices))))
        }
        

        pub fn update(&mut self) {
            let mut angle: f64 = ((jcall!(({ let java_field = jcall!(self.layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as f64).to_radians();
            let mut cos: f64 = ((angle.clone()) as f64).cos();
            let mut sin: f64 = ((angle.clone()) as f64).sin();
            let mut w: i32 = ({ let java_field = jcall!(({ let java_field = jcall!(self.layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone();
            let mut h: i32 = ({ let java_field = jcall!(({ let java_field = jcall!(self.layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone();
            for i in (0..(self.vertices.len() as i32)).step_by((2) as usize) {
                let mut x: f64 = (self.vertices[(i) as usize] / self.width - 0.5) * ((w) as f64);
                let mut y: f64 = (self.vertices[(i + 1) as usize] / self.height - 0.5) * ((h) as f64);
                { let java_index = (i) as usize; self.world[java_index] = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(self.layer)) }) as f64) + ((w) as f64) * 0.5 + cos * x - sin * y; };
                { let java_index = (i + 1) as usize; self.world[java_index] = (({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(self.layer)) }) as f64) + ((h) as f64) * 0.5 + sin * x + cos * y; };
            }
        }
}

