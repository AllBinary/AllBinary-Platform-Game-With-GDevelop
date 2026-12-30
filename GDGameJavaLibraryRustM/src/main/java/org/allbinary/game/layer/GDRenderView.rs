// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::java::lang::Exception::*;
use super::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use super::GDCameraProjection::GDCameraProjection;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
pub struct GDRenderView {
    pub layers: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>>,
    pub left: i32,
    pub top: i32,
    pub width: i32,
    pub height: i32,
    pub excluded: String,
}

pub static GDRenderView_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDRenderView>>>> = crate::JavaStatic::new(|| GDRenderView::new());

impl GDRenderView {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            layers: None,
            left: 0,
            top: 0,
            width: 0,
            height: 0,
            excluded: String::new(),
        };
        this.layers = AllBinaryGameLayerManager::getNullInstance();
        this.excluded = String::from("");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn capture(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>>, mut left: i32, mut top: i32, mut width: i32, mut height: i32, mut excluded: String) {
        self.layers = layers.clone();
        self.left = left.clone();
        self.top = top.clone();
        self.width = width.clone();
        self.height = height.clone();
        self.excluded = excluded.clone();
    }
    

    // throws Exception
    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut width: i32, mut height: i32) -> bool {
        if self.width <= 0 || self.height <= 0 || width <= 0 || height <= 0 {
            return false;
        }
        let mut clipX: i32 = jcall!(graphics).getClipX();
        let mut clipY: i32 = jcall!(graphics).getClipY();
        let mut clipW: i32 = jcall!(graphics).getClipWidth();
        let mut clipH: i32 = jcall!(graphics).getClipHeight();
        if x >= clipX + clipW || y >= clipY + clipH || x + width <= clipX || y + height <= clipY {
            return true;
        }
        let mut projection: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDCameraProjection::GDCameraProjectionDyn>>> = GDCameraProjection::getInstance();
        let mut saved: i32 = jcall!(projection).clipViewport(graphics.clone(), x.clone(), y.clone(), width.clone(), height.clone());
        let mut mapped: bool = false;
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            mapped = { let java_value = (jcall!(projection).viewport(graphics.clone(), x.clone(), y.clone(), ((width) as f32) / ((self.width) as f32), ((height) as f32) / ((self.height) as f32))).clone(); java_value };
            if !mapped {
                return Some(false);
            }
            for i in (0..={ let java_bound = { let java_arguments = (); crate::org::allbinary::layer::LayerManager::LayerManagerDyn::getSize(jcall!(self.layers)) } - 1; java_bound }).rev() {
                if !(crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn, _>(&(jcall!(self.layers).getLayerAt(i.clone()))).is_some()) {
                    continue;
                }
                let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = (jcall!(self.layers).getLayerAt(i.clone())).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
                if ({ let java_value = ({ let java_value = !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(item)) }; java_value }) || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(item)) } || !match (&({ let java_field = jcall!(item).as_GDGameLayer_mut().renderView.clone(); java_field }), &GDRenderView_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }; java_value }) || (self.excluded == ({ let java_field = jcall!(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone()) {
                    continue;
                }
                jcall!(item).paintView(graphics.clone(), self.left.clone(), self.top.clone(), true);
            }None
        })) {
            Ok(java_return) => java_return,
            Err(error) => std::panic::resume_unwind(error),
        };
        { // finally
            if mapped {
                jcall!(projection).transform(graphics.clone(), 1.0);
            }
            jcall!(projection).restoreViewport(graphics.clone(), saved.clone(), clipX.clone(), clipY.clone(), clipW.clone(), clipH.clone());
        }if let Some(java_return) = java_try_result { return java_return; }
        return true;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            layers: None,
            left: 0,
            top: 0,
            width: 0,
            height: 0,
            excluded: String::new(),
        }
    }
}

