// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::org::jbox2d::collision::AABB::AABB;
use crate::org::jbox2d::collision::Collision::Collision;
use crate::org::jbox2d::collision::Distance::Distance;
use crate::org::jbox2d::collision::TimeOfImpact::TimeOfImpact;
use crate::org::jbox2d::common::Mat22::Mat22;
use crate::org::jbox2d::common::Mat33::Mat33;
use crate::org::jbox2d::common::Rot::Rot;
use crate::org::jbox2d::common::Vec2::Vec2;
use crate::org::jbox2d::common::Vec3::Vec3;
use crate::org::jbox2d::dynamics::World::World;
use crate::org::jbox2d::dynamics::contacts::Contact::Contact;
use crate::org::jbox2d::pooling::IDynamicStack::IDynamicStack;
use crate::org::jbox2d::pooling::IWorldPool::IWorldPool;
use crate::org::jbox2d::pooling::normal::DefaultWorldPool::DefaultWorldPool;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Keep solver scratch objects scoped to one Box2D step. 
pub struct GDPhysicsPool {
    pub pool: Option<Rc<RefCell<DefaultWorldPool>>>,
    pub rotationStack: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub vectorStack: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub rotations: i32,
    pub vectors: i32,
}

// impl IWorldPool for GDPhysicsPool with the methods of the trait

