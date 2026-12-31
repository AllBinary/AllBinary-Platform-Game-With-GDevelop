// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::Arrays::Arrays;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use super::GDWorldImage::GDWorldImage;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Inverse-square samples in scene space. Render and collision share the same threshold contour. 
pub struct GDMarchingField {
    pub cellWidth: f64,
    pub cellHeight: f64,
    pub threshold: f64,
    pub outside: bool,
    pub interpolated: bool,
    pub territoryBorder: f64,
    pub values: Vec<Vec<f64>>,
    pub width: i32,
    pub height: i32,
    pub runs: Vec<i32>,
    pub bounds: Vec<i32>,
    pub dirty: bool,
    pub hitboxesDirty: bool,
    pub pixels: Vec<i32>,
    pub fill: i32,
    pub firstRow: i32,
    pub lastRow: i32,
    pub floodQueue: Vec<i32>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDMarchingField
impl crate::java::lang::JavaCycles::JavaTrace for GDMarchingField {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}

pub static GDMarchingField_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDMarchingField>>>> = crate::JavaStatic::new(|| GDMarchingField::new(0, 0, 1, 1));

impl GDMarchingField {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn setFill(&mut self, mut red: i32, mut green: i32, mut blue: i32, mut alpha: i32) {
        self.fill = (alpha << 24) | (red << 16) | (green << 8) | blue;
        self.pixels = vec![0; (self.width * self.height) as usize];
        self.dirty = true;
    }
    

    pub fn fillOpacity(&mut self) -> i32 {
        return ((((self.fill) as u32) >> (24)) as i32);
    }
    

    pub fn setFillColor(&mut self, mut color: i32) {
        let mut next: i32 = (self.fill & 0xff000000_u32 as i32) | (color & 0xffffff);
        if self.fill != next && !match &(GDMarchingField_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } {
            self.fill = next.clone();
            self.dirty = true;
        }
    }
    

    pub fn setFillOpacity(&mut self, mut opacity: i32) {
        let mut next: i32 = (self.fill & 0xffffff) | (((0) as i32).max((((255) as i32).min((opacity) as i32)) as i32) << 24);
        if self.fill != next && !match &(GDMarchingField_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } {
            self.fill = next.clone();
            self.dirty = true;
        }
    }
    

    pub fn threshold(&mut self) -> f64 {
        return self.threshold.clone();
    }
    

    pub fn cellWidth(&mut self) -> f64 {
        return self.cellWidth.clone();
    }
    

    pub fn cellHeight(&mut self) -> f64 {
        return self.cellHeight.clone();
    }
    

    pub fn fillOutside(&mut self) -> bool {
        return self.outside.clone();
    }
    

    pub fn setInterpolated(&mut self, mut value: bool) {
        self.interpolated = value.clone();
    }
    

    pub fn setThreshold(&mut self, mut threshold: f64) {
        if !match &(GDMarchingField_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } && self.threshold != threshold {
            self.threshold = threshold.clone();
            self.dirty = true;
            self.hitboxesDirty = true;
        }
    }
    

    pub fn setFillOutside(&mut self, mut value: bool) {
        if !match &(GDMarchingField_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } && self.outside != value {
            self.outside = value.clone();
            self.dirty = true;
        }
    }
    

    pub fn setCellSize(&mut self, mut width: f64, mut height: f64) {
        if ({ let java_value = match &(GDMarchingField_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } || width < 1.0 || height < 1.0 || (width.clone()).is_nan(); java_value }) || (height.clone()).is_nan() {
            return;
        }
        if width != self.cellWidth || height != self.cellHeight {
            self.cellWidth = width.clone();
            self.cellHeight = height.clone();
            if self.interpolated {
                self.clear();
            }
            self.dirty = true;
            self.hitboxesDirty = true;
        }
    }
    

