// Generated Code Do Not Modify
// package org.allbinary.game.init
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::java::awt::BasicStroke::BasicStroke;
// use crate::java::awt::Color::Color;
// use crate::java::awt::Font::Font;
// use crate::java::awt::Graphics2D::Graphics2D;
// use crate::java::awt::RenderingHints::RenderingHints;
// use crate::java::awt::Shape::Shape;
// use crate::java::awt::font::FontRenderContext::FontRenderContext;
// use crate::java::awt::font::LineBreakMeasurer::LineBreakMeasurer;
// use crate::java::awt::font::TextAttribute::TextAttribute;
// use crate::java::awt::font::TextLayout::TextLayout;
// use crate::java::awt::geom::AffineTransform::AffineTransform;
// use crate::java::awt::image::BufferedImage::BufferedImage;
// use crate::java::awt::image::DataBufferInt::DataBufferInt;
// use crate::java::text::AttributedString::AttributedString;
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::Locale::Locale;
// use crate::java::util::Objects::Objects;
use crate::java::util::WeakHashMap::WeakHashMap;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::GDRichText::GDRichText;
use crate::org::allbinary::game::layer::GDRichText::Renderer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Lay out styled labels into transparent pixels for the existing game graphics surface. 
pub struct GDSwtRichText {
    pub base: Renderer,
    pub cache: Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<GDRichText>>>, Option<Rc<RefCell<Frame>>>>>>>,
}

pub static GDSwtRichText_CONTEXT: crate::JavaStatic<Option<Rc<RefCell<FontRenderContext>>>> = crate::JavaStatic::new(|| FontRenderContext::new(AffineTransform::new(), true, true));

