// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::HashMap::HashMap;
// use crate::java::util::Random::Random;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;

// java.util.Random's seeded 48-bit linear congruential generator.
pub struct Random { seed: u64 }
impl Random {
    pub fn new(seed: i64) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self { seed: (seed as u64 ^ 0x5DEECE66D) & ((1u64 << 48) - 1) })))
    }
    pub fn nextInt(&mut self) -> i32 {
        self.seed = self.seed.wrapping_mul(0x5DEECE66D).wrapping_add(11) & ((1u64 << 48) - 1);
        (self.seed >> 16) as u32 as i32
    }
    pub fn nextIntBounded(&mut self, bound: i32) -> i32 {
        assert!(bound > 0, "IllegalArgumentException: bound must be positive");
        let mask = bound - 1;
        loop {
            let bits = (self.nextInt() as u32 >> 1) as i32;
            if bound & mask == 0 {
                return ((bits as i64 * bound as i64) >> 31) as i32;
            }
            let value = bits % bound;
            if (bits - value).checked_add(mask).is_some() {
                return value;
            }
        }
    }
    pub fn nextDouble(&mut self) -> f64 {
        let high = (self.nextInt() as u32 >> 6) as u64;
        let low = (self.nextInt() as u32 >> 5) as u64;
        ((high << 27) | low) as f64 / 9007199254740992.0
    }
    // Java nextBytes(bytes) fills the array: the converted code assigns the array these count random bytes
    pub fn java_next_bytes(&mut self, count: usize) -> Vec<i8> {
        let mut bytes: Vec<i8> = Vec::with_capacity(count);
        while bytes.len() < count {
            let value = self.nextInt();
            for shift in 0..4 { if bytes.len() < count { bytes.push((value >> (8 * shift)) as i8); } }
        }
        bytes
    }
}
use crate::java::lang::Exception::*;
use super::GDInstructionState::GDInstructionState;
use super::GDExtensionObjectList::GDExtensionObjectList;
use super::GDInstruction::GDInstruction;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
pub struct GDDungeonGenerator {
    pub random: Option<Rc<RefCell<Random>>>,
    pub width: i32,
    pub height: i32,
    pub tiles: Vec<i32>,
    pub rooms: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub steps: i32,
    pub restarts: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDDungeonGenerator
impl crate::java::lang::JavaCycles::JavaTrace for GDDungeonGenerator {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.random, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.rooms, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.random);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.rooms);
    }
}

pub static GDDungeonGenerator_CORRIDOR: crate::JavaStatic<i32> = crate::JavaStatic::new(|| -1);
pub static GDDungeonGenerator_FLOOR: crate::JavaStatic<i32> = crate::JavaStatic::new(|| -2);
pub static GDDungeonGenerator_MAX_CELLS: crate::JavaStatic<i32> = crate::JavaStatic::new(|| 65536);

