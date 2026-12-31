// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::Collections::Collections;
use crate::java::util::PriorityQueue::PriorityQueue;
use crate::java::util::WeakHashMap::WeakHashMap;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::java::lang::Exception::*;
use crate::java::lang::Comparable::*;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Cell paths with rectangular obstacle costs, in layer coordinates. 
pub struct GDPathMotion {
    pub provider: Option<Rc<RefCell<dyn Navigation>>>,
    pub obstacles: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub speedLimits: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<f64>>>>>,
    pub grids: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Vec<i32>>>>>,
    pub routes: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<Route>>>>>>>,
    pub navigationCells: String,
    pub originX: i32,
    pub originY: i32,
    pub columns: i32,
    pub rows: i32,
    pub cellWidth: i32,
    pub cellHeight: i32,
    pub navigationObstacles: String,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDPathMotion
impl crate::java::lang::JavaCycles::JavaTrace for GDPathMotion {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.provider, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.obstacles, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.speedLimits, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.grids, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.routes, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.provider);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.obstacles);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.speedLimits);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.grids);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.routes);
    }
}

pub static GDPathMotion_GRID: crate::JavaStatic<Option<Rc<RefCell<dyn Navigation>>>> = crate::JavaStatic::new(|| GDPathMotionAnonymous2::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPathMotion::Navigation>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPathMotion::Navigation>>));
pub static mut GDPathMotion_factory: std::cell::LazyCell<Option<Rc<RefCell<dyn NavigationFactory>>>> = std::cell::LazyCell::new(|| GDPathMotionAnonymous1::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPathMotion::NavigationFactory>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDPathMotion::NavigationFactory>>));
pub static GDPathMotion_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDPathMotion>>>> = crate::JavaStatic::new(|| GDPathMotion::new());

