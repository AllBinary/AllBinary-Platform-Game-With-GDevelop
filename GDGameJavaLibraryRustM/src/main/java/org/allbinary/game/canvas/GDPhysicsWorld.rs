// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::HashMap::HashMap;
use crate::java::util::IdentityHashMap::IdentityHashMap;
use crate::java::util::Iterator::Iterator;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::jbox2d::collision::shapes::CircleShape::CircleShape;
use crate::org::jbox2d::collision::shapes::PolygonShape::PolygonShape;
use crate::org::jbox2d::common::Vec2::Vec2;
use crate::org::jbox2d::dynamics::Body::Body;
use crate::org::jbox2d::dynamics::BodyDef::BodyDef;
use crate::org::jbox2d::dynamics::BodyType::BodyType;
use crate::org::jbox2d::dynamics::FixtureDef::FixtureDef;
use crate::org::jbox2d::dynamics::World::World;
use crate::org::jbox2d::dynamics::joints::FrictionJointDef::FrictionJointDef;
use crate::org::jbox2d::dynamics::joints::GearJointDef::GearJointDef;
use crate::org::jbox2d::dynamics::joints::Joint::Joint;
use crate::org::jbox2d::dynamics::joints::PrismaticJoint::PrismaticJoint;
use crate::org::jbox2d::dynamics::joints::RevoluteJoint::RevoluteJoint;
use crate::org::jbox2d::dynamics::joints::WheelJoint::WheelJoint;
use crate::org::jbox2d::dynamics::joints::MouseJoint::MouseJoint;
use crate::org::jbox2d::dynamics::joints::MouseJointDef::MouseJointDef;
use crate::org::jbox2d::dynamics::joints::RevoluteJointDef::RevoluteJointDef;
use crate::java::lang::Exception::*;
use super::GDPhysicsPool::GDPhysicsPool;
use super::GDPhysicsContacts::GDPhysicsContacts;
use super::GDInstruction::GDInstruction;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// One Box2D world per active scene. Only layouts with Physics2 request this class. 
pub struct GDPhysicsWorld {
    pub pool: Option<Rc<RefCell<GDPhysicsPool>>>,
    pub world: Option<Rc<RefCell<World>>>,
    pub fixed: Option<Rc<RefCell<Body>>>,
    pub bodies: Option<Rc<RefCell<IdentityHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<Entry>>>>>>>,
    pub contactQueries: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub joints: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub cameraTargets: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub templates: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub sequence: i32,
    pub scale: f32,
    pub rate: f64,
    pub frame: i32,
    pub drives: Option<Rc<RefCell<IdentityHashMap<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>>, Option<Rc<RefCell<Drive>>>>>>>,
    pub inverseStep: f32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDPhysicsWorld
impl crate::java::lang::JavaCycles::JavaTrace for GDPhysicsWorld {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.pool, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.world, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.fixed, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.bodies, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.contactQueries, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.joints, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.cameraTargets, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.templates, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.drives, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.pool);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.world);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.fixed);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.bodies);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.contactQueries);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.joints);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.cameraTargets);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.templates);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.drives);
    }
}