impl GDSwtRichText {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: Renderer::new_struct(),
            cache: None,
        };
        this.cache = WeakHashMap::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn parse(mut source: String, mut base: Option<Rc<RefCell<GDRichText>>>, mut spans: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>) -> String {
        let mut stack: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
        let mut plain: String = String::new();
        let mut current: Option<Rc<RefCell<Span>>> = Span::new1(base.clone());
        {
            let mut i: i32 = 0;
            while i < (source.chars().count() as i32) {
                'java_next_N67840: {
            let mut ch: char = source.chars().nth((i.clone()) as usize).unwrap();
            if ({ let java_field = jcall!(base).markup.clone(); java_field }) && ch == '[' {
                let mut end: i32 = { let java_from = (i + 1).max(0) as usize; source.get(java_from..).and_then(|java_rest| java_rest.find(']')).map(|index| (index + java_from) as i32).unwrap_or(-1) };
                if end > i {
                    let mut tag: String = source[(i + 1) as usize..(end) as usize].to_string();
                    let mut close: bool = tag.starts_with(&String::from("/")) && !jcall!(stack).isEmpty();
                    let mut next: Option<Rc<RefCell<Span>>> = (if close { Span::new1({ let java_argument = { let java_receiver = stack.clone(); let java_arguments = (jcall!(stack).size() - 1,); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }; java_argument }) } else { Span::new1_Span(current.clone()) });
                    if close || jcall!(next).apply(tag.clone()) {
                        jcall!(current).end = ((plain).chars().count() as i32);
                        if ({ let java_field = jcall!(current).end.clone(); java_field }) > ({ let java_field = jcall!(current).begin.clone(); java_field }) {
                            jcall!(spans).add(crate::java::lang::JavaSelf::java_box_reference(current.clone()));
                        }
                        if close {
                            jcall!(stack).removeIndex(jcall!(stack).size() - 1);
                        } else {
                            jcall!(stack).add(crate::java::lang::JavaSelf::java_box_reference(current.clone()));
                        }
                        current = next.clone();
                        jcall!(current).begin = ((plain).chars().count() as i32);
                        i = end.clone();
                        break 'java_next_N67840;
                    }
                }
            }
            if ch != '\r' {
                { let java_builder = &mut plain; java_builder.push_str(&format!("{}", ch)); };
            }
                }
            i += 1;
            }
        }
        jcall!(current).end = ((plain).chars().count() as i32);
        if ({ let java_field = jcall!(current).end.clone(); java_field }) > ({ let java_field = jcall!(current).begin.clone(); java_field }) {
            jcall!(spans).add(crate::java::lang::JavaSelf::java_box_reference(current.clone()));
        }
        return (plain).clone();
    }
    

    pub fn paint(&mut self, mut style: Option<Rc<RefCell<GDRichText>>>, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32) -> bool {
        let mut content: String = jcall!(layer).Text();
        let mut signature: i32 = Objects::hash(({ let java_field = jcall!(style).family.clone(); java_field }).clone(), ({ let java_field = jcall!(style).align.clone(); java_field }).clone(), ({ let java_field = jcall!(style).size.clone(); java_field }).clone(), ({ let java_field = jcall!(style).color.clone(); java_field }).clone(), ({ let java_field = jcall!(style).wrap.clone(); java_field }).clone(), ({ let java_field = jcall!(style).shadow.clone(); java_field }).clone(), ({ let java_field = jcall!(style).shadowColor.clone(); java_field }).clone(), ({ let java_field = jcall!(style).outline.clone(); java_field }).clone(), ({ let java_field = jcall!(style).outlineWidth.clone(); java_field }).clone(), ({ let java_field = jcall!(style).distance.clone(); java_field }).clone(), ({ let java_field = jcall!(style).direction.clone(); java_field }).clone());
        let mut frame: Option<Rc<RefCell<Frame>>> = jcall!(self.cache).get(style.clone());
        if crate::java::lang::JavaSelf::java_is_null(&(frame)) || ({ let java_field = jcall!(frame).signature.clone(); java_field }) != signature || !(({ let java_field = jcall!(frame).source.clone(); java_field }) == content.clone()) {
            frame = Frame::new(style.clone(), content.clone(), crate::java_into_object(signature.clone()));
            jcall!(self.cache).put(style.clone(), frame.clone());
            jcall!(layer).setTextGeometry(({ let java_field = jcall!(frame).width.clone(); java_field }).clone(), ({ let java_field = jcall!(frame).height.clone(); java_field }).clone());
        }
        let mut alpha: i32 = (255).min((0).max(((({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().opacity.clone(); java_field })) as i32)));
        if alpha > 0 {
            let mut pixels: Vec<i32> = Vec::new();
            if alpha == 255 {
                pixels = { let java_value = (({ let java_field = jcall!(frame).pixels.clone(); java_field })).clone(); java_value }.clone();
            } else {
                pixels = { let java_value = (vec![0; ((({ let java_field = jcall!(frame).pixels.clone(); java_field }).len() as i32)) as usize]).clone(); java_value };
                for i in (0..(pixels.len() as i32)) {
                    let mut rgba: i32 = jcall!(frame).pixels[(i) as usize].clone();
                    pixels[(i) as usize] = ((((((((rgba) as u32) >> (24)) as i32)) * alpha) / 255) << 24) | (rgba & 0xffffff);
                }
            }
            jcall!(graphics).drawRGB(pixels.clone(), 0, ({ let java_field = jcall!(frame).width.clone(); java_field }).clone(), x.clone(), y.clone(), ({ let java_field = jcall!(frame).width.clone(); java_field }).clone(), ({ let java_field = jcall!(frame).height.clone(); java_field }).clone(), true);
        }
        return true;
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDSwtRichText Renderer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDRichText::RendererDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDRichText::RendererDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDSwtRichText Renderer ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDRichText::RendererDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDRichText::RendererDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDSwtRichText {
    type Target = Renderer;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDSwtRichText {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::GDRichText::RendererDyn for GDSwtRichText {
    fn as_Renderer(&self) -> &crate::org::allbinary::game::layer::GDRichText::Renderer { &self.base }
    fn as_Renderer_mut(&mut self) -> &mut crate::org::allbinary::game::layer::GDRichText::Renderer { &mut self.base }
    fn paint(&mut self, mut style: Option<Rc<RefCell<GDRichText>>>, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32) -> bool { Self::paint(self, style, graphics, layer, x, y) }
}


pub struct Span {
    pub begin: i32,
    pub end: i32,
    pub style: i32,
    pub size: i32,
    pub color: i32,
    pub outline: i32,
    pub shadow: i32,
    pub spacing: f32,
    pub family: String,
}


impl Span {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct1(mut base: Option<Rc<RefCell<GDRichText>>>) -> Self {
            let mut this = Self {
            begin: 0,
            end: 0,
            style: 0,
            size: 0,
            color: 0,
            outline: 0,
            shadow: 0,
            spacing: 0.0_f32,
            family: String::new(),
            };
            this.size = { let java_value = (({ let java_field = jcall!(base).size.clone(); java_field })).clone(); java_value }.clone();
            this.color = { let java_value = (({ let java_field = jcall!(base).color.clone(); java_field })).clone(); java_value }.clone();
            this.outline = { let java_value = ((if ({ let java_field = jcall!(base).outlineWidth.clone(); java_field }) > 0 { ({ let java_field = jcall!(base).outline.clone(); java_field }).clone() } else { -1 })).clone(); java_value };
            this.shadow = { let java_value = ((if ({ let java_field = jcall!(base).shadow.clone(); java_field }) { ({ let java_field = jcall!(base).shadowColor.clone(); java_field }).clone() } else { -1 })).clone(); java_value };
            this.family = { let java_value = (({ let java_field = jcall!(base).family.clone(); java_field })).clone(); java_value }.clone();
            this
        }

        pub fn new1(mut base: Option<Rc<RefCell<GDRichText>>>) -> Option<Rc<RefCell<Self>>> {
            Some(Rc::new(RefCell::new(Self::new_struct1(base))))
        }
        

        pub fn new_struct1_Span(mut source: Option<Rc<RefCell<Span>>>) -> Self {
            let mut this = Self {
            begin: 0,
            end: 0,
            style: 0,
            size: 0,
            color: 0,
            outline: 0,
            shadow: 0,
            spacing: 0.0_f32,
            family: String::new(),
            };
            this.style = { let java_value = (({ let java_field = jcall!(source).style.clone(); java_field })).clone(); java_value }.clone();
            this.size = { let java_value = (({ let java_field = jcall!(source).size.clone(); java_field })).clone(); java_value }.clone();
            this.family = { let java_value = (({ let java_field = jcall!(source).family.clone(); java_field })).clone(); java_value }.clone();
            this.color = { let java_value = (({ let java_field = jcall!(source).color.clone(); java_field })).clone(); java_value }.clone();
            this.spacing = { let java_value = (({ let java_field = jcall!(source).spacing.clone(); java_field })).clone(); java_value }.clone();
            this.outline = { let java_value = (({ let java_field = jcall!(source).outline.clone(); java_field })).clone(); java_value }.clone();
            this.shadow = { let java_value = (({ let java_field = jcall!(source).shadow.clone(); java_field })).clone(); java_value }.clone();
            this
        }

        pub fn new1_Span(mut source: Option<Rc<RefCell<Span>>>) -> Option<Rc<RefCell<Self>>> {
            Some(Rc::new(RefCell::new(Self::new_struct1_Span(source))))
        }
        

        pub fn color(mut value: String) -> i32 {
            match value.to_lowercase() {
                switch_value if switch_value == String::from("red") => {
                    return 0xff0000;
                }
                switch_value if switch_value == String::from("blue") => {
                    return 0x0000ff;
                }
                switch_value if switch_value == String::from("green") => {
                    return 0x008000;
                }
                switch_value if switch_value == String::from("yellow") => {
                    return 0xffff00;
                }
                switch_value if switch_value == String::from("white") => {
                    return 0xffffff;
                }
                switch_value if switch_value == String::from("black") => {
                    return 0;
                }
                _ => {
                    return GDRichText::rgb(value.clone());
                }
            }
        }
        

        pub fn apply(&mut self, mut tag: String) -> bool {
            let mut equal: i32 = tag.find('=').map(|index| index as i32).unwrap_or(-1);
            let mut token: String = (if equal < 0 { tag.clone() } else { tag[(0) as usize..(equal) as usize].to_string() });
            let mut value: String = tag[(equal + 1) as usize..].to_string();
            let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                match token {
                    switch_value if switch_value == String::from("b") => {
                        self.style |= unsafe { crate::java::awt::Font::Font_BOLD.clone() }.clone();
                        
                    }
                    switch_value if switch_value == String::from("i") => {
                        self.style |= unsafe { crate::java::awt::Font::Font_ITALIC.clone() }.clone();
                        
                    }
                    switch_value if switch_value == String::from("color") => {
                        self.color = { let java_value = (Span::color(value.clone())).clone(); java_value };
                        
                    }
                    switch_value if switch_value == String::from("outline") => {
                        self.outline = { let java_value = (Span::color(value.clone())).clone(); java_value };
                        
                    }
                    switch_value if switch_value == String::from("shadow") => {
                        self.shadow = { let java_value = (Span::color(value.clone())).clone(); java_value };
                        
                    }
                    switch_value if switch_value == String::from("font") => {
                        self.family = { let java_value = ((if String::from("times").eq_ignore_ascii_case(&value.clone()) { String::from("Serif") } else { value.clone() })).clone(); java_value };
                        
                    }
                    switch_value if switch_value == String::from("size") => {
                        self.size = { let java_value = ((512).min((1).max(value.clone().parse::<i32>().unwrap()))).clone(); java_value };
                        
                    }
                    switch_value if switch_value == String::from("spacing") => {
                        self.spacing = { let java_value = (value.clone().parse::<f32>().unwrap() / (1).max(self.size)).clone(); java_value };
                        
                    }
                    _ => {
                        return Some(false);
                    }
                }
                return Some(true);
            })) {
                Ok(java_return) => java_return,
                Err(invalid) => {
            let invalid: String = crate::java::lang::Exception::java_panic_message(&invalid);

                return false;
                None
                }
            };if let Some(java_return) = java_try_result { return java_return; }unreachable!("try statement")
        }
        

        pub fn attribute(&mut self, mut text: Option<Rc<RefCell<AttributedString>>>) {
            let mut font: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>> = Font::new(self.family.clone(), self.style.clone(), self.size.clone()).map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>).map(|reference| crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::microemu::device::r#impl::Font::Font, _>(&Some(reference)).expect("ClassCastException: incompatible Java interface"));
            { let java_receiver = text.clone(); let java_arguments = (unsafe { crate::java::awt::font::TextAttribute::TextAttribute_FAMILY.clone() }.clone(), { let java_argument = jcall!(font).as_Font_mut().getFamily(); java_argument }, self.begin.clone(), self.end.clone(),); jcall!(java_receiver).addAttribute(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
            jcall!(text).addAttribute(unsafe { crate::java::awt::font::TextAttribute::TextAttribute_SIZE.clone() }.clone(), ((self.size) as f32), self.begin.clone(), self.end.clone());
            jcall!(text).addAttribute(unsafe { crate::java::awt::font::TextAttribute::TextAttribute_FOREGROUND.clone() }.clone(), Color::new1(self.color.clone()), self.begin.clone(), self.end.clone());
            if jcall!(font).isBold() {
                jcall!(text).addAttribute(unsafe { crate::java::awt::font::TextAttribute::TextAttribute_WEIGHT.clone() }.clone(), unsafe { crate::java::awt::font::TextAttribute::TextAttribute_WEIGHT_BOLD.clone() }.clone(), self.begin.clone(), self.end.clone());
            }
            if jcall!(font).isItalic() {
                jcall!(text).addAttribute(unsafe { crate::java::awt::font::TextAttribute::TextAttribute_POSTURE.clone() }.clone(), unsafe { crate::java::awt::font::TextAttribute::TextAttribute_POSTURE_OBLIQUE.clone() }.clone(), self.begin.clone(), self.end.clone());
            }
            if self.spacing != 0.0_f32 {
                jcall!(text).addAttribute(unsafe { crate::java::awt::font::TextAttribute::TextAttribute_TRACKING.clone() }.clone(), self.spacing.clone(), self.begin.clone(), self.end.clone());
            }
        }
}

pub struct Line {
    pub layout: Option<Rc<RefCell<TextLayout>>>,
    pub start: i32,
    pub baseline: i32,
}


impl Line {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut layout: Option<Rc<RefCell<TextLayout>>>, mut start: i32, mut baseline: i32) -> Self {
            let mut this = Self {
            layout: None,
            start: 0,
            baseline: 0,
            };
            this.layout = layout.clone();
            this.start = start.clone();
            this.baseline = baseline.clone();
            this
        }

        pub fn new(mut layout: Option<Rc<RefCell<TextLayout>>>, mut start: i32, mut baseline: i32) -> Option<Rc<RefCell<Self>>> {
            Some(Rc::new(RefCell::new(Self::new_struct(layout, start, baseline))))
        }
}

pub struct Frame {
    pub source: String,
    pub signature: i32,
    pub width: i32,
    pub height: i32,
    pub pixels: Vec<i32>,
}


impl Frame {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut style: Option<Rc<RefCell<GDRichText>>>, mut source: String, mut signature: i32) -> Self {
            let mut this = Self {
            source: String::new(),
            signature: 0,
            width: 0,
            height: 0,
            pixels: Vec::new(),
            };
            this.source = source.clone();
            this.signature = signature.clone();
            let mut spans: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
            let mut plain: String = GDSwtRichText::GDSwtRichText::parse(source.clone(), style.clone(), spans.clone());
            jcall!(style).drawnStyles = jcall!(spans).size();
            let mut text: Option<Rc<RefCell<AttributedString>>> = AttributedString::new({ let java_argument = (if plain.is_empty() { String::from(" ") } else { plain.clone() }); java_argument });
            {
                let java_list = (spans).clone();
                for java_index in 0..jcall!(java_list).size() {
                    let mut span: Option<Rc<RefCell<Span>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                jcall!(span).attribute(text.clone());
                }
            }
            if plain.is_empty() {
                jcall!(text).addAttribute(unsafe { crate::java::awt::font::TextAttribute::TextAttribute_FONT.clone() }.clone(), Font::new(({ let java_field = jcall!(style).family.clone(); java_field }).clone(), unsafe { crate::java::awt::Font::Font_PLAIN.clone() }.clone(), ({ let java_field = jcall!(style).size.clone(); java_field }).clone()).map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::lcdui::Font::FontDyn>>));
            }
            let mut lines: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>> = ArrayList::new();
            let mut measure: Option<Rc<RefCell<LineBreakMeasurer>>> = LineBreakMeasurer::new({ let java_argument = jcall!(text).getIterator(); java_argument }, GDSwtRichText_CONTEXT.with(Clone::clone).clone());
            let mut top: i32 = 2;
            let mut widest: i32 = 1;
            let mut widthLimit: i32 = (if ({ let java_field = jcall!(style).wrap.clone(); java_field }) > 0 { (({ let java_field = jcall!(style).wrap.clone(); java_field })).min(4096) } else { 4096 });
            while jcall!(measure).getPosition() < (plain.chars().count() as i32) && top < 4096 {
                let mut first: i32 = jcall!(measure).getPosition();
                if plain.chars().nth((first.clone()) as usize).unwrap() == '\n' {
                    jcall!(measure).setPosition(first + 1);
                    top += ({ let java_field = jcall!(style).size.clone(); java_field }).clone();
                    continue;
                }
                let mut next: i32 = { let java_from = (first).max(0) as usize; plain.get(java_from..).and_then(|java_rest| java_rest.find('\n')).map(|index| (index + java_from) as i32).unwrap_or(-1) };
                let mut layout: Option<Rc<RefCell<TextLayout>>> = { let java_receiver = measure.clone(); let java_arguments = (widthLimit.clone(), (if next < 0 { (plain.chars().count() as i32) } else { next.clone() }), false,); let java_result = jcall!(java_receiver).nextLayout(java_arguments.0, java_arguments.1, java_arguments.2); java_result };
                top += (((({ let java_argument = jcall!(layout).getAscent(); java_argument }) as f64).ceil()) as i32);
                jcall!(lines).add(crate::java::lang::JavaSelf::java_box_reference(Line::new(layout.clone(), first.clone(), top.clone())));
                widest = { let java_value = ((widest).max((((({ let java_argument = jcall!(layout).getAdvance(); java_argument }) as f64).ceil()) as i32))).clone(); java_value };
                top += ((((({ let java_value = jcall!(layout).getDescent(); java_value }) + jcall!(layout).getLeading()) as f64).ceil()) as i32);
                if next == jcall!(measure).getPosition() {
                    jcall!(measure).setPosition(next + 1);
                }
            }
            jcall!(style).drawnLines = jcall!(lines).size();
            this.width = { let java_value = ((4104).min(((if ({ let java_field = jcall!(style).wrap.clone(); java_field }) > 0 { widthLimit.clone() } else { widest.clone() })) + 8)).clone(); java_value };
            this.height = { let java_value = ((4104).min(top + 6)).clone(); java_value };
            let mut image: Option<Rc<RefCell<BufferedImage>>> = BufferedImage::new(this.width.clone(), this.height.clone(), unsafe { crate::java::awt::image::BufferedImage::BufferedImage_TYPE_INT_ARGB.clone() }.clone());
            let mut g: Option<Rc<RefCell<Graphics2D>>> = jcall!(image).createGraphics();
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                jcall!(g).setRenderingHint(unsafe { crate::java::awt::RenderingHints::RenderingHints_KEY_ANTIALIASING.clone() }.clone(), unsafe { crate::java::awt::RenderingHints::RenderingHints_VALUE_ANTIALIAS_ON.clone() }.clone());
                jcall!(g).setRenderingHint(unsafe { crate::java::awt::RenderingHints::RenderingHints_KEY_TEXT_ANTIALIASING.clone() }.clone(), unsafe { crate::java::awt::RenderingHints::RenderingHints_VALUE_TEXT_ANTIALIAS_ON.clone() }.clone());
                {
                    let java_list = (lines).clone();
                    for java_index in 0..jcall!(java_list).size() {
                        let mut line: Option<Rc<RefCell<Line>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                    let mut layout: Option<Rc<RefCell<TextLayout>>> = ({ let java_field = jcall!(line).layout.clone(); java_field }).clone();
                    let mut spare: f32 = this.width - 8 - jcall!(layout).getAdvance();
                    let mut x: f32 = 2 + ((if (String::from("center") == ({ let java_field = jcall!(style).align.clone(); java_field }).clone()) { spare / 2.0_f32 } else { (if (String::from("right") == ({ let java_field = jcall!(style).align.clone(); java_field }).clone()) { spare.clone() } else { ((0) as f32) }) }));
                    let mut position: Option<Rc<RefCell<AffineTransform>>> = AffineTransform::getTranslateInstance(x.clone(), ({ let java_field = jcall!(line).baseline.clone(); java_field }).clone());
                    {
                        let java_list = (spans).clone();
                        for java_index in 0..jcall!(java_list).size() {
                            let mut span: Option<Rc<RefCell<Span>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_list).get(java_index));
                        if ({ let java_field = jcall!(span).shadow.clone(); java_field }) < 0 && ({ let java_field = jcall!(span).outline.clone(); java_field }) < 0 {
                            continue;
                        }
                        let mut start: i32 = (0).max(({ let java_field = jcall!(span).begin.clone(); java_field }) - ({ let java_field = jcall!(line).start.clone(); java_field }));
                        let mut end: i32 = (jcall!(layout).getCharacterCount()).min(({ let java_field = jcall!(span).end.clone(); java_field }) - ({ let java_field = jcall!(line).start.clone(); java_field }));
                        if start >= end {
                            continue;
                        }
                        let mut glyphs: Option<Rc<RefCell<dyn crate::org::microemu::device::r#impl::Shape::ShapeDyn>>> = jcall!(layout).getOutline(position.clone());
                        let mut selection: Option<Rc<RefCell<dyn crate::org::microemu::device::r#impl::Shape::ShapeDyn>>> = { let java_receiver = position.clone(); let java_arguments = ({ let java_argument = jcall!(layout).getLogicalHighlightShape(start.clone(), end.clone()); java_argument },); let java_result = jcall!(java_receiver).createTransformedShape(java_arguments.0); java_result };
                        jcall!(g).setClip(selection.clone());
                        if ({ let java_field = jcall!(span).shadow.clone(); java_field }) >= 0 {
                            let mut distance: i32 = (if ({ let java_field = jcall!(style).markup.clone(); java_field }) { 2 } else { ({ let java_field = jcall!(style).distance.clone(); java_field }).clone() });
                            let mut angle: f64 = (if ({ let java_field = jcall!(style).markup.clone(); java_field }) { std::f64::consts::PI / 4.0 } else { ((({ let java_field = jcall!(style).direction.clone(); java_field }).clone()) as f64).to_radians() });
                            let mut shadow: Option<Rc<RefCell<AffineTransform>>> = AffineTransform::getTranslateInstance({ let java_argument = ((distance) as f64) * ((angle.clone()) as f64).cos(); java_argument }, ((distance) as f64) * ((angle.clone()) as f64).sin());
                            jcall!(g).setColor(Color::new1(({ let java_field = jcall!(span).shadow.clone(); java_field }).clone()));
                            { let java_receiver = g.clone(); let java_arguments = (jcall!(shadow).createTransformedShape(glyphs.clone()),); jcall!(java_receiver).fill(java_arguments.0); };
                        }
                        if ({ let java_field = jcall!(span).outline.clone(); java_field }) >= 0 {
                            jcall!(g).setColor(Color::new1(({ let java_field = jcall!(span).outline.clone(); java_field }).clone()));
                            { let java_receiver = g.clone(); let java_arguments = (BasicStroke::new({ let java_argument = (((1).max(({ let java_field = jcall!(style).outlineWidth.clone(); java_field }))) as f32) * 2.0_f32; java_argument }),); jcall!(java_receiver).setStroke(java_arguments.0); };
                            jcall!(g).draw(glyphs.clone());
                        }
                        jcall!(g).setClip(None);
                        }
                    }
                    jcall!(layout).draw(g.clone(), ((x) as i32).clone(), ({ let java_field = jcall!(line).baseline.clone(); java_field }).clone());
                    }
                }
            })) {
                Ok(_) => {}
                Err(error) => std::panic::resume_unwind(error),
            }
            { // finally
                jcall!(g).dispose();
            }
            this.pixels = { let java_value = (jcall!(((jcall!({ let receiver = jcall!(image).getRaster(); receiver }).getDataBuffer()).clone() /* as DataBufferInt */)).getData()).clone(); java_value };
            this
        }

        pub fn new(mut style: Option<Rc<RefCell<GDRichText>>>, mut source: String, mut signature: i32) -> Option<Rc<RefCell<Self>>> {
            Some(Rc::new(RefCell::new(Self::new_struct(style, source, signature))))
        }
}

