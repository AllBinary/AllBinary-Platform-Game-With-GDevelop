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
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDPhysicsPool
impl crate::java::lang::JavaCycles::JavaTrace for GDPhysicsPool {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.pool, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.rotationStack, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.vectorStack, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.pool);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.rotationStack);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.vectorStack);
    }
}

impl IWorldPool for GDPhysicsPool {
    fn getPolyContactStack(&mut self) -> Option<Rc<RefCell<dyn IDynamicStack<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::contacts::Contact::ContactDyn>>>>>>> { Self::getPolyContactStack(self) }
    fn getCircleContactStack(&mut self) -> Option<Rc<RefCell<dyn IDynamicStack<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::contacts::Contact::ContactDyn>>>>>>> { Self::getCircleContactStack(self) }
    fn getPolyCircleContactStack(&mut self) -> Option<Rc<RefCell<dyn IDynamicStack<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::contacts::Contact::ContactDyn>>>>>>> { Self::getPolyCircleContactStack(self) }
    fn getEdgeCircleContactStack(&mut self) -> Option<Rc<RefCell<dyn IDynamicStack<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::contacts::Contact::ContactDyn>>>>>>> { Self::getEdgeCircleContactStack(self) }
    fn getEdgePolyContactStack(&mut self) -> Option<Rc<RefCell<dyn IDynamicStack<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::contacts::Contact::ContactDyn>>>>>>> { Self::getEdgePolyContactStack(self) }
    fn getChainCircleContactStack(&mut self) -> Option<Rc<RefCell<dyn IDynamicStack<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::contacts::Contact::ContactDyn>>>>>>> { Self::getChainCircleContactStack(self) }
    fn getChainPolyContactStack(&mut self) -> Option<Rc<RefCell<dyn IDynamicStack<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::contacts::Contact::ContactDyn>>>>>>> { Self::getChainPolyContactStack(self) }
    fn popVec2(&mut self) -> Option<Rc<RefCell<Vec2>>> { Self::popVec2(self) }
    fn popVec2Array(&mut self, mut count: i32) -> Vec<Option<Rc<RefCell<Vec2>>>> { Self::popVec2Array(self, count) }
    fn pushVec2(&mut self, mut count: i32) { Self::pushVec2(self, count) }
    fn popVec3(&mut self) -> Option<Rc<RefCell<Vec3>>> { Self::popVec3(self) }
    fn popVec3Array(&mut self, mut count: i32) -> Vec<Option<Rc<RefCell<Vec3>>>> { Self::popVec3Array(self, count) }
    fn pushVec3(&mut self, mut count: i32) { Self::pushVec3(self, count) }
    fn popMat22(&mut self) -> Option<Rc<RefCell<Mat22>>> { Self::popMat22(self) }
    fn popMat22Array(&mut self, mut count: i32) -> Vec<Option<Rc<RefCell<Mat22>>>> { Self::popMat22Array(self, count) }
    fn pushMat22(&mut self, mut count: i32) { Self::pushMat22(self, count) }
    fn popMat33(&mut self) -> Option<Rc<RefCell<Mat33>>> { Self::popMat33(self) }
    fn pushMat33(&mut self, mut count: i32) { Self::pushMat33(self, count) }
    fn popAABB(&mut self) -> Option<Rc<RefCell<AABB>>> { Self::popAABB(self) }
    fn popAABBArray(&mut self, mut count: i32) -> Vec<Option<Rc<RefCell<AABB>>>> { Self::popAABBArray(self, count) }
    fn pushAABB(&mut self, mut count: i32) { Self::pushAABB(self, count) }
    fn popRot(&mut self) -> Option<Rc<RefCell<Rot>>> { Self::popRot(self) }
    fn pushRot(&mut self, mut count: i32) { Self::pushRot(self, count) }
    fn getCollision(&mut self) -> Option<Rc<RefCell<Collision>>> { Self::getCollision(self) }
    fn getTimeOfImpact(&mut self) -> Option<Rc<RefCell<TimeOfImpact>>> { Self::getTimeOfImpact(self) }
    fn getDistance(&mut self) -> Option<Rc<RefCell<Distance>>> { Self::getDistance(self) }
    fn getFloatArray(&mut self, mut count: i32) -> Vec<f32> { Self::getFloatArray(self, count) }
    fn getIntArray(&mut self, mut count: i32) -> Vec<i32> { Self::getIntArray(self, count) }
    fn getVec2Array(&mut self, mut count: i32) -> Vec<Option<Rc<RefCell<Vec2>>>> { Self::getVec2Array(self, count) }
}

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
        this.pool = DefaultWorldPool::new(crate::org::jbox2d::dynamics::World::World_WORLD_POOL_SIZE.with(Clone::clone).clone(), crate::org::jbox2d::dynamics::World::World_WORLD_POOL_CONTAINER_SIZE.with(Clone::clone).clone());
        this.rotationStack = ArrayList::new();
        this.vectorStack = ArrayList::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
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
            jcall!(self.rotationStack).add(crate::java::lang::JavaSelf::java_box_reference(Rot::new()));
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
            jcall!(self.vectorStack).add(crate::java::lang::JavaSelf::java_box_reference(Vec2::new()));
        }
        return jcall!(self.vectorStack).get({ let value = self.vectors; self.vectors += 1; value });
    }
    

    pub fn popVec2Array(&mut self, mut count: i32) -> Vec<Option<Rc<RefCell<Vec2>>>> {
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
    

    pub fn getPolyContactStack(&mut self) -> Option<Rc<RefCell<dyn IDynamicStack<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::contacts::Contact::ContactDyn>>>>>>> {
        return jcall!(self.pool).getPolyContactStack();
    }
    

    pub fn getCircleContactStack(&mut self) -> Option<Rc<RefCell<dyn IDynamicStack<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::contacts::Contact::ContactDyn>>>>>>> {
        return jcall!(self.pool).getCircleContactStack();
    }
    

    pub fn getPolyCircleContactStack(&mut self) -> Option<Rc<RefCell<dyn IDynamicStack<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::contacts::Contact::ContactDyn>>>>>>> {
        return jcall!(self.pool).getPolyCircleContactStack();
    }
    

    pub fn getEdgeCircleContactStack(&mut self) -> Option<Rc<RefCell<dyn IDynamicStack<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::contacts::Contact::ContactDyn>>>>>>> {
        return jcall!(self.pool).getEdgeCircleContactStack();
    }
    

    pub fn getEdgePolyContactStack(&mut self) -> Option<Rc<RefCell<dyn IDynamicStack<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::contacts::Contact::ContactDyn>>>>>>> {
        return jcall!(self.pool).getEdgePolyContactStack();
    }
    

    pub fn getChainCircleContactStack(&mut self) -> Option<Rc<RefCell<dyn IDynamicStack<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::contacts::Contact::ContactDyn>>>>>>> {
        return jcall!(self.pool).getChainCircleContactStack();
    }
    

    pub fn getChainPolyContactStack(&mut self) -> Option<Rc<RefCell<dyn IDynamicStack<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::contacts::Contact::ContactDyn>>>>>>> {
        return jcall!(self.pool).getChainPolyContactStack();
    }
    

    pub fn popVec3(&mut self) -> Option<Rc<RefCell<Vec3>>> {
        return jcall!(self.pool).popVec3();
    }
    

    pub fn popVec3Array(&mut self, mut count: i32) -> Vec<Option<Rc<RefCell<Vec3>>>> {
        return jcall!(self.pool).popVec3Array(count.clone());
    }
    

    pub fn pushVec3(&mut self, mut count: i32) {
        jcall!(self.pool).pushVec3(count.clone());
    }
    

    pub fn popMat22(&mut self) -> Option<Rc<RefCell<Mat22>>> {
        return jcall!(self.pool).popMat22();
    }
    

    pub fn popMat22Array(&mut self, mut count: i32) -> Vec<Option<Rc<RefCell<Mat22>>>> {
        return jcall!(self.pool).popMat22Array(count.clone());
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
    

    pub fn popAABBArray(&mut self, mut count: i32) -> Vec<Option<Rc<RefCell<AABB>>>> {
        return jcall!(self.pool).popAABBArray(count.clone());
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

