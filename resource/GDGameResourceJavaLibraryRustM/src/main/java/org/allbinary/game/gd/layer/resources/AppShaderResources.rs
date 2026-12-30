// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
// Generated Code Do Not Modify
// package org.allbinary.game.gd.layer.resources
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct AppShaderResources {
    pub LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER: String,
    pub LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER: String,
    pub VERTEX_ARRAY: Vec<String>,
    pub FRAGMENT_ARRAY: Vec<String>,
}

pub static AppShaderResources_instance: crate::JavaStatic<Option<Rc<RefCell<AppShaderResources>>>> = crate::JavaStatic::new(|| AppShaderResources::new());

impl AppShaderResources {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER: String::new(),
            LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER: String::new(),
            VERTEX_ARRAY: Vec::new(),
            FRAGMENT_ARRAY: Vec::new(),
        };
        this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = String::from("like2_fixed_pipeline_lighting_vertex_shader_glsl");
        this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = String::from("like2_fixed_pipeline_lighting_fragment_shader_glsl");
        this.VERTEX_ARRAY = vec![this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER.clone()];
        this.FRAGMENT_ARRAY = vec![this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER.clone()];
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<AppShaderResources>>> {
        return AppShaderResources_instance.with(Clone::clone).clone();
    }
    

    pub fn getVertexShader(&mut self, mut shaderIndex: i32) -> String {
        return self.VERTEX_ARRAY[(shaderIndex) as usize].clone();
    }
    

    pub fn getFragmentShader(&mut self, mut shaderIndex: i32) -> String {
        return self.FRAGMENT_ARRAY[(shaderIndex) as usize].clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER: String::new(),
            LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER: String::new(),
            VERTEX_ARRAY: Vec::new(),
            FRAGMENT_ARRAY: Vec::new(),
        }
    }
}