    pub fn valueAt(&mut self, mut x: f64, mut y: f64) -> f64 {
        let mut column: i32 = ((((x / self.cellWidth) as f64).floor()) as i32);
        let mut row: i32 = ((((y / self.cellHeight) as f64).floor()) as i32);
        if row < 0 || column < 0 || row >= (self.values.len() as i32) || column >= (self.values[(0) as usize].len() as i32) {
            return 0.0;
        }
        if !self.interpolated {
            return self.values[(row) as usize][(column) as usize].clone();
        }
        if ({ let java_value = row + 1 >= self.rows(); java_value }) || column + 1 >= self.columns() {
            return 0.0;
        }
        let mut gridX: f64 = x / self.cellWidth;
        let mut gridY: f64 = y / self.cellHeight;
        let mut weighted: f64 = 0.0;
        let mut total: f64 = 0.0;
        for v in (row..=row + 1) {
            for u in (column..=column + 1) {
                let mut distance: f64 = ((((u) as f64) - gridX) as f64).hypot((((v) as f64) - gridY) as f64);
                if distance == 0.0 {
                    return self.values[(v) as usize][(u) as usize].clone();
                }
                weighted += self.values[(v) as usize][(u) as usize] / distance;
                total += 1.0 / distance;
            }
        }
        return weighted / total;
    }
    

    pub fn contains(&mut self, mut x: f64, mut y: f64) -> bool {
        if self.interpolated && self.outside {
            return self.valueAt(x.clone(), y.clone()) < self.threshold;
        }
        return self.valueAt(x.clone(), y.clone()) > self.threshold;
    }
    

    pub fn initializeTerritory(&mut self, mut border: f64) {
        if match &(GDMarchingField_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } {
            return;
        }
        self.territoryBorder = border.clone();
        self.clear();
        { let java_arguments = (0.0, 0.0, ((self.width) as f64).clone(), 0.0, border.clone(), 1.5, false,); self.stroke(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6) };
        { let java_arguments = (((self.width) as f64).clone(), 0.0, ((self.width) as f64).clone(), ((self.height) as f64).clone(), border.clone(), 1.5, false,); self.stroke(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6) };
        { let java_arguments = (((self.width) as f64).clone(), ((self.height) as f64).clone(), 0.0, ((self.height) as f64).clone(), border.clone(), 1.5, false,); self.stroke(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6) };
        { let java_arguments = (0.0, ((self.height) as f64).clone(), 0.0, 0.0, border.clone(), 1.5, false,); self.stroke(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6) };
        self.draw();
        self.updateHitboxes();
    }
    

    pub fn completion(&mut self) -> i32 {
        let mut start: f64 = self.territoryBorder * 1.5;
        let mut strideX: f64 = (((self.width) as f64) - 2.0 * start) / 9.0;
        let mut strideY: f64 = (((self.height) as f64) - 2.0 * start) / 9.0;
        let mut count: i32 = 0;
        for y in (0..10) {
            for x in (0..10) {
                if self.valueAt(start + ((x) as f64) * strideX, start + ((y) as f64) * strideY) > 1.0 {
                    count += 1;
                }
            }
        }
        return count.clone();
    }
    

    pub fn visit(&mut self, mut x: i32, mut y: i32, mut threshold: f64, mut fillValue: f64, mut erase: bool, mut count: i32) -> i32 {
        if ({ let java_value = x < 0 || x >= self.columns() || y < 0; java_value }) || y >= self.rows() {
            return count.clone();
        }
        let mut old: f64 = self.values[(y) as usize][(x) as usize].clone();
        if old == fillValue || ((if erase { old <= threshold } else { old >= threshold })) {
            return count.clone();
        }
        { let java_index0 = (y) as usize; { let java_index = (x) as usize; self.values[java_index0][java_index] = fillValue.clone(); } };
        { let java_index = (count) as usize; self.floodQueue[java_index] = y * self.columns() + x; };
        return count + 1;
    }
    

