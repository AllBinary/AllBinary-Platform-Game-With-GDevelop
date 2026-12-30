// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::gdevelop::extensions::GDPlatformExtension::GDPlatformExtension;
use crate::org::allbinary::gdevelop::project::GDProjectBehavior::GDProjectBehavior;
use crate::org::allbinary::gdevelop::project::GDProjectBehaviorsSharedData::GDProjectBehaviorsSharedData;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::util::ABHashMap::ABHashMap;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use super::GDParameterFactory::GDParameterFactory;
use super::GDInstructionMetadata::GDInstructionMetadata;
use super::GDExpressionMetadata::GDExpressionMetadata;
use super::GDMultipleInstructionMetadata::GDMultipleInstructionMetadata;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDBehaviorMetadata {
    pub commonSeps: Option<Rc<RefCell<CommonSeps>>>,
    pub parameterFactory: Option<Rc<RefCell<GDParameterFactory>>>,
    pub extensionNamespace: String,
    pub aname: String,
    pub fullname: String,
    pub defaultName: String,
    pub description: String,
    pub group: String,
    pub icon24x24: String,
    pub className: String,
    pub behavior: Option<Rc<RefCell<GDProjectBehavior>>>,
    pub behaviorsSharedData: Option<Rc<RefCell<GDProjectBehaviorsSharedData>>>,
    pub conditionInstructionMetadataList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub actionInstructionMetadataList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub nameToConditionInstructionMetadataMap: Option<Rc<RefCell<ABHashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub nameToActionInstructionMetadataMap: Option<Rc<RefCell<ABHashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub nameToExpressionMetadataMap: Option<Rc<RefCell<ABHashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub nameToStrExpressionMetadataMap: Option<Rc<RefCell<ABHashMap<crate::JavaObject, crate::JavaObject>>>>,
}

pub static GDBehaviorMetadata_RETURN_: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("Return "));
pub static GDBehaviorMetadata_COMPARE_: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("Compare "));

