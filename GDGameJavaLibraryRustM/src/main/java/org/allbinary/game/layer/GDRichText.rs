// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Text properties used by BBText and label-effect events. 
pub struct GDRichText {
    pub markup: bool,
    pub family: String,
    pub align: String,
    pub size: i32,
    pub fontScale: f64,
    pub fontPixels: f64,
    pub naturalWrap: f64,
    pub wrap: i32,
    pub color: i32,
    pub outline: i32,
    pub outlineWidth: i32,
    pub shadow: bool,
    pub shadowColor: i32,
    pub distance: i32,
    pub direction: f64,
    pub drawnLines: i32,
    pub drawnStyles: i32,
}

pub static GDRichText_NONE: crate::JavaStatic<Option<Rc<RefCell<GDRichText>>>> = crate::JavaStatic::new(|| GDRichText::new());
pub static mut GDRichText_renderer: std::cell::LazyCell<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDRichText::RendererDyn>>>> = std::cell::LazyCell::new(|| Renderer::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDRichText::RendererDyn>>));

impl GDRichText {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            markup: false,
            family: String::new(),
            align: String::new(),
            size: 0,
            fontScale: 0.0,
            fontPixels: 0.0,
            naturalWrap: 0.0,
            wrap: 0,
            color: 0,
            outline: 0,
            outlineWidth: 0,
            shadow: false,
            shadowColor: 0,
            distance: 0,
            direction: 0.0,
            drawnLines: 0,
            drawnStyles: 0,
        };
        this.family = String::from("Arial");
        this.align = String::from("left");
        this.size = 24;
        this.fontScale = 1.0;
        this.fontPixels = 24.0;
        this.color = 0xffffff;
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn install(mut renderer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDRichText::RendererDyn>>>) {
        unsafe { *GDRichText_renderer = renderer.clone() };
    }
    

    pub fn refreshDimensions(&mut self) {
        self.size = { let java_value = ((1).max(((((self.fontPixels * self.fontScale) as f64).round() as i64) as i32))).clone(); java_value };
        self.wrap = { let java_value = ((0).max(((((self.naturalWrap * self.fontScale) as f64).round() as i64) as i32))).clone(); java_value };
    }
    

    pub fn configure(&mut self, mut font: String, mut alignment: String, mut fontSize: i32, mut color: i32, mut width: i32) {
        self.markup = true;
        self.family = font.clone();
        self.align = alignment.clone();
        self.size = fontSize.clone();
        self.fontPixels = ((fontSize) as f64).clone();
        self.naturalWrap = ((width) as f64).clone();
        self.color = color.clone();
        self.wrap = width.clone();
    }
    

    pub fn configureOutlined(&mut self, mut alignment: String, mut fontSize: i32, mut color: i32, mut width: i32, mut strokeColor: String, mut strokeWidth: i32) {
        { let java_arguments = (self.family.clone(), alignment.clone(), fontSize.clone(), color.clone(), width.clone(),); self.configure(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
        self.markup = false;
        self.outline = { let java_value = (GDRichText::rgb(strokeColor.clone())).clone(); java_value };
        self.outlineWidth = strokeWidth.clone();
    }
    

    pub fn rgb(mut value: String) -> i32 {
        if value.starts_with(&String::from("#")) {
            return i32::from_str_radix(&(value[(1) as usize..].to_string()), (16) as u32).expect("NumberFormatException");
        }
        let mut first: i32 = value.find(';').map(|index| index as i32).unwrap_or(-1);
        let mut last: i32 = value.rfind(';').map(|index| index as i32).unwrap_or(-1);
        if first <= 0 || first == last {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (value.clone())));
        }
        return (value[(0) as usize..(first) as usize].to_string().parse::<i32>().unwrap() << 16) | (value[(first + 1) as usize..(last) as usize].to_string().parse::<i32>().unwrap() << 8) | value[(last + 1) as usize..].to_string().parse::<i32>().unwrap();
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32) -> bool {
        return jcall!(unsafe { GDRichText_renderer.clone() }).paint(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::layer::GDRichText::GDRichText>(crate::java::lang::JavaSelf::java_self_address(&*self)), graphics.clone(), layer.clone(), x.clone(), y.clone());
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDRichText ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            markup: false,
            family: String::new(),
            align: String::new(),
            size: 0,
            fontScale: 0.0,
            fontPixels: 0.0,
            naturalWrap: 0.0,
            wrap: 0,
            color: 0,
            outline: 0,
            outlineWidth: 0,
            shadow: false,
            shadowColor: 0,
            distance: 0,
            direction: 0.0,
            drawnLines: 0,
            drawnStyles: 0,
        }
    }
}

pub struct Renderer {
}


impl Renderer {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
        

        pub fn paint(&mut self, mut style: Option<Rc<RefCell<GDRichText>>>, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32) -> bool {
            return false;
        }
}
pub trait RendererDyn: std::any::Any {
    fn as_Renderer(&self) -> &Renderer;
    fn as_Renderer_mut(&mut self) -> &mut Renderer;
    fn paint(&mut self, mut style: Option<Rc<RefCell<GDRichText>>>, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32) -> bool { Renderer::paint(self.as_Renderer_mut(), style, graphics, layer, x, y) }
}
impl RendererDyn for Renderer {
    fn as_Renderer(&self) -> &Renderer { self }
    fn as_Renderer_mut(&mut self) -> &mut Renderer { self }
}


