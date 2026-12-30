// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::java::lang::Exception::*;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDCameraProjection {
}

pub static mut GDCameraProjection_instance: std::cell::LazyCell<Option<Rc<RefCell<dyn GDCameraProjectionDyn>>>> = std::cell::LazyCell::new(|| GDCameraProjection::new().map(|reference| reference as Rc<RefCell<dyn GDCameraProjectionDyn>>));

impl GDCameraProjection {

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
    

    pub fn getInstance() -> Option<Rc<RefCell<dyn GDCameraProjectionDyn>>> {
        return unsafe { GDCameraProjection_instance.clone() }.clone();
    }
    

    pub fn install(mut projection: Option<Rc<RefCell<dyn GDCameraProjectionDyn>>>) {
        unsafe { *GDCameraProjection_instance = projection.clone() };
    }
    

    pub fn prepareSprite(&mut self, mut animation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>) {
    }
    

    pub fn beginOpacity(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut fraction: f32) -> f32 {
        return 1.0_f32;
    }
    

    pub fn endOpacity(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut previous: f32) {
    }
    

    // throws Exception
    pub fn textBackdrop(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut resource: String) {
    }
    

    pub fn labelButtons(&mut self, mut buttons: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) {
    }
    

    pub fn beginLighting(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) -> Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>> {
        return graphics.clone();
    }
    

    pub fn finishLighting(&mut self, mut screen: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut scene: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) {
    }
    

    pub fn publishFrame(&mut self, mut scene: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) {
    }
    

    pub fn readFrame(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut pixels: Vec<i32>, mut width: i32, mut height: i32) -> bool {
        return false;
    }
    

    pub fn clipViewport(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut width: i32, mut height: i32) -> i32 {
        jcall!(graphics).clipRect(x.clone(), y.clone(), width.clone(), height.clone());
        return 0;
    }
    

    pub fn restoreViewport(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut saved: i32, mut x: i32, mut y: i32, mut width: i32, mut height: i32) {
        jcall!(graphics).setClip(x.clone(), y.clone(), width.clone(), height.clone());
    }
    

    pub fn viewport(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut scaleX: f32, mut scaleY: f32) -> bool {
        return false;
    }
    

    pub fn supportsSliderRotation(&mut self) -> bool {
        return false;
    }
    

    pub fn rotateSlider(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut zoom: f64, mut angle: i32, mut centerX: i32, mut centerY: i32) {
    }
    

    pub fn supportsWidthScale(&mut self) -> bool {
        return false;
    }
    

    pub fn scaleWidth(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut widthScale: f32, mut originX: i32) -> Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>> {
        return graphics.clone();
    }
    

    pub fn reflect(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut zoom: f64, mut y: i32, mut height: i32) {
        { let java_arguments = (graphics.clone(), zoom.clone(),); crate::org::allbinary::game::layer::GDCameraProjection::GDCameraProjectionDyn::transform(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDCameraProjection::GDCameraProjectionDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
    }
    

    pub fn transform(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut zoom: f64) {
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}
pub trait GDCameraProjectionDyn: std::any::Any {
    fn as_GDCameraProjection(&self) -> &GDCameraProjection;
    fn as_GDCameraProjection_mut(&mut self) -> &mut GDCameraProjection;
    fn prepareSprite(&mut self, mut animation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>) { GDCameraProjection::prepareSprite(self.as_GDCameraProjection_mut(), animation) }
    fn beginOpacity(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut fraction: f32) -> f32 { GDCameraProjection::beginOpacity(self.as_GDCameraProjection_mut(), graphics, fraction) }
    fn endOpacity(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut previous: f32) { GDCameraProjection::endOpacity(self.as_GDCameraProjection_mut(), graphics, previous) }
    fn textBackdrop(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut resource: String) { GDCameraProjection::textBackdrop(self.as_GDCameraProjection_mut(), layer, resource) }
    fn labelButtons(&mut self, mut buttons: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) { GDCameraProjection::labelButtons(self.as_GDCameraProjection_mut(), buttons) }
    fn beginLighting(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) -> Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>> { GDCameraProjection::beginLighting(self.as_GDCameraProjection_mut(), graphics) }
    fn finishLighting(&mut self, mut screen: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut scene: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { GDCameraProjection::finishLighting(self.as_GDCameraProjection_mut(), screen, scene) }
    fn publishFrame(&mut self, mut scene: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { GDCameraProjection::publishFrame(self.as_GDCameraProjection_mut(), scene) }
    fn readFrame(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut pixels: Vec<i32>, mut width: i32, mut height: i32) -> bool { GDCameraProjection::readFrame(self.as_GDCameraProjection_mut(), graphics, pixels, width, height) }
    fn clipViewport(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut width: i32, mut height: i32) -> i32 { GDCameraProjection::clipViewport(self.as_GDCameraProjection_mut(), graphics, x, y, width, height) }
    fn restoreViewport(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut saved: i32, mut x: i32, mut y: i32, mut width: i32, mut height: i32) { GDCameraProjection::restoreViewport(self.as_GDCameraProjection_mut(), graphics, saved, x, y, width, height) }
    fn viewport(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut scaleX: f32, mut scaleY: f32) -> bool { GDCameraProjection::viewport(self.as_GDCameraProjection_mut(), graphics, x, y, scaleX, scaleY) }
    fn supportsSliderRotation(&mut self) -> bool { GDCameraProjection::supportsSliderRotation(self.as_GDCameraProjection_mut()) }
    fn rotateSlider(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut zoom: f64, mut angle: i32, mut centerX: i32, mut centerY: i32) { GDCameraProjection::rotateSlider(self.as_GDCameraProjection_mut(), graphics, zoom, angle, centerX, centerY) }
    fn supportsWidthScale(&mut self) -> bool { GDCameraProjection::supportsWidthScale(self.as_GDCameraProjection_mut()) }
    fn scaleWidth(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut widthScale: f32, mut originX: i32) -> Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>> { GDCameraProjection::scaleWidth(self.as_GDCameraProjection_mut(), graphics, widthScale, originX) }
    fn reflect(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut zoom: f64, mut y: i32, mut height: i32) { GDCameraProjection::reflect(self.as_GDCameraProjection_mut(), graphics, zoom, y, height) }
    fn transform(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut zoom: f64) { GDCameraProjection::transform(self.as_GDCameraProjection_mut(), graphics, zoom) }
}
impl GDCameraProjectionDyn for GDCameraProjection {
    fn as_GDCameraProjection(&self) -> &GDCameraProjection { self }
    fn as_GDCameraProjection_mut(&mut self) -> &mut GDCameraProjection { self }
}