impl GDPhysicsWorld {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            pool: None,
            world: None,
            fixed: None,
            bodies: None,
            contactQueries: None,
            joints: None,
            cameraTargets: None,
            templates: None,
            sequence: 0,
            scale: 0.0_f32,
            rate: 0.0,
            frame: 0,
            drives: None,
            inverseStep: 0.0_f32,
        };
        this.pool = GDPhysicsPool::new();
        this.world = World::withPool(Vec2::of(0.0_f32.clone(), 9.8_f32), this.pool.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::pooling::IWorldPool::IWorldPool>>));
        this.fixed = jcall!(this.world).createBody(BodyDef::new());
        this.bodies = IdentityHashMap::new();
        this.contactQueries = ArrayList::new();
        this.joints = HashMap::new();
        this.cameraTargets = HashMap::new();
        this.templates = HashMap::new();
        this.scale = 100.0_f32;
        this.rate = 1.0;
        this.drives = IdentityHashMap::new();
        this.inverseStep = 60.0_f32;
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn followCamera(&mut self, mut name: String, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(self.cameraTargets).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(layer.clone()));
    }
    

    pub fn timeScale(&mut self) -> f64 {
        return self.rate.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn timeScale1(&mut self, mut rate: f64) {
        if rate >= 0.0 {
            self.rate = rate.clone();
        }
    }
    

    pub fn gravity(&mut self, mut x: f64, mut y: f64) {
        { let java_receiver = self.world.clone(); let java_arguments = (Vec2::of(((x) as f32), ((y) as f32)),); jcall!(java_receiver).setGravity(java_arguments.0); };
        {
            let java_iterable = (jcall!(self.bodies).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut entry: Option<Rc<RefCell<Entry>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).setAwake(true);
            }
        }
    }
    

    pub fn ready(&mut self) -> bool {
        return self.frame > 0;
    }
    

    pub fn restorePlacement(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if !jcall!(self.bodies).containsKey(layer.clone()) {
            return;
        }
        let mut entry: Option<Rc<RefCell<Entry>>> = jcall!(self.bodies).get(layer.clone());
        let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        jcall!(entry).x = jcall!(anyType).X();
        jcall!(entry).y = jcall!(anyType).Y();
        jcall!(entry).angle = jcall!(anyType).Angle();
        { let java_receiver = ({ let java_field = jcall!(entry).body.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.center(anyType.clone()); java_argument }, ((((({ let java_field = jcall!(entry).angle.clone(); java_field }).clone()) as f64).to_radians()) as f32),); jcall!(java_receiver).setTransform(java_arguments.0, java_arguments.1); };
        jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).setLinearVelocity(Vec2::new());
        jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).setAngularVelocity(0.0_f32.clone());
        jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).setAwake(true);
    }
    

    pub fn begin(&mut self, mut scale: f64, mut gravityX: f64, mut gravityY: f64) {
        jcall!(self.cameraTargets).clear();
        if self.frame == 0 {
            self.scale = (if scale > 0.0 { ((scale) as f32) } else { ((100) as f32) });
            { let java_receiver = self.world.clone(); let java_arguments = (Vec2::of(((gravityX) as f32), ((gravityY) as f32)),); jcall!(java_receiver).setGravity(java_arguments.0); };
            jcall!(self.world).setAutoClearForces(false);
        }
        self.frame += 1;
    }
    

    // throws Exception
    pub fn bind(&mut self, mut layers: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut name: String, mut bodyType: String, mut shape: String, mut width: f64, mut height: f64, mut offsetX: f64, mut offsetY: f64, mut density: f64, mut friction: f64, mut restitution: f64, mut gravityScale: f64, mut linearDamping: f64, mut angularDamping: f64, mut fixedRotation: bool, mut bullet: bool, mut canSleep: bool, mut category: i32, mut mask: i32, mut draggable: bool, mut button: String, mut force: f64, mut frequency: f64, mut damping: f64) {
        if !jcall!(self.templates).containsKey(crate::java_into_object(name.clone())) {
            let mut config: Option<Rc<RefCell<Config>>> = Config::new();
            jcall!(({ let java_field = jcall!(config).body.clone(); java_field })).r#type = (if (String::from("Static") == bodyType.clone()) { crate::org::jbox2d::dynamics::BodyType::BodyType_STATIC.with(Clone::clone).clone() } else { (if (String::from("Kinematic") == bodyType.clone()) { crate::org::jbox2d::dynamics::BodyType::BodyType_KINEMATIC.with(Clone::clone).clone() } else { crate::org::jbox2d::dynamics::BodyType::BodyType_DYNAMIC.with(Clone::clone).clone() }) });
            jcall!(({ let java_field = jcall!(config).body.clone(); java_field })).bullet = bullet.clone();
            jcall!(({ let java_field = jcall!(config).body.clone(); java_field })).fixedRotation = fixedRotation.clone();
            jcall!(({ let java_field = jcall!(config).body.clone(); java_field })).allowSleep = canSleep.clone();
            jcall!(({ let java_field = jcall!(config).body.clone(); java_field })).gravityScale = ((gravityScale) as f32);
            jcall!(({ let java_field = jcall!(config).body.clone(); java_field })).linearDamping = ((linearDamping) as f32);
            jcall!(({ let java_field = jcall!(config).body.clone(); java_field })).angularDamping = ((angularDamping) as f32);
            jcall!(({ let java_field = jcall!(({ let java_field = jcall!(config).fixture.clone(); java_field })).filter.clone(); java_field })).categoryBits = category.clone();
            jcall!(({ let java_field = jcall!(({ let java_field = jcall!(config).fixture.clone(); java_field })).filter.clone(); java_field })).maskBits = mask.clone();
            jcall!(({ let java_field = jcall!(config).fixture.clone(); java_field })).density = ((((0) as f64).max((density) as f64)) as f32);
            jcall!(({ let java_field = jcall!(config).fixture.clone(); java_field })).friction = ((((0) as f64).max((friction) as f64)) as f32);
            jcall!(({ let java_field = jcall!(config).fixture.clone(); java_field })).restitution = ((((0) as f64).max((restitution) as f64)) as f32);
            jcall!(config).circle = (String::from("Circle") == shape.clone());
            jcall!(config).width = width.clone();
            jcall!(config).height = height.clone();
            jcall!(config).offsetX = offsetX.clone();
            jcall!(config).offsetY = offsetY.clone();
            jcall!(config).draggable = draggable.clone();
            jcall!(config).button = button.clone();
            jcall!(config).force = force.clone();
            jcall!(config).frequency = frequency.clone();
            jcall!(config).damping = damping.clone();
            jcall!(self.templates).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(config.clone()));
        }
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(layers)) }; java_bound }) {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(layers), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
            if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                continue;
            }
            let mut entry: Option<Rc<RefCell<Entry>>> = self.attach(layer.clone(), name.clone());
            let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            jcall!(entry).seen = self.frame.clone();
            if ({ let java_value = ({ let java_value = ({ let java_field = jcall!(entry).x.clone(); java_field }) != jcall!(anyType).X(); java_value }) || ({ let java_field = jcall!(entry).y.clone(); java_field }) != jcall!(anyType).Y(); java_value }) || ((({ let java_field = jcall!(entry).angle.clone(); java_field })) as i32) != ((jcall!(anyType).Angle()) as i32) {
                { let java_receiver = ({ let java_field = jcall!(entry).body.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = self.center(anyType.clone()); java_argument }, ((((jcall!(anyType).Angle()) as f64).to_radians()) as f32),); jcall!(java_receiver).setTransform(java_arguments.0, java_arguments.1); };
                jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).setAwake(true);
            }
        }
    }
    

    pub fn configureActivation(&mut self, mut anyType: String, mut behavior: String) {
        jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Config>>>>(jcall!(self.templates).get(crate::java_into_object(anyType.clone())))).activationName = behavior.clone();
    }
    

    pub fn anchor(&mut self, mut anyType: String, mut point: String, mut x: f64, mut y: f64) {
        if self.frame == 1 {
            { let java_receiver = ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Config>>>>(jcall!(self.templates).get(crate::java_into_object(anyType.clone())))).anchors.clone(); java_field }).clone(); let java_arguments = (crate::java_into_object(point.clone()), crate::java::lang::JavaSelf::java_box_reference(Vec2::of(((x) as f32), ((y) as f32))),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
        }
    }
    

    pub fn hasAnchor(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String) -> bool {
        return jcall!(self.bodies).containsKey(layer.clone()) && (({ let java_value = jcall!(({ let java_field = jcall!(({ let java_field = jcall!(jcall!(self.bodies).get(layer.clone())).config.clone(); java_field })).anchors.clone(); java_field })).containsKey(name.clone()) || String::from("Centre").eq_ignore_ascii_case(&name.clone()); java_value }) || String::from("Center").eq_ignore_ascii_case(&name.clone()));
    }
    

    pub fn anchorValue(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut horizontal: bool) -> f64 {
        let mut entry: Option<Rc<RefCell<Entry>>> = jcall!(self.bodies).get(layer.clone());
        let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        if !jcall!(({ let java_field = jcall!(({ let java_field = jcall!(entry).config.clone(); java_field })).anchors.clone(); java_field })).containsKey(crate::java_into_object(name.clone())) {
            return (((if horizontal { jcall!(anyType).CenterX() } else { jcall!(anyType).CenterY() })) as f64);
        }
        let mut point: Option<Rc<RefCell<Vec2>>> = { let java_object = (jcall!(({ let java_field = jcall!(({ let java_field = jcall!(entry).config.clone(); java_field })).anchors.clone(); java_field })).get(crate::java_into_object(name.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Vec2>>>>().cloned().expect("ClassCastException")) };
        let mut local: Option<Rc<RefCell<Vec2>>> = { let java_arguments = ({ let java_argument = ((({ let java_field = jcall!(point).x.clone(); java_field }) * (({ let java_field = jcall!(anyType).as_GDObject_mut().scaleX.clone(); java_field }).clone()).abs()) as f64) - ((({ let java_field = jcall!(anyType).as_GDObject_mut().width.clone(); java_field })) as f64) * 0.5; java_argument }, ((({ let java_field = jcall!(point).y.clone(); java_field }) * (({ let java_field = jcall!(anyType).as_GDObject_mut().scaleY.clone(); java_field }).clone()).abs()) as f64) - ((({ let java_field = jcall!(anyType).as_GDObject_mut().height.clone(); java_field })) as f64) * 0.5,); self.point(java_arguments.0, java_arguments.1) };
        let mut worldPoint: Option<Rc<RefCell<Vec2>>> = jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).getWorldPoint(local.clone());
        return ((self.scale * ((if horizontal { ({ let java_field = jcall!(worldPoint).x.clone(); java_field }).clone() } else { ({ let java_field = jcall!(worldPoint).y.clone(); java_field }).clone() }))) as f64);
    }
    

    pub fn point(&mut self, mut x: f64, mut y: f64) -> Option<Rc<RefCell<Vec2>>> {
        return Vec2::of((((x / ((self.scale) as f64))) as f32), (((y / ((self.scale) as f64))) as f32));
    }
    

    pub fn center(&mut self, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) -> Option<Rc<RefCell<Vec2>>> {
        return { let java_arguments = ({ let java_argument = ((jcall!(anyType).X()) as f64) + ((({ let java_field = jcall!(anyType).as_GDObject_mut().width.clone(); java_field })) as f64) * 0.5; java_argument }, ((jcall!(anyType).Y()) as f64) + ((({ let java_field = jcall!(anyType).as_GDObject_mut().height.clone(); java_field })) as f64) * 0.5,); self.point(java_arguments.0, java_arguments.1) };
    }
    

    pub fn attach(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String) -> Option<Rc<RefCell<Entry>>> {
        if jcall!(self.bodies).containsKey(layer.clone()) {
            return jcall!(self.bodies).get(layer.clone());
        }
        let mut config: Option<Rc<RefCell<Config>>> = { let java_object = (jcall!(self.templates).get(crate::java_into_object(name.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Config>>>>().cloned().expect("ClassCastException")) };
        if crate::java::lang::JavaSelf::java_is_null(&(config)) {
            panic!("{:?}", format!("{}: {:?}", "IllegalStateException", (format!("{}{}", String::from("Missing Physics2 definition "), name))));
        }
        let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        { let java_receiver = ({ let java_field = jcall!(({ let java_field = jcall!(config).body.clone(); java_field })).position.clone(); java_field }).clone(); let java_arguments = (self.center(anyType.clone()),); jcall!(java_receiver).set(java_arguments.0); };
        jcall!(({ let java_field = jcall!(config).body.clone(); java_field })).angle = ((((jcall!(anyType).Angle()) as f64).to_radians()) as f32);
        let mut body: Option<Rc<RefCell<Body>>> = jcall!(self.world).createBody(({ let java_field = jcall!(config).body.clone(); java_field }).clone());
        if ({ let java_field = jcall!(config).circle.clone(); java_field }) {
            let mut circle: Option<Rc<RefCell<CircleShape>>> = CircleShape::new();
            { let java_receiver = ({ let java_field = jcall!(circle).m_p.clone(); java_field }).clone(); let java_arguments = ({ let java_arguments = (({ let java_field = jcall!(config).offsetX.clone(); java_field }).clone(), ({ let java_field = jcall!(config).offsetY.clone(); java_field }).clone(),); self.point(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).set(java_arguments.0); };
            let mut radius: f64 = (if ({ let java_field = jcall!(config).width.clone(); java_field }) > 0.0 { ({ let java_field = jcall!(config).width.clone(); java_field }).clone() } else { (((({ let java_field = jcall!(anyType).as_GDObject_mut().width.clone(); java_field }) + ({ let java_field = jcall!(anyType).as_GDObject_mut().height.clone(); java_field }))) as f64) * 0.25 });
            jcall!(circle).m_radius = (((((0.1) as f64).max((radius) as f64) / ((self.scale) as f64))) as f32);
            jcall!(({ let java_field = jcall!(config).fixture.clone(); java_field })).shape = circle.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::collision::shapes::Shape::ShapeDyn>>);
        } else {
            let mut rectangle: Option<Rc<RefCell<PolygonShape>>> = PolygonShape::new();
            let mut w: f64 = (if ({ let java_field = jcall!(config).width.clone(); java_field }) > 0.0 { ({ let java_field = jcall!(config).width.clone(); java_field }).clone() } else { ((({ let java_field = jcall!(anyType).as_GDObject_mut().width.clone(); java_field }).clone()) as f64) });
            let mut h: f64 = (if ({ let java_field = jcall!(config).height.clone(); java_field }) > 0.0 { ({ let java_field = jcall!(config).height.clone(); java_field }).clone() } else { ((({ let java_field = jcall!(anyType).as_GDObject_mut().height.clone(); java_field }).clone()) as f64) });
            { let java_receiver = rectangle.clone(); let java_arguments = ({ let java_argument = (((((0.1) as f64).max((w) as f64) * 0.5 / ((self.scale) as f64))) as f32); java_argument }, { let java_argument = (((((0.1) as f64).max((h) as f64) * 0.5 / ((self.scale) as f64))) as f32); java_argument }, { let java_arguments = (({ let java_field = jcall!(config).offsetX.clone(); java_field }).clone(), ({ let java_field = jcall!(config).offsetY.clone(); java_field }).clone(),); self.point(java_arguments.0, java_arguments.1) }, 0.0_f32.clone(),); jcall!(java_receiver).setAsOrientedBox(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
            jcall!(({ let java_field = jcall!(config).fixture.clone(); java_field })).shape = rectangle.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::collision::shapes::Shape::ShapeDyn>>);
        }
        jcall!(body).createFixture(({ let java_field = jcall!(config).fixture.clone(); java_field }).clone());
        let mut entry: Option<Rc<RefCell<Entry>>> = Entry::new(body.clone(), config.clone(), anyType.clone());
        jcall!(entry).seen = self.frame.clone();
        jcall!(self.bodies).put(layer.clone(), entry.clone());
        return entry.clone();
    }
    

    // throws Exception
    pub fn connect(&mut self, mut r#type: String, mut first: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut second: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut data: Option<Rc<RefCell<GDInstruction>>>) -> i32 {
        if match (&first, &second) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return 0;
        }
        let mut a: Option<Rc<RefCell<Body>>> = self.body(first.clone());
        let mut b: Option<Rc<RefCell<Body>>> = self.body(second.clone());
        if (r#type == String::from("Physics2::AddMotorJoint")) {
            let mut link: Option<Rc<RefCell<FrictionJointDef>>> = FrictionJointDef::new();
            jcall!(link).bodyA = a.clone();
            jcall!(link).bodyB = b.clone();
            jcall!(link).collideConnected = GDPhysicsJoints::GDPhysicsJoints::enabled(jcall!(data).p(9));
            let mut drive: Option<Rc<RefCell<Drive>>> = Drive::new(data.clone(), self.scale.clone());
            let mut handle: Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>> = jcall!(self.world).createJoint(link.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::JointDef::JointDefDyn>>));
            jcall!(self.drives).put(handle.clone(), drive.clone());
            return self.add(handle.clone());
        }
        return { let java_arguments = ({ let java_receiver = self.world.clone(); let java_arguments = (GDPhysicsJoints::GDPhysicsJoints::create(r#type.clone(), a.clone(), b.clone(), data.clone(), self.scale.clone()),); let java_result = jcall!(java_receiver).createJoint(java_arguments.0); java_result },); self.add(java_arguments.0) };
    }
    

    // throws Exception
    pub fn gear(&mut self, mut data: Option<Rc<RefCell<GDInstruction>>>) -> i32 {
        let mut first: Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>> = { let java_object = ({ let java_receiver = self.joints.clone(); let java_arguments = (crate::java_into_object(((jcall!(data).n(2)) as i32)),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>>>().cloned().expect("ClassCastException")) };
        let mut second: Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>> = { let java_object = ({ let java_receiver = self.joints.clone(); let java_arguments = (crate::java_into_object(((jcall!(data).n(3)) as i32)),); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>>>().cloned().expect("ClassCastException")) };
        if match (&first, &second) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || !(crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::RevoluteJoint::RevoluteJoint, _>(&(first)).is_some() || crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::PrismaticJoint::PrismaticJoint, _>(&(first)).is_some()) || !(crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::RevoluteJoint::RevoluteJoint, _>(&(second)).is_some() || crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::PrismaticJoint::PrismaticJoint, _>(&(second)).is_some()) {
            return 0;
        }
        let mut gear: Option<Rc<RefCell<GearJointDef>>> = GearJointDef::new();
        jcall!(gear).joint1 = first.clone();
        jcall!(gear).joint2 = second.clone();
        jcall!(gear).bodyA = jcall!(first).getBodyB();
        jcall!(gear).bodyB = jcall!(second).getBodyB();
        jcall!(gear).ratio = (if (jcall!(data).p(4).chars().count() as i32) == 0 { ((1) as f32) } else { ((jcall!(data).n(4)) as f32) });
        jcall!(gear).collideConnected = GDPhysicsJoints::GDPhysicsJoints::enabled(jcall!(data).p(5));
        return { let java_arguments = (jcall!(self.world).createJoint(gear.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::JointDef::JointDefDyn>>)),); self.add(java_arguments.0) };
    }
    

    pub fn sleeping(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return ({ let java_value = jcall!(self.bodies).containsKey(layer.clone()); java_value }) && !jcall!(self.body(layer.clone())).isAwake();
    }
    

    pub fn firstJointBody(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut id: i32) -> bool {
        return ({ let java_value = jcall!(self.joints).containsKey(crate::java_into_object(id.clone())) && jcall!(self.bodies).containsKey(layer.clone()); java_value }) && match (&({ let java_value = jcall!({ let receiver = jcall!(self.joints).get(crate::java_into_object(id.clone())); receiver }).getBodyA(); java_value }), &self.body(layer.clone())) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false };
    }
    

    // throws Exception
    pub fn changeGravityY(&mut self, mut data: Option<Rc<RefCell<GDInstruction>>>) {
        { let java_arguments = ({ let java_argument = ((({ let java_field = jcall!(jcall!(self.world).getGravity()).x.clone(); java_field })) as f64).clone(); java_argument }, { let java_receiver = data.clone(); let java_arguments = (((({ let java_field = jcall!(jcall!(self.world).getGravity()).y.clone(); java_field })) as f64).clone(), 2,); let java_result = jcall!(java_receiver).speedValue(java_arguments.0, java_arguments.1); java_result },); self.gravity(java_arguments.0, java_arguments.1) };
    }
    

    pub fn jointValue(&mut self, mut property: String, mut id: i32) -> f64 {
        let mut joint: Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>> = { let java_object = (jcall!(self.joints).get(crate::java_into_object(id.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>>>().cloned().expect("ClassCastException")) };
        if jcall!(self.drives).containsKey(joint.clone()) {
            let mut drive: Option<Rc<RefCell<Drive>>> = jcall!(self.drives).get(joint.clone());
            if (String::from("MotorJointOffsetX") == property.clone()) {
                return ((({ let java_field = jcall!(({ let java_field = jcall!(drive).offset.clone(); java_field })).x.clone(); java_field }) * self.scale) as f64);
            }
            if (String::from("MotorJointOffsetY") == property.clone()) {
                return ((({ let java_field = jcall!(({ let java_field = jcall!(drive).offset.clone(); java_field })).y.clone(); java_field }) * self.scale) as f64);
            }
            if (String::from("MotorJointAngularOffset") == property.clone()) {
                return ((({ let java_field = jcall!(drive).angle.clone(); java_field }).clone()) as f64).to_degrees();
            }
            if (String::from("MotorJointMaxForce") == property.clone()) {
                return ((({ let java_field = jcall!(drive).force.clone(); java_field })) as f64).clone();
            }
            if (String::from("MotorJointMaxTorque") == property.clone()) {
                return ((({ let java_field = jcall!(drive).torque.clone(); java_field })) as f64).clone();
            }
            if (String::from("MotorJointCorrectionFactor") == property.clone()) {
                return ((({ let java_field = jcall!(drive).correction.clone(); java_field })) as f64).clone();
            }
            return 0.0;
        }
        return GDPhysicsJointSettings::GDPhysicsJointSettings::read(self.joints.clone(), joint.clone(), property.clone(), self.scale.clone(), self.inverseStep.clone());
    }
    

    // throws Exception
    pub fn adjustJoint(&mut self, mut r#type: String, mut data: Option<Rc<RefCell<GDInstruction>>>) {
        let mut id: i32 = ((jcall!(data).n(2)) as i32);
        if !jcall!(self.joints).containsKey(crate::java_into_object(id.clone())) {
            return;
        }
        let mut joint: Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>> = { let java_object = (jcall!(self.joints).get(crate::java_into_object(id.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>>>().cloned().expect("ClassCastException")) };
        let mut property: String = r#type[((String::from("Physics2::").chars().count() as i32)) as usize..].to_string();
        jcall!({ let receiver = jcall!(joint).getBodyA(); receiver }).setAwake(true);
        jcall!({ let receiver = jcall!(joint).getBodyB(); receiver }).setAwake(true);
        if property.starts_with(&String::from("Enable")) {
            let mut enabled: bool = GDPhysicsJoints::GDPhysicsJoints::enabled(jcall!(data).p(3));
            if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::RevoluteJoint::RevoluteJoint, _>(&(joint)).is_some() {
                if (property == String::from("EnableRevoluteJointLimits")) {
                    jcall!(((joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<RevoluteJoint>() }, "ClassCastException: not a RevoluteJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<RevoluteJoint>) } }))).enableLimit(enabled.clone());
                } else if (property == String::from("EnableRevoluteJointMotor")) {
                    jcall!(((joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<RevoluteJoint>() }, "ClassCastException: not a RevoluteJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<RevoluteJoint>) } }))).enableMotor(enabled.clone());
                }
            } else if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::PrismaticJoint::PrismaticJoint, _>(&(joint)).is_some() {
                if (property == String::from("EnablePrismaticJointLimits")) {
                    jcall!(((joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<PrismaticJoint>() }, "ClassCastException: not a PrismaticJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<PrismaticJoint>) } }))).enableLimit(enabled.clone());
                } else if (property == String::from("EnablePrismaticJointMotor")) {
                    jcall!(((joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<PrismaticJoint>() }, "ClassCastException: not a PrismaticJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<PrismaticJoint>) } }))).enableMotor(enabled.clone());
                }
            } else if crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::WheelJoint::WheelJoint, _>(&(joint)).is_some() && (property == String::from("EnableWheelJointMotor")) {
                jcall!(((joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<WheelJoint>() }, "ClassCastException: not a WheelJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<WheelJoint>) } }))).enableMotor(enabled.clone());
            }
        } else if (property == String::from("RevoluteJointLimits")) && crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::RevoluteJoint::RevoluteJoint, _>(&(joint)).is_some() {
            let mut lower: f32 = ((((jcall!(data).n(3)) as f64).to_radians()) as f32);
            let mut upper: f32 = ((((jcall!(data).n(4)) as f64).to_radians()) as f32);
            if lower <= upper {
                jcall!(((joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<RevoluteJoint>() }, "ClassCastException: not a RevoluteJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<RevoluteJoint>) } }))).setLimits(lower.clone(), upper.clone());
            }
        } else if (property == String::from("PrismaticJointLimits")) && crate::java::lang::JavaSelf::java_interface_cast::<crate::org::jbox2d::dynamics::joints::PrismaticJoint::PrismaticJoint, _>(&(joint)).is_some() {
            let mut lower: f32 = ((jcall!(data).n(3)) as f32) / self.scale;
            let mut upper: f32 = ((jcall!(data).n(4)) as f32) / self.scale;
            if lower <= upper {
                jcall!(((joint).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<PrismaticJoint>() }, "ClassCastException: not a PrismaticJoint"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<PrismaticJoint>) } }))).setLimits(lower.clone(), upper.clone());
            }
        } else if jcall!(self.drives).containsKey(joint.clone()) {
            let mut drive: Option<Rc<RefCell<Drive>>> = jcall!(self.drives).get(joint.clone());
            if (property == String::from("MotorJointOffset")) {
                { let java_receiver = ({ let java_field = jcall!(drive).offset.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = ((jcall!(data).n(3)) as f32) / self.scale; java_argument }, ((jcall!(data).n(4)) as f32) / self.scale,); jcall!(java_receiver).setXY(java_arguments.0, java_arguments.1); };
            } else {
                let mut value: f32 = (({ let java_receiver = data.clone(); let java_arguments = (self.jointValue(property.clone(), id.clone()), 3,); let java_result = jcall!(java_receiver).speedValue(java_arguments.0, java_arguments.1); java_result }) as f32);
                if (property == String::from("MotorJointMaxForce")) && value >= 0.0_f32 {
                    jcall!(drive).force = value.clone();
                } else if (property == String::from("MotorJointMaxTorque")) && value >= 0.0_f32 {
                    jcall!(drive).torque = value.clone();
                } else if (property == String::from("MotorJointCorrectionFactor")) && value >= 0.0_f32 && value <= 1.0_f32 {
                    jcall!(drive).correction = value.clone();
                } else if (property == String::from("MotorJointAngularOffset")) {
                    jcall!(drive).angle = ((((value.clone()) as f64).to_radians()) as f32);
                }
            }
        } else {
            GDPhysicsJointSettings::GDPhysicsJointSettings::update(joint.clone(), property.clone(), { let java_argument = { let java_receiver = data.clone(); let java_arguments = (self.jointValue(property.clone(), id.clone()), 3,); let java_result = jcall!(java_receiver).speedValue(java_arguments.0, java_arguments.1); java_result }; java_argument }, self.scale.clone());
        }
    }
    

    pub fn add(&mut self, mut joint: Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>>) -> i32 {
        let mut id: i32 = { self.sequence += 1; self.sequence };
        jcall!(self.joints).put(crate::java_into_object(id.clone()), crate::java::lang::JavaSelf::java_box_reference(joint.clone()));
        jcall!({ let receiver = jcall!(joint).getBodyB(); receiver }).setAwake(true);
        return id.clone();
    }
    

    pub fn mouse(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: f64, mut y: f64, mut force: f64, mut frequency: f64, mut damping: f64) -> i32 {
        let mut joint: Option<Rc<RefCell<MouseJointDef>>> = MouseJointDef::new();
        jcall!(joint).bodyA = self.fixed.clone();
        jcall!(joint).bodyB = { let java_value = (({ let java_field = jcall!({ let java_arguments = (layer.clone(), ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone(),); self.attach(java_arguments.0, java_arguments.1) }).body.clone(); java_field })).clone(); java_value }.clone();
        { let java_receiver = ({ let java_field = jcall!(joint).target.clone(); java_field }).clone(); let java_arguments = (self.point(x.clone(), y.clone()),); jcall!(java_receiver).set(java_arguments.0); };
        jcall!(joint).maxForce = ((((0) as f64).max((force) as f64)) as f32);
        jcall!(joint).frequencyHz = (if frequency > 0.0 { ((frequency) as f32) } else { ((1) as f32) });
        jcall!(joint).dampingRatio = ((((0) as f64).max((damping) as f64)) as f32);
        return { let java_arguments = (jcall!(self.world).createJoint(joint.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::JointDef::JointDefDyn>>)),); self.add(java_arguments.0) };
    }
    

    pub fn target(&mut self, mut id: i32, mut x: f64, mut y: f64) {
        if (jcall!(self.joints).get(crate::java_into_object(id.clone()))).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::jbox2d::dynamics::joints::MouseJoint::MouseJoint>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::jbox2d::dynamics::joints::MouseJoint::MouseJoint>>>>().is_some_and(Option::is_some)) {
            jcall!(({ let java_object = (jcall!(self.joints).get(crate::java_into_object(id.clone()))).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>>>() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<MouseJoint, _>(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::<Option<Rc<RefCell<MouseJoint>>>>().expect("ClassCastException").clone() }) })).setTarget(self.point(x.clone(), y.clone()));
        }
    }
    

    pub fn remove(&mut self, mut id: i32) {
        if jcall!(self.joints).containsKey(crate::java_into_object(id.clone())) {
            let mut joint: Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>> = { let java_object = (jcall!(self.joints).remove(crate::java_into_object(id.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>>>().cloned().expect("ClassCastException")) };
            jcall!(self.drives).remove(joint.clone());
            jcall!(self.world).destroyJoint(joint.clone());
        }
    }
    

    pub fn pivot(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: f64, mut y: f64, mut limit: bool, mut reference: f64, mut lower: f64, mut upper: f64, mut motor: bool, mut speed: f64, mut torque: f64) -> i32 {
        let mut joint: Option<Rc<RefCell<RevoluteJointDef>>> = RevoluteJointDef::new();
        { let java_receiver = joint.clone(); let java_arguments = (self.fixed.clone(), { let java_argument = ({ let java_field = jcall!({ let java_arguments = (layer.clone(), ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone(),); self.attach(java_arguments.0, java_arguments.1) }).body.clone(); java_field }).clone(); java_argument }, self.point(x.clone(), y.clone()),); jcall!(java_receiver).initialize(java_arguments.0, java_arguments.1, java_arguments.2); };
        jcall!(joint).referenceAngle = ((((reference.clone()) as f64).to_radians()) as f32);
        jcall!(joint).enableLimit = limit.clone();
        jcall!(joint).lowerAngle = ((((lower.clone()) as f64).to_radians()) as f32);
        jcall!(joint).upperAngle = ((((upper.clone()) as f64).to_radians()) as f32);
        jcall!(joint).enableMotor = motor.clone();
        jcall!(joint).motorSpeed = ((((speed.clone()) as f64).to_radians()) as f32);
        jcall!(joint).maxMotorTorque = ((torque) as f32);
        return { let java_arguments = (jcall!(self.world).createJoint(joint.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::JointDef::JointDefDyn>>)),); self.add(java_arguments.0) };
    }
    

    pub fn reactionForce(&mut self, mut id: i32) -> f64 {
        if !jcall!(self.joints).containsKey(crate::java_into_object(id.clone())) {
            return 0.0;
        }
        let mut force: Option<Rc<RefCell<Vec2>>> = Vec2::new();
        jcall!({ let receiver = jcall!(self.joints).get(crate::java_into_object(id.clone())); receiver }).getReactionForce(60, force.clone());
        return ((jcall!(force).length()) as f64);
    }
    

    pub fn body(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> Option<Rc<RefCell<Body>>> {
        return ({ let java_field = jcall!({ let java_arguments = (layer.clone(), ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone(),); self.attach(java_arguments.0, java_arguments.1) }).body.clone(); java_field }).clone();
    }
    

    pub fn stationary(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return match (&({ let java_value = jcall!(self.body(layer.clone())).getType(); java_value }), &crate::org::jbox2d::dynamics::BodyType::BodyType_STATIC.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false };
    }
    

    pub fn stationaryMode(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(self.body(layer.clone())).setType(crate::org::jbox2d::dynamics::BodyType::BodyType_STATIC.with(Clone::clone).clone());
    }
    

    pub fn fixedRotation(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut fixed: bool) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        if jcall!(body).isFixedRotation() != fixed {
            if fixed {
                jcall!(body).setAngularVelocity(0.0_f32.clone());
            }
            jcall!(body).setFixedRotation(fixed.clone());
            jcall!(body).setAwake(true);
        }
    }
    

    pub fn resizeCircle(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut diameter: i32) {
        let mut entry: Option<Rc<RefCell<Entry>>> = jcall!(self.bodies).get(layer.clone());
        if crate::java::lang::JavaSelf::java_is_null(&(entry)) || !({ let java_field = jcall!(({ let java_field = jcall!(entry).config.clone(); java_field })).circle.clone(); java_field }) {
            return;
        }
        let mut circle: Option<Rc<RefCell<CircleShape>>> = CircleShape::new();
        { let java_receiver = ({ let java_field = jcall!(circle).m_p.clone(); java_field }).clone(); let java_arguments = ({ let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(entry).config.clone(); java_field })).offsetX.clone(); java_field }).clone(), ({ let java_field = jcall!(({ let java_field = jcall!(entry).config.clone(); java_field })).offsetY.clone(); java_field }).clone(),); self.point(java_arguments.0, java_arguments.1) },); jcall!(java_receiver).set(java_arguments.0); };
        jcall!(circle).m_radius = (((((0.1) as f64).max((((diameter) as f64) * 0.5) as f64) / ((self.scale) as f64))) as f32);
        jcall!(({ let java_field = jcall!(({ let java_field = jcall!(entry).config.clone(); java_field })).fixture.clone(); java_field })).shape = circle.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::jbox2d::collision::shapes::Shape::ShapeDyn>>);
        { let java_receiver = ({ let java_field = jcall!(entry).body.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).getFixtureList(); java_argument },); jcall!(java_receiver).destroyFixture(java_arguments.0); };
        jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).createFixture(({ let java_field = jcall!(({ let java_field = jcall!(entry).config.clone(); java_field })).fixture.clone(); java_field }).clone());
        { let java_receiver = ({ let java_field = jcall!(entry).body.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = { let java_arguments = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(),); self.center(java_arguments.0) }; java_argument }, { let java_argument = jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).getAngle(); java_argument },); jcall!(java_receiver).setTransform(java_arguments.0, java_arguments.1); };
    }
    

    pub fn velocity(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut velocityX: bool) -> f64 {
        let mut v: Option<Rc<RefCell<Vec2>>> = jcall!(self.body(layer.clone())).getLinearVelocity();
        return ((((if velocityX { ({ let java_field = jcall!(v).x.clone(); java_field }).clone() } else { ({ let java_field = jcall!(v).y.clone(); java_field }).clone() })) * self.scale) as f64);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn velocity3(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: f64, mut y: f64) {
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        { let java_receiver = body.clone(); let java_arguments = (self.point(x.clone(), y.clone()),); jcall!(java_receiver).setLinearVelocity(java_arguments.0); };
        jcall!(body).setAwake(true);
    }
    

    pub fn damping(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        return ((jcall!(self.body(layer.clone())).getLinearDamping()) as f64);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn damping2(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut value: f64) {
        jcall!(self.body(layer.clone())).setLinearDamping(((((0) as f64).max((value) as f64)) as f32));
    }
    

    pub fn torque(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut value: f64) {
        jcall!(self.body(layer.clone())).applyTorque(((value) as f32));
    }
    

    pub fn dragging(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return jcall!(self.bodies).containsKey(layer.clone()) && ({ let java_field = jcall!(jcall!(self.bodies).get(layer.clone())).dragId.clone(); java_field }) > 0;
    }
    

    pub fn release(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if self.dragging(layer.clone()) {
            let mut entry: Option<Rc<RefCell<Entry>>> = jcall!(self.bodies).get(layer.clone());
            { let java_arguments = (({ let java_field = jcall!(entry).dragId.clone(); java_field }).clone(),); self.remove(java_arguments.0) };
            jcall!(entry).dragId = 0;
        }
    }
    

    pub fn dragButton(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String) {
        if jcall!(self.bodies).containsKey(layer.clone()) {
            jcall!(({ let java_field = jcall!(jcall!(self.bodies).get(layer.clone())).config.clone(); java_field })).button = name.clone();
        }
    }
    

    pub fn dragSetting(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut property: String, mut value: f64) {
        if !jcall!(self.bodies).containsKey(layer.clone()) {
            return;
        }
        let mut config: Option<Rc<RefCell<Config>>> = ({ let java_field = jcall!(jcall!(self.bodies).get(layer.clone())).config.clone(); java_field }).clone();
        if (String::from("SetMaxForce") == property.clone()) {
            jcall!(config).force = value.clone();
        }
        if (String::from("SetFrequency") == property.clone()) {
            jcall!(config).frequency = value.clone();
        }
        if (String::from("SetDamping") == property.clone()) {
            jcall!(config).damping = value.clone();
        }
    }
    

    pub fn mass(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        if ({ let java_value = !jcall!(self.bodies).containsKey(layer.clone()); java_value }) && !jcall!(self.templates).containsKey(crate::java_into_object(({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone())) {
            return 0.0;
        }
        let mut body: Option<Rc<RefCell<Body>>> = self.body(layer.clone());
        jcall!(body).setAwake(true);
        return ((jcall!(body).getMass()) as f64);
    }
    

    pub fn massCenter(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut horizontal: bool) -> f64 {
        if ({ let java_value = !jcall!(self.bodies).containsKey(layer.clone()); java_value }) && !jcall!(self.templates).containsKey(crate::java_into_object(({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone())) {
            return (((if horizontal { jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterX() } else { jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).CenterY() })) as f64);
        }
        let mut center: Option<Rc<RefCell<Vec2>>> = jcall!(self.body(layer.clone())).getWorldCenter();
        return ((((if horizontal { ({ let java_field = jcall!(center).x.clone(); java_field }).clone() } else { ({ let java_field = jcall!(center).y.clone(); java_field }).clone() })) * self.scale) as f64);
    }
    

    pub fn impulseToward(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut magnitude: f64, mut x: f64, mut y: f64, mut px: f64, mut py: f64) {
        let mut position: Option<Rc<RefCell<Vec2>>> = jcall!(self.body(layer.clone())).getPosition();
        let mut angle: f64 = ((y / ((self.scale) as f64) - ((({ let java_field = jcall!(position).y.clone(); java_field })) as f64)) as f64).atan2((x / ((self.scale) as f64) - ((({ let java_field = jcall!(position).x.clone(); java_field })) as f64)) as f64);
        { let java_arguments = (layer.clone(), { let java_argument = magnitude * ((angle.clone()) as f64).cos(); java_argument }, magnitude * ((angle.clone()) as f64).sin(), px.clone(), py.clone(),); self.impulseAt(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
    }
    

    pub fn impulseAt(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: f64, mut y: f64, mut px: f64, mut py: f64) {
        jcall!(self.body(layer.clone())).applyLinearImpulse({ let java_argument = Vec2::of(((x) as f32), ((y) as f32)); java_argument }, self.point(px.clone(), py.clone()));
    }
    

    pub fn forceAt(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: f64, mut y: f64, mut px: f64, mut py: f64) {
        jcall!(self.body(layer.clone())).applyForce({ let java_argument = Vec2::of(((x) as f32), ((y) as f32)); java_argument }, self.point(px.clone(), py.clone()));
    }
    

    pub fn dynamic(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(({ let java_field = jcall!({ let java_arguments = (layer.clone(), ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone(),); self.attach(java_arguments.0, java_arguments.1) }).body.clone(); java_field })).setType(crate::org::jbox2d::dynamics::BodyType::BodyType_DYNAMIC.with(Clone::clone).clone());
    }
    

    pub fn force(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut strength: f64, mut x: f64, mut y: f64, mut px: f64, mut py: f64) {
        let mut body: Option<Rc<RefCell<Body>>> = ({ let java_field = jcall!({ let java_arguments = (layer.clone(), ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field }).clone(),); self.attach(java_arguments.0, java_arguments.1) }).body.clone(); java_field }).clone();
        let mut direction: Option<Rc<RefCell<Vec2>>> = jcall!(self.point(x.clone(), y.clone())).sub({ let java_argument = jcall!(body).getPosition(); java_argument });
        if jcall!(direction).normalize() > 0.0_f32 {
            { let java_receiver = body.clone(); let java_arguments = ({ let java_argument = { let java_chain = (direction).clone(); jcall!(java_chain).mulLocal(((strength) as f32)); java_chain }; java_argument }, self.point(px.clone(), py.clone()),); jcall!(java_receiver).applyForce(java_arguments.0, java_arguments.1); };
        }
    }
    

    pub fn touching(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut others: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>, mut started: bool) -> bool {
        {
            let java_list = (others).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut other: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if self.touching_GDGameLayer_GDGameLayer_boolean(layer.clone(), other.clone(), started.clone()) {
                return true;
            }
            }
        }
        return false;
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn touching_GDGameLayer_GDGameLayer_boolean(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut other: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut started: bool) -> bool {
        if !jcall!(self.bodies).containsKey(layer.clone()) {
            return false;
        }
        let mut entry: Option<Rc<RefCell<Entry>>> = jcall!(self.bodies).get(layer.clone());
        if !({ let java_field = jcall!(entry).trackingContacts.clone(); java_field }) {
            jcall!(entry).trackingContacts = true;
            jcall!(({ let java_field = jcall!(entry).contacts.clone(); java_field })).sample(({ let java_field = jcall!(entry).body.clone(); java_field }).clone());
        }
        return jcall!(self.bodies).containsKey(other.clone()) && { let java_receiver = ({ let java_field = jcall!(entry).contacts.clone(); java_field }).clone(); let java_arguments = (({ let java_field = jcall!(jcall!(self.bodies).get(other.clone())).body.clone(); java_field }).clone(), started.clone(),); let java_result = jcall!(java_receiver).touching(java_arguments.0, java_arguments.1); java_result };
    }
    

    // throws Exception
    pub fn step(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut elapsed: i64) {
        jcall!(self.contactQueries).clear();
        let mut it: Option<Rc<RefCell<dyn crate::java::util::Iterator::Iterator>>> = jcall!(jcall!(self.bodies).keySet()).iterator();
        while jcall!(it).hasNext() {
            let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(it).next()).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            let mut entry: Option<Rc<RefCell<Entry>>> = jcall!(self.bodies).get(layer.clone());
            if ({ let java_field = jcall!(entry).seen.clone(); java_field }) == self.frame && !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                let mut moved: bool = ({ let java_value = (({ let java_value = ({ let java_field = jcall!(entry).x.clone(); java_field }) != jcall!(anyType).X(); java_value }) || ({ let java_field = jcall!(entry).y.clone(); java_field }) != jcall!(anyType).Y()); java_value }) && jcall!(({ let java_field = jcall!(state).eventForces.clone(); java_field })).speed(layer.clone()) > 0.0;
                if moved || ((({ let java_field = jcall!(entry).angle.clone(); java_field })) as i32) != ((jcall!(anyType).Angle()) as i32) {
                    let mut position: Option<Rc<RefCell<Vec2>>> = (if moved { self.center(anyType.clone()) } else { jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).getPosition() });
                    { let java_receiver = ({ let java_field = jcall!(entry).body.clone(); java_field }).clone(); let java_arguments = (position.clone(), ((((jcall!(anyType).Angle()) as f64).to_radians()) as f32),); jcall!(java_receiver).setTransform(java_arguments.0, java_arguments.1); };
                    jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).setAwake(true);
                }
            }
            if ({ let java_field = jcall!(entry).seen.clone(); java_field }) != self.frame || { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(layer)) } {
                let mut joints: Option<Rc<RefCell<dyn crate::java::util::Iterator::Iterator>>> = jcall!(jcall!(self.joints).values()).iterator();
                while jcall!(joints).hasNext() {
                    let mut joint: Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>> = { let java_object = (jcall!(joints).next()).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>>>().cloned().expect("ClassCastException")) };
                    if ({ let java_value = match (&jcall!(joint).getBodyB(), &({ let java_field = jcall!(entry).body.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }; java_value }) || match (&jcall!(joint).getBodyA(), &({ let java_field = jcall!(entry).body.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                        jcall!(self.drives).remove(joint.clone());
                        jcall!(joints).remove();
                    }
                }
                jcall!(self.world).destroyBody(({ let java_field = jcall!(entry).body.clone(); java_field }).clone());
                jcall!(it).remove();
                continue;
            }
            let mut config: Option<Rc<RefCell<Config>>> = ({ let java_field = jcall!(entry).config.clone(); java_field }).clone();
            if (({ let java_field = jcall!(config).activationName.clone(); java_field }).chars().count() as i32) > 0 {
                let mut active: bool = jcall!(state).enabled(layer.clone(), ({ let java_field = jcall!(config).activationName.clone(); java_field }).clone());
                if jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).isActive() != active {
                    if active {
                        { let java_receiver = ({ let java_field = jcall!(entry).body.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = { let java_arguments = (({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(),); self.center(java_arguments.0) }; java_argument }, ((((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Angle()) as f64).to_radians()) as f32),); jcall!(java_receiver).setTransform(java_arguments.0, java_arguments.1); };
                        jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).setAwake(true);
                    }
                    jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).setActive(active.clone());
                }
                if !active {
                    if ({ let java_field = jcall!(entry).dragId.clone(); java_field }) > 0 {
                        { let java_arguments = (({ let java_field = jcall!(entry).dragId.clone(); java_field }).clone(),); self.remove(java_arguments.0) };
                        jcall!(entry).dragId = 0;
                    }
                    jcall!(({ let java_field = jcall!(entry).contacts.clone(); java_field })).begin(({ let java_field = jcall!(entry).body.clone(); java_field }).clone());
                    continue;
                }
            }
            if ({ let java_field = jcall!(entry).trackingContacts.clone(); java_field }) {
                jcall!(self.contactQueries).add(crate::java::lang::JavaSelf::java_box_reference(entry.clone()));
            }
            if !({ let java_field = jcall!(config).draggable.clone(); java_field }) {
                continue;
            }
            if ({ let java_field = jcall!(entry).dragId.clone(); java_field }) == 0 && ({ let java_field = jcall!(state).touchStarted.clone(); java_field }) && jcall!(state).pointerDown1(({ let java_field = jcall!(config).button.clone(); java_field }).clone()) {
                jcall!(entry).dragPointer = jcall!(state).physicsPress(layer.clone());
                if ({ let java_field = jcall!(entry).dragPointer.clone(); java_field }) != crate::org::allbinary::game::canvas::GDInstructionState::GDInstructionState_NO_PHYSICS_POINTER.with(Clone::clone) {
                    jcall!(entry).dragId = { let assigned = { let java_arguments = (layer.clone(), { let java_argument = jcall!(state).physicsPointer(layer.clone(), ({ let java_field = jcall!(entry).dragPointer.clone(); java_field }).clone(), true, true); java_argument }, jcall!(state).physicsPointer(layer.clone(), ({ let java_field = jcall!(entry).dragPointer.clone(); java_field }).clone(), true, false), ({ let java_field = jcall!(config).force.clone(); java_field }).clone(), ({ let java_field = jcall!(config).frequency.clone(); java_field }).clone(), ({ let java_field = jcall!(config).damping.clone(); java_field }).clone(),); self.mouse(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) }; assigned };
                }
            }
            if ({ let java_field = jcall!(entry).dragId.clone(); java_field }) > 0 {
                if ({ let java_value = jcall!(state).pointerDown1(({ let java_field = jcall!(config).button.clone(); java_field }).clone()); java_value }) && jcall!(state).physicsHeld(({ let java_field = jcall!(entry).dragPointer.clone(); java_field }).clone()) {
                    { let java_arguments = (({ let java_field = jcall!(entry).dragId.clone(); java_field }).clone(), { let java_argument = jcall!(state).physicsPointer(layer.clone(), ({ let java_field = jcall!(entry).dragPointer.clone(); java_field }).clone(), false, true); java_argument }, jcall!(state).physicsPointer(layer.clone(), ({ let java_field = jcall!(entry).dragPointer.clone(); java_field }).clone(), false, false),); self.target(java_arguments.0, java_arguments.1, java_arguments.2) };
                } else {
                    { let java_arguments = (({ let java_field = jcall!(entry).dragId.clone(); java_field }).clone(),); self.remove(java_arguments.0) };
                    jcall!(entry).dragId = 0;
                }
            }
        }
        if elapsed <= 0_i64 {
            return;
        }
        if self.rate == 0.0 {
            jcall!(self.world).clearForces();
            return;
        }
        let mut seconds: f32 = (((((((100) as i64).min((elapsed) as i64)) as f64) * self.rate / 1000.0)) as f32);
        {
            let java_list = (self.contactQueries).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut entry: Option<Rc<RefCell<Entry>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            jcall!(({ let java_field = jcall!(entry).contacts.clone(); java_field })).begin(({ let java_field = jcall!(entry).body.clone(); java_field }).clone());
            }
        }
        let mut steps: i32 = ((60) as i32).min((((1) as i32).max((((((seconds * 60.0_f32) as f64).ceil()) as i32)) as i32)) as i32);
        for frameIndex in (0..steps) {
            if !jcall!(self.drives).isEmpty() {
                {
                    let java_iterable = (jcall!(self.drives).keySet()).clone();
                    let java_iterator = jcall!(java_iterable).iterator();
                    while jcall!(java_iterator).hasNext() {
                        let mut joint: Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
                    jcall!({ let receiver = jcall!(self.drives).get(joint.clone()); receiver }).step(joint.clone(), ((seconds / ((steps) as f32)) as i64));
                    }
                }
            }
            if seconds > 0.0_f32 {
                self.inverseStep = ((steps) as f32) / seconds;
            }
            jcall!(self.pool).step(self.world.clone(), seconds / ((steps) as f32), 8, 4);
            {
                let java_list = (self.contactQueries).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut entry: Option<Rc<RefCell<Entry>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                jcall!(({ let java_field = jcall!(entry).contacts.clone(); java_field })).sample(({ let java_field = jcall!(entry).body.clone(); java_field }).clone());
                }
            }
        }
        jcall!(self.world).clearForces();
        {
            let java_iterable = (jcall!(self.bodies).keySet()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            let mut entry: Option<Rc<RefCell<Entry>>> = jcall!(self.bodies).get(layer.clone());
            if ({ let java_value = !jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).isActive(); java_value }) || match (&jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).getType(), &crate::org::jbox2d::dynamics::BodyType::BodyType_STATIC.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                continue;
            }
            let mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
            let mut position: Option<Rc<RefCell<Vec2>>> = jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).getPosition();
            jcall!(entry).x = ((({ let java_field = jcall!(position).x.clone(); java_field }) * self.scale - ((({ let java_field = jcall!(anyType).as_GDObject_mut().width.clone(); java_field })) as f32) * 0.5_f32) as f32).round() as i32;
            jcall!(entry).y = ((({ let java_field = jcall!(position).y.clone(); java_field }) * self.scale - ((({ let java_field = jcall!(anyType).as_GDObject_mut().height.clone(); java_field })) as f32) * 0.5_f32) as f32).round() as i32;
            jcall!(entry).angle = { let assigned = (((((({ let java_argument = jcall!(({ let java_field = jcall!(entry).body.clone(); java_field })).getAngle(); java_argument }) as f64).to_degrees() % 360.0) as f64).round() as i64) as i16); assigned };
            { let java_arguments = (({ let java_field = jcall!(entry).x.clone(); java_field }).clone(), ({ let java_field = jcall!(entry).y.clone(); java_field }).clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getZP(jcall!(layer)) }; java_argument },); crate::org::allbinary::layer::Layer::LayerDyn::setPosition(jcall!(layer), java_arguments.0, java_arguments.1, java_arguments.2) };
            if ((({ let java_field = jcall!(entry).angle.clone(); java_field })) as i32) != ((jcall!(anyType).Angle()) as i32) {
                jcall!(anyType).setAngle2(({ let java_field = jcall!(entry).angle.clone(); java_field }).clone(), layer.clone());
            }
            jcall!(layer).updateGDObject(elapsed.clone());
            jcall!(entry).angle = jcall!(anyType).Angle();
            }
        }
        {
            let java_iterable = (jcall!(self.cameraTargets).keySet()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut camera: String = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            let mut target: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_object = (jcall!(self.cameraTargets).get(crate::java_into_object(camera.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>().cloned().expect("ClassCastException")) };
            if jcall!(self.bodies).containsKey(target.clone()) && !{ let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(target)) } {
                let mut focus: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(target).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                let mut util: Option<Rc<RefCell<GDUtil>>> = GDUtil::getInstance();
                { let java_receiver = state.clone(); let java_arguments = (camera.clone(), { let java_argument = ({ let java_value = jcall!(focus).X() + ({ let java_field = jcall!(focus).as_GDObject_mut().width.clone(); java_field }) / 2; java_value }) - jcall!(util).SceneWindowWidth() / 2; java_argument }, ({ let java_value = jcall!(focus).Y() + ({ let java_field = jcall!(focus).as_GDObject_mut().height.clone(); java_field }) / 2; java_value }) - jcall!(util).SceneWindowHeight() / 2,); jcall!(java_receiver).centerWorldView(java_arguments.0, java_arguments.1, java_arguments.2); };
            }
            }
        }
        jcall!(self.cameraTargets).clear();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            pool: None,
            world: None,
            fixed: None,
            bodies: None,
            contactQueries: None,
            joints: None,
            cameraTargets: None,
            templates: None,
            sequence: 0,
            scale: 0.0_f32,
            rate: 0.0,
            frame: 0,
            drives: None,
            inverseStep: 0.0_f32,
        }
    }
}