impl GDDungeonGenerator {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut width: i32, mut height: i32, mut random: Option<Rc<RefCell<Random>>>) -> Self {
        let mut this = Self {
            random: None,
            width: 0,
            height: 0,
            tiles: Vec::new(),
            rooms: None,
            steps: 0,
            restarts: 0,
        };
        this.rooms = ArrayList::new();
        if width < 3 || height < 3 || width > GDDungeonGenerator_MAX_CELLS.with(Clone::clone) / height {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Invalid dungeon grid"))));
        }
        this.width = width.clone();
        this.height = height.clone();
        this.tiles = vec![0; (width * height) as usize];
        this.random = random.clone();
        this
    }

    pub fn new(mut width: i32, mut height: i32, mut random: Option<Rc<RefCell<Random>>>) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(width, height, random))))
    }
    

    pub fn range(&mut self, mut min: i32, mut max: i32) -> i32 {
        return min + { let java_random = (self.random).clone(); let java_bound = ((1) as i32).max((max - min + 1) as i32); jcall!(java_random).nextIntBounded(java_bound) };
    }
    

    pub fn free(&mut self, mut x: i32, mut y: i32, mut w: i32, mut h: i32) -> bool {
        for row in (y - 1..=y + h) {
            for col in (x - 1..=x + w) {
                if self.tiles[(row * self.width + col) as usize] != 0 {
                    return false;
                }
            }
        }
        return true;
    }
    

    pub fn rooms(&mut self, mut count: i32, mut minW: i32, mut maxW: i32, mut minH: i32, mut maxH: i32, mut attempts: i32, mut thickness: i32, mut r#loop: bool, mut extra: i32) {
        if minW > self.width - 2 || minH > self.height - 2 {
            return;
        }
        {
            let mut attempt: i32 = 0;
            while attempt < attempts && jcall!(self.rooms).size() < count {
                'java_next_N66435: {
            let mut w: i32 = { let java_arguments = ({ let java_argument = ((1) as i32).max((minW) as i32); java_argument }, ((self.width - 2) as i32).min((maxW) as i32),); self.range(java_arguments.0, java_arguments.1) };
            let mut h: i32 = { let java_arguments = ({ let java_argument = ((1) as i32).max((minH) as i32); java_argument }, ((self.height - 2) as i32).min((maxH) as i32),); self.range(java_arguments.0, java_arguments.1) };
            let mut x: i32 = { let java_arguments = (1, self.width - w - 1,); self.range(java_arguments.0, java_arguments.1) };
            let mut y: i32 = { let java_arguments = (1, self.height - h - 1,); self.range(java_arguments.0, java_arguments.1) };
            if !self.free(x.clone(), y.clone(), w.clone(), h.clone()) {
                break 'java_next_N66435;
            }
            jcall!(self.rooms).add(crate::java_into_object(vec![x.clone(), y.clone(), w.clone(), h.clone()]));
            for row in (y..y + h) {
                for col in (x..x + w) {
                    { let java_index = (row * self.width + col) as usize; self.tiles[java_index] = jcall!(self.rooms).size(); };
                }
            }
                }
            attempt += 1;
            }
        }
        let mut size: i32 = jcall!(self.rooms).size();
        if size < 2 {
            return;
        }
        for i in (1..size) {
            self.join(i - 1, i.clone(), thickness.clone());
        }
        if r#loop && size > 2 {
            self.join(size - 1, 0, thickness.clone());
        }
        for i in (0..extra) {
            let mut start: i32 = { let java_random = (self.random).clone(); let java_bound = size.clone(); jcall!(java_random).nextIntBounded(java_bound) };
            { let java_arguments = (start.clone(), (start + self.range(1, size - 1)) % size, thickness.clone(),); self.join(java_arguments.0, java_arguments.1, java_arguments.2) };
        }
    }
    

    pub fn join(&mut self, mut from: i32, mut to: i32, mut thickness: i32) {
        let mut a: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>(jcall!(self.rooms).get(from.clone()));
        let mut b: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>(jcall!(self.rooms).get(to.clone()));
        let mut x: i32 = a[(0) as usize] + a[(2) as usize] / 2;
        let mut y: i32 = a[(1) as usize] + a[(3) as usize] / 2;
        let mut targetX: i32 = b[(0) as usize] + b[(2) as usize] / 2;
        let mut targetY: i32 = b[(1) as usize] + b[(3) as usize] / 2;
        let mut horizontal: bool = jcall!(self.random).nextBoolean();
        let mut size: i32 = ((1) as i32).max((((thickness) as i32).min((((self.width) as i32).min((self.height) as i32)) as i32)) as i32);
        while x != targetX || y != targetY {
            if x != targetX && (horizontal || y == targetY) {
                x += (if x < targetX { 1 } else { -1 });
            } else {
                y += (if y < targetY { 1 } else { -1 });
            }
            for row in (((1) as i32).max((y - size / 2) as i32)..((self.height - 1) as i32).min((y + (size + 1) / 2) as i32)) {
                for col in (((1) as i32).max((x - size / 2) as i32)..((self.width - 1) as i32).min((x + (size + 1) / 2) as i32)) {
                    let mut cell: i32 = row * self.width + col;
                    if self.tiles[(cell) as usize] == 0 {
                        { let java_index = (cell) as usize; self.tiles[java_index] = GDDungeonGenerator_CORRIDOR.with(Clone::clone).clone(); };
                    }
                }
            }
            self.steps += 1;
        }
    }
    

    pub fn cave(&mut self, mut fraction: f64, mut brush: i32, mut border: i32) {
        let mut margin: i32 = ((1) as i32).max((border) as i32);
        if margin > (((self.width) as i32).min((self.height) as i32) - 1) / 2 {
            return;
        }
        let mut target: i32 = (((self.width - 2 * margin) * (self.height - 2 * margin)) as i32).min((((((((1) as f64).min((fraction) as f64) * (((self.tiles.len() as i32)) as f64)) as f64).round() as i64) as i32)) as i32);
        let mut frontier: Vec<i32> = vec![0; ((self.tiles.len() as i32)) as usize];
        let mut queued: Vec<bool> = vec![false; ((self.tiles.len() as i32)) as usize];
        let mut center: i32 = self.height / 2 * self.width + self.width / 2;
        let mut head: i32 = center.clone();
        frontier[(0) as usize] = head.clone();
        queued[(head) as usize] = true;
        let mut active: i32 = 1;
        let mut carved: i32 = 0;
        let mut retraced: i32 = 0;
        let mut directions: Vec<i32> = vec![1, -1, self.width.clone(), -self.width];
        let mut size: i32 = ((1) as i32).max((((brush) as i32).min((((self.width) as i32).min((self.height) as i32)) as i32)) as i32);
        while carved < target && active > 0 {
            if retraced >= size * 4 {
                let mut index: i32 = { let java_random = (self.random).clone(); let java_bound = active.clone(); jcall!(java_random).nextIntBounded(java_bound) };
                head = { let java_value = (frontier[(index) as usize]).clone(); java_value }.clone();
                frontier[(index) as usize] = { let java_value = (frontier[({ active -= 1; active }) as usize]).clone(); java_value }.clone();
                if self.tiles[(head) as usize] != 0 {
                    continue;
                }
                self.restarts += 1;
            }
            let mut previous: i32 = carved.clone();
            let mut x: i32 = head % self.width;
            let mut y: i32 = head / self.width;
            for row in (((margin) as i32).max((y - size / 2) as i32)..((self.height - margin) as i32).min((y + (size + 1) / 2) as i32)) {
                for col in (((margin) as i32).max((x - size / 2) as i32)..((self.width - margin) as i32).min((x + (size + 1) / 2) as i32)) {
                    let mut cell: i32 = row * self.width + col;
                    if self.tiles[(cell) as usize] != 0 {
                        continue;
                    }
                    { let java_index = (cell) as usize; self.tiles[java_index] = GDDungeonGenerator_FLOOR.with(Clone::clone).clone(); };
                    carved += 1;
                    for mut delta in (directions).clone() {
                        let mut next: i32 = cell + delta;
                        let mut nx: i32 = next % self.width;
                        let mut ny: i32 = next / self.width;
                        if !queued[(next) as usize] && self.tiles[(next) as usize] == 0 && nx >= margin && nx < self.width - margin && ny >= margin && ny < self.height - margin {
                            frontier[({ let value = active; active += 1; value }) as usize] = next.clone();
                            queued[(next) as usize] = true;
                        }
                    }
                }
            }
            self.steps += 1;
            retraced = (if previous == carved { retraced + 1 } else { 0 });
            let mut next: i32 = head + directions[({ let java_random = (self.random).clone(); let java_bound = 4; jcall!(java_random).nextIntBounded(java_bound) }) as usize];
            if next % self.width < margin || next % self.width >= self.width - margin || next / self.width < margin || next / self.width >= self.height - margin {
                head = center.clone();
                self.restarts += 1;
            } else {
                head = next.clone();
            }
        }
    }
    

    pub fn neighbors(&mut self, mut cell: i32) -> i32 {
        let mut count: i32 = 0;
        for dy in (-1..=1) {
            for dx in (-1..=1) {
                let mut x: i32 = cell % self.width + dx;
                let mut y: i32 = cell / self.width + dy;
                if (dx == 0 && dy == 0) || x < 0 || y < 0 || x >= self.width || y >= self.height {
                    continue;
                }
                let mut adjacent: i32 = self.tiles[(y * self.width + x) as usize].clone();
                if adjacent != 0 {
                    count += 1;
                }
            }
        }
        return count.clone();
    }
    

    pub fn entrance(&mut self, mut cell: i32) -> bool {
        return self.tiles[(cell) as usize] == GDDungeonGenerator_CORRIDOR.with(Clone::clone) && (self.tiles[(cell - 1) as usize] > 0 || self.tiles[(cell + 1) as usize] > 0 || self.tiles[(cell - self.width) as usize] > 0 || self.tiles[(cell + self.width) as usize] > 0);
    }
    

    pub fn enabled(mut value: String) -> bool {
        return ({ let java_value = String::from("yes").eq_ignore_ascii_case(&value.clone()) || String::from("true").eq_ignore_ascii_case(&value.clone()); java_value }) || (String::from("1") == value.clone());
    }
    

    // throws Exception
    pub fn generate(mut call: Option<Rc<RefCell<GDInstruction>>>, mut cave: bool, mut objects: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>, mut images: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>) -> bool {
        let mut tile: i32 = ((jcall!(call).n(1)) as i32);
        let mut width: i32 = ((jcall!(call).n(2)) as i32);
        let mut height: i32 = ((jcall!(call).n(3)) as i32);
        if tile <= 0 || width < 3 || height < 3 || width > GDDungeonGenerator_MAX_CELLS.with(Clone::clone) / height || tile > i32::MAX / ((width) as i32).max((height) as i32) {
            return false;
        }
        let mut map: Option<Rc<RefCell<GDDungeonGenerator>>> = GDDungeonGenerator::new(width.clone(), height.clone(), ({ let java_field = jcall!(({ let java_field = jcall!(call).state.clone(); java_field })).instanceRandom.clone(); java_field }).clone());
        let mut layer: String = GDInstructionOperands::GDInstructionOperands::unquote(jcall!(call).p((if cave { 6 } else { 8 })));
        let mut clear: bool = GDDungeonGenerator::enabled(jcall!(call).p((if cave { 11 } else { 19 })));
        let mut floor: String = jcall!(call).p(5);
        let mut wall: String = jcall!(call).p((if cave { 12 } else { 20 }));
        if ({ let java_value = !jcall!(objects).containsKey(crate::java_into_object(floor.clone())); java_value }) || (!cave && !{ let java_receiver = objects.clone(); let java_arguments = (crate::java_into_object(jcall!(call).p(6)),); let java_result = jcall!(java_receiver).containsKey(java_arguments.0); java_result }) {
            return false;
        }
        if cave {
            { let java_receiver = map.clone(); let java_arguments = ({ let java_argument = jcall!(call).n(8); java_argument }, { let java_argument = ((jcall!(call).n(9)) as i32); java_argument }, ((jcall!(call).n(10)) as i32),); jcall!(java_receiver).cave(java_arguments.0, java_arguments.1, java_arguments.2); };
        } else {
            { let java_receiver = map.clone(); let java_arguments = ({ let java_argument = ((jcall!(call).n(7)) as i32); java_argument }, { let java_argument = ((jcall!(call).n(9)) as i32); java_argument }, { let java_argument = ((jcall!(call).n(10)) as i32); java_argument }, { let java_argument = ((jcall!(call).n(11)) as i32); java_argument }, { let java_argument = ((jcall!(call).n(12)) as i32); java_argument }, { let java_argument = ((jcall!(call).n(15)) as i32); java_argument }, { let java_argument = ((jcall!(call).n(17)) as i32); java_argument }, { let java_argument = GDDungeonGenerator::enabled(jcall!(call).p(16)); java_argument }, ((jcall!(call).n(18)) as i32),); jcall!(java_receiver).rooms(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6, java_arguments.7, java_arguments.8); };
        }
        jcall!(({ let java_field = jcall!(call).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(call).scene.clone(); java_field }).clone()), String::from("__DungeonGenerator.StepsTaken"), crate::java_into_object(({ let java_field = jcall!(map).steps.clone(); java_field }).clone()));
        jcall!(({ let java_field = jcall!(call).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(call).scene.clone(); java_field }).clone()), String::from("__DungeonGenerator.WalkerRestarts"), crate::java_into_object(({ let java_field = jcall!(map).restarts.clone(); java_field }).clone()));
        let mut state: Option<Rc<RefCell<GDInstructionState>>> = ({ let java_field = jcall!(call).state.clone(); java_field }).clone();
        if jcall!(({ let java_field = jcall!(state).dungeonLayers.clone(); java_field })).add(crate::java_into_object(layer.clone())) {
            { let java_receiver = state.clone(); let java_arguments = (layer.clone(), { let java_argument = (width * tile - jcall!(({ let java_field = jcall!(call).util.clone(); java_field })).SceneWindowWidth()) / 2; java_argument }, (height * tile - jcall!(({ let java_field = jcall!(call).util.clone(); java_field })).SceneWindowHeight()) / 2,); jcall!(java_receiver).centerWorldView(java_arguments.0, java_arguments.1, java_arguments.2); };
            let mut preview: f64 = { let java_receiver = call.clone(); let java_arguments = (({ let java_field = jcall!(call).scene.clone(); java_field }).clone(), String::from("ZoomTarget"),); let java_result = jcall!(java_receiver).numericVariable(java_arguments.0, java_arguments.1); java_result };
            if preview > 0.0 {
                jcall!(state).setCameraZoom(layer.clone(), preview.clone());
            }
        }
        for i in (0..{ let java_bound = jcall!(({ let java_field = jcall!(map).rooms.clone(); java_field })).size(); java_bound }) {
            let mut bounds: Vec<i32> = crate::java::lang::JavaSelf::java_for_each_value::<Vec<i32>>(jcall!(({ let java_field = jcall!(map).rooms.clone(); java_field })).get(i.clone()));
            let mut room: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = GDDungeonGenerator::place(state.clone(), { let java_argument = crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<GDExtensionObjectList>>>>(jcall!(objects).get(crate::java_into_object(floor.clone()))); java_argument }, crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(images).get(crate::java_into_object(floor.clone()))), layer.clone(), tile * bounds[(0) as usize], tile * bounds[(1) as usize], tile * bounds[(2) as usize], tile * bounds[(3) as usize]);
            jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(room).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("__DungeonGenerator.RoomID"), crate::java_into_object(i + 1));
            jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(room).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("__DungeonGenerator.RoomWidth"), crate::java_into_object(bounds[(2) as usize].clone()));
            jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(room).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("__DungeonGenerator.RoomHeight"), crate::java_into_object(bounds[(3) as usize].clone()));
            jcall!(({ let java_field = jcall!(state).variables.clone(); java_field })).set(crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(room).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("__DungeonGenerator.Visited"), crate::java_into_object(true));
        }
        for cell in (0..{ let java_bound = (({ let java_field = jcall!(map).tiles.clone(); java_field }).len() as i32); java_bound }) {
            let mut kind: i32 = jcall!(map).tiles[(cell) as usize].clone();
            if kind > 0 {
                continue;
            }
            let mut name: String = String::new();
            if kind == GDDungeonGenerator_FLOOR.with(Clone::clone) {
                name = floor.clone();
            } else if kind == GDDungeonGenerator_CORRIDOR.with(Clone::clone) {
                name = { let java_value = (jcall!(call).p(6)).clone(); java_value };
            } else if jcall!(objects).containsKey(crate::java_into_object(wall.clone())) && jcall!(map).neighbors(cell.clone()) != 0 {
                name = wall.clone();
            } else if !clear && { let java_receiver = objects.clone(); let java_arguments = (crate::java_into_object(jcall!(call).p(4)),); let java_result = jcall!(java_receiver).containsKey(java_arguments.0); java_result } {
                name = { let java_value = (jcall!(call).p(4)).clone(); java_value };
            } else {
                continue;
            }
            let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = GDDungeonGenerator::place(state.clone(), { let java_argument = crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<GDExtensionObjectList>>>>(jcall!(objects).get(crate::java_into_object(name.clone()))); java_argument }, crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(images).get(crate::java_into_object(name.clone()))), layer.clone(), tile * (cell % width), tile * (cell / width), tile.clone(), tile.clone());
            if kind == GDDungeonGenerator_CORRIDOR.with(Clone::clone) {
                { let java_receiver = ({ let java_field = jcall!(state).variables.clone(); java_field }).clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("__DungeonGenerator.IsRoomEntrance"), crate::java_into_object((if jcall!(map).entrance(cell.clone()) { 1 } else { 0 })),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
            } else if kind == GDDungeonGenerator_FLOOR.with(Clone::clone) && GDDungeonGenerator::enabled(jcall!(call).p(13)) {
                { let java_receiver = ({ let java_field = jcall!(state).variables.clone(); java_field }).clone(); let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(({ let java_field = jcall!(item).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone()), String::from("__DungeonGenerator.Neighbors"), crate::java_into_object(jcall!(map).neighbors(cell.clone())),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
            }
        }
        return true;
    }
    

    // throws Exception
    pub fn place(mut state: Option<Rc<RefCell<GDInstructionState>>>, mut factory: Option<Rc<RefCell<GDExtensionObjectList>>>, mut image: String, mut layer: String, mut x: i32, mut y: i32, mut width: i32, mut height: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> {
        let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let java_receiver = factory.clone(); let java_arguments = (state.clone(), x.clone(), y.clone(), layer.clone(), width.clone(), height.clone(), (if image.is_empty() { crate::org::allbinary::game::layout::GDObject::GDObject_NO_SHARED_FRAME.with(Clone::clone).clone() } else { jcall!(state).worldImage(image.clone()) }),); let java_result = jcall!(java_receiver).createSized(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6); java_result };
        jcall!(item).setTextGeometry(width.clone(), height.clone());
        jcall!(item).as_GDGameLayer_mut().viewZoom = jcall!(state).cameraZoom(layer.clone());
        jcall!(item).as_GDGameLayer_mut().viewOriginX = jcall!(state).cameraLeft(layer.clone());
        jcall!(item).as_GDGameLayer_mut().viewOriginY = jcall!(state).cameraTop(layer.clone());
        return item.clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            random: None,
            width: 0,
            height: 0,
            tiles: Vec::new(),
            rooms: None,
            steps: 0,
            restarts: 0,
        }
    }
}

