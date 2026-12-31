// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::HashMap::HashMap;
use crate::java::util::WeakHashMap::WeakHashMap;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::java::lang::Exception::*;
use crate::java::lang::Character::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
pub struct GDCurvePath {
    pub paths: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub motions: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, Option<Rc<RefCell<Motion>>>>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDCurvePath
impl crate::java::lang::JavaCycles::JavaTrace for GDCurvePath {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.paths, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.motions, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.paths);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.motions);
    }
}


impl GDCurvePath {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            paths: None,
            motions: None,
        };
        this.paths = HashMap::new();
        this.motions = WeakHashMap::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn create(&mut self, mut name: String, mut svg: String) {
        let mut track: Option<Rc<RefCell<Track>>> = Track::new();
        jcall!(track).parse(svg.clone());
        jcall!(self.paths).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(track.clone()));
    }
    

    pub fn endpoint(&mut self, mut name: String, mut horizontal: bool) -> f64 {
        if !jcall!(self.paths).containsKey(crate::java_into_object(name.clone())) {
            return 0.0;
        }
        let mut track: Option<Rc<RefCell<Track>>> = { let java_object = (jcall!(self.paths).get(crate::java_into_object(name.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Track>>>>().cloned().expect("ClassCastException")) };
        return (if horizontal { ({ let java_field = jcall!(track).x.clone(); java_field }).clone() } else { ({ let java_field = jcall!(track).y.clone(); java_field }).clone() });
    }
    

    pub fn scale(&mut self, mut name: String, mut x: f64, mut y: f64) {
        let mut result: Option<Rc<RefCell<Track>>> = Track::new();
        {
            let java_iterable = (({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Track>>>>(jcall!(self.paths).get(crate::java_into_object(name.clone())))).points.clone(); java_field })).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut point: Vec<f64> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            jcall!(result).add(x * point[(0) as usize], y * point[(1) as usize]);
            }
        }
        jcall!(self.paths).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(result.clone()));
    }
    

    pub fn assign(&mut self, mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut name: String, mut repeat: bool) {
        { let java_receiver = self.motions.clone(); let java_arguments = (owner.clone(), Motion::new({ let java_argument = crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Track>>>>(jcall!(self.paths).get(crate::java_into_object(name.clone()))); java_argument }, owner.clone(), repeat.clone()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
    }
    

    pub fn position(&mut self, mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut offset: f64) {
        if jcall!(self.motions).containsKey(owner.clone()) {
            jcall!(jcall!(self.motions).get(owner.clone())).offset = offset.clone();
        }
    }
    

    pub fn accelerate(&mut self, mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut target: f64, mut amount: f64) {
        if !jcall!(self.motions).containsKey(owner.clone()) {
            return;
        }
        let mut motion: Option<Rc<RefCell<Motion>>> = jcall!(self.motions).get(owner.clone());
        jcall!(motion).target = target.clone();
        jcall!(motion).acceleration = (amount.clone()).abs();
    }
    

    pub fn speed(&mut self, mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        return (if jcall!(self.motions).containsKey(owner.clone()) { ({ let java_field = jcall!(jcall!(self.motions).get(owner.clone())).speed.clone(); java_field }).clone() } else { 0 });
    }
    

    pub fn angle(&mut self, mut owner: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> f64 {
        return (if jcall!(self.motions).containsKey(owner.clone()) { ({ let java_field = jcall!(jcall!(self.motions).get(owner.clone())).angle.clone(); java_field }).clone() } else { 0 });
    }
    

    // throws Exception
    pub fn step(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut delta: i64) {
        if !jcall!(self.motions).containsKey(layer.clone()) {
            return;
        }
        let mut motion: Option<Rc<RefCell<Motion>>> = jcall!(self.motions).get(layer.clone());
        let mut change: f64 = ({ let java_field = jcall!(motion).acceleration.clone(); java_field }) * ((delta) as f64) / 1000.0;
        jcall!(motion).speed += ((-change) as f64).max((((change) as f64).min((({ let java_field = jcall!(motion).target.clone(); java_field }) - ({ let java_field = jcall!(motion).speed.clone(); java_field })) as f64)) as f64);
        let mut track: Option<Rc<RefCell<Track>>> = ({ let java_field = jcall!(motion).track.clone(); java_field }).clone();
        jcall!(motion).offset += ({ let java_field = jcall!(motion).speed.clone(); java_field }) * ((delta) as f64) / 1000.0;
        if ({ let java_field = jcall!(motion).repeat.clone(); java_field }) {
            jcall!(motion).offset -= ((({ let java_field = jcall!(motion).offset.clone(); java_field }) / ((jcall!(track).length) as f64)) as f64).floor() * ((jcall!(track).length) as f64);
        } else {
            jcall!(motion).offset = { let assigned = ((0) as f64).max((((jcall!(track).length) as f64).min((({ let java_field = jcall!(motion).offset.clone(); java_field })) as f64)) as f64); assigned };
        }
        let mut high: i32 = jcall!(({ let java_field = jcall!(track).points.clone(); java_field })).size() - 1;
        let mut low: i32 = 0;
        while high - low > 1 {
            let mut middle: i32 = (high + low) / 2;
            if crate::java::lang::JavaSelf::java_for_each_value::<Vec<f64>>(jcall!(({ let java_field = jcall!(track).points.clone(); java_field })).get(middle.clone()))[(2) as usize] < ({ let java_field = jcall!(motion).offset.clone(); java_field }) {
                low = middle.clone();
            } else {
                high = middle.clone();
            }
        }
        let mut a: Vec<f64> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<f64>>(jcall!(({ let java_field = jcall!(track).points.clone(); java_field })).get(low.clone()));
        let mut b: Vec<f64> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<f64>>(jcall!(({ let java_field = jcall!(track).points.clone(); java_field })).get(high.clone()));
        let mut t: f64 = (({ let java_field = jcall!(motion).offset.clone(); java_field }) - a[(2) as usize]) / ((0.000001) as f64).max((b[(2) as usize] - a[(2) as usize]) as f64);
        jcall!(motion).angle = { let assigned = ((((b[(1) as usize] - a[(1) as usize]) as f64).atan2((b[(0) as usize] - a[(0) as usize]) as f64)) as f64).to_degrees() + ((((if ({ let java_field = jcall!(motion).speed.clone(); java_field }) < 0.0 { 180 } else { 0 }))) as f64); assigned };
        if ({ let java_field = jcall!(motion).angle.clone(); java_field }) < 0.0 {
            jcall!(motion).angle += 360.0;
        }
        { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (((((({ let java_field = jcall!(motion).x.clone(); java_field }) + a[(0) as usize] + (b[(0) as usize] - a[(0) as usize]) * t) as f64).round() as i64) as i32),); jcall!(java_receiver).as_GDObject_mut().setX_int(java_arguments.0); };
        { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (((((({ let java_field = jcall!(motion).y.clone(); java_field }) + a[(1) as usize] + (b[(1) as usize] - a[(1) as usize]) * t) as f64).round() as i64) as i32),); jcall!(java_receiver).as_GDObject_mut().setY_int(java_arguments.0); };
        jcall!(layer).updatePosition();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            paths: None,
            motions: None,
        }
    }
}

pub struct Track {
    pub points: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub length: f64,
    pub x: f64,
    pub y: f64,
    pub cx: f64,
    pub cy: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Track
impl crate::java::lang::JavaCycles::JavaTrace for Track {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.points, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.points);
    }
}


impl Track {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            points: None,
            length: 0.0,
            x: 0.0,
            y: 0.0,
            cx: 0.0,
            cy: 0.0,
        };
        this.points = ArrayList::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
        

        pub fn add(&mut self, mut x: f64, mut y: f64) {
            if !jcall!(self.points).isEmpty() {
                self.length += ((x - self.x) as f64).hypot((y - self.y) as f64);
            }
            self.x = x.clone();
            self.y = y.clone();
            jcall!(self.points).add(crate::java_into_object(vec![x.clone(), y.clone(), self.length.clone()]));
        }
        

        pub fn cubic(&mut self, mut a: f64, mut b: f64, mut c: f64, mut d: f64, mut e: f64, mut f: f64) {
            let mut startX: f64 = self.x.clone();
            let mut startY: f64 = self.y.clone();
            for i in (1..=48) {
                let mut t: f64 = ((i) as f64) / 48.0;
                let mut u: f64 = 1.0 - t;
                self.add(u * u * u * startX + 3.0 * u * u * t * a + 3.0 * u * t * t * c + t * t * t * e, u * u * u * startY + 3.0 * u * u * t * b + 3.0 * u * t * t * d + t * t * t * f);
            }
            self.cx = c.clone();
            self.cy = d.clone();
        }
        

        pub fn parse(&mut self, mut svg: String) {
            let mut index: i32 = 0;
            let mut mode: char = 'M';
            let mut values: Vec<f64> = vec![0.0; (6) as usize];
            let mut count: i32 = 0;
            while index < (svg.chars().count() as i32) {
                let mut first: char = svg.chars().nth((index.clone()) as usize).unwrap();
                if (first.clone()).is_whitespace() || first == ',' {
                    index += 1;
                    continue;
                }
                if (first.clone()).is_alphabetic() {
                    mode = first.clone();
                    index += 1;
                    if mode == 'z' || mode == 'Z' {
                        { let java_arguments = ({ let java_argument = crate::java::lang::JavaSelf::java_for_each_value::<Vec<f64>>(jcall!(self.points).get(0))[(0) as usize].clone(); java_argument }, crate::java::lang::JavaSelf::java_for_each_value::<Vec<f64>>(jcall!(self.points).get(0))[(1) as usize].clone(),); self.add(java_arguments.0, java_arguments.1) };
                    }
                    continue;
                }
                let mut start: i32 = index.clone();
                if first == '-' || first == '+' {
                    index += 1;
                }
                while ({ let java_value = index < (svg.chars().count() as i32); java_value }) && (svg.chars().nth((index.clone()) as usize).unwrap()).is_ascii_digit() {
                    index += 1;
                }
                if ({ let java_value = index < (svg.chars().count() as i32); java_value }) && svg.chars().nth((index.clone()) as usize).unwrap() == '.' {
                    index += 1;
                    while ({ let java_value = index < (svg.chars().count() as i32); java_value }) && (svg.chars().nth((index.clone()) as usize).unwrap()).is_ascii_digit() {
                        index += 1;
                    }
                }
                let mut base: f64 = (if crate::java::lang::Character::Character::isLowerCase(mode.clone())
             { ((if count % 2 == 0 { self.x.clone() } else { self.y.clone() })) } else { ((0) as f64) });
                values[({ let value = count; count += 1; value }) as usize] = base + svg[(start) as usize..(index) as usize].to_string().parse::<f64>().unwrap();
                match (mode.clone()).to_ascii_uppercase() {
                    switch_value if switch_value == 'M' || switch_value == 'L' => {
                        if count == 2 {
                            self.add(values[(0) as usize].clone(), values[(1) as usize].clone());
                            count = 0;
                        }
                        
                    }
                    switch_value if switch_value == 'C' => {
                        if count == 6 {
                            self.cubic(values[(0) as usize].clone(), values[(1) as usize].clone(), values[(2) as usize].clone(), values[(3) as usize].clone(), values[(4) as usize].clone(), values[(5) as usize].clone());
                            count = 0;
                        }
                        
                    }
                    switch_value if switch_value == 'S' => {
                        if count == 4 {
                            { let java_arguments = (2.0 * self.x - self.cx, 2.0 * self.y - self.cy, values[(0) as usize].clone(), values[(1) as usize].clone(), values[(2) as usize].clone(), values[(3) as usize].clone(),); self.cubic(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
                            count = 0;
                        }
                        
                    }
                    _ => {
                        panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Unsupported SVG command "), mode))));
                    }
                }
            }
            if count != 0 || self.length == 0.0 {
                panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Incomplete SVG path"))));
            }
        }
}

pub struct Motion {
    pub track: Option<Rc<RefCell<Track>>>,
    pub x: f64,
    pub y: f64,
    pub repeat: bool,
    pub speed: f64,
    pub target: f64,
    pub acceleration: f64,
    pub offset: f64,
    pub angle: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Motion
impl crate::java::lang::JavaCycles::JavaTrace for Motion {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.track, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.track);
    }
}


impl Motion {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut track: Option<Rc<RefCell<Track>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut repeat: bool) -> Self {
            let mut this = Self {
            track: None,
            x: 0.0,
            y: 0.0,
            repeat: false,
            speed: 0.0,
            target: 0.0,
            acceleration: 0.0,
            offset: 0.0,
            angle: 0.0,
            };
            this.track = track.clone();
            this.x = { let java_value = (({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(layer)) }; java_value }) - crate::java::lang::JavaSelf::java_for_each_value::<Vec<f64>>(jcall!(({ let java_field = jcall!(track).points.clone(); java_field })).get(0))[(0) as usize]).clone(); java_value };
            this.y = { let java_value = (({ let java_value = { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(layer)) }; java_value }) - crate::java::lang::JavaSelf::java_for_each_value::<Vec<f64>>(jcall!(({ let java_field = jcall!(track).points.clone(); java_field })).get(0))[(1) as usize]).clone(); java_value };
            this.repeat = repeat.clone();
            this
        }

        pub fn new(mut track: Option<Rc<RefCell<Track>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut repeat: bool) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(track, layer, repeat))))
        }
}