impl GDBehaviorMetadata {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut extensionNamespace: String, mut name: String, mut fullname: String, mut defaultName: String, mut description: String, mut group: String, mut icon24x24: String, mut className: String, mut behavior: Option<Rc<RefCell<GDProjectBehavior>>>, mut behaviorsSharedData: Option<Rc<RefCell<GDProjectBehaviorsSharedData>>>) -> Self {
        let mut this = Self {
            commonSeps: None,
            parameterFactory: None,
            extensionNamespace: String::new(),
            aname: String::new(),
            fullname: String::new(),
            defaultName: String::new(),
            description: String::new(),
            group: String::new(),
            icon24x24: String::new(),
            className: String::new(),
            behavior: None,
            behaviorsSharedData: None,
            conditionInstructionMetadataList: None,
            actionInstructionMetadataList: None,
            nameToConditionInstructionMetadataMap: None,
            nameToActionInstructionMetadataMap: None,
            nameToExpressionMetadataMap: None,
            nameToStrExpressionMetadataMap: None,
        };
        this.commonSeps = CommonSeps::getInstance();
        this.parameterFactory = GDParameterFactory::getInstance();
        this.conditionInstructionMetadataList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.actionInstructionMetadataList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.nameToConditionInstructionMetadataMap = ABHashMap::new();
        this.nameToActionInstructionMetadataMap = ABHashMap::new();
        this.nameToExpressionMetadataMap = ABHashMap::new();
        this.nameToStrExpressionMetadataMap = ABHashMap::new();
        this.extensionNamespace = extensionNamespace.clone();
        this.aname = name.clone();
        this.fullname = fullname.clone();
        this.defaultName = defaultName.clone();
        this.description = description.clone();
        this.group = group.clone();
        this.icon24x24 = icon24x24.clone();
        this.className = className.clone();
        this.behavior = behavior.clone();
        this.behaviorsSharedData = behaviorsSharedData.clone();
        this
    }

    pub fn new(mut extensionNamespace: String, mut name: String, mut fullname: String, mut defaultName: String, mut description: String, mut group: String, mut icon24x24: String, mut className: String, mut behavior: Option<Rc<RefCell<GDProjectBehavior>>>, mut behaviorsSharedData: Option<Rc<RefCell<GDProjectBehaviorsSharedData>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(extensionNamespace, name, fullname, defaultName, description, group, icon24x24, className, behavior, behaviorsSharedData))))
    }
    

    pub fn addCondition(&mut self, mut name: String, mut fullname: String, mut description: String, mut sentence: String, mut group: String, mut icon: String, mut smallicon: String) -> Option<Rc<RefCell<GDInstructionMetadata>>> {
        let mut nameWithNamespace: String = (if self.extensionNamespace.is_empty() { name.clone() } else { format!("{}{}", self.extensionNamespace, name) });
        let mut instructionMetadata: Option<Rc<RefCell<GDInstructionMetadata>>> = GDInstructionMetadata::new(self.extensionNamespace.clone(), nameWithNamespace.clone(), fullname.clone(), description.clone(), sentence.clone(), group.clone(), icon.clone(), smallicon.clone());
        jcall!(self.conditionInstructionMetadataList).add(crate::java::lang::JavaSelf::java_box_reference(instructionMetadata.clone()));
        return instructionMetadata.clone();
    }
    

    pub fn addAction(&mut self, mut name: String, mut fullname: String, mut description: String, mut sentence: String, mut group: String, mut icon: String, mut smallicon: String) -> Option<Rc<RefCell<GDInstructionMetadata>>> {
        let mut nameWithNamespace: String = (if self.extensionNamespace.is_empty() { name.clone() } else { format!("{}{}", self.extensionNamespace, name) });
        let mut instructionMetadata: Option<Rc<RefCell<GDInstructionMetadata>>> = GDInstructionMetadata::new(self.extensionNamespace.clone(), nameWithNamespace.clone(), fullname.clone(), description.clone(), sentence.clone(), group.clone(), icon.clone(), smallicon.clone());
        jcall!(self.actionInstructionMetadataList).add(crate::java::lang::JavaSelf::java_box_reference(instructionMetadata.clone()));
        return instructionMetadata.clone();
    }
    

    pub fn addScopedCondition(&mut self, mut name: String, mut fullname: String, mut description: String, mut sentence: String, mut group: String, mut icon: String, mut smallicon: String) -> Option<Rc<RefCell<GDInstructionMetadata>>> {
        let mut nameWithNamespace: String = { let mut java_text = String::new(); let java_builder = &mut java_text; java_builder.push_str(&format!("{}", self.getName())); java_builder.push_str(&format!("{}", ({ let java_field = jcall!(GDPlatformExtension::getInstance()).NAMESPACE_SEP.clone(); java_field }))); java_builder.push_str(&format!("{}", name)); java_text };
        let mut instructionMetadata: Option<Rc<RefCell<GDInstructionMetadata>>> = GDInstructionMetadata::new(self.extensionNamespace.clone(), nameWithNamespace.clone(), fullname.clone(), description.clone(), sentence.clone(), group.clone(), icon.clone(), smallicon.clone());
        jcall!(self.nameToConditionInstructionMetadataMap).put(crate::java_into_object(nameWithNamespace.clone()), crate::java::lang::JavaSelf::java_box_reference(instructionMetadata.clone()));
        return instructionMetadata.clone();
    }
    

    pub fn addScopedAction(&mut self, mut name: String, mut fullname: String, mut description: String, mut sentence: String, mut group: String, mut icon: String, mut smallicon: String) -> Option<Rc<RefCell<GDInstructionMetadata>>> {
        let mut nameWithNamespace: String = { let mut java_text = String::new(); let java_builder = &mut java_text; java_builder.push_str(&format!("{}", self.getName())); java_builder.push_str(&format!("{}", ({ let java_field = jcall!(GDPlatformExtension::getInstance()).NAMESPACE_SEP.clone(); java_field }))); java_builder.push_str(&format!("{}", name)); java_text };
        let mut instructionMetadata: Option<Rc<RefCell<GDInstructionMetadata>>> = GDInstructionMetadata::new(self.extensionNamespace.clone(), nameWithNamespace.clone(), fullname.clone(), description.clone(), sentence.clone(), group.clone(), icon.clone(), smallicon.clone());
        jcall!(self.nameToActionInstructionMetadataMap).put(crate::java_into_object(nameWithNamespace.clone()), crate::java::lang::JavaSelf::java_box_reference(instructionMetadata.clone()));
        return instructionMetadata.clone();
    }
    

    pub fn addExpression(&mut self, mut name: String, mut fullname: String, mut description: String, mut group: String, mut smallicon: String) -> Option<Rc<RefCell<GDExpressionMetadata>>> {
        let mut expressionMetadata: Option<Rc<RefCell<GDExpressionMetadata>>> = GDExpressionMetadata::new(({ let java_field = jcall!(self.parameterFactory).NUMBER.clone(); java_field }).clone(), self.extensionNamespace.clone(), name.clone(), fullname.clone(), description.clone(), group.clone(), smallicon.clone());
        jcall!(self.nameToExpressionMetadataMap).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(expressionMetadata.clone()));
        return expressionMetadata.clone();
    }
    

    pub fn addStrExpression(&mut self, mut name: String, mut fullname: String, mut description: String, mut group: String, mut smallicon: String) -> Option<Rc<RefCell<GDExpressionMetadata>>> {
        let mut expressionMetadata: Option<Rc<RefCell<GDExpressionMetadata>>> = GDExpressionMetadata::new(({ let java_field = jcall!(self.parameterFactory).STRING.clone(); java_field }).clone(), self.extensionNamespace.clone(), name.clone(), fullname.clone(), description.clone(), group.clone(), smallicon.clone());
        jcall!(self.nameToStrExpressionMetadataMap).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(expressionMetadata.clone()));
        return expressionMetadata.clone();
    }
    

    pub fn addExpressionAndConditionAndAction(&mut self, mut r#type: String, mut name: String, mut fullname: String, mut descriptionSubject: String, mut sentenceName: String, mut group: String, mut icon: String) -> Option<Rc<RefCell<GDMultipleInstructionMetadata>>> {
        let mut expression: Option<Rc<RefCell<GDExpressionMetadata>>> = (if (r#type == ({ let java_field = jcall!(self.parameterFactory).NUMBER.clone(); java_field })) { { let java_arguments = (name.clone(), fullname.clone(), { let java_argument = { let mut java_text = String::new(); let java_builder = &mut java_text; java_builder.push_str(&format!("{}", GDBehaviorMetadata_RETURN_.with(Clone::clone))); java_builder.push_str(&format!("{}", descriptionSubject)); java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).PERIOD.clone(); java_field }))); java_text }; java_argument }, group.clone(), icon.clone(),); self.addExpression(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) } } else { { let java_arguments = (name.clone(), fullname.clone(), { let java_argument = { let mut java_text = String::new(); let java_builder = &mut java_text; java_builder.push_str(&format!("{}", GDBehaviorMetadata_RETURN_.with(Clone::clone))); java_builder.push_str(&format!("{}", descriptionSubject)); java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).PERIOD.clone(); java_field }))); java_text }; java_argument }, group.clone(), icon.clone(),); self.addStrExpression(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) } });
        let mut conditionInstructionMetadata: Option<Rc<RefCell<GDInstructionMetadata>>> = { let java_arguments = (name.clone(), fullname.clone(), { let java_argument = { let mut java_text = String::new(); let java_builder = &mut java_text; java_builder.push_str(&format!("{}", GDBehaviorMetadata_COMPARE_.with(Clone::clone))); java_builder.push_str(&format!("{}", descriptionSubject)); java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).PERIOD.clone(); java_field }))); java_text }; java_argument }, sentenceName.clone(), group.clone(), icon.clone(), icon.clone(),); self.addScopedCondition(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6) };
        let mut actionInstructionMetadata: Option<Rc<RefCell<GDInstructionMetadata>>> = { let java_arguments = (format!("{}{}", String::from("Set"), name), fullname.clone(), { let java_argument = { let mut java_text = String::new(); let java_builder = &mut java_text; java_builder.push_str(&format!("{}", GDBehaviorMetadata_COMPARE_.with(Clone::clone))); java_builder.push_str(&format!("{}", descriptionSubject)); java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).PERIOD.clone(); java_field }))); java_text }; java_argument }, sentenceName.clone(), group.clone(), icon.clone(), icon.clone(),); self.addScopedAction(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6) };
        return GDMultipleInstructionMetadata::new(expression.clone(), conditionInstructionMetadata.clone(), actionInstructionMetadata.clone());
    }
    

    pub fn getName(&mut self) -> String {
        return ({ let java_field = jcall!(self.behavior).r#type.clone(); java_field }).clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            commonSeps: None,
            parameterFactory: None,
            extensionNamespace: String::new(),
            aname: String::new(),
            fullname: String::new(),
            defaultName: String::new(),
            description: String::new(),
            group: String::new(),
            icon24x24: String::new(),
            className: String::new(),
            behavior: None,
            behaviorsSharedData: None,
            conditionInstructionMetadataList: None,
            actionInstructionMetadataList: None,
            nameToConditionInstructionMetadataMap: None,
            nameToActionInstructionMetadataMap: None,
            nameToExpressionMetadataMap: None,
            nameToStrExpressionMetadataMap: None,
        }
    }
}