    pub fn flood(&mut self, mut originX: f64, mut originY: f64, mut limit: f64, mut thickness: f64, mut cappingRatio: f64, mut erase: bool) {
        if match &(GDMarchingField_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } {
            return;
        }
        let mut columns: i32 = self.columns();
        let mut rows: i32 = self.rows();
        if (self.floodQueue.len() as i32) < rows * columns {
            self.floodQueue = vec![0; (rows * columns) as usize];
        }
        let mut radius: f64 = thickness / self.cellWidth;
        let mut fillValue: f64 = (if erase { ((0) as f64) } else { ((limit) as f64).max((radius * radius * 1024.0 * 1024.0) as f64) });
        let mut count: i32 = { let java_arguments = ({ let java_argument = ((((originX / self.cellWidth) as f64).round() as i64) as i32); java_argument }, ((((originY / self.cellHeight) as f64).round() as i64) as i32), limit.clone(), fillValue.clone(), erase.clone(), 0,); self.visit(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
        if count == 0 {
            return;
        }
        for i in (0..count) {
            let mut x: i32 = self.floodQueue[(i) as usize] % columns;
            let mut y: i32 = self.floodQueue[(i) as usize] / columns;
            count = self.visit(x - 1, y.clone(), limit.clone(), fillValue.clone(), erase.clone(), count.clone());
            count = self.visit(x + 1, y.clone(), limit.clone(), fillValue.clone(), erase.clone(), count.clone());
            count = self.visit(x.clone(), y - 1, limit.clone(), fillValue.clone(), erase.clone(), count.clone());
            count = self.visit(x.clone(), y + 1, limit.clone(), fillValue.clone(), erase.clone(), count.clone());
        }
        if cappingRatio > 0.0 && thickness > 0.0 {
            for i in (0..count) {
                let mut x: i32 = self.floodQueue[(i) as usize] % columns;
                let mut y: i32 = self.floodQueue[(i) as usize] / columns;
                if (x > 0 && self.values[(y) as usize][(x - 1) as usize] != fillValue) || (x + 1 < columns && self.values[(y) as usize][(x + 1) as usize] != fillValue) || (y > 0 && self.values[(y - 1) as usize][(x) as usize] != fillValue) || (y + 1 < rows && self.values[(y + 1) as usize][(x) as usize] != fillValue) {
                    { let java_arguments = (((x) as f64) * self.cellWidth, ((y) as f64) * self.cellHeight, ((x) as f64) * self.cellWidth, ((y) as f64) * self.cellHeight, thickness.clone(), cappingRatio.clone(), erase.clone(),); self.stroke(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6) };
                    { let java_index0 = (y) as usize; { let java_index = (x) as usize; self.values[java_index0][java_index] = fillValue.clone(); } };
                }
            }
        }
        self.dirty = true;
        self.hitboxesDirty = true;
    }
    

    pub fn width(&mut self) -> i32 {
        return self.width.clone();
    }
    

    pub fn height(&mut self) -> i32 {
        return self.height.clone();
    }
    

    pub fn columns(&mut self) -> i32 {
        return (self.values[(0) as usize].len() as i32).clone();
    }
    

    pub fn rows(&mut self) -> i32 {
        return (self.values.len() as i32).clone();
    }
    

    pub fn setGridValue(&mut self, mut column: i32, mut row: i32, mut value: f64) {
        if ({ let java_value = match &(GDMarchingField_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } || column < 0 || row < 0 || column >= self.columns(); java_value }) || row >= self.rows() {
            return;
        }
        if self.values[(row) as usize][(column) as usize] != value {
            { let java_index0 = (row) as usize; { let java_index = (column) as usize; self.values[java_index0][java_index] = value.clone(); } };
            self.dirty = true;
            self.hitboxesDirty = true;
        }
    }
    

    pub fn transform(&mut self, mut coefficient: f64, mut offset: f64) {
        if match &(GDMarchingField_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } {
            return;
        }
        for mut row in (self.values).clone() {
            for x in (0..(row.len() as i32)) {
                row[(x) as usize] = (if coefficient == 0.0 { offset.clone() } else { coefficient * row[(x) as usize] + offset });
            }
        }
        self.dirty = true;
        self.hitboxesDirty = true;
    }
    

    pub fn clamp(&mut self, mut minimum: f64, mut maximum: f64) {
        if match &(GDMarchingField_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } {
            return;
        }
        for mut row in (self.values).clone() {
            for x in (0..(row.len() as i32)) {
                row[(x) as usize] = ((minimum) as f64).max((((maximum) as f64).min((row[(x) as usize]) as f64)) as f64);
            }
        }
        self.dirty = true;
        self.hitboxesDirty = true;
    }
    

    pub fn combine(mut old: f64, mut value: f64, mut operation: String) -> f64 {
        match operation {
            switch_value if switch_value == String::from("Addition") => {
                return old + value;
            }
            switch_value if switch_value == String::from("Subtraction") => {
                return old - value;
            }
            switch_value if switch_value == String::from("Multiplication") => {
                return old * value;
            }
            switch_value if switch_value == String::from("Minimum") => {
                return ((old) as f64).min((value) as f64);
            }
            _ => {
                return ((old) as f64).max((value) as f64);
            }
        }
    }
    

    pub fn hill(&mut self, mut centerX: f64, mut centerY: f64, mut height: f64, mut radius: f64, mut opacity: f64, mut cappingRatio: f64, mut operation: String) {
        if match &(GDMarchingField_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } || radius <= 0.0 {
            return;
        }
        let mut peak: f64 = ((1) as f64).max((height) as f64);
        let mut scale: f64 = ((peak.clone()) as f64).ln() * self.cellWidth * self.cellWidth / (radius * radius);
        let mut reach: f64 = radius * cappingRatio;
        let mut firstX: i32 = ((0) as i32).max(((((((centerX - reach) / self.cellWidth) as f64).floor()) as i32)) as i32);
        let mut lastX: i32 = ((self.columns() - 1) as i32).min(((((((centerX + reach) / self.cellWidth) as f64).ceil()) as i32)) as i32);
        let mut firstY: i32 = ((0) as i32).max(((((((centerY - reach) / self.cellHeight) as f64).floor()) as i32)) as i32);
        let mut lastY: i32 = ((self.rows() - 1) as i32).min(((((((centerY + reach) / self.cellHeight) as f64).ceil()) as i32)) as i32);
        for y in (firstY..=lastY) {
            let mut dy: f64 = ((y) as f64) - centerY / self.cellHeight;
            for x in (firstX..=lastX) {
                let mut dx: f64 = ((x) as f64) - centerX / self.cellWidth;
                let mut distanceSquared: f64 = ((1.0 / (((1024 * 1024)) as f64)) as f64).max((dx * dx + dy * dy) as f64);
                let mut strength: f64 = opacity * peak * ((-distanceSquared * scale) as f64).exp();
                { let java_arguments = (x.clone(), y.clone(), GDMarchingField::combine(self.values[(y) as usize][(x) as usize].clone(), strength.clone(), operation.clone()),); self.setGridValue(java_arguments.0, java_arguments.1, java_arguments.2) };
            }
        }
    }
    

    pub fn normal(&mut self, mut pointX: f64, mut pointY: f64, mut component: i32) -> f64 {
        if pointX < 0.0 || pointY < 0.0 || pointX > ((self.width) as f64) || pointY > ((self.height) as f64) {
            return 0.0;
        }
        if ({ let java_value = self.rows() < 3; java_value }) || self.columns() < 3 {
            return (((if component == 2 { 1 } else { 0 })) as f64);
        }
        let mut gridX: f64 = ((1) as f64).max((((self.columns() - 2) as f64).min((pointX / self.cellWidth) as f64)) as f64);
        let mut gridY: f64 = ((1) as f64).max((((self.rows() - 2) as f64).min((pointY / self.cellHeight) as f64)) as f64);
        let mut column: i32 = ((gridX) as i32);
        let mut row: i32 = ((gridY) as i32);
        let mut nx: f64 = 0.0;
        let mut ny: f64 = 0.0;
        let mut nz: f64 = 0.0;
        for y in (row..=((gridY.clone()) as f64).ceil()) {
            for x in (column..=((gridX.clone()) as f64).ceil()) {
                let mut z: f64 = self.values[(y) as usize][(x) as usize].clone();
                let mut left: f64 = self.values[(y) as usize][(x - 1) as usize] - z;
                let mut right: f64 = self.values[(y) as usize][(x + 1) as usize] - z;
                let mut top: f64 = self.values[(y - 1) as usize][(x) as usize] - z;
                let mut bottom: f64 = self.values[(y + 1) as usize][(x) as usize] - z;
                let mut l: f64 = 1.0 / ((1) as f64).hypot((left) as f64);
                let mut r: f64 = 1.0 / ((1) as f64).hypot((right) as f64);
                let mut t: f64 = 1.0 / ((1) as f64).hypot((top) as f64);
                let mut b: f64 = 1.0 / ((1) as f64).hypot((bottom) as f64);
                let mut distance: f64 = ((gridX - ((x) as f64)) as f64).hypot((gridY - ((y) as f64)) as f64);
                let mut weight: f64 = (if distance == 0.0 { ((1) as f64) } else { 1.0 / distance });
                nx += (left * l - right * r) * (t + b) * weight;
                ny += (top * t - bottom * b) * (l + r) * weight;
                nz += (l + r) * (t + b) * weight;
            }
        }
        let mut length: f64 = ((nx * nx + ny * ny + nz * nz) as f64).sqrt();
        if length == 0.0 {
            return (((if component == 2 { 1 } else { 0 })) as f64);
        }
        return ((if component == 0 { nx.clone() } else { (if component == 1 { ny.clone() } else { nz.clone() }) })) / length;
    }
    

    pub fn merge(&mut self, mut source: Option<Rc<RefCell<GDMarchingField>>>, mut operation: String) {
        if match &(GDMarchingField_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } || match (&source, &GDMarchingField_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return;
        }
        let mut rows: i32 = (((self.values.len() as i32)) as i32).min(((({ let java_field = jcall!(source).values.clone(); java_field }).len() as i32)) as i32);
        let mut columns: i32 = (((self.values[(0) as usize].len() as i32)) as i32).min(((jcall!(source).values[(0) as usize].len() as i32)) as i32);
        for row in (0..rows) {
            let mut output: Vec<f64> = self.values[(row) as usize].clone();
            let mut input: Vec<f64> = jcall!(source).values[(row) as usize].clone();
            for column in (0..columns) {
                let mut old: f64 = output[(column) as usize].clone();
                let mut value: f64 = input[(column) as usize].clone();
                output[(column) as usize] = GDMarchingField::combine(old.clone(), value.clone(), operation.clone());
                if output[(column) as usize] != old {
                    self.dirty = true;
                    self.hitboxesDirty = true;
                }
            }
        }
    }
    

    pub fn clear(&mut self) {
        let mut columns: i32 = 1 + ((((((self.width) as f64) / self.cellWidth) as f64).ceil()) as i32);
        let mut rows: i32 = 1 + ((((((self.height) as f64) / self.cellHeight) as f64).ceil()) as i32);
        if (self.values.len() as i32) != rows || (self.values[(0) as usize].len() as i32) != columns {
            self.values = vec![vec![0.0; (columns) as usize]; (rows) as usize];
        } else {
            for mut row in (self.values).clone() {
                Arrays::fill(row.clone(), 0.0);
            }
        }
        self.dirty = true;
        self.hitboxesDirty = true;
    }
    

    pub fn new_struct(mut width: i32, mut height: i32, mut cellWidth: i32, mut cellHeight: i32) -> Self {
        let mut this = Self {
            cellWidth: 0.0,
            cellHeight: 0.0,
            threshold: 0.0,
            outside: false,
            interpolated: false,
            territoryBorder: 0.0,
            values: Vec::new(),
            width: 0,
            height: 0,
            runs: Vec::new(),
            bounds: Vec::new(),
            dirty: false,
            hitboxesDirty: false,
            pixels: Vec::new(),
            fill: 0,
            firstRow: 0,
            lastRow: 0,
            floodQueue: Vec::new(),
        };
        this.threshold = 1.0;
        this.territoryBorder = 19.0;
        this.runs = vec![0; (0) as usize];
        this.bounds = vec![0; (0) as usize];
        this.pixels = vec![0; (0) as usize];
        this.floodQueue = vec![0; (0) as usize];
        this.width = width.clone();
        this.height = height.clone();
        this.cellWidth = { let java_value = (((((1) as i32).max((cellWidth) as i32)) as f64)).clone(); java_value };
        this.cellHeight = { let java_value = (((((1) as i32).max((cellHeight) as i32)) as f64)).clone(); java_value };
        this.values = { let java_value = (vec![vec![0.0; (1 + ((((((width) as f64) / this.cellWidth) as f64).ceil()) as i32)) as usize]; (1 + ((((((height) as f64) / this.cellHeight) as f64).ceil()) as i32)) as usize]).clone(); java_value };
        this
    }

    pub fn new(mut width: i32, mut height: i32, mut cellWidth: i32, mut cellHeight: i32) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(width, height, cellWidth, cellHeight))))
    }
    

    pub fn stroke(&mut self, mut startX: f64, mut startY: f64, mut endX: f64, mut endY: f64, mut radius: f64, mut cap: f64, mut erase: bool) {
        self.stroke8(startX.clone(), startY.clone(), endX.clone(), endY.clone(), radius.clone(), cap.clone(), erase.clone(), false);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn stroke8(&mut self, mut startX: f64, mut startY: f64, mut endX: f64, mut endY: f64, mut radius: f64, mut cap: f64, mut erase: bool, mut additive: bool) {
        if radius <= 0.0 || match &(GDMarchingField_EMPTY.with(Clone::clone)) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } {
            return;
        }
        let mut dx: f64 = endX - startX;
        let mut dy: f64 = endY - startY;
        let mut length2: f64 = dx * dx + dy * dy;
        let mut r2: f64 = radius * radius;
        let mut reach: f64 = (if cap <= 0.0 { f64::INFINITY.clone() } else { cap * radius });
        let mut firstX: i32 = ((0) as i32).max(((((((((startX) as f64).min((endX) as f64) - reach) / self.cellWidth) as f64).ceil()) as i32)) as i32);
        let mut lastX: i32 = (((self.values[(0) as usize].len() as i32) - 1) as i32).min(((((((((startX) as f64).max((endX) as f64) + reach) / self.cellWidth) as f64).floor()) as i32)) as i32);
        let mut firstY: i32 = ((0) as i32).max(((((((((startY) as f64).min((endY) as f64) - reach) / self.cellHeight) as f64).ceil()) as i32)) as i32);
        let mut lastY: i32 = (((self.values.len() as i32) - 1) as i32).min(((((((((startY) as f64).max((endY) as f64) + reach) / self.cellHeight) as f64).floor()) as i32)) as i32);
        for row in (firstY..=lastY) {
            let mut y: f64 = ((row) as f64) * self.cellHeight - startY;
            for col in (firstX..=lastX) {
                let mut x: f64 = ((col) as f64) * self.cellWidth - startX;
                let mut t: f64 = (if length2 == 0.0 { ((0) as f64) } else { ((0) as f64).max((((1) as f64).min(((x * dx + y * dy) / length2) as f64)) as f64) });
                let mut a: f64 = x - t * dx;
                let mut b: f64 = y - t * dy;
                let mut d2: f64 = a * a + b * b;
                if cap > 0.0 && d2 > cap * cap * r2 {
                    continue;
                }
                let mut old: f64 = self.values[(row) as usize][(col) as usize].clone();
                let mut strength: f64 = r2 / ((d2) as f64).max((0.000001) as f64);
                let mut value: f64 = (if erase { ((old) as f64).min((d2 / r2) as f64) } else { (if additive { old + strength } else { ((old) as f64).max((strength) as f64) }) });
                if old != value {
                    { let java_index0 = (row) as usize; { let java_index = (col) as usize; self.values[java_index0][java_index] = value.clone(); } };
                    self.dirty = true;
                    self.hitboxesDirty = true;
                }
            }
        }
    }
    

    pub fn spans(&mut self, mut vertical: bool) -> Vec<i32> {
        let mut across: i32 = (if vertical { self.height.clone() } else { self.width.clone() });
        let mut along: i32 = (if vertical { self.width.clone() } else { self.height.clone() });
        let mut step: f64 = (if vertical { self.cellHeight.clone() } else { self.cellWidth.clone() });
        let mut stride: f64 = (if vertical { self.cellWidth.clone() } else { self.cellHeight.clone() });
        let mut axis: i32 = (if vertical { 1 } else { 0 });
        let mut cells: i32 = ((if vertical { (self.values.len() as i32).clone() } else { (self.values[(0) as usize].len() as i32).clone() })) - 1;
        let mut strips: i32 = ((if vertical { (self.values[(0) as usize].len() as i32).clone() } else { (self.values.len() as i32).clone() })) - 1;
        let mut inverse: bool = !vertical && self.outside;
        let mut result: Vec<i32> = vec![0; (128) as usize];
        let mut size: i32 = 0;
        for offset in (0..along).step_by((2) as usize) {
            let mut index: i32 = (((((offset) as f64) / stride)) as i32);
            if index >= strips {
                break;
            }
            let mut fraction: f64 = ((1) as f64).min(((((offset) as f64) % stride + 0.5) / stride) as f64);
            let mut start: i32 = -1;
            let mut previous: f64 = 0.0;
            let mut wasInside: bool = false;
            for i in (0..=cells) {
                let mut lo: f64 = (if vertical { self.values[(i) as usize][(index) as usize].clone() } else { self.values[(index) as usize][(i) as usize].clone() });
                let mut hi: f64 = (if vertical { self.values[(i) as usize][(index + 1) as usize].clone() } else { self.values[(index + 1) as usize][(i) as usize].clone() });
                let mut value: f64 = lo + (hi - lo) * fraction;
                let mut inside: bool = inverse != (value >= self.threshold);
                if inside != wasInside || (inside && i == cells) {
                    let mut edge: i32 = 0;
                    if inside && wasInside {
                        edge = across.clone();
                    } else if i == 0 {
                        edge = 0;
                    } else {
                        edge = { let java_value = (((across) as i32).min(((((((((i - 1) as f64) + (self.threshold - previous) / (value - previous)) * step) as f64).round() as i64) as i32)) as i32)).clone(); java_value };
                    }
                    if inside && !wasInside {
                        start = edge.clone();
                    }
                    wasInside = inside.clone();
                    if !inside || i == cells {
                        if size + 4 > (result.len() as i32) {
                            result = { let java_value = ({ let mut copied = (result).clone(); let count = (result.len() as i32) * 2; assert!(count >= 0, "NegativeArraySizeException"); copied.resize_with(count as usize, Default::default); copied }).clone(); java_value };
                        }
                        let mut end: i32 = (if inside { across.clone() } else { edge.clone() });
                        let mut thickness: i32 = ((2) as i32).min((along - offset) as i32);
                        if end == start {
                            previous = value.clone();
                            continue;
                        }
                        if size >= 4 && result[(size - 4 + axis) as usize] == start && result[(size - 2 + axis) as usize] == end - start && result[(size - 3 - axis) as usize] + result[(size - 1 - axis) as usize] == offset {
                            result[(size - 1 - axis) as usize] += thickness.clone();
                            previous = value.clone();
                            continue;
                        }
                        result[({ let value = size; size += 1; value }) as usize] = (if vertical { offset.clone() } else { start.clone() });
                        result[({ let value = size; size += 1; value }) as usize] = (if vertical { start.clone() } else { offset.clone() });
                        result[({ let value = size; size += 1; value }) as usize] = (if vertical { thickness.clone() } else { end - start });
                        result[({ let value = size; size += 1; value }) as usize] = (if vertical { end - start } else { thickness.clone() });
                    }
                }
                previous = value.clone();
            }
        }
        return { let mut copied = (result).clone(); let count = size; assert!(count >= 0, "NegativeArraySizeException"); copied.resize_with(count as usize, Default::default); copied };
    }
    

    pub fn draw(&mut self) {
        if self.dirty {
            self.runs = self.spans(false);
            if (self.pixels.len() as i32) > 0 {
                Arrays::fill(self.pixels.clone(), 0);
                self.firstRow = self.height.clone();
                self.lastRow = 0;
                for i in (0..(self.runs.len() as i32)).step_by((4) as usize) {
                    let mut top: i32 = self.runs[(i + 1) as usize].clone();
                    let mut bottom: i32 = top + self.runs[(i + 3) as usize];
                    self.firstRow = { let java_value = (((self.firstRow) as i32).min((top) as i32)).clone(); java_value };
                    self.lastRow = { let java_value = (((self.lastRow) as i32).max((bottom) as i32)).clone(); java_value };
                    for y in (top..bottom) {
                        let mut start: i32 = self.width * y + self.runs[(i) as usize];
                        { let java_from = start; let java_to = start + self.runs[(i + 2) as usize]; let java_fill = (self.fill).clone(); self.pixels[java_from as usize..java_to as usize].fill(java_fill); };
                    }
                }
            }
            self.dirty = false;
        }
    }
    

    pub fn updateHitboxes(&mut self) {
        if self.hitboxesDirty {
            self.bounds = self.spans(true);
            self.hitboxesDirty = false;
        }
    }
    

    pub fn hitboxes(&mut self) -> Vec<i32> {
        return self.bounds.clone();
    }
    

    pub fn paintFill(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) {
        if self.lastRow > self.firstRow {
            jcall!(graphics).drawRGB(self.pixels.clone(), self.firstRow * self.width, self.width.clone(), 0, self.firstRow.clone(), self.width.clone(), self.lastRow - self.firstRow, true);
        }
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut image: Option<Rc<RefCell<GDWorldImage>>>, mut x: i32, mut y: i32) {
        let mut spans: Vec<i32> = self.runs.clone();
        for i in (0..(spans.len() as i32)).step_by((4) as usize) {
            jcall!(image).region(graphics.clone(), x.clone(), y.clone(), spans[(i) as usize].clone(), spans[(i + 1) as usize].clone(), spans[(i + 2) as usize].clone(), spans[(i + 3) as usize].clone());
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            cellWidth: 0.0,
            cellHeight: 0.0,
            threshold: 0.0,
            outside: false,
            interpolated: false,
            territoryBorder: 0.0,
            values: Vec::new(),
            width: 0,
            height: 0,
            runs: Vec::new(),
            bounds: Vec::new(),
            dirty: false,
            hitboxesDirty: false,
            pixels: Vec::new(),
            fill: 0,
            firstRow: 0,
            lastRow: 0,
            floodQueue: Vec::new(),
        }
    }
}