impl GDPhysicsPool {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            pool: None,
            rotationStack: None,
            vectorStack: None,
            rotations: 0,
            vectors: 0,
        };
        this.pool = DefaultWorldPool::new(unsafe { crate::org::jbox2d::dynamics::World::World_WORLD_POOL_SIZE.clone() }.clone(), unsafe { crate::org::jbox2d::dynamics::World::World_WORLD_POOL_CONTAINER_SIZE.clone() }.clone());
        this.rotationStack = ArrayList::new();
        this.vectorStack = ArrayList::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn step(&mut self, mut world: Option<Rc<RefCell<World>>>, mut seconds: f32, mut velocityIterations: i32, mut positionIterations: i32) {
        let mut startRotations: i32 = self.rotations.clone();
        let mut startVectors: i32 = self.vectors.clone();
        jcall!(world).step(seconds.clone(), velocityIterations.clone(), positionIterations.clone());
        if self.rotations > startRotations {
            { let java_arguments = (self.rotations - startRotations,); self.pushRot(java_arguments.0) };
        }
        if self.vectors > startVectors {
            { let java_arguments = (self.vectors - startVectors,); self.pushVec2(java_arguments.0) };
        }
    }
    

    pub fn popRot(&mut self) -> Option<Rc<RefCell<Rot>>> {
        if self.rotations == jcall!(self.rotationStack).size() {
            jcall!(self.rotationStack).add(crate::java_into_object(Rot::new()));
        }
        return jcall!(self.rotationStack).get({ let value = self.rotations; self.rotations += 1; value });
    }
    

    pub fn pushRot(&mut self, mut count: i32) {
        if count < 0 || count > self.rotations {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Rotation pool underflow"))));
        }
        self.rotations -= count.clone();
    }
    

    pub fn popVec2(&mut self) -> Option<Rc<RefCell<Vec2>>> {
        if self.vectors == jcall!(self.vectorStack).size() {
            jcall!(self.vectorStack).add(crate::java_into_object(Vec2::new()));
        }
        return jcall!(self.vectorStack).get({ let value = self.vectors; self.vectors += 1; value });
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn popVec21(&mut self, mut count: i32) -> Vec<Option<Rc<RefCell<Vec2>>>> {
        let mut values: Vec<Option<Rc<RefCell<Vec2>>>> = vec![None; (count) as usize];
        for index in (0..count) {
            values[(index) as usize] = self.popVec2();
        }
        return values.clone();
    }
    

    pub fn pushVec2(&mut self, mut count: i32) {
        if count < 0 || count > self.vectors {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Vector pool underflow"))));
        }
        self.vectors -= count.clone();
    }
    

    pub fn getPolyContactStack(&mut self) -> Option<Rc<RefCell<IDynamicStack<Option<Rc<RefCell<Contact>>>>>>> {
        return jcall!(self.pool).getPolyContactStack();
    }
    

    pub fn getCircleContactStack(&mut self) -> Option<Rc<RefCell<IDynamicStack<Option<Rc<RefCell<Contact>>>>>>> {
        return jcall!(self.pool).getCircleContactStack();
    }
    

    pub fn getPolyCircleContactStack(&mut self) -> Option<Rc<RefCell<IDynamicStack<Option<Rc<RefCell<Contact>>>>>>> {
        return jcall!(self.pool).getPolyCircleContactStack();
    }
    

    pub fn getEdgeCircleContactStack(&mut self) -> Option<Rc<RefCell<IDynamicStack<Option<Rc<RefCell<Contact>>>>>>> {
        return jcall!(self.pool).getEdgeCircleContactStack();
    }
    

    pub fn getEdgePolyContactStack(&mut self) -> Option<Rc<RefCell<IDynamicStack<Option<Rc<RefCell<Contact>>>>>>> {
        return jcall!(self.pool).getEdgePolyContactStack();
    }
    

    pub fn getChainCircleContactStack(&mut self) -> Option<Rc<RefCell<IDynamicStack<Option<Rc<RefCell<Contact>>>>>>> {
        return jcall!(self.pool).getChainCircleContactStack();
    }
    

    pub fn getChainPolyContactStack(&mut self) -> Option<Rc<RefCell<IDynamicStack<Option<Rc<RefCell<Contact>>>>>>> {
        return jcall!(self.pool).getChainPolyContactStack();
    }
    

    pub fn popVec3(&mut self) -> Option<Rc<RefCell<Vec3>>> {
        return jcall!(self.pool).popVec3();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn popVec31(&mut self, mut count: i32) -> Vec<Option<Rc<RefCell<Vec3>>>> {
        return jcall!(self.pool).popVec3(count.clone());
    }
    

    pub fn pushVec3(&mut self, mut count: i32) {
        jcall!(self.pool).pushVec3(count.clone());
    }
    

    pub fn popMat22(&mut self) -> Option<Rc<RefCell<Mat22>>> {
        return jcall!(self.pool).popMat22();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn popMat221(&mut self, mut count: i32) -> Vec<Option<Rc<RefCell<Mat22>>>> {
        return jcall!(self.pool).popMat22(count.clone());
    }
    

    pub fn pushMat22(&mut self, mut count: i32) {
        jcall!(self.pool).pushMat22(count.clone());
    }
    

    pub fn popMat33(&mut self) -> Option<Rc<RefCell<Mat33>>> {
        return jcall!(self.pool).popMat33();
    }
    

    pub fn pushMat33(&mut self, mut count: i32) {
        jcall!(self.pool).pushMat33(count.clone());
    }
    

    pub fn popAABB(&mut self) -> Option<Rc<RefCell<AABB>>> {
        return jcall!(self.pool).popAABB();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn popAABB1(&mut self, mut count: i32) -> Vec<Option<Rc<RefCell<AABB>>>> {
        return jcall!(self.pool).popAABB(count.clone());
    }
    

    pub fn pushAABB(&mut self, mut count: i32) {
        jcall!(self.pool).pushAABB(count.clone());
    }
    

    pub fn getCollision(&mut self) -> Option<Rc<RefCell<Collision>>> {
        return jcall!(self.pool).getCollision();
    }
    

    pub fn getTimeOfImpact(&mut self) -> Option<Rc<RefCell<TimeOfImpact>>> {
        return jcall!(self.pool).getTimeOfImpact();
    }
    

    pub fn getDistance(&mut self) -> Option<Rc<RefCell<Distance>>> {
        return jcall!(self.pool).getDistance();
    }
    

    pub fn getFloatArray(&mut self, mut count: i32) -> Vec<f32> {
        return jcall!(self.pool).getFloatArray(count.clone());
    }
    

    pub fn getIntArray(&mut self, mut count: i32) -> Vec<i32> {
        return jcall!(self.pool).getIntArray(count.clone());
    }
    

    pub fn getVec2Array(&mut self, mut count: i32) -> Vec<Option<Rc<RefCell<Vec2>>>> {
        return jcall!(self.pool).getVec2Array(count.clone());
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            pool: None,
            rotationStack: None,
            vectorStack: None,
            rotations: 0,
            vectors: 0,
        }
    }
}

