<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//objectsGroupsAsString=,Enemy,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::layer::SoftJoystickInterface::SoftJoystickInterface;
use crate::org::allbinary::game::layer::SWTUtil::SWTUtil;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::java::lang::RuntimeException::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutGDObjects name=Phase1
pub struct GD0GDObjectsFactory {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub gdBehaviorUtil: Option&lt;Rc&lt;RefCell&lt;GDBehaviorUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub Invader1GDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub Invader2GDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub Invader3GDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub ShipGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub BackgroundGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub BulletGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub LeftGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub RightGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub FireGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub ScoreTEXTGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub ScoreNUMGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub UFOGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub BombGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub CountGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub BombTextNUMGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub BaseGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub EnemyGDObjectFactoryList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;,
}

pub static mut GD0GDObjectsFactory_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0GDObjectsFactory {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstanceOrCreate() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0GDObjectsFactory_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0GDObjectsFactory_instance = crate::java_into_object(GD0GDObjectsFactory::new()) };
        }
        return { let java_object = (unsafe { GD0GDObjectsFactory_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD0GDObjectsFactory_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            pointFactory: None,
            basicColorUtil: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            Invader1GDObjectFactory: None,
            Invader2GDObjectFactory: None,
            Invader3GDObjectFactory: None,
            ShipGDObjectFactory: None,
            BackgroundGDObjectFactory: None,
            BulletGDObjectFactory: None,
            LeftGDObjectFactory: None,
            RightGDObjectFactory: None,
            FireGDObjectFactory: None,
            ScoreTEXTGDObjectFactory: None,
            ScoreNUMGDObjectFactory: None,
            UFOGDObjectFactory: None,
            BombGDObjectFactory: None,
            CountGDObjectFactory: None,
            BombTextNUMGDObjectFactory: None,
            BaseGDObjectFactory: None,
            EnemyGDObjectFactoryList: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.EnemyGDObjectFactoryList = BasicArrayListD::new();
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        jcall!(this.EnemyGDObjectFactoryList).add(this.Invader1GDObjectFactory.clone());
        jcall!(this.EnemyGDObjectFactoryList).add(this.Invader2GDObjectFactory.clone());
        jcall!(this.EnemyGDObjectFactoryList).add(this.Invader3GDObjectFactory.clone());
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct())));
        jcall!(this).Invader1GDObjectFactory = Invader1GDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).Invader2GDObjectFactory = Invader2GDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).Invader3GDObjectFactory = Invader3GDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).ShipGDObjectFactory = ShipGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).BackgroundGDObjectFactory = BackgroundGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).BulletGDObjectFactory = BulletGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).LeftGDObjectFactory = LeftGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).RightGDObjectFactory = RightGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        jcall!(this).FireGDObjectFactory = FireGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).ScoreTEXTGDObjectFactory = ScoreTEXTGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).ScoreNUMGDObjectFactory = ScoreNUMGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).UFOGDObjectFactory = UFOGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).BombGDObjectFactory = BombGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).CountGDObjectFactory = CountGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).BombTextNUMGDObjectFactory = BombTextNUMGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).BaseGDObjectFactory = BaseGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        this
    }
    

    pub fn getEnemyIndex(&amp;mut self, mut name: String) -&gt; i32 {
        if name == ({ let java_field = jcall!(self.globals).INVADER1_OBJECT_NAME.clone(); java_field }) {
            return 0;
        } else if name == ({ let java_field = jcall!(self.globals).INVADER2_OBJECT_NAME.clone(); java_field }) {
            return 1;
        } else if name == ({ let java_field = jcall!(self.globals).INVADER3_OBJECT_NAME.clone(); java_field }) {
            return 2;
        }
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", (format!("{}{}", String::from("Missing index for Name: "), name))));
    }
    

    pub fn getEnemyName(&amp;mut self, mut name: String) -&gt; String {
        if name == ({ let java_field = jcall!(self.globals).INVADER1_OBJECT_NAME.clone(); java_field }) {
            return ({ let java_field = jcall!(self.globals).INVADER1_OBJECT_NAME.clone(); java_field }).clone();
        } else if name == ({ let java_field = jcall!(self.globals).INVADER2_OBJECT_NAME.clone(); java_field }) {
            return ({ let java_field = jcall!(self.globals).INVADER2_OBJECT_NAME.clone(); java_field }).clone();
        } else if name == ({ let java_field = jcall!(self.globals).INVADER3_OBJECT_NAME.clone(); java_field }) {
            return ({ let java_field = jcall!(self.globals).INVADER3_OBJECT_NAME.clone(); java_field }).clone();
        } else if (name == ({ let java_field = jcall!(self.globals).INVADER1_OBJECT_NAME.clone(); java_field }).clone()) {
            return ({ let java_field = jcall!(self.globals).INVADER1_OBJECT_NAME.clone(); java_field }).clone();
        } else if (name == ({ let java_field = jcall!(self.globals).INVADER2_OBJECT_NAME.clone(); java_field }).clone()) {
            return ({ let java_field = jcall!(self.globals).INVADER2_OBJECT_NAME.clone(); java_field }).clone();
        } else if (name == ({ let java_field = jcall!(self.globals).INVADER3_OBJECT_NAME.clone(); java_field }).clone()) {
            return ({ let java_field = jcall!(self.globals).INVADER3_OBJECT_NAME.clone(); java_field }).clone();
        }
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", (format!("{}{}", String::from("Missing Name: "), name))));
    }
}

