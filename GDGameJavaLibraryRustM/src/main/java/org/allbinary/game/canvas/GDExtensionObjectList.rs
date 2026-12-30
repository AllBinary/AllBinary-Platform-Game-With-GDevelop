// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory;
use crate::org::allbinary::game::layer::GDWorldImage::GDWorldImage;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::java::lang::Exception::*;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Creation bindings for an object-list parameter, including when the live list is empty. 
pub struct GDExtensionObjectList {
    pub layout: i32,
    pub name: String,
    pub objects: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn>>>,
    pub layers: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactoryDyn>>>,
    pub width: i32,
    pub height: i32,
    pub scale: f32,
    pub instances: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub sequence: i32,
}


impl GDExtensionObjectList {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut layout: i32, mut name: String, mut objects: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn>>>, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactoryDyn>>>, mut instances: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut width: i32, mut height: i32, mut scale: f32) -> Self {
        let mut this = Self {
            layout: 0,
            name: String::new(),
            objects: None,
            layers: None,
            width: 0,
            height: 0,
            scale: 0.0_f32,
            instances: None,
            sequence: 0,
        };
        this.layout = layout.clone();
        this.name = name.clone();
        this.objects = objects.clone();
        this.layers = layers.clone();
        this.instances = instances.clone();
        this.width = width.clone();
        this.height = height.clone();
        this.scale = scale.clone();
        this.sequence = { let java_value = ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(instances)) }).clone(); java_value };
        this
    }

    pub fn new(mut layout: i32, mut name: String, mut objects: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactoryDyn>>>, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactoryDyn>>>, mut instances: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut width: i32, mut height: i32, mut scale: f32) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(layout, name, objects, layers, instances, width, height, scale))))
    }
    

    // throws Exception
    pub fn createGrid(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut rows: i32, mut columns: i32, mut x: f64, mut y: f64, mut rowSpacing: f64, mut columnSpacing: f64, mut batch: String, mut layer: String, mut depth: i32) {
        let mut stepX: f64 = ((self.width) as f64) + columnSpacing;
        let mut stepY: f64 = ((self.height) as f64) + rowSpacing;
        let mut creation: i32 = 0;
        for row in (0..rows) {
            for column in (0..columns) {
                let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = self.create(state.clone(), (((x + ((column) as f64) * stepX)) as i32), (((y + ((row) as f64) * stepY)) as i32), layer.clone());
                jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("RowID"), crate::java_into_object(row + 1));
                jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("ColumnID"), crate::java_into_object(column + 1));
                jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("CreationID"), crate::java_into_object({ creation += 1; creation }));
                jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("BatchID"), crate::java_into_object(batch.clone()));
                if depth != 0 {
                    jcall!(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder = ({ let java_field = jcall!(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().placementDepthBase.clone(); java_field }) + depth;
                    { let java_arguments = (0, 0, ({ let java_field = jcall!(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder.clone(); java_field }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(item)) },); crate::org::allbinary::layer::Layer::LayerDyn::moveDXYZ(jcall!(item), java_arguments.0, java_arguments.1, java_arguments.2) };
                    jcall!(state).updateDepth(item.clone());
                }
            }
        }
    }
    

    // throws Exception
    pub fn fill(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut rowSpacing: f64, mut columnSpacing: f64, mut layer: String, mut depth: i32) {
        let mut stepX: f64 = ((self.width) as f64) + columnSpacing;
        let mut stepY: f64 = ((self.height) as f64) + rowSpacing;
        if stepX <= 0.0 || stepY <= 0.0 {
            return;
        }
        let mut columns: i32 = ((((((({ let java_field = jcall!(target).as_GDObject_mut().width.clone(); java_field })) as f64) / stepX) as f64).floor()) as i32);
        let mut rows: i32 = ((((((({ let java_field = jcall!(target).as_GDObject_mut().height.clone(); java_field })) as f64) / stepY) as f64).floor()) as i32);
        for row in (0..rows) {
            for column in (0..columns) {
                let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_arguments = (state.clone(), { let java_argument = jcall!(target).X() + (((((column) as f64) * stepX)) as i32); java_argument }, jcall!(target).Y() + (((((row) as f64) * stepY)) as i32), layer.clone(),); self.create(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
                jcall!(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder = ({ let java_field = jcall!(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().placementDepthBase.clone(); java_field }) + depth;
                { let java_arguments = (0, 0, ({ let java_field = jcall!(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().zOrder.clone(); java_field }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(item)) },); crate::org::allbinary::layer::Layer::LayerDyn::moveDXYZ(jcall!(item), java_arguments.0, java_arguments.1, java_arguments.2) };
                jcall!(state).updateDepth(item.clone());
            }
        }
    }
    

    // throws Exception
    pub fn create(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut x: i32, mut y: i32, mut layer: String) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> {
        return { let java_arguments = (state.clone(), x.clone(), y.clone(), layer.clone(), self.width.clone(), self.height.clone(), crate::org::allbinary::game::layout::GDObject::GDObject_NO_SHARED_FRAME.with(Clone::clone).clone(),); self.createSized(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6) };
    }
    

    // throws Exception
    pub fn createSized(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut x: i32, mut y: i32, mut layer: String, mut width: i32, mut height: i32, mut frame: Vec<Option<Rc<RefCell<GDWorldImage>>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> {
        let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = jcall!(self.objects).get(width.clone(), height.clone(), self.name.clone());
        jcall!(anyType).as_GDObject_mut().sharedFrame = frame.clone();
        { let java_receiver = anyType.clone(); let java_arguments = (String::from(""), x.clone(), y.clone(), jcall!(state).creationDepth(layer.clone()),); jcall!(java_receiver).as_GDObject_mut().set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
        jcall!(anyType).as_GDObject_mut().gdLayerName = layer.clone();
        jcall!(anyType).as_GDObject_mut().placementDepthBase = jcall!(state).layerDepthOffset(layer.clone());
        let mut instance: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = jcall!(self.layers).create(self.layout.clone(), format!("{}{}", format!("{}{}", self.name, String::from("_extension_")), { let value = self.sequence; self.sequence += 1; value }), anyType.clone(), self.scale.clone(), self.scale.clone(), crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS.with(Clone::clone).clone());
        jcall!(instance).setAllBinaryGameLayerManager(({ let java_field = jcall!(state).layerManager.clone(); java_field }).clone());
        jcall!(instance).updateGDObject(0_i64.clone());
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(instance.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.instances), java_arguments.0) };
        jcall!(({ let java_field = jcall!(state).layerManager.clone(); java_field })).insert(instance.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>));
        return instance.clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            layout: 0,
            name: String::new(),
            objects: None,
            layers: None,
            width: 0,
            height: 0,
            scale: 0.0_f32,
            instances: None,
            sequence: 0,
        }
    }
}

