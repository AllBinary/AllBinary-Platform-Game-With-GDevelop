// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::HashMap::HashMap;
use crate::javax::microedition::lcdui::Font::Font;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDWorldImage::GDWorldImage;
use crate::org::json::me::JSONObject::JSONObject;
use crate::java::lang::Exception::*;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// An in-memory inventory and dialog for game tokens, with no payment or network API. 
pub struct GDShopDialog {
    pub items: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub groups: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub byId: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub equipped: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub balances: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub icons: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub bounds: Vec<i32>,
    pub title: String,
    pub counter: bool,
    pub autoEquip: bool,
    pub page: i32,
    pub offset: i32,
    pub amount: i32,
    pub last: i64,
    pub closed: i64,
    pub bought: String,
    pub failure: String,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDShopDialog
impl crate::java::lang::JavaCycles::JavaTrace for GDShopDialog {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.items, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.groups, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.byId, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.equipped, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.balances, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.icons, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.items);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.groups);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.byId);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.equipped);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.balances);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.icons);
    }
}

pub static GDShopDialog_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDShopDialog>>>> = crate::JavaStatic::new(|| GDShopDialog::new(String::from(""), false, false, vec![0; (0) as usize]));

impl GDShopDialog {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut title: String, mut counter: bool, mut autoEquip: bool, mut bounds: Vec<i32>) -> Self {
        let mut this = Self {
            items: None,
            groups: None,
            byId: None,
            equipped: None,
            balances: None,
            icons: None,
            bounds: Vec::new(),
            title: String::new(),
            counter: false,
            autoEquip: false,
            page: 0,
            offset: 0,
            amount: 0,
            last: 0_i64,
            closed: 0_i64,
            bought: String::new(),
            failure: String::new(),
        };
        this.items = ArrayList::new();
        this.groups = ArrayList::new();
        this.byId = HashMap::new();
        this.equipped = HashMap::new();
        this.balances = HashMap::new();
        this.icons = HashMap::new();
        this.last = ((-1) as i64);
        this.closed = ((-1) as i64);
        this.bought = String::from("");
        this.failure = String::from("");
        this.title = title.clone();
        this.counter = counter.clone();
        this.autoEquip = autoEquip.clone();
        this.bounds = bounds.clone();
        this
    }

    pub fn new(mut title: String, mut counter: bool, mut autoEquip: bool, mut bounds: Vec<i32>) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(title, counter, autoEquip, bounds))))
    }
    

    pub fn icon(&mut self, mut key: String, mut texture: Vec<Option<Rc<RefCell<GDWorldImage>>>>) {
        jcall!(self.icons).put(crate::java_into_object(key.clone()), crate::java_into_object(texture.clone()));
    }
    

    pub fn money(&mut self, mut currency: String) -> i32 {
        return jcall!(self.balances).getOrDefault(currency.clone(), 0);
    }
    

    pub fn amount(&mut self) -> i32 {
        return self.amount.clone();
    }
    

    pub fn count(&mut self) -> i32 {
        return jcall!(self.items).size();
    }
    

    pub fn level(&mut self, mut id: String) -> i32 {
        return (if jcall!(self.byId).containsKey(crate::java_into_object(id.clone())) { ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>>>(jcall!(self.byId).get(crate::java_into_object(id.clone())))).as_Item_mut().level.clone(); java_field }).clone() } else { 0 });
    }
    

    pub fn image(&mut self, mut id: String) -> String {
        return (if jcall!(self.byId).containsKey(crate::java_into_object(id.clone())) { ({ let java_field = jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>>>(jcall!(self.byId).get(crate::java_into_object(id.clone())))).as_Item_mut().icon.clone(); java_field }).clone() } else { String::from("") });
    }
    

    pub fn equipped(&mut self, mut group: String) -> String {
        return jcall!(self.equipped).getOrDefault(group.clone(), String::from(""));
    }
    

    pub fn failure(&mut self) -> String {
        return self.failure.clone();
    }
    

    pub fn bought(&mut self) -> String {
        return self.bought.clone();
    }
    

    pub fn closed(&mut self, mut frame: i64) -> bool {
        return self.closed == frame;
    }
    

    pub fn known(&mut self, mut id: String) -> bool {
        return jcall!(self.byId).containsKey(crate::java_into_object(id.clone()));
    }
    

    pub fn item(&mut self, mut id: String) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>> {
        return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>>>(jcall!(self.byId).get(crate::java_into_object(id.clone())));
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn money2(&mut self, mut currency: String, mut total: i32) {
        { let java_receiver = self.balances.clone(); let java_arguments = (crate::java_into_object(currency.clone()), crate::java_into_object((0).max(total)),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn amount1(&mut self, mut total: i32) {
        self.amount = { let java_value = ((0).max(total)).clone(); java_value };
    }
    

    pub fn reset(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        jcall!(self.items).clear();
        jcall!(self.groups).clear();
        jcall!(self.byId).clear();
        jcall!(self.equipped).clear();
        jcall!(self.balances).clear();
        self.amount = 0;
        self.closed = ((-1) as i64);
        self.last = ((-1) as i64);
        self.bought = String::from("");
        self.failure = String::from("");
        { let java_arguments = (self.counter.clone(),); crate::org::allbinary::layer::Layer::LayerDyn::setVisible(jcall!(layer), java_arguments.0) };
    }
    

    pub fn add(&mut self, mut id: String, mut title: String, mut description: String, mut price: i32, mut icon: String, mut category: String) {
        if id.is_empty() || jcall!(self.byId).containsKey(crate::java_into_object(id.clone())) {
            return;
        }
        let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>> = Item::new(id.clone(), title.clone(), description.clone(), price.clone(), icon.clone(), category.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>);
        jcall!(self.items).add(crate::java::lang::JavaSelf::java_box_reference(item.clone()));
        jcall!(self.byId).put(crate::java_into_object(id.clone()), crate::java::lang::JavaSelf::java_box_reference(item.clone()));
        if !jcall!(self.groups).contains(crate::java_into_object(category.clone())) {
            jcall!(self.groups).add(crate::java_into_object(category.clone()));
        }
    }
    

    pub fn equip(&mut self, mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>>) {
        if ({ let java_field = jcall!(item).as_Item_mut().equip.clone(); java_field }) && ({ let java_field = jcall!(item).as_Item_mut().level.clone(); java_field }) > 0 {
            jcall!(self.equipped).put(crate::java_into_object(({ let java_field = jcall!(item).as_Item_mut().category.clone(); java_field }).clone()), crate::java_into_object(({ let java_field = jcall!(item).as_Item_mut().id.clone(); java_field }).clone()));
        }
    }
    

    // throws Exception
    pub fn save(&mut self) -> String {
        let mut data: Option<Rc<RefCell<JSONObject>>> = JSONObject::new();
        {
            let java_list = (self.items).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if ({ let java_field = jcall!(item).as_Item_mut().level.clone(); java_field }) <= 0 {
                continue;
            }
            let mut state: Option<Rc<RefCell<JSONObject>>> = JSONObject::new();
            jcall!(state).put_String_int(String::from("level"), ({ let java_field = jcall!(item).as_Item_mut().level.clone(); java_field }).clone());
            { let java_receiver = state.clone(); let java_arguments = (String::from("equipped"), { let java_argument = (({ let java_field = jcall!(item).as_Item_mut().id.clone(); java_field }) == { let java_arguments = (({ let java_field = jcall!(item).as_Item_mut().category.clone(); java_field }).clone(),); self.equipped(java_arguments.0) }); java_argument },); jcall!(java_receiver).put_String_boolean(java_arguments.0, java_arguments.1); };
            jcall!(data).put_String_Any(({ let java_field = jcall!(item).as_Item_mut().id.clone(); java_field }).clone(), crate::java::lang::JavaSelf::java_box_reference(state.clone()));
            }
        }
        return jcall!(data).toString();
    }
    

    // throws Exception
    pub fn load(&mut self, mut saved: String) {
        if saved.is_empty() {
            return;
        }
        let mut data: Option<Rc<RefCell<JSONObject>>> = JSONObject::new1_String(saved.clone());
        {
            let java_list = (self.items).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if !jcall!(data).has(({ let java_field = jcall!(item).as_Item_mut().id.clone(); java_field }).clone()) {
                continue;
            }
            let mut fields: Option<Rc<RefCell<JSONObject>>> = jcall!(data).getJSONObject(({ let java_field = jcall!(item).as_Item_mut().id.clone(); java_field }).clone());
            jcall!(item).as_Item_mut().level = (0).max(jcall!(fields).getInt(String::from("level")));
            if jcall!(fields).getBoolean(String::from("equipped")) {
                self.equip(item.clone());
            }
            }
        }
    }
    

    pub fn open(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut frame: i64) {
        self.page = 0;
        self.offset = 0;
        self.bought = String::from("");
        self.failure = String::from("");
        self.last = frame.clone();
        self.closed = ((-1) as i64);
        { let java_arguments = (true,); crate::org::allbinary::layer::Layer::LayerDyn::setVisible(jcall!(layer), java_arguments.0) };
    }
    

    pub fn spendTokens(&mut self, mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>>) {
        if ({ let java_field = jcall!(item).as_Item_mut().locked.clone(); java_field }) {
            self.failure = String::from("Locked");
            return;
        }
        if jcall!(item).maxed() {
            if ({ let java_field = jcall!(item).as_Item_mut().equip.clone(); java_field }) {
                self.equip(item.clone());
            } else {
                self.failure = String::from("MaxLevel");
            }
            return;
        }
        let mut funds: i32 = { let java_arguments = (({ let java_field = jcall!(item).as_Item_mut().currency.clone(); java_field }).clone(),); self.money(java_arguments.0) };
        let mut price: i32 = jcall!(item).price();
        if funds < price {
            self.failure = String::from("NotEnoughMoney");
            return;
        }
        { let java_arguments = (({ let java_field = jcall!(item).as_Item_mut().currency.clone(); java_field }).clone(), funds - price,); self.money2(java_arguments.0, java_arguments.1) };
        jcall!(item).as_Item_mut().level += 1;
        if self.autoEquip {
            self.equip(item.clone());
        }
        self.bought = { let java_value = (({ let java_field = jcall!(item).as_Item_mut().id.clone(); java_field })).clone(); java_value }.clone();
    }
    

    pub fn current(&mut self, mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>>) -> bool {
        return jcall!(self.groups).isEmpty() || (crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.groups).get(self.page.clone())) == ({ let java_field = jcall!(item).as_Item_mut().category.clone(); java_field }).clone());
    }
    

    pub fn columns(&mut self) -> i32 {
        return (1).max(self.bounds[(2) as usize]);
    }
    

    pub fn rowHeight(&mut self) -> i32 {
        return (if self.columns() > 1 { (self.bounds[(8) as usize]).min((self.bounds[(20) as usize] - self.bounds[(3) as usize]) / 2) } else { self.bounds[(8) as usize].clone() });
    }
    

    pub fn capacity(&mut self) -> i32 {
        return ({ let java_value = self.columns(); java_value }) * ({ let java_value = (1).max((self.bounds[(20) as usize] + self.bounds[(3) as usize]) / (self.rowHeight() + self.bounds[(3) as usize])); java_value });
    }
    

    pub fn left(&mut self, mut index: i32) -> i32 {
        return self.bounds[(5) as usize] + index % self.columns() * (self.bounds[(7) as usize] + self.bounds[(4) as usize]);
    }
    

    pub fn top(&mut self, mut index: i32) -> i32 {
        return self.bounds[(6) as usize] + ({ let java_value = index / self.columns(); java_value }) * (self.rowHeight() + self.bounds[(3) as usize]);
    }
    

    pub fn visibleCount(&mut self) -> i32 {
        let mut size: i32 = 0;
        {
            let java_list = (self.items).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if self.current(item.clone()) {
                size += 1;
            }
            }
        }
        return size.clone();
    }
    

    pub fn input(&mut self, mut state: Option<Rc<RefCell<GDInstructionState>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if self.counter || self.last == jcall!(state).frameIndex() {
            return;
        }
        self.last = { let java_value = (jcall!(state).frameIndex()).clone(); java_value };
        self.bought = String::from("");
        self.failure = String::from("");
        if !{ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::isVisible(jcall!(layer)) } {
            return;
        }
        let mut x: i32 = jcall!(state).dialogCoordinate(layer.clone(), true);
        let mut y: i32 = jcall!(state).dialogCoordinate(layer.clone(), false);
        if jcall!(state).justPressed(String::from("Escape")) || (x >= self.bounds[(13) as usize] && x < self.bounds[(13) as usize] + self.bounds[(15) as usize] && y >= self.bounds[(14) as usize] && y < self.bounds[(14) as usize] + self.bounds[(16) as usize]) {
            self.closed = self.last.clone();
            { let java_arguments = (false,); crate::org::allbinary::layer::Layer::LayerDyn::setVisible(jcall!(layer), java_arguments.0) };
            return;
        }
        if jcall!(self.groups).size() > 1 && x >= self.bounds[(9) as usize] && y >= self.bounds[(10) as usize] && y < self.bounds[(10) as usize] + self.bounds[(12) as usize] {
            let mut tab: i32 = (x - self.bounds[(9) as usize]) / (self.bounds[(11) as usize] + self.bounds[(4) as usize]);
            if tab < jcall!(self.groups).size() {
                self.page = tab.clone();
                self.offset = 0;
            }
            return;
        }
        let mut size: i32 = self.visibleCount();
        if size > self.capacity() {
            let mut edge: bool = x >= self.bounds[(0) as usize] - 66 && x < self.bounds[(0) as usize] && y >= self.bounds[(6) as usize];
            if jcall!(state).justPressed(String::from("Up")) || (edge && y < self.bounds[(1) as usize] / 2) {
                self.offset = { let java_value = ((0).max(self.offset - self.columns())).clone(); java_value };
                return;
            }
            if jcall!(state).justPressed(String::from("Down")) || edge {
                if self.offset + self.capacity() < size {
                    self.offset += self.columns();
                }
                return;
            }
        }
        if x < 0 || y < 0 {
            return;
        }
        let mut available: i32 = 0;
        {
            let java_list = (self.items).clone();
            for java_index in 0..jcall!(java_list).size() {
                let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
            if !self.current(item.clone()) {
                continue;
            }
            let mut index: i32 = ({ let value = available; available += 1; value }) - self.offset;
            if index < 0 {
                continue;
            }
            if index >= self.capacity() {
                break;
            }
            let mut left: i32 = self.left(index.clone());
            let mut top: i32 = self.top(index.clone());
            if x >= left && x < left + self.bounds[(7) as usize] && y >= top && y < top + self.rowHeight() {
                self.spendTokens(item.clone());
                return;
            }
            }
        }
    }
    

    pub fn glyph(&mut self, mut g: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut key: String, mut x: i32, mut y: i32, mut size: i32) {
        if jcall!(self.icons).containsKey(crate::java_into_object(key.clone())) {
            jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Vec<Option<Rc<RefCell<GDWorldImage>>>>>(jcall!(self.icons).get(crate::java_into_object(key.clone())))[(0) as usize]).draw(g.clone(), x.clone(), y.clone(), 0, size.clone(), size.clone());
        }
    }
    

    pub fn paintRow(&mut self, mut g: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>>, mut left: i32, mut top: i32) {
        let mut w: i32 = self.bounds[(7) as usize].clone();
        let mut h: i32 = self.rowHeight();
        GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), left.clone(), top.clone(), w.clone(), h.clone(), (if ({ let java_field = jcall!(item).as_Item_mut().locked.clone(); java_field }) { 0x503b54 } else { 0x283f5e }));
        let mut state: String = (if ({ let java_field = jcall!(item).as_Item_mut().locked.clone(); java_field }) { ({ let java_field = jcall!(item).as_Item_mut().lockReason.clone(); java_field }).clone() } else { (if jcall!(item).maxed() { ((if (({ let java_field = jcall!(item).as_Item_mut().id.clone(); java_field }) == { let java_arguments = (({ let java_field = jcall!(item).as_Item_mut().category.clone(); java_field }).clone(),); self.equipped(java_arguments.0) }) { String::from("Equipped") } else { (if ({ let java_field = jcall!(item).as_Item_mut().equip.clone(); java_field }) { String::from("Equip") } else { String::from("Owned") }) })) } else { format!("{}{}", format!("{}{}", jcall!(item).price(), String::from(" ")), ({ let java_field = jcall!(item).as_Item_mut().currency.clone(); java_field })) }) });
        if self.columns() == 1 {
            { let java_arguments = (g.clone(), ({ let java_field = jcall!(item).as_Item_mut().icon.clone(); java_field }).clone(), left + 14, top + (h - 54) / 2, 54,); self.glyph(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
            GDSettingsDialog::GDSettingsDialog::text(g.clone(), format!("{}{}", ({ let java_field = jcall!(item).as_Item_mut().title.clone(); java_field }), ((if ({ let java_field = jcall!(item).as_Item_mut().max.clone(); java_field }) > 1 { format!("{}{}", format!("{}{}", format!("{}{}", String::from("   "), ({ let java_field = jcall!(item).as_Item_mut().level.clone(); java_field })), String::from("/")), ({ let java_field = jcall!(item).as_Item_mut().max.clone(); java_field })) } else { String::from("") }))), left + 86, top + h / 3, 0xffffff);
            GDSettingsDialog::GDSettingsDialog::text(g.clone(), ({ let java_field = jcall!(item).as_Item_mut().description.clone(); java_field }).clone(), left + 86, top + 2 * h / 3, 0x99c4ef);
            GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), left + w - 177, top + 16, 158, h - 32, (if ({ let java_field = jcall!(item).as_Item_mut().locked.clone(); java_field }) { 0x7e4863 } else { 0x1b7260 }));
            GDSettingsDialog::GDSettingsDialog::center(g.clone(), state.clone(), left + w - 98, top + h / 2);
        } else {
            let mut center: i32 = left + w / 2;
            { let java_arguments = (g.clone(), ({ let java_field = jcall!(item).as_Item_mut().icon.clone(); java_field }).clone(), center - 40, top + 22, 80,); self.glyph(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
            GDSettingsDialog::GDSettingsDialog::center(g.clone(), ({ let java_field = jcall!(item).as_Item_mut().title.clone(); java_field }).clone(), center.clone(), top + 122);
            GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), left + 8, top + h - 63, w - 16, 50, 0x1b7260);
            GDSettingsDialog::GDSettingsDialog::center(g.clone(), state.clone(), center.clone(), top + h - 38);
        }
    }
    

    pub fn paintNotice(mut g: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut message: String) {
        let mut font: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = { let java_arguments = (); crate::javax::microedition::lcdui::Graphics::GraphicsDyn::getFont(jcall!(g)) };
        let mut color: i32 = jcall!(g).getColor();
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            { let java_receiver = g.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), 26); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
            let mut w: i32 = crate::javax::microedition::lcdui::Font::Font::stringWidthOnReference(({ let java_arguments = (); crate::javax::microedition::lcdui::Graphics::GraphicsDyn::getFont(jcall!(g)) }).clone(), message.clone()) + 22;
            GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), x - w / 2, y - 20, w.clone(), 40, 0x18354e);
            GDSettingsDialog::GDSettingsDialog::center(g.clone(), message.clone(), x.clone(), y.clone());
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(g).setFont(font.clone());
            jcall!(g).setColor(color.clone());
        }
    }
    

    pub fn paint(&mut self, mut g: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
        let mut original: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = { let java_arguments = (); crate::javax::microedition::lcdui::Graphics::GraphicsDyn::getFont(jcall!(g)) };
        let mut color: i32 = jcall!(g).getColor();
        let mut width: i32 = self.bounds[(0) as usize].clone();
        let mut height: i32 = self.bounds[(1) as usize].clone();
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            { let java_receiver = g.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), 22); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
            if self.counter {
                GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), x + 5, y + 5, width - 10, height - 10, 0x162944);
                { let java_arguments = (g.clone(), self.title.clone(), x + 13, y + 7, 32,); self.glyph(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
                GDSettingsDialog::GDSettingsDialog::text(g.clone(), (self.amount.clone()).to_string(), x + 51, y + height / 2, 0xffffff);
                return;
            }
            GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), x + 15, y + 15, width - 30, height - 30, 0x18263a);
            { let java_receiver = g.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), 30); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
            GDSettingsDialog::GDSettingsDialog::text(g.clone(), self.title.clone(), x + self.bounds[(5) as usize], y + 64, 0xffffff);
            { let java_receiver = g.clone(); let java_arguments = ({ let java_argument = Font::getFont(crate::javax::microedition::lcdui::Font::Font_FACE_SYSTEM.with(Clone::clone).clone(), crate::javax::microedition::lcdui::Font::Font_STYLE_BOLD.with(Clone::clone).clone(), 22); java_argument },); jcall!(java_receiver).setFont(java_arguments.0); };
            GDSettingsDialog::GDSettingsDialog::text(g.clone(), format!("{}{}", format!("{}{}", format!("{}{}", String::from("Coins "), self.money(String::from("Coins"))), String::from("     Gems ")), self.money(String::from("Gems"))), x + width / 2, y + 64, 0xfadb77);
            GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), x + self.bounds[(13) as usize], y + self.bounds[(14) as usize], self.bounds[(15) as usize].clone(), self.bounds[(16) as usize].clone(), 0x9b4564);
            GDSettingsDialog::GDSettingsDialog::center(g.clone(), String::from("X"), x + self.bounds[(13) as usize] + self.bounds[(15) as usize] / 2, y + self.bounds[(14) as usize] + self.bounds[(16) as usize] / 2);
            if jcall!(self.groups).size() > 1 {
                for i in (0..{ let java_bound = jcall!(self.groups).size(); java_bound }) {
                    let mut tab: i32 = x + self.bounds[(9) as usize] + i * (self.bounds[(11) as usize] + self.bounds[(4) as usize]);
                    GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), tab.clone(), y + self.bounds[(10) as usize], self.bounds[(11) as usize].clone(), self.bounds[(12) as usize].clone(), (if self.page == i { 0x3574aa } else { 0x324763 }));
                    GDSettingsDialog::GDSettingsDialog::center(g.clone(), crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.groups).get(i.clone())), tab + self.bounds[(11) as usize] / 2, y + self.bounds[(10) as usize] + self.bounds[(12) as usize] / 2);
                }
            }
            let mut available: i32 = 0;
            {
                let java_list = (self.items).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut item: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDShopDialog::ItemDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                if !self.current(item.clone()) {
                    continue;
                }
                let mut index: i32 = ({ let value = available; available += 1; value }) - self.offset;
                if index < 0 {
                    continue;
                }
                if index >= self.capacity() {
                    break;
                }
                { let java_arguments = (g.clone(), item.clone(), { let java_argument = x + self.left(index.clone()); java_argument }, y + self.top(index.clone()),); self.paintRow(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
                }
            }
            let mut count: i32 = self.visibleCount();
            if count > self.capacity() {
                let mut edge: i32 = x + width - 61;
                GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), edge.clone(), y + self.bounds[(6) as usize], 39, 50, 0x316eaf);
                GDSettingsDialog::GDSettingsDialog::center(g.clone(), String::from("^"), edge + 20, y + self.bounds[(6) as usize] + 25);
                GDSettingsDialog::GDSettingsDialog::r#box(g.clone(), edge.clone(), y + height - 89, 39, 50, 0x316eaf);
                GDSettingsDialog::GDSettingsDialog::center(g.clone(), String::from("v"), edge + 20, y + height - 64);
                GDSettingsDialog::GDSettingsDialog::text(g.clone(), format!("{}{}", format!("{}{}", format!("{}{}", format!("{}{}", (self.offset + 1), String::from(" - ")), ({ let java_value = (count).min(self.offset + self.capacity()); java_value })), String::from(" / ")), count), x + self.bounds[(5) as usize], y + 139, 0xb5deff);
            }
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(g).setFont(original.clone());
            jcall!(g).setColor(color.clone());
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            items: None,
            groups: None,
            byId: None,
            equipped: None,
            balances: None,
            icons: None,
            bounds: Vec::new(),
            title: String::new(),
            counter: false,
            autoEquip: false,
            page: 0,
            offset: 0,
            amount: 0,
            last: 0_i64,
            closed: 0_i64,
            bought: String::new(),
            failure: String::new(),
        }
    }
}

