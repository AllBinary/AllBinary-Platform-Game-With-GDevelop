// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::io::IOException::IOException;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::HashMap::HashMap;
use crate::java::util::HashSet::HashSet;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::java::lang::Exception::*;
use super::GDInstruction::GDInstruction;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
pub struct GDDialogueTree {
    pub branches: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub visited: Option<Rc<RefCell<HashSet<crate::JavaObject>>>>,
    pub flags: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub lines: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub choices: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub destinations: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub enabled: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub offsets: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub directives: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub commands: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub nextDirective: i32,
    pub kind: String,
    pub line: String,
    pub command: String,
    pub parameters: String,
    pub cursor: i32,
    pub visible: i32,
    pub selected: i32,
    pub changed: i64,
    pub called: i64,
    pub waitUntil: i64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDDialogueTree
impl crate::java::lang::JavaCycles::JavaTrace for GDDialogueTree {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.branches, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.visited, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.flags, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.lines, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.choices, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.destinations, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.enabled, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.offsets, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.directives, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.commands, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.branches);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.visited);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.flags);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.lines);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.choices);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.destinations);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.enabled);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.offsets);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.directives);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.commands);
    }
}

pub static GDDialogueTree_RESOURCES: crate::JavaStatic<Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>> = crate::JavaStatic::new(|| HashMap::new());
pub static GDDialogueTree_HEX: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("0123456789abcdef"));

