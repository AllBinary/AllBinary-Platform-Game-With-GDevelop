// Generated Code Do Not Modify
// package org.allbinary.game.init
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;
use crate::org::allbinary::game::layer::GDCameraProjection::GDCameraProjection;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::eclipse::swt::graphics::Transform::Transform;
use crate::org::eclipse::swt::graphics::ImageData::ImageData;
use crate::org::microemu::device::swt::SwtMutableImage::SwtMutableImage;
use crate::org::eclipse::swt::widgets::Display::Display;
use crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDSwtCameraProjection {
    pub base: GDCameraProjection,
}


impl GDSwtCameraProjection {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: GDCameraProjection::new_struct(),
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn readFrame(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut pixels: Vec<i32>, mut width: i32, mut height: i32) -> bool {
        if !(crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn, _>(&(graphics)).is_some()) {
            return false;
        }
        let mut display: Option<Rc<RefCell<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>>> = (graphics).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
        if !(crate::java::lang::JavaSelf::java_interface_cast::<crate::org::microemu::device::swt::SwtMutableImage::SwtMutableImage, _>(&({ let java_arguments = (); crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::getImage(jcall!(display)) })).is_some()) {
            return false;
        }
        let mut image: Option<Rc<RefCell<SwtMutableImage>>> = ({ let java_arguments = (); crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::getImage(jcall!(display)) }).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<SwtMutableImage>() }, "ClassCastException: not a SwtMutableImage"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<SwtMutableImage>) } });
        if ({ let java_value = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) } < width; java_value }) || { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) } < height {
            return false;
        }
        let mut data: Option<Rc<RefCell<ImageData>>> = jcall!(({ let erased = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getImage(jcall!(image)) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::eclipse::swt::graphics::Image::ImageDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::javax::microedition::lcdui::Image::Image>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::eclipse::swt::graphics::Image::ImageDyn>>) }) })).getImageData();
        if !({ let java_field = jcall!(({ let java_field = jcall!(data).palette.clone(); java_field })).isDirect.clone(); java_field }) {
            return false;
        }
        for y in (0..height) {
            jcall!(data).getPixels_int_int_int_intArray_int(0, y.clone(), width.clone(), pixels.clone(), y * width);
        }
        let mut red: i32 = ({ let java_field = jcall!(({ let java_field = jcall!(data).palette.clone(); java_field })).redMask.clone(); java_field }).clone();
        let mut green: i32 = ({ let java_field = jcall!(({ let java_field = jcall!(data).palette.clone(); java_field })).greenMask.clone(); java_field }).clone();
        let mut blue: i32 = ({ let java_field = jcall!(({ let java_field = jcall!(data).palette.clone(); java_field })).blueMask.clone(); java_field }).clone();
        if red != 0xff0000 || green != 0xff00 || blue != 0xff {
            let mut r: i32 = Integer::Integer::numberOfTrailingZeros(red.clone());
            let mut g: i32 = Integer::Integer::numberOfTrailingZeros(green.clone());
            let mut b: i32 = Integer::Integer::numberOfTrailingZeros(blue.clone());
            for i in (0..width * height) {
                let mut pixel: i32 = pixels[(i) as usize].clone();
                pixels[(i) as usize] = (((((((pixel & red)) as u32) >> (r)) as i32)) << 16) | (((((((pixel & green)) as u32) >> (g)) as i32)) << 8) | ((((((pixel & blue)) as u32) >> (b)) as i32));
            }
        }
        return true;
    }
    

    pub fn viewport(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut scaleX: f32, mut scaleY: f32) -> bool {
        if !(crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn, _>(&(graphics)).is_some()) {
            return false;
        }
        let mut transform: Option<Rc<RefCell<Transform>>> = Transform::new1({ let java_argument = Display::getDefault().map(|reference| reference as Rc<RefCell<dyn crate::org::eclipse::swt::graphics::Device::DeviceDyn>>); java_argument });
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(transform).setElements(scaleX.clone(), 0.0_f32.clone(), 0.0_f32.clone(), scaleY.clone(), ((x) as f32).clone(), ((y) as f32).clone());
            jcall!(({ let java_field = jcall!(((graphics).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class")))).as_SwtDisplayGraphics_mut().g.clone(); java_field })).setTransform(transform.clone());
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(transform).dispose();
        }
        return true;
    }
    

    pub fn supportsSliderRotation(&mut self) -> bool {
        return true;
    }
    

    pub fn rotateSlider(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut zoom: f64, mut angle: i32, mut centerX: i32, mut centerY: i32) {
        if !(crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn, _>(&(graphics)).is_some()) {
            return;
        }
        let mut matrix: Option<Rc<RefCell<Transform>>> = Transform::new1({ let java_argument = Display::getDefault().map(|reference| reference as Rc<RefCell<dyn crate::org::eclipse::swt::graphics::Device::DeviceDyn>>); java_argument });
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut swt: Option<Rc<RefCell<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>>> = (graphics).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
            let mut util: Option<Rc<RefCell<GDUtil>>> = GDUtil::getInstance();
            let mut scale: f32 = ((zoom) as f32);
            { let java_receiver = matrix.clone(); let java_arguments = (scale.clone(), 0.0_f32.clone(), 0.0_f32.clone(), scale.clone(), { let java_argument = ((jcall!(util).SceneWindowWidth()) as f32) * (1.0_f32 - scale) / 2.0_f32; java_argument }, ((jcall!(util).SceneWindowHeight()) as f32) * (1.0_f32 - scale) / 2.0_f32,); jcall!(java_receiver).setElements(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
            jcall!(matrix).translate(((centerX) as f32).clone(), ((centerY) as f32).clone());
            jcall!(matrix).rotate(((angle) as f32).clone());
            jcall!(matrix).translate(((-centerX) as f32), ((-centerY) as f32));
            jcall!(({ let java_field = jcall!(swt).as_SwtDisplayGraphics_mut().g.clone(); java_field })).setTransform(matrix.clone());
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(matrix).dispose();
        }
    }
    

    pub fn supportsWidthScale(&mut self) -> bool {
        return true;
    }
    

    pub fn scaleWidth(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut widthScale: f32, mut originX: i32) -> Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>> {
        if !(crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn, _>(&(graphics)).is_some()) {
            return graphics.clone();
        }
        return WidthGraphics::new((graphics).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class")), widthScale.clone(), originX.clone()).map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>);
    }
    

    pub fn reflect(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut zoom: f64, mut y: i32, mut height: i32) {
        if !(crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn, _>(&(graphics)).is_some()) {
            return;
        }
        let mut matrix: Option<Rc<RefCell<Transform>>> = Transform::new1({ let java_argument = Display::getDefault().map(|reference| reference as Rc<RefCell<dyn crate::org::eclipse::swt::graphics::Device::DeviceDyn>>); java_argument });
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut util: Option<Rc<RefCell<GDUtil>>> = GDUtil::getInstance();
            let mut scale: f32 = ((zoom) as f32);
            { let java_receiver = matrix.clone(); let java_arguments = (scale.clone(), 0.0_f32.clone(), 0.0_f32.clone(), -scale, { let java_argument = ((jcall!(util).SceneWindowWidth()) as f32) * (1.0_f32 - scale) / 2.0_f32; java_argument }, ((jcall!(util).SceneWindowHeight()) as f32) * (1.0_f32 - scale) / 2.0_f32 + (((2 * y + height)) as f32) * scale,); jcall!(java_receiver).setElements(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
            jcall!(({ let java_field = jcall!(((graphics).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class")))).as_SwtDisplayGraphics_mut().g.clone(); java_field })).setTransform(matrix.clone());
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(matrix).dispose();
        }
    }
    

    pub fn transform(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut zoom: f64) {
        if !(crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn, _>(&(graphics)).is_some()) {
            return;
        }
        let mut matrix: Option<Rc<RefCell<Transform>>> = Transform::new1({ let java_argument = Display::getDefault().map(|reference| reference as Rc<RefCell<dyn crate::org::eclipse::swt::graphics::Device::DeviceDyn>>); java_argument });
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut util: Option<Rc<RefCell<GDUtil>>> = GDUtil::getInstance();
            let mut scale: f32 = ((zoom) as f32);
            { let java_receiver = matrix.clone(); let java_arguments = (scale.clone(), 0.0_f32.clone(), 0.0_f32.clone(), scale.clone(), { let java_argument = ((jcall!(util).SceneWindowWidth()) as f32) * (1.0_f32 - scale) / 2.0_f32; java_argument }, ((jcall!(util).SceneWindowHeight()) as f32) * (1.0_f32 - scale) / 2.0_f32,); jcall!(java_receiver).setElements(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5); };
            jcall!(({ let java_field = jcall!(((graphics).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class")))).as_SwtDisplayGraphics_mut().g.clone(); java_field })).setTransform(matrix.clone());
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(matrix).dispose();
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDSwtCameraProjection GDCameraProjection ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDCameraProjection::GDCameraProjectionDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDCameraProjection::GDCameraProjectionDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDSwtCameraProjection GDCameraProjection ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDCameraProjection::GDCameraProjectionDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDCameraProjection::GDCameraProjectionDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDSwtCameraProjection {
    type Target = GDCameraProjection;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDSwtCameraProjection {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::GDCameraProjection::GDCameraProjectionDyn for GDSwtCameraProjection {
    fn as_GDCameraProjection(&self) -> &crate::org::allbinary::game::layer::GDCameraProjection::GDCameraProjection { &self.base }
    fn as_GDCameraProjection_mut(&mut self) -> &mut crate::org::allbinary::game::layer::GDCameraProjection::GDCameraProjection { &mut self.base }
    fn readFrame(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut pixels: Vec<i32>, mut width: i32, mut height: i32) -> bool { Self::readFrame(self, graphics, pixels, width, height) }
    fn viewport(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut scaleX: f32, mut scaleY: f32) -> bool { Self::viewport(self, graphics, x, y, scaleX, scaleY) }
    fn supportsSliderRotation(&mut self) -> bool { Self::supportsSliderRotation(self) }
    fn rotateSlider(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut zoom: f64, mut angle: i32, mut centerX: i32, mut centerY: i32) { Self::rotateSlider(self, graphics, zoom, angle, centerX, centerY) }
    fn supportsWidthScale(&mut self) -> bool { Self::supportsWidthScale(self) }
    fn scaleWidth(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut widthScale: f32, mut originX: i32) -> Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>> { Self::scaleWidth(self, graphics, widthScale, originX) }
    fn reflect(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut zoom: f64, mut y: i32, mut height: i32) { Self::reflect(self, graphics, zoom, y, height) }
    fn transform(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut zoom: f64) { Self::transform(self, graphics, zoom) }
}


pub struct WidthGraphics {
    pub base: SwtDisplayGraphics,
    pub scale: f32,
    pub origin: i32,
}


impl WidthGraphics {
        

        pub fn new_struct(mut graphics: Option<Rc<RefCell<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>>>, mut scale: f32, mut origin: i32) -> Self {
            let mut java_value = Self::default_struct();
            java_value.init_struct(graphics, scale, origin);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>>>, mut scale: f32, mut origin: i32) {
            let this: &mut Self = self;
        this.base.init_struct(({ let java_field = jcall!(graphics).as_SwtDisplayGraphics_mut().g.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::getImage(jcall!(graphics)) }; java_argument });
            // super(...) is in the struct literal above
            this.scale = scale.clone();
            this.origin = origin.clone();
        }

        pub fn new(mut graphics: Option<Rc<RefCell<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>>>, mut scale: f32, mut origin: i32) -> Option<Rc<RefCell<Self>>> {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(graphics, scale, origin);
            this
        }
        

        pub fn drawImage(&mut self, mut image: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>, mut x: i32, mut y: i32, mut anchor: i32) {
            let mut sourceWidth: i32 = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) };
            let mut height: i32 = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) };
            let mut width: i32 = ((((sourceWidth) as f32) * self.scale) as f32).round() as i32;
            if width <= 0 {
                return;
            }
            let mut left: i32 = self.origin + (((((x - self.origin)) as f32) * self.scale) as f32).round() as i32;
            let mut dx: i32 = (if (anchor & crate::javax::microedition::lcdui::Graphics::Graphics_RIGHT.with(Clone::clone)) != 0 { width.clone() } else { (if (anchor & crate::javax::microedition::lcdui::Graphics::Graphics_HCENTER.with(Clone::clone)) != 0 { width / 2 } else { 0 }) });
            let mut dy: i32 = (if (anchor & crate::javax::microedition::lcdui::Graphics::Graphics_BOTTOM.with(Clone::clone)) != 0 { height.clone() } else { (if (anchor & crate::javax::microedition::lcdui::Graphics::Graphics_VCENTER.with(Clone::clone)) != 0 { height / 2 } else { 0 }) });
            { let java_receiver = self.g.clone(); let java_arguments = ({ let erased = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getImage(jcall!(image)) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::eclipse::swt::graphics::Image::ImageDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::javax::microedition::lcdui::Image::Image>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::eclipse::swt::graphics::Image::ImageDyn>>) }) }, 0, 0, sourceWidth.clone(), height.clone(), left - dx, y - dy, width.clone(), height.clone(),); jcall!(java_receiver).drawImage9(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7, java_arguments.8); };
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " WidthGraphics SwtDisplayGraphics Graphics ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " WidthGraphics SwtDisplayGraphics Graphics ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " WidthGraphics SwtDisplayGraphics Graphics ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: SwtDisplayGraphics::default_struct(),
            scale: 0.0_f32,
            origin: 0,
        }
    }
}
impl std::ops::Deref for WidthGraphics {
    type Target = SwtDisplayGraphics;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for WidthGraphics {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::javax::microedition::lcdui::Graphics::GraphicsDyn for WidthGraphics {
    fn as_Graphics(&self) -> &crate::javax::microedition::lcdui::Graphics::Graphics { &self.base.base }
    fn as_Graphics_mut(&mut self) -> &mut crate::javax::microedition::lcdui::Graphics::Graphics { &mut self.base.base }
    fn clipRect(&mut self, p1: i32, p2: i32, p3: i32, p4: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::clipRect(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2, p3, p4) }
    fn drawArc(&mut self, p1: i32, p2: i32, p3: i32, p4: i32, p5: i32, p6: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::drawArc(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2, p3, p4, p5, p6) }
    fn drawImage(&mut self, mut image: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>, mut x: i32, mut y: i32, mut anchor: i32) { Self::drawImage(self, image, x, y, anchor) }
    fn drawLine(&mut self, p1: i32, p2: i32, p3: i32, p4: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::drawLine(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2, p3, p4) }
    fn drawRect(&mut self, p1: i32, p2: i32, p3: i32, p4: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::drawRect(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2, p3, p4) }
    fn drawRoundRect(&mut self, p1: i32, p2: i32, p3: i32, p4: i32, p5: i32, p6: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::drawRoundRect(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2, p3, p4, p5, p6) }
    fn drawString(&mut self, p1: String, p2: i32, p3: i32, p4: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::drawString(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2, p3, p4) }
    fn drawSubstring(&mut self, p1: String, p2: i32, p3: i32, p4: i32, p5: i32, p6: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::drawSubstring(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2, p3, p4, p5, p6) }
    fn fillArc(&mut self, p1: i32, p2: i32, p3: i32, p4: i32, p5: i32, p6: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::fillArc(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2, p3, p4, p5, p6) }
    fn fillRect(&mut self, p1: i32, p2: i32, p3: i32, p4: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::fillRect(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2, p3, p4) }
    fn fillRoundRect(&mut self, p1: i32, p2: i32, p3: i32, p4: i32, p5: i32, p6: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::fillRoundRect(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2, p3, p4, p5, p6) }
    fn getClipHeight(&mut self) -> i32 { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::getClipHeight(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self)) }
    fn getClipWidth(&mut self) -> i32 { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::getClipWidth(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self)) }
    fn getClipX(&mut self) -> i32 { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::getClipX(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self)) }
    fn getClipY(&mut self) -> i32 { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::getClipY(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self)) }
    fn getColor(&mut self) -> i32 { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::getColor(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self)) }
    fn getFont(&mut self) -> Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::getFont(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self)) }
    fn setClip(&mut self, p1: i32, p2: i32, p3: i32, p4: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::setClip(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2, p3, p4) }
    fn setColor(&mut self, p1: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::setColor(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1) }
    fn setFont(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>>) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::setFont(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1) }
    fn translate(&mut self, p1: i32, p2: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::translate(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2) }
    fn drawRegion(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>>, p2: i32, p3: i32, p4: i32, p5: i32, p6: i32, p7: i32, p8: i32, p9: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::drawRegion(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2, p3, p4, p5, p6, p7, p8, p9) }
    fn drawRGB(&mut self, p1: Vec<i32>, p2: i32, p3: i32, p4: i32, p5: i32, p6: i32, p7: i32, p8: bool) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::drawRGB(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2, p3, p4, p5, p6, p7, p8) }
    fn fillTriangle(&mut self, p1: i32, p2: i32, p3: i32, p4: i32, p5: i32, p6: i32) { crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics::fillTriangle(crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn::as_SwtDisplayGraphics_mut(self), p1, p2, p3, p4, p5, p6) }
}
impl crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphicsDyn for WidthGraphics {
    fn as_SwtDisplayGraphics(&self) -> &crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics { &self.base }
    fn as_SwtDisplayGraphics_mut(&mut self) -> &mut crate::org::microemu::device::swt::SwtDisplayGraphics::SwtDisplayGraphics { &mut self.base }
}