pub struct Config {
    pub activationName: String,
    pub body: Option<Rc<RefCell<BodyDef>>>,
    pub fixture: Option<Rc<RefCell<FixtureDef>>>,
    pub anchors: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub circle: bool,
    pub width: f64,
    pub height: f64,
    pub offsetX: f64,
    pub offsetY: f64,
    pub draggable: bool,
    pub button: String,
    pub force: f64,
    pub frequency: f64,
    pub damping: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Config
impl crate::java::lang::JavaCycles::JavaTrace for Config {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.body, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.fixture, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.anchors, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.body);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.fixture);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.anchors);
    }
}


impl Config {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            activationName: String::new(),
            body: None,
            fixture: None,
            anchors: None,
            circle: false,
            width: 0.0,
            height: 0.0,
            offsetX: 0.0,
            offsetY: 0.0,
            draggable: false,
            button: String::new(),
            force: 0.0,
            frequency: 0.0,
            damping: 0.0,
        };
        this.activationName = String::from("");
        this.body = BodyDef::new();
        this.fixture = FixtureDef::new();
        this.anchors = HashMap::new();
        this.button = String::from("Left");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
}

pub struct Entry {
    pub body: Option<Rc<RefCell<Body>>>,
    pub config: Option<Rc<RefCell<Config>>>,
    pub x: i32,
    pub y: i32,
    pub angle: i16,
    pub seen: i32,
    pub dragId: i32,
    pub dragPointer: i32,
    pub trackingContacts: bool,
    pub contacts: Option<Rc<RefCell<GDPhysicsContacts>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Entry
impl crate::java::lang::JavaCycles::JavaTrace for Entry {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.body, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.config, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.contacts, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.body);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.config);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.contacts);
    }
}