impl GDPathMotion {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            provider: None,
            obstacles: None,
            speedLimits: None,
            grids: None,
            routes: None,
            navigationCells: String::new(),
            originX: 0,
            originY: 0,
            columns: 0,
            rows: 0,
            cellWidth: 0,
            cellHeight: 0,
            navigationObstacles: String::new(),
        };
        this.provider = GDPathMotion_GRID.with(Clone::clone).clone();
        this.obstacles = ArrayList::new();
        this.speedLimits = WeakHashMap::new();
        this.grids = WeakHashMap::new();
        this.routes = WeakHashMap::new();
        this.navigationCells = String::from("");
        this.navigationObstacles = String::from("");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn registerNavigation(mut factory: Option<Rc<RefCell<dyn NavigationFactory>>>) {
        unsafe { *GDPathMotion_factory = factory.clone() };
    }
    

    pub fn movingAround(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut angle: f64, mut tolerance: f64) -> bool {
        let mut route: Option<Rc<RefCell<Route>>> = jcall!(self.routes).get(layer.clone());
        return !crate::java::lang::JavaSelf::java_is_null(&(route)) && ({ let java_field = jcall!(route).speed.clone(); java_field }) > 0.0 && ({ let x = (({ let java_field = jcall!(route).heading.clone(); java_field }) - angle) as f64; let d = ((360) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } }).abs() <= tolerance;
    }
    

    pub fn speed(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        let mut route: Option<Rc<RefCell<Route>>> = jcall!(self.routes).get(layer.clone());
        return (if crate::java::lang::JavaSelf::java_is_null(&(route)) { 0.0 } else { ({ let java_field = jcall!(route).speed.clone(); java_field }).clone() });
    }
    

    pub fn found(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        let mut route: Option<Rc<RefCell<Route>>> = jcall!(self.routes).get(layer.clone());
        return !crate::java::lang::JavaSelf::java_is_null(&(route)) && !({ let java_field = jcall!(route).pending.clone(); java_field }) && !({ let java_field = jcall!(route).failedRefresh.clone(); java_field }) && !jcall!(({ let java_field = jcall!(route).points.clone(); java_field })).isEmpty();
    }
    

    pub fn paint(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
        let mut route: Option<Rc<RefCell<Route>>> = jcall!(self.routes).get(layer.clone());
        if crate::java::lang::JavaSelf::java_is_null(&(route)) || ({ let java_field = jcall!(route).pending.clone(); java_field }) {
            return;
        }
        let mut previous: i32 = jcall!(graphics).getColor();
        jcall!(graphics).setColor(0x4a4a4a);
        let mut startX: i32 = x + ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) / 2;
        let mut startY: i32 = y + ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) / 2;
        for index in ({ let java_bound = ({ let java_field = jcall!(route).next.clone(); java_field }); java_bound }..{ let java_bound = jcall!(({ let java_field = jcall!(route).points.clone(); java_field })).size(); java_bound }) {
            let mut node: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>(jcall!(({ let java_field = jcall!(route).points.clone(); java_field })).get(index.clone()));
            let mut nextX: i32 = x + node[(0) as usize] - jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).X() + ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }) / 2;
            let mut nextY: i32 = y + node[(1) as usize] - jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y() + ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }) / 2;
            jcall!(graphics).drawLine(startX.clone(), startY.clone(), nextX.clone(), nextY.clone());
            jcall!(graphics).drawLine(startX.clone(), startY + 1, nextX.clone(), nextY + 1);
            startX = nextX.clone();
            startY = nextY.clone();
        }
        jcall!(graphics).setColor(previous.clone());
    }
    

    pub fn limit(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        return jcall!(self.speedLimits).getOrDefault(layer.clone(), 0.0);
    }
    

    pub fn setSpeedLimit(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut limit: f64) {
        { let java_receiver = self.speedLimits.clone(); let java_arguments = (layer.clone(), ((0) as f64).max((limit) as f64),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
    }
    

    pub fn containsObstacle(&mut self, mut obstacle: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return ({ let java_value = !self.navigationCells.is_empty(); java_value }) && self.navigationObstacles.contains(&format!("{}{}", format!("{}{}", String::from("|"), ({ let java_field = jcall!(({ let java_field = jcall!(obstacle).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().name.clone(); java_field })), String::from("|")));
    }
    

    // throws Exception
    pub fn traversable(&mut self, mut x: i32, mut y: i32) -> bool {
        return self.cost(x.clone(), y.clone(), 0, 0) > 0.0;
    }
    

    pub fn setNavigation(&mut self, mut cells: String, mut x: i32, mut y: i32, mut width: i32, mut height: i32, mut cellWidth: i32, mut cellHeight: i32, mut obstacles: String) {
        if ({ let java_value = self.columns == width && self.rows == height && self.originX == x && self.originY == y && self.cellWidth == cellWidth && self.cellHeight == cellHeight && (self.navigationCells == cells.clone()); java_value }) && (self.navigationObstacles == obstacles.clone()) {
            return;
        }
        if (cells.chars().count() as i32) != width * height || cellWidth < 1 || cellHeight < 1 {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Invalid scene navigation dimensions"))));
        }
        self.provider = { let java_value = (jcall!(unsafe { GDPathMotion_factory.clone() }).bake(cells.clone(), width.clone(), height.clone())).clone(); java_value };
        self.navigationCells = cells.clone();
        self.navigationObstacles = obstacles.clone();
        self.originX = x.clone();
        self.originY = y.clone();
        self.columns = width.clone();
        self.rows = height.clone();
        self.cellWidth = cellWidth.clone();
        self.cellHeight = cellHeight.clone();
    }
    

    pub fn distanceSquared(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> i32 {
        let mut route: Option<Rc<RefCell<Route>>> = jcall!(self.routes).get(layer.clone());
        if crate::java::lang::JavaSelf::java_is_null(&(route)) {
            return 0;
        }
        let mut dx: f64 = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).X() - ({ let java_field = jcall!(route).targetX.clone(); java_field })) as f64);
        let mut dy: f64 = ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y() - ({ let java_field = jcall!(route).targetY.clone(); java_field })) as f64);
        return (((dx * dx + dy * dy)) as i32);
    }
    

    pub fn moving(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return ({ let java_value = self.found(layer.clone()); java_value }) && self.speed(layer.clone()) > 0.0;
    }
    

    pub fn reached(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> bool {
        return !jcall!(self.routes).containsKey(layer.clone());
    }
    

    // throws Exception
    pub fn stepNavigation(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut behavior: String, mut elapsed: i64, mut speed: f64, mut acceleration: f64, mut rotate: bool, mut rotation: f64, mut offset: f64, mut prefix: String, mut directions: i32, mut directionOffset: f64) {
        if !jcall!(state).enabled(layer.clone(), behavior.clone()) {
            jcall!(self.routes).remove(layer.clone());
            return;
        }
        let mut width: i32 = ((1) as i32).max((self.cellWidth) as i32);
        let mut height: i32 = ((1) as i32).max((self.cellHeight) as i32);
        { let java_arguments = (layer.clone(), elapsed.clone(), width.clone(), height.clone(), true, speed.clone(), acceleration.clone(), rotate.clone(), rotation.clone(), offset.clone(), 0, self.originX.clone(), self.originY.clone(),); self.step(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7, java_arguments.8, java_arguments.9, java_arguments.10, java_arguments.11, java_arguments.12) };
        if ({ let java_value = !self.moving(layer.clone()) || directions <= 0; java_value }) || ({ let java_value = prefix.is_empty(); java_value }) {
            return;
        }
        let mut route: Option<Rc<RefCell<Route>>> = jcall!(self.routes).get(layer.clone());
        let mut angle: f64 = ({ let java_field = jcall!(route).heading.clone(); java_field }) - directionOffset;
        let mut direction: i32 = { let x = (((((angle * ((directions) as f64) / 360.0) as f64).round() as i64) as i32)) as i32; let y = (directions) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; (if adjust { r + y } else { r }) };
        let mut animation: String = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).getAnimation(format!("{}{}", prefix, direction));
        if { let java_arguments = (animation.clone(),); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::setAnimation(jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })), java_arguments.0) } {
            jcall!(layer).resetAnimation();
        }
    }
    

    pub fn clear(&mut self) {
        self.provider = { let java_value = (GDPathMotion_GRID.with(Clone::clone)).clone(); java_value }.clone();
        self.navigationCells = String::from("");
        jcall!(self.obstacles).clear();
        jcall!(self.speedLimits).clear();
        jcall!(self.grids).clear();
        jcall!(self.routes).clear();
    }
    

    pub fn beginFrame(&mut self) {
        jcall!(self.obstacles).clear();
    }
    

    pub fn obstacles(&mut self, mut objects: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut blocked: bool, mut cost: f64) {
        { let java_receiver = self.obstacles.clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(Obstacle::new(objects.clone(), { let java_argument = (if blocked { ((-1) as f64) } else { ((1) as f64).max((cost) as f64) }); java_argument })),); jcall!(java_receiver).add(java_arguments.0); };
    }
    

    // throws Exception
    pub fn destination(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32) {
        let mut previous: Option<Rc<RefCell<Route>>> = jcall!(self.routes).get(layer.clone());
        if !crate::java::lang::JavaSelf::java_is_null(&(previous)) && ({ let java_field = jcall!(previous).targetX.clone(); java_field }) == x && ({ let java_field = jcall!(previous).targetY.clone(); java_field }) == y {
            jcall!(previous).failedRefresh = false;
            return;
        }
        let mut route: Option<Rc<RefCell<Route>>> = Route::new(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(), x.clone(), y.clone());
        if ({ let java_value = !crate::java::lang::JavaSelf::java_is_null(&(previous)) && ({ let java_value = ((({ let java_field = jcall!(previous).x.clone(); java_field }).clone()) as f64).round() as i64; java_value }) == ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).X()) as i64); java_value }) && ({ let java_value = ((({ let java_field = jcall!(previous).y.clone(); java_field }).clone()) as f64).round() as i64; java_value }) == ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y()) as i64) {
            jcall!(route).x = ({ let java_field = jcall!(previous).x.clone(); java_field }).clone();
            jcall!(route).y = ({ let java_field = jcall!(previous).y.clone(); java_field }).clone();
            jcall!(route).speed = ({ let java_field = jcall!(previous).speed.clone(); java_field }).clone();
            jcall!(route).angle = ({ let java_field = jcall!(previous).angle.clone(); java_field }).clone();
            jcall!(route).heading = ({ let java_field = jcall!(previous).heading.clone(); java_field }).clone();
        }
        jcall!(self.routes).put(layer.clone(), route.clone());
        let mut grid: Vec<i32> = jcall!(self.grids).get(layer.clone());
        if !grid.is_empty() {
            self.plan(route.clone(), layer.clone(), grid[(0) as usize].clone(), grid[(1) as usize].clone(), grid[(2) as usize] != 0, grid[(3) as usize].clone(), grid[(4) as usize].clone(), grid[(5) as usize].clone());
            if ({ let java_value = ({ let java_value = ({ let java_value = jcall!(({ let java_field = jcall!(route).points.clone(); java_field })).isEmpty() && !crate::java::lang::JavaSelf::java_is_null(&(previous)); java_value }) && ({ let java_field = jcall!(previous).next.clone(); java_field }) < jcall!(({ let java_field = jcall!(previous).points.clone(); java_field })).size(); java_value }) && ({ let java_value = ((({ let java_field = jcall!(previous).x.clone(); java_field }).clone()) as f64).round() as i64; java_value }) == ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).X()) as i64); java_value }) && ({ let java_value = ((({ let java_field = jcall!(previous).y.clone(); java_field }).clone()) as f64).round() as i64; java_value }) == ((jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).Y()) as i64) {
                jcall!(previous).failedRefresh = true;
                jcall!(self.routes).put(layer.clone(), previous.clone());
            }
        }
    }
    

    // throws Exception
    pub fn cellCost(&mut self, mut costs: Vec<f64>, mut index: i32, mut x: i32, mut y: i32, mut borderX: i32, mut borderY: i32) -> f64 {
        if costs[(index) as usize] == 0.0 {
            costs[(index) as usize] = self.cost(x.clone(), y.clone(), borderX.clone(), borderY.clone());
        }
        return costs[(index) as usize].clone();
    }
    

    // throws Exception
    pub fn cost(&mut self, mut x: i32, mut y: i32, mut borderX: i32, mut borderY: i32) -> f64 {
        if !self.navigationCells.is_empty() {
            let mut col: i32 = { let x = (x - self.originX) as i32; let y = (self.cellWidth) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; x.wrapping_div(y) - (adjust as i32) };
            let mut row: i32 = { let x = (y - self.originY) as i32; let y = (self.cellHeight) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; x.wrapping_div(y) - (adjust as i32) };
            if col < 0 || row < 0 || col >= self.columns || row >= self.rows {
                return ((-1) as f64);
            }
            return (((if self.navigationCells.chars().nth((row * self.columns + col) as usize).unwrap() == '1' { -1 } else { 1 })) as f64);
        }
        let mut rate: f64 = 1.0;
        {
            let java_list = (self.obstacles).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut set: Option<Rc<RefCell<Obstacle>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(({ let java_field = jcall!(set).objects.clone(); java_field }))) }; java_bound }) {
                let mut obstacle: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(({ let java_field = jcall!(set).objects.clone(); java_field })), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
                if { let java_arguments = (); crate::org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayerDyn::isDestroyed(jcall!(obstacle)) } {
                    continue;
                }
                let mut obj: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(obstacle).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
                if ({ let java_value = ({ let java_value = ({ let java_value = x >= jcall!(obj).X() - borderX; java_value }) && x < jcall!(obj).X() + ({ let java_field = jcall!(obj).as_GDObject_mut().width.clone(); java_field }) + borderX; java_value }) && y >= jcall!(obj).Y() - borderY; java_value }) && y < jcall!(obj).Y() + ({ let java_field = jcall!(obj).as_GDObject_mut().height.clone(); java_field }) + borderY {
                    if ({ let java_field = jcall!(set).cost.clone(); java_field }) < 0.0 {
                        return ((-1) as f64);
                    }
                    rate = { let java_value = (((rate) as f64).max((({ let java_field = jcall!(set).cost.clone(); java_field })) as f64)).clone(); java_value };
                }
            }
            }
        }
        return rate.clone();
    }
    

    // throws Exception
    pub fn plan(&mut self, mut route: Option<Rc<RefCell<Route>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut width: i32, mut height: i32, mut diagonal: bool, mut border: i32, mut offsetX: i32, mut offsetY: i32) {
        jcall!(route).pending = false;
        let mut obj: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        if !match (&self.provider, &GDPathMotion_GRID.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            { let java_arguments = ({ let java_argument = jcall!(obj).X(); java_argument }, jcall!(obj).Y(), ({ let java_field = jcall!(route).targetX.clone(); java_field }).clone(), ({ let java_field = jcall!(route).targetY.clone(); java_field }).clone(), ({ let java_field = jcall!(route).points.clone(); java_field }).clone(),); self.findRoute(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
            return;
        }
        let mut halfWidth: i32 = (if ({ let java_value = jcall!(layer).hasPathOrigin(); java_value }) || !self.navigationCells.is_empty() { 0 } else { ({ let java_field = jcall!(obj).as_GDObject_mut().width.clone(); java_field }) / 2 });
        let mut halfHeight: i32 = (if ({ let java_value = jcall!(layer).hasPathOrigin(); java_value }) || !self.navigationCells.is_empty() { 0 } else { ({ let java_field = jcall!(obj).as_GDObject_mut().height.clone(); java_field }) / 2 });
        let mut borderX: i32 = halfWidth + border;
        let mut borderY: i32 = halfHeight + border;
        let mut sx: i32 = { let x = (jcall!(obj).X() + halfWidth - offsetX) as i32; let y = (width) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; x.wrapping_div(y) - (adjust as i32) };
        let mut sy: i32 = { let x = (jcall!(obj).Y() + halfHeight - offsetY) as i32; let y = (height) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; x.wrapping_div(y) - (adjust as i32) };
        let mut tx: i32 = { let x = (({ let java_field = jcall!(route).targetX.clone(); java_field }) + halfWidth - offsetX) as i32; let y = (width) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; x.wrapping_div(y) - (adjust as i32) };
        let mut ty: i32 = { let x = (({ let java_field = jcall!(route).targetY.clone(); java_field }) + halfHeight - offsetY) as i32; let y = (height) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; x.wrapping_div(y) - (adjust as i32) };
        if (sx != tx || sy != ty) && self.cost(offsetX + tx * width + width / 2, offsetY + ty * height + height / 2, borderX.clone(), borderY.clone()) < 0.0 {
            return;
        }
        let mut left: i32 = ((sx) as i32).min((tx) as i32) - 32;
        let mut top: i32 = ((sy) as i32).min((ty) as i32) - 32;
        let mut cols: i32 = (tx - sx).abs() + 65;
        let mut rows: i32 = (ty - sy).abs() + 65;
        if cols < 1 || rows < 1 || ((cols) as i64) * ((rows) as i64) > 1000000_i64 {
            return;
        }
        let mut size: i32 = cols * rows;
        let mut start: i32 = (sy - top) * cols + sx - left;
        let mut end: i32 = (ty - top) * cols + tx - left;
        let mut distances: Vec<f64> = vec![0.0; (size) as usize];
        let mut costs: Vec<f64> = vec![0.0; (size) as usize];
        let mut parent: Vec<i32> = vec![0; (size) as usize];
        let mut visited: Vec<bool> = vec![false; (size) as usize];
        let mut queue: Option<Rc<RefCell<PriorityQueue<Option<Rc<RefCell<Node>>>>>>> = PriorityQueue::new();
        jcall!(queue).add(Node::new(start.clone(), 0.0));
        while !jcall!(queue).isEmpty() {
            let mut id: i32 = ({ let java_field = jcall!(jcall!(queue).remove()).id.clone(); java_field }).clone();
            if visited[(id) as usize] {
                continue;
            }
            visited[(id) as usize] = true;
            if id == end {
                break;
            }
            let mut x: i32 = id % cols;
            let mut y: i32 = id / cols;
            for dy in (-1..=1) {
                for dx in (-1..=1) {
                    if (!diagonal && dx * dy != 0) || x + dx < 0 || x + dx >= cols || y + dy < 0 || y + dy >= rows {
                        continue;
                    }
                    let mut next: i32 = id + dx + dy * cols;
                    if visited[(next) as usize] {
                        continue;
                    }
                    let mut px: i32 = offsetX + (x + dx + left) * width + width / 2;
                    let mut py: i32 = offsetY + (y + dy + top) * height + height / 2;
                    let mut cost: f64 = self.cellCost(costs.clone(), next.clone(), px.clone(), py.clone(), borderX.clone(), borderY.clone());
                    if cost < 0.0 || (dx * dy != 0 && (({ let java_value = self.cellCost(costs.clone(), next - dx, px - dx * width, py.clone(), borderX.clone(), borderY.clone()) < 0.0; java_value }) || self.cellCost(costs.clone(), next - dy * cols, px.clone(), py - dy * height, borderX.clone(), borderY.clone()) < 0.0)) {
                        continue;
                    }
                    let mut d: f64 = distances[(id) as usize] + ((dx * width) as f64).hypot((dy * height) as f64) * cost;
                    if distances[(next) as usize] != 0.0 && distances[(next) as usize] <= d {
                        continue;
                    }
                    distances[(next) as usize] = d.clone();
                    parent[(next) as usize] = id.clone();
                    { let java_receiver = queue.clone(); let java_arguments = (Node::new(next.clone(), { let java_argument = d + (((tx - x - dx - left) * width) as f64).hypot(((ty - y - dy - top) * height) as f64); java_argument }),); jcall!(java_receiver).add(java_arguments.0); };
                }
            }
        }
        if !visited[(end) as usize] {
            return;
        }
        jcall!(({ let java_field = jcall!(route).points.clone(); java_field })).add(crate::java_into_object(vec![({ let java_field = jcall!(route).targetX.clone(); java_field }).clone(), ({ let java_field = jcall!(route).targetY.clone(); java_field }).clone()]));
        if end != start {
            {
                let mut v: i32 = parent[(end) as usize].clone();
                while v != start {
                jcall!(({ let java_field = jcall!(route).points.clone(); java_field })).add(crate::java_into_object(vec![offsetX + (v % cols + left) * width + width / 2 - halfWidth, offsetY + (v / cols + top) * height + height / 2 - halfHeight]));
                v = { let java_value = (parent[(v) as usize]).clone(); java_value }.clone();
                }
            }
        }
        Collections::reverse(({ let java_field = jcall!(route).points.clone(); java_field }).clone());
    }
    

    // throws Exception
    pub fn findRoute(&mut self, mut x: i32, mut y: i32, mut tx: i32, mut ty: i32, mut points: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) {
        if ({ let java_value = !self.traversable(x.clone(), y.clone()); java_value }) || !self.traversable(tx.clone(), ty.clone()) {
            return;
        }
        let mut path: Vec<f32> = { let java_receiver = self.provider.clone(); let java_arguments = ({ let java_argument = (({ let x = (x - self.originX) as i32; let y = (self.cellWidth) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; x.wrapping_div(y) - (adjust as i32) }) as f32) + 0.5_f32; java_argument }, { let java_argument = (({ let x = (y - self.originY) as i32; let y = (self.cellHeight) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; x.wrapping_div(y) - (adjust as i32) }) as f32) + 0.5_f32; java_argument }, { let java_argument = (({ let x = (tx - self.originX) as i32; let y = (self.cellWidth) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; x.wrapping_div(y) - (adjust as i32) }) as f32) + 0.5_f32; java_argument }, (({ let x = (ty - self.originY) as i32; let y = (self.cellHeight) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; x.wrapping_div(y) - (adjust as i32) }) as f32) + 0.5_f32,); let java_result = jcall!(java_receiver).findPath(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); java_result };
        if (path.len() as i32) == 0 {
            return;
        }
        for i in (3..(path.len() as i32) - 3).step_by((3) as usize) {
            { let java_receiver = points.clone(); let java_arguments = (crate::java_into_object(vec![self.originX + ((path[(i) as usize] * ((self.cellWidth) as f32)) as f32).round() as i32, self.originY + ((path[(i + 1) as usize] * ((self.cellHeight) as f32)) as f32).round() as i32]),); jcall!(java_receiver).add(java_arguments.0); };
        }
        jcall!(points).add(crate::java_into_object(vec![tx.clone(), ty.clone()]));
    }
    

    // throws Exception
    pub fn step(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut milliseconds: i64, mut cellWidth: i32, mut cellHeight: i32, mut diagonal: bool, mut speed: f64, mut acceleration: f64, mut rotate: bool, mut rotationSpeed: f64, mut offset: f64, mut border: i32, mut offsetX: i32, mut offsetY: i32) {
        let mut route: Option<Rc<RefCell<Route>>> = jcall!(self.routes).get(layer.clone());
        if !jcall!(self.grids).containsKey(layer.clone()) {
            { let java_receiver = self.grids.clone(); let java_arguments = (layer.clone(), vec![((1) as i32).max((cellWidth) as i32), ((1) as i32).max((cellHeight) as i32), (if diagonal { 1 } else { 0 }), border.clone(), offsetX.clone(), offsetY.clone()],); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
        }
        if crate::java::lang::JavaSelf::java_is_null(&(route)) || milliseconds <= 0_i64 {
            return;
        }
        let mut obj: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        if ({ let java_field = jcall!(route).pending.clone(); java_field }) {
            { let java_arguments = (route.clone(), layer.clone(), { let java_argument = ((1) as i32).max((cellWidth) as i32); java_argument }, ((1) as i32).max((cellHeight) as i32), diagonal.clone(), border.clone(), offsetX.clone(), offsetY.clone(),); self.plan(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7) };
        }
        let mut seconds: f64 = ((milliseconds) as f64) * 0.001;
        let mut limitSpeed: f64 = jcall!(self.speedLimits).getOrDefault(layer.clone(), speed.clone());
        jcall!(route).speed = { let assigned = (if acceleration > 0.0 { ((limitSpeed) as f64).min((({ let java_field = jcall!(route).speed.clone(); java_field }) + acceleration * seconds) as f64) } else { limitSpeed.clone() }); assigned };
        let mut remaining: f64 = ({ let java_field = jcall!(route).speed.clone(); java_field }) * seconds;
        while ({ let java_field = jcall!(route).next.clone(); java_field }) < jcall!(({ let java_field = jcall!(route).points.clone(); java_field })).size() && remaining > 0.0 {
            let mut point: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>(jcall!(({ let java_field = jcall!(route).points.clone(); java_field })).get(({ let java_field = jcall!(route).next.clone(); java_field }).clone()));
            let mut dx: f64 = ((point[(0) as usize]) as f64) - ({ let java_field = jcall!(route).x.clone(); java_field });
            let mut dy: f64 = ((point[(1) as usize]) as f64) - ({ let java_field = jcall!(route).y.clone(); java_field });
            let mut distance: f64 = ((dx) as f64).hypot((dy) as f64);
            if distance > 0.0 {
                jcall!(route).heading = ((((dy) as f64).atan2((dx) as f64)) as f64).to_degrees();
            }
            if rotate && distance > 0.0 {
                let mut turn: f64 = { let x = (({ let java_field = jcall!(route).heading.clone(); java_field }) + offset - ({ let java_field = jcall!(route).angle.clone(); java_field })) as f64; let d = ((360) as f64).abs(); let r = x % d; let other = d - r.abs(); if r.abs() > other || (r.abs() == other && (x % (2.0*d)).abs() >= d) { r - d.copysign(r) } else { r } };
                let mut limit: f64 = rotationSpeed * seconds;
                jcall!(route).angle += ((-limit) as f64).max((((turn) as f64).min((limit) as f64)) as f64);
                { let java_receiver = obj.clone(); let java_arguments = (((((({ let java_field = jcall!(route).angle.clone(); java_field }).clone()) as f64).round() as i64) as i16), layer.clone(),); jcall!(java_receiver).setAngle2(java_arguments.0, java_arguments.1); };
            }
            if distance <= remaining {
                jcall!(route).x = { let java_value = (((point[(0) as usize]) as f64)).clone(); java_value }.clone();
                jcall!(route).y = { let java_value = (((point[(1) as usize]) as f64)).clone(); java_value }.clone();
                remaining -= distance.clone();
                jcall!(route).next += 1;
            } else {
                jcall!(route).x += dx * remaining / distance;
                jcall!(route).y += dy * remaining / distance;
                break;
            }
        }
        if !jcall!(({ let java_field = jcall!(route).points.clone(); java_field })).isEmpty() {
            { let java_receiver = obj.clone(); let java_arguments = (((((({ let java_field = jcall!(route).x.clone(); java_field }).clone()) as f64).round() as i64) as i32),); jcall!(java_receiver).as_GDObject_mut().setX_int(java_arguments.0); };
            { let java_receiver = obj.clone(); let java_arguments = (((((({ let java_field = jcall!(route).y.clone(); java_field }).clone()) as f64).round() as i64) as i32),); jcall!(java_receiver).as_GDObject_mut().setY_int(java_arguments.0); };
            jcall!(layer).updatePosition();
        }
        if ({ let java_field = jcall!(route).next.clone(); java_field }) >= jcall!(({ let java_field = jcall!(route).points.clone(); java_field })).size() {
            jcall!(self.routes).remove(layer.clone());
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            provider: None,
            obstacles: None,
            speedLimits: None,
            grids: None,
            routes: None,
            navigationCells: String::new(),
            originX: 0,
            originY: 0,
            columns: 0,
            rows: 0,
            cellWidth: 0,
            cellHeight: 0,
            navigationObstacles: String::new(),
        }
    }
}

// Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
pub trait Navigation: std::any::Any + crate::java::lang::Object::JavaObjectToString {
        

        fn findPath(&mut self, startX: f32, startY: f32, endX: f32, endY: f32) -> Vec<f32>;
}


pub trait NavigationFactory: std::any::Any + crate::java::lang::Object::JavaObjectToString {
        

        fn bake(&mut self, cells: String, columns: i32, rows: i32) -> Option<Rc<RefCell<dyn Navigation>>>;
}


pub struct Obstacle {
    pub objects: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub cost: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Obstacle
impl crate::java::lang::JavaCycles::JavaTrace for Obstacle {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.objects, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.objects);
    }
}


impl Obstacle {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut objects: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut cost: f64) -> Self {
            let mut this = Self {
            objects: None,
            cost: 0.0,
            };
            this.objects = objects.clone();
            this.cost = cost.clone();
            this
        }

        pub fn new(mut objects: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut cost: f64) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(objects, cost))))
        }
}