pub struct Item {
    pub id: String,
    pub title: String,
    pub description: String,
    pub icon: String,
    pub category: String,
    pub base: i32,
    pub currency: String,
    pub lockReason: String,
    pub multiplier: f64,
    pub level: i32,
    pub max: i32,
    pub equip: bool,
    pub locked: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Item
impl crate::java::lang::JavaCycles::JavaTrace for Item {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
    }
}


impl Item {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut id: String, mut title: String, mut description: String, mut price: i32, mut icon: String, mut category: String) -> Self {
            let mut this = Self {
            id: String::new(),
            title: String::new(),
            description: String::new(),
            icon: String::new(),
            category: String::new(),
            base: 0,
            currency: String::new(),
            lockReason: String::new(),
            multiplier: 0.0,
            level: 0,
            max: 0,
            equip: false,
            locked: false,
            };
        this.currency = String::from("Coins");
        this.lockReason = String::from("");
        this.multiplier = 1.0;
        this.max = 1;
            this.id = id.clone();
            this.title = title.clone();
            this.description = description.clone();
            this.base = { let java_value = ((0).max(price)).clone(); java_value };
            this.icon = icon.clone();
            this.category = category.clone();
            this
        }

        pub fn new(mut id: String, mut title: String, mut description: String, mut price: i32, mut icon: String, mut category: String) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(id, title, description, price, icon, category))))
        }
        

        pub fn price(&mut self) -> i32 {
            return (((i32::MAX).min(((((self.base) as f64) * ((self.multiplier) as f64).powf((self.level) as f64)) as f64).round() as i64)) as i32);
        }
        

        pub fn maxed(&mut self) -> bool {
            return self.max > 0 && self.level >= self.max;
        }
}
pub trait ItemDyn: std::any::Any {
    fn as_Item(&self) -> &Item;
    fn as_Item_mut(&mut self) -> &mut Item;
    fn price(&mut self) -> i32 { Item::price(self.as_Item_mut()) }
    fn maxed(&mut self) -> bool { Item::maxed(self.as_Item_mut()) }
}
impl ItemDyn for Item {
    fn as_Item(&self) -> &Item { self }
    fn as_Item_mut(&mut self) -> &mut Item { self }
}