//ObjectsGroups - GDObject
pub struct Enemy {
    pub base: GDObject,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Enemy {
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String, mut r#type: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), r#type.clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            stringUtil: None,
            tsUtil: None,
            };
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String, mut r#type: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name, r#type))))
        }
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
}
impl std::ops::Deref for Enemy {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Enemy {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Invader1 {
    pub base: Enemy,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Invader1 {
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: Enemy::new_struct(jouter, jouter_rc.clone(), width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![({ let java_field = jcall!(this.globals).INVADER.clone(); java_field }).clone()];
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return self.ANIMATION_NAMES[(index) as usize].clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if { let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } } == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}
impl std::ops::Deref for Invader1 {
    type Target = Enemy;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Invader1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct Invader1GDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Invader1GDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Invader1::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
        }
}
impl std::ops::Deref for Invader1GDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Invader1GDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Invader2 {
    pub base: Enemy,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Invader2 {
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: Enemy::new_struct(jouter, jouter_rc.clone(), width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if { let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } } == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}
impl std::ops::Deref for Invader2 {
    type Target = Enemy;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Invader2 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct Invader2GDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Invader2GDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Invader2::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
        }
}
impl std::ops::Deref for Invader2GDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Invader2GDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Invader3 {
    pub base: Enemy,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Invader3 {
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: Enemy::new_struct(jouter, jouter_rc.clone(), width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if { let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } } == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}
impl std::ops::Deref for Invader3 {
    type Target = Enemy;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Invader3 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct Invader3GDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Invader3GDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Invader3::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
        }
}
impl std::ops::Deref for Invader3GDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Invader3GDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Ship {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Ship {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![({ let java_field = jcall!(this.globals).SHIP.clone(); java_field }).clone()];
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return self.ANIMATION_NAMES[(index) as usize].clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if { let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } } == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}
impl std::ops::Deref for Ship {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Ship {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct ShipGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl ShipGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Ship::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for ShipGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for ShipGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Background {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Background {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if { let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } } == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}
impl std::ops::Deref for Background {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Background {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct BackgroundGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>}


impl BackgroundGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Background::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for BackgroundGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for BackgroundGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Bullet {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Bullet {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if { let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } } == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}
impl std::ops::Deref for Bullet {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Bullet {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct BulletGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl BulletGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Bullet::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for BulletGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for BulletGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Left {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Left {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if { let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } } == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}
impl std::ops::Deref for Left {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>}
impl std::ops::DerefMut for Left {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct LeftGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl LeftGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Left::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for LeftGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for LeftGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Right {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Right {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if { let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } } == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}
impl std::ops::Deref for Right {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Right {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct RightGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl RightGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Right::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for RightGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for RightGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Fire {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Fire {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if { let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } } == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}
impl std::ops::Deref for Fire {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Fire {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct FireGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl FireGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Fire::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for FireGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for FireGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct ScoreTEXT {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl ScoreTEXT {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
}
impl std::ops::Deref for ScoreTEXT {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for ScoreTEXT {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct ScoreTEXTGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl ScoreTEXTGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return ScoreTEXT::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for ScoreTEXTGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for ScoreTEXTGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct ScoreNUM {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl ScoreNUM {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
}
impl std::ops::Deref for ScoreNUM {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for ScoreNUM {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct ScoreNUMGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl ScoreNUMGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return ScoreNUM::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for ScoreNUMGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for ScoreNUMGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct UFO {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl UFO {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if { let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } } == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}
impl std::ops::Deref for UFO {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for UFO {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct UFOGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl UFOGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return UFO::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for UFOGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for UFOGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Bomb {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Bomb {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if { let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } } == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}
impl std::ops::Deref for Bomb {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Bomb {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct BombGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl BombGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Bomb::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for BombGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for BombGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Count {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Count {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
}
impl std::ops::Deref for Count {
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Count {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct CountGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl CountGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Count::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for CountGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for CountGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct BombTextNUM {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl BombTextNUM {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
}
impl std::ops::Deref for BombTextNUM {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for BombTextNUM {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct BombTextNUMGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl BombTextNUMGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return BombTextNUM::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for BombTextNUMGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for BombTextNUMGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Base {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl Base {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(GD0SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
            };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if { let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } } == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}
impl std::ops::Deref for Base {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Base {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct BaseGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD0GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;,
}


impl BaseGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD0GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Base::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for BaseGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for BaseGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::layer::SoftJoystickInterface::SoftJoystickInterface;
use crate::org::allbinary::game::layer::SWTUtil::SWTUtil;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDObjectFactory::GDObjectFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::game::layer::behavior::GDBehaviorUtil::GDBehaviorUtil;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::java::lang::RuntimeException::*;
use super::GDGameGlobals::GDGameGlobals;
use super::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutGDObjects name=Title
pub struct GD1GDObjectsFactory {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub gdBehaviorUtil: Option&lt;Rc&lt;RefCell&lt;GDBehaviorUtil&gt;&gt;&gt;,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub BackgroundGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub TitleGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub Instruction1GDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub Instruction2GDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
    pub Instruction1bGDObjectFactory: Option&lt;Rc&lt;RefCell&lt;GDObjectFactory&gt;&gt;&gt;,
}

pub static mut GD1GDObjectsFactory_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD1GDObjectsFactory {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn getInstanceOrCreate() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1GDObjectsFactory_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1GDObjectsFactory_instance = crate::java_into_object(GD1GDObjectsFactory::new()) };
        }
        return { let java_object = (unsafe { GD1GDObjectsFactory_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD1GDObjectsFactory_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            pointFactory: None,
            basicColorUtil: None,
            gdBehaviorUtil: None,
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            globals: None,
            BackgroundGDObjectFactory: None,
            TitleGDObjectFactory: None,
            Instruction1GDObjectFactory: None,
            Instruction2GDObjectFactory: None,
            Instruction1bGDObjectFactory: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil::getInstance();
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct())));
        jcall!(this).BackgroundGDObjectFactory = BackgroundGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).TitleGDObjectFactory = TitleGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).Instruction1GDObjectFactory = Instruction1GDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).Instruction2GDObjectFactory = Instruction2GDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        jcall!(this).Instruction1bGDObjectFactory = Instruction1bGDObjectClassGDObjectFactory::new(Option::as_ref(&amp;this).expect("outer object").as_ptr(), this.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        this
    }
}

//ObjectsGroups - GDObject
pub struct Enemy {
    pub base: GDObject,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}


impl Enemy {
        

        pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String, mut r#type: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), r#type.clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            stringUtil: None,
            tsUtil: None,
            };
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String, mut r#type: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name, r#type))))
        }
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
}
impl std::ops::Deref for Enemy {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Enemy {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Background {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub ANIMATION_NAMES: Vec&lt;String&gt;,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}


impl Background {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(GD1SpecialAnimationGlobals::getInstance()).SPRITE.clone(); java_field }).clone()),
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            ANIMATION_NAMES: Vec::new(),
            };
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
        this.ANIMATION_NAMES = vec![];
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
        

        pub fn getAnimationFromIndex(&amp;mut self, mut index: i32) -&gt; String {
            return ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        }
        

        pub fn getAnimation(&amp;mut self, mut animationName: String) -&gt; String {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            for index in (0..size) {
                if { let left = (self.ANIMATION_NAMES[(index) as usize]).clone(); let right = (animationName).clone(); let mut left_units = left.encode_utf16(); let mut right_units = right.encode_utf16(); loop { match (left_units.next(), right_units.next()) { (Some(a), Some(b)) if a != b =&gt; break a as i32 - b as i32, (Some(_), Some(_)) =&gt; {}, (None, None) =&gt; break 0, _ =&gt; break left.encode_utf16().count() as i32 - right.encode_utf16().count() as i32 } } } == 0 {
                    return self.ANIMATION_NAMES[(index) as usize].clone();
                }
            }
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (animationName.clone())));
        }
        