impl Entry {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut body: Option<Rc<RefCell<Body>>>, mut config: Option<Rc<RefCell<Config>>>, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) -> Self {
            let mut this = Self {
            body: None,
            config: None,
            x: 0,
            y: 0,
            angle: 0,
            seen: 0,
            dragId: 0,
            dragPointer: 0,
            trackingContacts: false,
            contacts: None,
            };
        this.dragPointer = crate::org::allbinary::game::canvas::GDInstructionState::GDInstructionState_NO_PHYSICS_POINTER.with(Clone::clone).clone();
        this.contacts = GDPhysicsContacts::new();
            this.body = body.clone();
            this.config = config.clone();
            this.x = { let java_value = (jcall!(anyType).X()).clone(); java_value };
            this.y = { let java_value = (jcall!(anyType).Y()).clone(); java_value };
            this.angle = { let java_value = (jcall!(anyType).Angle()).clone(); java_value };
            this
        }

        pub fn new(mut body: Option<Rc<RefCell<Body>>>, mut config: Option<Rc<RefCell<Config>>>, mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(body, config, anyType))))
        }
}

// collision filtering, while a bounded impulse follows the requested relative pose.
pub struct Drive {
    pub offset: Option<Rc<RefCell<Vec2>>>,
    pub angle: f32,
    pub force: f32,
    pub torque: f32,
    pub correction: f32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Drive
impl crate::java::lang::JavaCycles::JavaTrace for Drive {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.offset, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.offset);
    }
}