pub struct Node {
    pub id: i32,
    pub score: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Node
impl crate::java::lang::JavaCycles::JavaTrace for Node {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}

// impl Comparable for Node with the methods of the trait

impl Node {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut id: i32, mut score: f64) -> Self {
            let mut this = Self {
            id: 0,
            score: 0.0,
            };
            this.id = id.clone();
            this.score = score.clone();
            this
        }

        pub fn new(mut id: i32, mut score: f64) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(id, score))))
        }
        

        pub fn compareTo(&mut self, mut other: Option<Rc<RefCell<Node>>>) -> i32 {
            return crate::java::lang::Number::java_double_compare(self.score.clone(), ({ let java_field = jcall!(other).score.clone(); java_field }).clone());
        }
}

pub struct Route {
    pub points: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub x: f64,
    pub y: f64,
    pub speed: f64,
    pub angle: f64,
    pub heading: f64,
    pub targetX: i32,
    pub targetY: i32,
    pub next: i32,
    pub pending: bool,
    pub failedRefresh: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Route
impl crate::java::lang::JavaCycles::JavaTrace for Route {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.points, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.points);
    }
}


impl Route {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut x: i32, mut y: i32) -> Self {
            let mut this = Self {
            points: None,
            x: 0.0,
            y: 0.0,
            speed: 0.0,
            angle: 0.0,
            heading: 0.0,
            targetX: 0,
            targetY: 0,
            next: 0,
            pending: false,
            failedRefresh: false,
            };
        this.points = ArrayList::new();
        this.pending = true;
            this.x = { let java_value = (((jcall!(anyType).X()) as f64)).clone(); java_value };
            this.y = { let java_value = (((jcall!(anyType).Y()) as f64)).clone(); java_value };
            this.angle = { let java_value = (((jcall!(anyType).Angle()) as f64)).clone(); java_value };
            this.targetX = x.clone();
            this.targetY = y.clone();
            this
        }

        pub fn new(mut anyType: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut x: i32, mut y: i32) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(anyType, x, y))))
        }
}