        pub fn setAnimation(&amp;mut self, mut animationName: String) -&gt; bool {
            let mut size: i32 = (self.ANIMATION_NAMES.len() as i32).clone();
            for index in (0..size) {
                if self.ANIMATION_NAMES[(index) as usize] == animationName {
                    if self.animation != index {
                        self.animation = index.clone();
                        return true;
                    } else if (self.ANIMATION_NAMES.len() as i32) == 1 {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}
impl std::ops::Deref for Background {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Background {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct BackgroundGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}


impl BackgroundGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Background::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for BackgroundGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for BackgroundGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Title {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}


impl Title {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            };
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
}
impl std::ops::Deref for Title {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Title {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct TitleGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}


impl TitleGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Title::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for TitleGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for TitleGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Instruction1 {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}


impl Instruction1 {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            };
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
}
impl std::ops::Deref for Instruction1 {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Instruction1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct Instruction1GDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}


impl Instruction1GDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Instruction1::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for Instruction1GDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Instruction1GDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Instruction2 {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}


impl Instruction2 {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            };
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
}
impl std::ops::Deref for Instruction2 {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Instruction2 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct Instruction2GDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}


impl Instruction2GDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Instruction2::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for Instruction2GDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Instruction2GDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



//Generic GDObject
pub struct Instruction1b {
    pub base: GDObject,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub tsUtil: Option&lt;Rc&lt;RefCell&lt;TsUtil&gt;&gt;&gt;,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}


impl Instruction1b {
        

        pub fn reset(&amp;mut self) {
            jcall!(self.initialVariables).reset();
        }
        

        pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Self {
            let mut this = Self {
            base: GDObject::new_struct4(width.clone(), height.clone(), name.clone(), ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone()),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            globals: None,
            stringUtil: None,
            tsUtil: None,
            };
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.tsUtil = TsUtil::getInstance();
            // super(...) is in the struct literal above
            this
        }

        pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), width, height, name))))
        }
}
impl std::ops::Deref for Instruction1b {
    type Target = GDObject;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Instruction1b {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



pub struct Instruction1bGDObjectClassGDObjectFactory {
    pub base: GDObjectFactory,
    pub jouter: *mut GD1GDObjectsFactory,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;,
}


impl Instruction1bGDObjectClassGDObjectFactory {

    pub fn new_struct(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: GDObjectFactory::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
        };
        this
    }

    pub fn new(jouter: *mut GD1GDObjectsFactory, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1GDObjectsFactory&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn get(&amp;mut self, mut width: i32, mut height: i32, mut name: String) -&gt; Option&lt;Rc&lt;RefCell&lt;GDObject&gt;&gt;&gt; {
            return Instruction1b::new(self.jouter, self.jouter_rc.clone(), width.clone(), height.clone(), name.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        }
}
impl std::ops::Deref for Instruction1bGDObjectClassGDObjectFactory {
    type Target = GDObjectFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for Instruction1bGDObjectClassGDObjectFactory {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