impl Drive {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut data: Option<Rc<RefCell<GDInstruction>>>, mut scale: f32) -> Self {
            let mut this = Self {
            offset: None,
            angle: 0.0_f32,
            force: 0.0_f32,
            torque: 0.0_f32,
            correction: 0.0_f32,
            };
            this.offset = { let java_value = (Vec2::of({ let java_argument = ((jcall!(data).n(3)) as f32) / scale; java_argument }, ((jcall!(data).n(4)) as f32) / scale)).clone(); java_value };
            this.angle = { let java_value = (((((jcall!(data).n(5)) as f64).to_radians()) as f32)).clone(); java_value };
            this.force = { let java_value = (((((0) as f64).max((jcall!(data).n(6)) as f64)) as f32)).clone(); java_value };
            this.torque = { let java_value = (((((0) as f64).max((jcall!(data).n(7)) as f64)) as f32)).clone(); java_value };
            this.correction = { let java_value = ((if (jcall!(data).p(8).chars().count() as i32) == 0 { 0.3_f32 } else { ((((0) as f64).max((((1) as f64).min((jcall!(data).n(8)) as f64)) as f64)) as f32) })).clone(); java_value };
            this
        }

        pub fn new(mut data: Option<Rc<RefCell<GDInstruction>>>, mut scale: f32) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(data, scale))))
        }
        

        pub fn step(&mut self, mut joint: Option<Rc<RefCell<dyn crate::org::jbox2d::dynamics::joints::Joint::JointDyn>>>, mut dt: f32) {
            let mut a: Option<Rc<RefCell<Body>>> = jcall!(joint).getBodyA();
            let mut b: Option<Rc<RefCell<Body>>> = jcall!(joint).getBodyB();
            let mut target: Option<Rc<RefCell<Vec2>>> = jcall!(a).getWorldPoint(self.offset.clone());
            let mut error: Option<Rc<RefCell<Vec2>>> = { let java_receiver = target.clone(); let java_arguments = ({ let java_argument = jcall!(b).getPosition(); java_argument },); let java_result = jcall!(java_receiver).sub(java_arguments.0); java_result };
            let mut desired: Option<Rc<RefCell<Vec2>>> = { let java_chain = (error).clone(); jcall!(jcall!(jcall!(java_chain).mulLocal(self.correction / dt)).addLocal({ let java_argument = jcall!(a).getLinearVelocityFromWorldPoint(target.clone()); java_argument })).subLocal({ let java_argument = jcall!(b).getLinearVelocity(); java_argument }); java_chain };
            let mut speed: f32 = jcall!(desired).normalize();
            let mut arm: f32 = Vec2::cross({ let java_receiver = target.clone(); let java_arguments = ({ let java_argument = jcall!(a).getWorldCenter(); java_argument },); let java_result = jcall!(java_receiver).sub(java_arguments.0); java_result }, desired.clone());
            let mut inverse: f32 = ({ let java_field = jcall!(a).m_invMass.clone(); java_field }) + ({ let java_field = jcall!(b).m_invMass.clone(); java_field }) + arm * arm * ({ let java_field = jcall!(a).m_invI.clone(); java_field });
            if inverse > 0.0_f32 && speed > 0.0_f32 {
                let mut impulse: Option<Rc<RefCell<Vec2>>> = { let java_receiver = desired.clone(); let java_arguments = (((self.force * dt) as f32).min((speed / inverse) as f32),); let java_result = jcall!(java_receiver).mulLocal(java_arguments.0); java_result };
                { let java_receiver = b.clone(); let java_arguments = (impulse.clone(), { let java_argument = jcall!(b).getWorldCenter(); java_argument },); jcall!(java_receiver).applyLinearImpulse(java_arguments.0, java_arguments.1); };
                { let java_receiver = a.clone(); let java_arguments = (jcall!(impulse).negate(), target.clone(),); jcall!(java_receiver).applyLinearImpulse(java_arguments.0, java_arguments.1); };
            }
            let mut angularInverse: f32 = ({ let java_field = jcall!(a).m_invI.clone(); java_field }) + ({ let java_field = jcall!(b).m_invI.clone(); java_field });
            if angularInverse > 0.0_f32 {
                let mut delta: f32 = ({ let java_value = jcall!(a).getAngle() + self.angle; java_value }) - jcall!(b).getAngle();
                let mut required: f32 = (({ let java_value = delta * self.correction / dt + jcall!(a).getAngularVelocity(); java_value }) - jcall!(b).getAngularVelocity()) / angularInverse;
                let mut impulse: f32 = ((-self.torque * dt) as f32).max((((self.torque * dt) as f32).min((required) as f32)) as f32);
                jcall!(b).applyAngularImpulse(impulse.clone());
                jcall!(a).applyAngularImpulse(-impulse);
            }
        }
}

