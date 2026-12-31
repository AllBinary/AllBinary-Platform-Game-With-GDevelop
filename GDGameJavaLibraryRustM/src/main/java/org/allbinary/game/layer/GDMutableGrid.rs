// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::Arrays::Arrays;
use crate::javax::microedition::lcdui::Image::Image;
use crate::java::lang::Exception::*;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// One editable square-tile layer, with shared visual and platform state. 
pub struct GDMutableGrid {
    pub columns: i32,
    pub rows: i32,
    pub size: i32,
    pub stride: i32,
    pub ids: Vec<i32>,
    pub source: Vec<i32>,
    pub picture: Vec<i32>,
    pub solid: Vec<bool>,
    pub bounds: Vec<i32>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDMutableGrid
impl crate::java::lang::JavaCycles::JavaTrace for GDMutableGrid {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}

pub static GDMutableGrid_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDMutableGrid>>>> = crate::JavaStatic::new(|| GDMutableGrid::new());

impl GDMutableGrid {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct() -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self) {
        let this: &mut Self = self;
        this.ids = vec![0; (0) as usize];
        this.source = vec![0; (0) as usize];
        this.picture = vec![0; (0) as usize];
        this.solid = vec![false; (0) as usize];
        this.bounds = vec![0; (0) as usize];
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }
    