impl GDDialogueTree {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            branches: None,
            visited: None,
            flags: None,
            lines: None,
            choices: None,
            destinations: None,
            enabled: None,
            offsets: None,
            directives: None,
            commands: None,
            nextDirective: 0,
            kind: String::new(),
            line: String::new(),
            command: String::new(),
            parameters: String::new(),
            cursor: 0,
            visible: 0,
            selected: 0,
            changed: 0_i64,
            called: 0_i64,
            waitUntil: 0_i64,
        };
        this.branches = HashMap::new();
        this.visited = HashSet::new();
        this.flags = HashMap::new();
        this.lines = ArrayList::new();
        this.choices = ArrayList::new();
        this.destinations = ArrayList::new();
        this.enabled = ArrayList::new();
        this.offsets = ArrayList::new();
        this.directives = ArrayList::new();
        this.commands = HashMap::new();
        this.kind = String::from("");
        this.line = String::from("");
        this.command = String::from("");
        this.parameters = String::from("");
        this.changed = ((-1) as i64);
        this.called = ((-1) as i64);
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    // throws IOException
    pub fn register(mut name: String, mut chunks: Vec<String>) {
        let mut count: i32 = 0;
        for mut chunk in (chunks).clone() {
            if ((chunk.chars().count() as i32) & 1) != 0 {
                panic!("{:?}", format!("{}: {:?}", "IOException", (String::from("Incomplete dialogue data"))));
            }
            count += (chunk.chars().count() as i32) / 2;
        }
        let mut bytes: Vec<i8> = vec![0; (count) as usize];
        let mut index: i32 = 0;
        for mut chunk in (chunks).clone() {
            for i in (0..(chunk.chars().count() as i32)).step_by((2) as usize) {
                let mut high: i32 = GDDialogueTree_HEX.with(Clone::clone).find(chunk.chars().nth((i.clone()) as usize).unwrap()).map(|index| index as i32).unwrap_or(-1);
                let mut low: i32 = GDDialogueTree_HEX.with(Clone::clone).find(chunk.chars().nth((i + 1) as usize).unwrap()).map(|index| index as i32).unwrap_or(-1);
                if high < 0 || low < 0 {
                    panic!("{:?}", format!("{}: {:?}", "IOException", (String::from("Invalid dialogue data"))));
                }
                bytes[({ let value = index; index += 1; value }) as usize] = ((((high << 4) | low)) as i8);
            }
        }
        jcall!(GDDialogueTree_RESOURCES.with(Clone::clone)).put(crate::java_into_object(name.clone()), crate::java_into_object(String::from_utf8_lossy(&(bytes).iter().map(|value| *value as u8).collect::<Vec<u8>>()).into_owned()));
    }
    

    // throws Exception
    pub fn load(&mut self, mut file: String) {
        if ({ let java_value = ({ let java_value = ({ let java_value = file.is_empty() || file.contains(&String::from("..")); java_value }) || file.contains(&String::from(":")); java_value }) || file.contains(&String::from("/")); java_value }) || file.contains(&String::from("\\")) {
            panic!("{:?}", format!("{}: {:?}", "IOException", (String::from("Expected a local dialogue resource"))));
        }
        if !jcall!(GDDialogueTree_RESOURCES.with(Clone::clone)).containsKey(crate::java_into_object(file.clone())) {
            panic!("{:?}", format!("{}: {:?}", "IOException", (format!("{}{}", String::from("Missing dialogue file "), file))));
        }
        { let java_arguments = (crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(GDDialogueTree_RESOURCES.with(Clone::clone)).get(crate::java_into_object(file.clone()))),); self.read(java_arguments.0) };
    }
    

    // throws Exception
    pub fn read(&mut self, mut data: String) {
        let mut tree: Option<Rc<RefCell<JSONArray>>> = JSONArray::new1_String(data.clone());
        jcall!(self.branches).clear();
        self.kind = String::from("");
        for i in (0..{ let java_bound = jcall!(tree).length(); java_bound }) {
            let mut node: Option<Rc<RefCell<JSONObject>>> = jcall!(tree).getJSONObject(i.clone());
            { let java_receiver = self.branches.clone(); let java_arguments = ({ let java_argument = crate::java_into_object({ let receiver = jcall!(node).getString(String::from("title")); receiver }.trim().to_string()); java_argument }, { let java_argument = crate::java_into_object(jcall!(node).getString(String::from("body"))); java_argument },); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
        }
    }
    

    pub fn condition(&mut self, mut text: String) -> bool {
        let mut and: i32 = text.find(&String::from(" and ")).map(|index| index as i32).unwrap_or(-1);
        if and >= 0 {
            return ({ let java_value = { let java_arguments = (text[(0) as usize..(and) as usize].to_string(),); self.condition(java_arguments.0) }; java_value }) && { let java_arguments = (text[(and + 5) as usize..].to_string(),); self.condition(java_arguments.0) };
        }
        let mut eq: i32 = text.find(&String::from("==")).map(|index| index as i32).unwrap_or(-1);
        let mut key: String = jcall!(jcall!(((if eq < 0 { text.clone() } else { text[(0) as usize..(eq) as usize].to_string() }))).replace(String::from("$"), String::from(""))).trim();
        let mut expected: bool = eq < 0 || String::from("true").eq_ignore_ascii_case(&{ let java_argument = text[(eq + 2) as usize..].to_string().trim().to_string(); java_argument });
        return jcall!(self.flags).getOrDefault(key.clone(), false) == expected;
    }
    

    pub fn active(&mut self) -> bool {
        return jcall!(self.enabled).isEmpty() || crate::java::lang::JavaSelf::java_for_each_value::<bool>({ let java_receiver = self.enabled.clone(); let java_arguments = (jcall!(self.enabled).size() - 1,); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result });
    }
    

    pub fn start(&mut self, mut title: String, mut frame: i64) {
        self.kind = String::from("");
        if !jcall!(self.branches).containsKey(crate::java_into_object(title.clone())) {
            return;
        }
        jcall!(self.visited).add(crate::java_into_object(title.clone()));
        jcall!(self.lines).clear();
        jcall!(self.enabled).clear();
        jcall!(self.choices).clear();
        jcall!(self.destinations).clear();
        self.cursor = 0;
        self.waitUntil = 0_i64;
        self.line = String::from("");
        self.visible = 0;
        let mut body: String = crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.branches).get(crate::java_into_object(title.clone())));
        {
            let mut at: i32 = 0;
            while at < (body.chars().count() as i32) {
            let mut end: i32 = { let java_from = (at).max(0) as usize; body.get(java_from..).and_then(|java_rest| java_rest.find('\n')).map(|index| (index + java_from) as i32).unwrap_or(-1) };
            let mut line: String = body[(at) as usize..((if end < 0 { (body.chars().count() as i32) } else { end.clone() })) as usize].to_string().trim().to_string();
            if !line.is_empty() {
                jcall!(self.lines).add(crate::java_into_object(line.clone()));
            }
            at = { let java_value = ((if end < 0 { (body.chars().count() as i32) } else { end + 1 })).clone(); java_value };
            }
        }
        self.next(frame.clone());
    }
    

    pub fn command(&mut self, mut token: String, mut frame: i64) {
        let mut space: i32 = token.find(' ').map(|index| index as i32).unwrap_or(-1);
        let mut name: String = (if space < 0 { token.clone() } else { token[(0) as usize..(space) as usize].to_string() });
        let mut arguments: String = (if space < 0 { String::from("") } else { token[(space + 1) as usize..].to_string().trim().to_string() });
        if (String::from("if") == name.clone()) {
            { let java_receiver = self.enabled.clone(); let java_arguments = (crate::java_into_object(({ let java_value = self.active(); java_value }) && self.condition(arguments.clone())),); jcall!(java_receiver).add(java_arguments.0); };
        } else if (String::from("else") == name.clone()) && !jcall!(self.enabled).isEmpty() {
            let mut prior: bool = { let java_list = (self.enabled).clone(); let java_index = jcall!(self.enabled).size() - 1; crate::java::lang::JavaSelf::java_for_each_value::<bool>(jcall!(java_list).removeIndex(java_index as i32)) };
            { let java_receiver = self.enabled.clone(); let java_arguments = (crate::java_into_object(self.active() && !prior),); jcall!(java_receiver).add(java_arguments.0); };
        } else if (String::from("endif") == name.clone()) && !jcall!(self.enabled).isEmpty() {
            jcall!(self.enabled).removeIndex(jcall!(self.enabled).size() - 1);
        } else if self.active() {
            let mut separator: i32 = arguments.find(&String::from(" to ")).map(|index| index as i32).unwrap_or(-1);
            if (String::from("set") == name.clone()) && separator > 0 {
                { let java_receiver = self.flags.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(arguments[(0) as usize..(separator) as usize].to_string().replace(&(String::from("$")).to_string(), &(String::from("")).to_string()).trim().to_string()); java_argument }, crate::java_into_object(Some(({ let java_argument = arguments[(separator + 4) as usize..].to_string().trim().to_string(); java_argument }).eq_ignore_ascii_case("true"))),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
            } else if (String::from("wait") == name.clone()) {
                self.waitUntil = { let java_value = (({ let java_value = (std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as i64); java_value }) + ((arguments.clone().parse::<i32>().unwrap()) as i64)).clone(); java_value };
            } else {
                if self.called != frame {
                    jcall!(self.commands).clear();
                }
                jcall!(self.commands).put(crate::java_into_object(name.clone()), crate::java_into_object(arguments.clone()));
                self.command = name.clone();
                self.parameters = arguments.clone();
                self.called = frame.clone();
            }
        }
    }
    

    pub fn next(&mut self, mut frame: i64) {
        self.kind = String::from("");
        jcall!(self.choices).clear();
        jcall!(self.destinations).clear();
        while self.cursor < jcall!(self.lines).size() {
            let mut value: String = crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.lines).get({ let value = self.cursor; self.cursor += 1; value }));
            while value.starts_with(&String::from("<<")) && value.contains(&String::from(">>")) {
                let mut end: i32 = value.find(&String::from(">>")).map(|index| index as i32).unwrap_or(-1);
                { let java_arguments = ({ let java_argument = value[(2) as usize..(end) as usize].to_string().trim().to_string(); java_argument }, frame.clone(),); self.command(java_arguments.0, java_arguments.1) };
                value = { let java_value = (value[(end + 2) as usize..].to_string().trim().to_string()).clone(); java_value };
            }
            if ({ let java_value = !self.active(); java_value }) || ({ let java_value = value.is_empty(); java_value }) {
                continue;
            }
            let mut option: i32 = value.find(&String::from("[[")).map(|index| index as i32).unwrap_or(-1);
            if option > 0 {
                { let java_list = (self.lines).clone(); let java_index = self.cursor; let java_item = (value[(option.clone()) as usize..].to_string()).clone(); jcall!(java_list).insertElementAt(crate::java_into_object(java_item), java_index); };
                value = { let java_value = (value[(0) as usize..(option) as usize].to_string().trim().to_string()).clone(); java_value };
            }
            if value.starts_with(&String::from("[[")) && value.contains(&String::from("]]")) {
                while value.starts_with(&String::from("[[")) && value.contains(&String::from("]]")) {
                    let mut close: i32 = value.find(&String::from("]]")).map(|index| index as i32).unwrap_or(-1);
                    let mut item: String = value[(2) as usize..(close) as usize].to_string().trim().to_string();
                    let mut bar: i32 = item.find('|').map(|index| index as i32).unwrap_or(-1);
                    { let java_receiver = self.choices.clone(); let java_arguments = (crate::java_into_object((if bar < 0 { item.clone() } else { item[(0) as usize..(bar) as usize].to_string().trim().to_string() })),); jcall!(java_receiver).add(java_arguments.0); };
                    { let java_receiver = self.destinations.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(item[(bar + 1) as usize..].to_string().trim().to_string()); java_argument },); jcall!(java_receiver).add(java_arguments.0); };
                    value = { let java_value = (value[(close + 2) as usize..].to_string().trim().to_string()).clone(); java_value };
                }
                if ({ let java_value = self.cursor < jcall!(self.lines).size(); java_value }) && crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.lines).get(self.cursor.clone())).starts_with(&String::from("[[")) {
                    continue;
                }
                self.kind = String::from("options");
                self.selected = 0;
                self.changed = frame.clone();
                return;
            }
            self.kind = String::from("text");
            jcall!(self.offsets).clear();
            jcall!(self.directives).clear();
            self.nextDirective = 0;
            let mut content: String = String::new();
            let mut start: i32 = 0;
            while start < (value.chars().count() as i32) {
                let mut open: i32 = { let java_from = (start).max(0) as usize; value.get(java_from..).and_then(|java_rest| java_rest.find(&String::from("<<"))).map(|index| (index + java_from) as i32).unwrap_or(-1) };
                let mut close: i32 = (if open < 0 { -1 } else { { let java_from = (open + 2).max(0) as usize; value.get(java_from..).and_then(|java_rest| java_rest.find(&String::from(">>"))).map(|index| (index + java_from) as i32).unwrap_or(-1) } });
                if close < 0 {
                    { let java_builder = &mut content; java_builder.push_str(&format!("{}", value[(start.clone()) as usize..].to_string())); };
                    break;
                }
                { let java_builder = &mut content; java_builder.push_str(&format!("{}", value[(start) as usize..(open) as usize].to_string())); };
                { let java_receiver = self.offsets.clone(); let java_arguments = (crate::java_into_object(((content).chars().count() as i32)),); jcall!(java_receiver).add(java_arguments.0); };
                { let java_receiver = self.directives.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(value[(open + 2) as usize..(close) as usize].to_string().trim().to_string()); java_argument },); jcall!(java_receiver).add(java_arguments.0); };
                start = close + 2;
            }
            self.line = { let java_value = ((content).clone()).clone(); java_value };
            self.visible = 0;
            return;
        }
    }
    

    pub fn optionCount(&mut self) -> i32 {
        return jcall!(self.choices).size();
    }
    

    pub fn option(&mut self, mut index: i32) -> String {
        return (if index >= 0 && index < jcall!(self.choices).size() { crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.choices).get(index.clone())) } else { String::from("") });
    }
    

    pub fn expression(&mut self, mut function: String, mut argument: String) -> String {
        match function {
            switch_value if switch_value == String::from("LineText") => {
                return self.line.clone();
            }
            switch_value if switch_value == String::from("ClippedLineText") => {
                return self.line[(0) as usize..(self.visible) as usize].to_string();
            }
            switch_value if switch_value == String::from("CommandParameter") => {
                if (String::from("-1") == argument.clone()) {
                    return self.command.clone();
                }
                let mut parts: Vec<String> = self.parameters.split(&String::from(" ")).map(String::from).collect::<Vec<String>>();
                let mut index: i32 = argument.clone().parse::<i32>().unwrap();
                return (if index >= 0 && index < (parts.len() as i32) { parts[(index) as usize].clone() } else { String::from("") });
            }
            switch_value if switch_value == String::from("VerticalOptionsList") => {
                let mut text: String = String::new();
                for i in (0..{ let java_bound = jcall!(self.choices).size(); java_bound }) {
                    if i > 0 {
                        { let java_builder = &mut text; java_builder.push_str(&format!("{}", '\n')); };
                    }
                    { let java_builder = &mut text; java_builder.push_str(&format!("{}", (if i == self.selected { argument.clone() } else { String::from(" ") }))); java_builder.push_str(&format!("{}", crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.choices).get(i.clone())))); };
                }
                return (text).clone();
            }
            _ => {
                return String::from("");
            }
        }
    }
    

    pub fn select(&mut self, mut index: i32, mut frame: i64) {
        let mut count: i32 = jcall!(self.choices).size();
        if count == 0 {
            return;
        }
        let mut next: i32 = ((index % count) + count) % count;
        if self.selected != next {
            self.selected = next.clone();
            self.changed = frame.clone();
        }
    }
    

    pub fn runDirectives(&mut self, mut frame: i64) {
        while ({ let java_value = self.nextDirective < jcall!(self.offsets).size(); java_value }) && crate::java::lang::JavaSelf::java_for_each_value::<i32>(jcall!(self.offsets).get(self.nextDirective.clone())) <= self.visible {
            { let java_arguments = (crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.directives).get({ let value = self.nextDirective; self.nextDirective += 1; value })), frame.clone(),); self.command(java_arguments.0, java_arguments.1) };
        }
    }
    

    // throws Exception
    pub fn saveState(&mut self) -> String {
        let mut data: Option<Rc<RefCell<JSONObject>>> = JSONObject::new();
        let mut variables: Option<Rc<RefCell<JSONObject>>> = JSONObject::new();
        let mut seen: Option<Rc<RefCell<JSONObject>>> = JSONObject::new();
        {
            let java_iterable = (jcall!(self.flags).keySet()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut name: String = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            { let java_receiver = variables.clone(); let java_arguments = (name.clone(), crate::java_into_object(crate::java::lang::JavaSelf::java_for_each_value::<bool>(jcall!(self.flags).get(crate::java_into_object(name.clone())))),); jcall!(java_receiver).put_String_Any(java_arguments.0, java_arguments.1); };
            }
        }
        {
            let java_iterable = (self.visited).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut name: String = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            jcall!(seen).put_String_boolean(name.clone(), true);
            }
        }
        jcall!(data).put_String_Any(String::from("variables"), crate::java::lang::JavaSelf::java_box_reference(variables.clone()));
        jcall!(data).put_String_Any(String::from("visited"), crate::java::lang::JavaSelf::java_box_reference(seen.clone()));
        return jcall!(data).toString();
    }
    

    // throws Exception
    pub fn loadState(&mut self, mut value: String) {
        if value.is_empty() {
            return;
        }
        let mut data: Option<Rc<RefCell<JSONObject>>> = JSONObject::new1_String(value.clone());
        let mut variables: Option<Rc<RefCell<JSONObject>>> = jcall!(data).getJSONObject(String::from("variables"));
        let mut seen: Option<Rc<RefCell<JSONObject>>> = jcall!(data).getJSONObject(String::from("visited"));
        jcall!(self.flags).clear();
        jcall!(self.visited).clear();
        {
            let java_iterable = (jcall!(variables).keysAsArray()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut key: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            { let java_receiver = self.flags.clone(); let java_arguments = ({ let java_argument = crate::java_into_object({ let java_object = (key).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }); java_argument }, crate::java_into_object(Some(({ let java_argument = { let java_object = ({ let java_receiver = variables.clone(); let java_arguments = ({ let java_object = (key).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } },); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }; java_argument }).eq_ignore_ascii_case("true"))),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
            }
        }
        {
            let java_iterable = (jcall!(seen).keysAsArray()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut key: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if { let java_argument = { let java_object = ({ let java_receiver = seen.clone(); let java_arguments = ({ let java_object = (key).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } },); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }; java_argument }.eq_ignore_ascii_case("true") {
                { let java_receiver = self.visited.clone(); let java_arguments = (crate::java_into_object({ let java_object = (key).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }),); jcall!(java_receiver).add(java_arguments.0); };
            }
            }
        }
    }
    

    // throws Exception
    pub fn execute(&mut self, mut instruction: Option<Rc<RefCell<GDInstruction>>>, mut r#type: String, mut frame: i64) -> bool {
        match r#type {
            switch_value if switch_value == String::from("KeyPressed") => {
                return { let java_receiver = ({ let java_field = jcall!(instruction).state.clone(); java_field }).clone(); let java_arguments = (jcall!(instruction).p(1),); let java_result = jcall!(java_receiver).held(java_arguments.0); java_result };
            }
            switch_value if switch_value == String::from("KeyReleased") => {
                return { let java_receiver = ({ let java_field = jcall!(instruction).state.clone(); java_field }).clone(); let java_arguments = (jcall!(instruction).p(1),); let java_result = jcall!(java_receiver).justReleased(java_arguments.0); java_result };
            }
            switch_value if switch_value == String::from("LoadDialogueFromJsonFile") => {
                { let java_arguments = (jcall!(instruction).p(1),); self.load(java_arguments.0) };
                
            }
            switch_value if switch_value == String::from("StartDialogueFromBranch") => {
                { let java_arguments = ({ let java_receiver = instruction.clone(); let java_arguments = (jcall!(instruction).p(0),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }, frame.clone(),); self.start(java_arguments.0, java_arguments.1) };
                
            }
            switch_value if switch_value == String::from("IsDialogueRunning") => {
                return !self.kind.is_empty();
            }
            switch_value if switch_value == String::from("IsDialogueLineType") => {
                return (self.kind == { let java_receiver = instruction.clone(); let java_arguments = (jcall!(instruction).p(0),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result });
            }
            switch_value if switch_value == String::from("IsCommandCalled") => {
                let mut requested: String = { let java_receiver = instruction.clone(); let java_arguments = (jcall!(instruction).p(0),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result };
                if self.called != frame || !jcall!(self.commands).containsKey(crate::java_into_object(requested.clone())) {
                    return false;
                }
                self.command = requested.clone();
                self.parameters = { let java_value = (crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.commands).get(crate::java_into_object(requested.clone())))).clone(); java_value };
                return true;
            }
            switch_value if switch_value == String::from("GoToNextLine") => {
                self.next(frame.clone());
                
            }
            switch_value if switch_value == String::from("HasClippedTextScrollingCompleted") => {
                return self.visible >= (self.line.chars().count() as i32);
            }
            switch_value if switch_value == String::from("CompleteClippedTextScrolling") => {
                self.visible = { let java_value = ((self.line.chars().count() as i32)).clone(); java_value };
                self.runDirectives(frame.clone());
                
            }
            switch_value if switch_value == String::from("ScrollClippedText") => {
                if ({ let java_value = self.visible < (self.line.chars().count() as i32); java_value }) && (std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as i64) >= self.waitUntil {
                    let mut first: char = self.line.chars().nth(({ let value = self.visible; self.visible += 1; value }) as usize).unwrap();
                    if ((first) as i32) >= 0xd800 && ((first) as i32) <= 0xdbff && self.visible < (self.line.chars().count() as i32) {
                        self.visible += 1;
                    }
                    self.runDirectives(frame.clone());
                }
                
            }
            switch_value if switch_value == String::from("SelectPreviousOption") => {
                { let java_arguments = (self.selected - 1, frame.clone(),); self.select(java_arguments.0, java_arguments.1) };
                
            }
            switch_value if switch_value == String::from("SelectNextOption") => {
                { let java_arguments = (self.selected + 1, frame.clone(),); self.select(java_arguments.0, java_arguments.1) };
                
            }
            switch_value if switch_value == String::from("SelectOption") => {
                { let java_arguments = (((jcall!(instruction).n(0)) as i32), frame.clone(),); self.select(java_arguments.0, java_arguments.1) };
                
            }
            switch_value if switch_value == String::from("ConfirmSelectOption") => {
                if !jcall!(self.destinations).isEmpty() {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_for_each_value::<String>(jcall!(self.destinations).get(self.selected.clone())), frame.clone(),); self.start(java_arguments.0, java_arguments.1) };
                }
                
            }
            switch_value if switch_value == String::from("HasSelectedOptionChanged") => {
                return frame == self.changed;
            }
            switch_value if switch_value == String::from("WasBranchVisited") => {
                return { let java_receiver = self.visited.clone(); let java_arguments = (crate::java_into_object({ let java_receiver = instruction.clone(); let java_arguments = (jcall!(instruction).p(0),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }),); let java_result = jcall!(java_receiver).contains(java_arguments.0); java_result };
            }
            switch_value if switch_value == String::from("SetBooleanVariable") => {
                { let java_receiver = self.flags.clone(); let java_arguments = ({ let java_argument = crate::java_into_object({ let java_receiver = instruction.clone(); let java_arguments = (jcall!(instruction).p(0),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }); java_argument }, crate::java_into_object(Some((jcall!(instruction).p(1)).eq_ignore_ascii_case("true"))),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                
            }
            switch_value if switch_value == String::from("CompareDialogueStateBooleanVariable") => {
                return ({ let java_receiver = self.flags.clone(); let java_arguments = ({ let java_receiver = instruction.clone(); let java_arguments = (jcall!(instruction).p(0),); let java_result = jcall!(java_receiver).text(java_arguments.0); java_result }, false,); let java_result = jcall!(java_receiver).getOrDefault(java_arguments.0, java_arguments.1); java_result }) == jcall!(instruction).p(1).eq_ignore_ascii_case("true");
            }
            switch_value if switch_value == String::from("SaveState") => {
                { let java_receiver = ({ let java_field = jcall!(instruction).variables.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = crate::java_into_object({ let java_receiver = instruction.clone(); let java_arguments = (jcall!(instruction).p(0),); let java_result = jcall!(java_receiver).owner(java_arguments.0); java_result }); java_argument }, { let java_argument = jcall!(instruction).p(0); java_argument }, crate::java_into_object(self.saveState()),); jcall!(java_receiver).set(java_arguments.0, java_arguments.1, java_arguments.2); };
                
            }
            switch_value if switch_value == String::from("LoadState") => {
                let mut path: String = jcall!(instruction).p(0);
                let mut owner: Option<Rc<RefCell<Box<dyn std::any::Any>>>> = jcall!(instruction).owner(path.clone());
                if jcall!(({ let java_field = jcall!(instruction).variables.clone(); java_field })).has(owner.clone(), path.clone()) {
                    { let java_arguments = ({ let java_argument = { let java_object = ({ let receiver = jcall!(({ let java_field = jcall!(instruction).variables.clone(); java_field })).get(owner.clone(), path.clone()); receiver }).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } }; java_argument },); self.loadState(java_arguments.0) };
                }
                
            }
            switch_value if switch_value == String::from("ClearState") => {
                jcall!(self.flags).clear();
                jcall!(self.visited).clear();
                
            }
            _ => {
                return false;
            }
        }
        return true;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            branches: None,
            visited: None,
            flags: None,
            lines: None,
            choices: None,
            destinations: None,
            enabled: None,
            offsets: None,
            directives: None,
            commands: None,
            nextDirective: 0,
            kind: String::new(),
            line: String::new(),
            command: String::new(),
            parameters: String::new(),
            cursor: 0,
            visible: 0,
            selected: 0,
            changed: 0_i64,
            called: 0_i64,
            waitUntil: 0_i64,
        }
    }
}