pub struct GDPathMotionAnonymous1 {
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDPathMotionAnonymous1
impl crate::java::lang::JavaCycles::JavaTrace for GDPathMotionAnonymous1 {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}

impl NavigationFactory for GDPathMotionAnonymous1 {
    fn bake(&mut self, mut cells: String, mut columns: i32, mut rows: i32) -> Option<Rc<RefCell<dyn Navigation>>> { Self::bake(self, cells, columns, rows) }
}

impl GDPathMotionAnonymous1 {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
        

        pub fn bake(&mut self, mut cells: String, mut columns: i32, mut rows: i32) -> Option<Rc<RefCell<dyn Navigation>>> {
            return GDPathMotion_GRID.with(Clone::clone).clone();
        }
}

pub struct GDPathMotionAnonymous2 {
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDPathMotionAnonymous2
impl crate::java::lang::JavaCycles::JavaTrace for GDPathMotionAnonymous2 {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}

impl Navigation for GDPathMotionAnonymous2 {
    fn findPath(&mut self, mut x: f32, mut y: f32, mut tx: f32, mut ty: f32) -> Vec<f32> { Self::findPath(self, x, y, tx, ty) }
}

impl GDPathMotionAnonymous2 {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
        

        pub fn findPath(&mut self, mut x: f32, mut y: f32, mut tx: f32, mut ty: f32) -> Vec<f32> {
            return vec![0.0_f32; (0) as usize];
        }
}