    pub fn new_struct7(mut map: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut resource: String, mut columns: i32, mut rows: i32, mut size: i32, mut cells: String, mut collision: String) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct7(map, resource, columns, rows, size, cells, collision);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct7(&mut self, mut map: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut resource: String, mut columns: i32, mut rows: i32, mut size: i32, mut cells: String, mut collision: String) {
        let this: &mut Self = self;
        this.ids = vec![0; (0) as usize];
        this.source = vec![0; (0) as usize];
        this.picture = vec![0; (0) as usize];
        this.solid = vec![false; (0) as usize];
        this.bounds = vec![0; (0) as usize];
        this.columns = columns.clone();
        this.rows = rows.clone();
        this.size = size.clone();
        let mut image: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> = GDWorldImage::GDWorldImage::load(resource.clone());
        this.stride = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }).clone(); java_value };
        this.source = { let java_value = (vec![0; (this.stride * { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }) as usize]).clone(); java_value };
        { let java_receiver = image.clone(); let java_arguments = (this.source.clone(), 0, this.stride.clone(), 0, 0, this.stride.clone(), { let java_argument = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }; java_argument },); jcall!(java_receiver).getRGB(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); };
        this.solid = { let java_value = (vec![false; (this.stride / size * (({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }) / size)) as usize]).clone(); java_value };
        for mut token in (collision.split(&String::from(",")).map(String::from).collect::<Vec<String>>()).clone() {
            if !token.trim().to_string().is_empty() {
                { let java_index = (token.trim().to_string().parse::<i32>().unwrap()) as usize; this.solid[java_index] = true; };
            }
        }
        this.picture = vec![0; (columns * rows * size * size) as usize];
        let mut tokens: Vec<String> = cells.split(&String::from(",")).map(String::from).collect::<Vec<String>>();
        if (tokens.len() as i32) != columns * rows {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Bad grid length"))));
        }
        this.ids = { let java_value = (vec![0; ((tokens.len() as i32)) as usize]).clone(); java_value };
        for i in (0..(this.ids.len() as i32)) {
            { let java_index = (i) as usize; this.ids[java_index] = tokens[(i) as usize].clone().parse::<i32>().unwrap(); };
            { let java_arguments = (i.clone(),); this.copyCell(java_arguments.0) };
        }
        { let java_arguments = (map.clone(),); this.rebuild(java_arguments.0) };
    }

    pub fn new7(mut map: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut resource: String, mut columns: i32, mut rows: i32, mut size: i32, mut cells: String, mut collision: String) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct7(map, resource, columns, rows, size, cells, collision);
        this
    }
    

    pub fn copyCell(&mut self, mut at: i32) {
        let mut id: i32 = self.ids[(at) as usize].clone();
        let mut across: i32 = self.stride / self.size;
        let mut from: i32 = (id / across * self.stride + id % across) * self.size;
        let mut width: i32 = self.columns * self.size;
        let mut to: i32 = (at / self.columns * width + at % self.columns) * self.size;
        for y in (0..self.size) {
            if id < 0 {
                { let java_from = to + y * width; let java_to = to + y * width + self.size; let java_fill = (0).clone(); self.picture[java_from as usize..java_to as usize].fill(java_fill); };
            } else {
                
                { let java_copy_source = self.source[(from + y * self.stride) as usize..(from + y * self.stride + self.size) as usize].to_vec(); let java_copy_start = (to + y * width) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); self.picture[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
            }
        }
    }
    

    pub fn rebuild(&mut self, mut map: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(jcall!(map).as_GDGameLayer_mut().worldImage[(0) as usize]).setFrame(self.picture.clone());
        let mut rectangles: Vec<i32> = vec![0; ((self.ids.len() as i32) * 4) as usize];
        let mut used: i32 = 0;
        for i in (0..(self.ids.len() as i32)) {
            let mut id: i32 = self.ids[(i) as usize].clone();
            if id < 0 || !self.solid[(id) as usize] {
                continue;
            }
            let mut x: i32 = i % self.columns;
            let mut y: i32 = i / self.columns;
            let mut left: i32 = x * ({ let java_field = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) / self.columns;
            let mut top: i32 = y * ({ let java_field = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) / self.rows;
            rectangles[({ let value = used; used += 1; value }) as usize] = left.clone();
            rectangles[({ let value = used; used += 1; value }) as usize] = top.clone();
            rectangles[({ let value = used; used += 1; value }) as usize] = (x + 1) * ({ let java_field = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) / self.columns - left;
            rectangles[({ let value = used; used += 1; value }) as usize] = (y + 1) * ({ let java_field = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) / self.rows - top;
        }
        self.bounds = { let java_value = ({ let mut copied = (rectangles).clone(); let count = used; assert!(count >= 0, "NegativeArraySizeException"); copied.resize_with(count as usize, Default::default); copied }).clone(); java_value };
        jcall!(map).as_GDGameLayer_mut().tileSurfaces = { let mut copied = (self.bounds).clone(); let count = (self.bounds.len() as i32); assert!(count >= 0, "NegativeArraySizeException"); copied.resize_with(count as usize, Default::default); copied };
        for r in (0..used).step_by((4) as usize) {
            jcall!(map).as_GDGameLayer_mut().tileSurfaces[(r + 2) as usize] += jcall!(map).as_GDGameLayer_mut().tileSurfaces[(r) as usize].clone();
            jcall!(map).as_GDGameLayer_mut().tileSurfaces[(r + 3) as usize] += jcall!(map).as_GDGameLayer_mut().tileSurfaces[(r + 1) as usize].clone();
        }
    }
    

    pub fn at(&mut self, mut map: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut cursor: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> i32 {
        let mut x: i32 = ({ let java_value = jcall!(({ let java_field = jcall!(cursor).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX(); java_value }) - jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).X();
        let mut y: i32 = ({ let java_value = jcall!(({ let java_field = jcall!(cursor).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY(); java_value }) - jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y();
        if x < 0 || y < 0 || x >= ({ let java_field = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) || y >= ({ let java_field = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) {
            return -1;
        }
        return (y * self.rows / ({ let java_field = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field })) * self.columns + x * self.columns / ({ let java_field = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field });
    }
    

    pub fn id(&mut self, mut cell: i32) -> i32 {
        return (if cell < 0 || cell >= (self.ids.len() as i32) { -1 } else { self.ids[(cell) as usize].clone() });
    }
    

    pub fn set(&mut self, mut map: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut cell: i32, mut value: i32) {
        if cell < 0 || cell >= (self.ids.len() as i32) || value < -1 || value >= (self.solid.len() as i32) || self.ids[(cell) as usize] == value {
            return;
        }
        { let java_index = (cell) as usize; self.ids[java_index] = value.clone(); };
        self.copyCell(cell.clone());
        self.rebuild(map.clone());
    }
    

    // throws Exception
    pub fn snap(&mut self, mut map: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut cursor: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut cell: i32) {
        if cell < 0 {
            return;
        }
        let mut x: i32 = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).X() + (2 * (cell % self.columns) + 1) * ({ let java_field = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) / (2 * self.columns);
        let mut y: i32 = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y() + (2 * (cell / self.columns) + 1) * ({ let java_field = jcall!(({ let java_field = jcall!(map).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) / (2 * self.rows);
        { let java_arguments = (x - ({ let java_field = jcall!(({ let java_field = jcall!(cursor).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) / 2, y - ({ let java_field = jcall!(({ let java_field = jcall!(cursor).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) / 2, { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(cursor)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(cursor), java_arguments.0, java_arguments.1, java_arguments.2) };
        jcall!(cursor).updateGDObject(0_i64.clone());
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDMutableGrid ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            columns: 0,
            rows: 0,
            size: 0,
            stride: 0,
            ids: Vec::new(),
            source: Vec::new(),
            picture: Vec::new(),
            solid: Vec::new(),
            bounds: Vec::new(),
        }
    }
}

