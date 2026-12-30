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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalLayoutGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use super::GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources;
use super::GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutExternalEvent name=Phase1
pub struct GD0SpecialAnimationExternalLayoutGDNodes {
    pub base: SpecialAnimation,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub layoutNameList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;,
    pub layoutGDNodeList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;,
}

pub static mut GD0SpecialAnimationExternalLayoutGDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD0SpecialAnimationExternalLayoutGDNodes {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationExternalLayoutGDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0SpecialAnimationExternalLayoutGDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0SpecialAnimationExternalLayoutGDNodes_instance = crate::java_into_object(GD0SpecialAnimationExternalLayoutGDNodes::new()) };
        }
        return { let java_object = (unsafe { GD0SpecialAnimationExternalLayoutGDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationExternalLayoutGDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn createSpecialAnimationImageResources(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt; {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(GD0SpecialAnimationImageResources::getInstanceOrCreate());
        })) {
            Ok(java_return) =&gt; java_return,
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), String::from("GD0SpecialAnimationImageResources")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        return None;
    }
    

    pub fn createSpecialAnimationGDResources(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt; {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(GD0SpecialAnimationGDResources::getInstanceOrCreate());
        })) {
            Ok(java_return) =&gt; java_return,
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        return None;
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: SpecialAnimation::new_struct1(AnimationBehavior::getInstance()),
            globals: None,
            layoutNameList: None,
            layoutGDNodeList: None,
        };
        this.globals = GD0SpecialAnimationGlobals::getInstance();
        this.layoutNameList = BasicArrayListD::new();
        this.layoutGDNodeList = BasicArrayListD::new();
        // super(...) is in the struct literal above
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
            let mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationImageResources&gt;&gt;&gt; = this.createSpecialAnimationImageResources();
            let mut resources: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGDResources&gt;&gt;&gt; = this.createSpecialAnimationGDResources();
            jcall!(GD0Game0ExternalLinkLayoutGDNode::GD0Game0ExternalLinkLayoutGDNode::getInstance()).init(imageResources.clone(), resources.clone());
            jcall!(this.layoutNameList).add(String::from("LandscapeBases"));
            jcall!(this.layoutGDNodeList).add(({ let java_field = jcall!(this.globals).LandscapeBasesGDNode.clone(); java_field }).clone());
            jcall!(GD0Game1ExternalLinkLayoutGDNode::GD0Game1ExternalLinkLayoutGDNode::getInstance()).init(imageResources.clone(), resources.clone());
            jcall!(this.layoutNameList).add(String::from("PortraitBases"));
            jcall!(this.layoutGDNodeList).add(({ let java_field = jcall!(this.globals).PortraitBasesGDNode.clone(); java_field }).clone());
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).END.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(this.logUtil).put(({ let java_field = jcall!(this.commonStrings).EXCEPTION.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
}
impl std::ops::Deref for GD0SpecialAnimationExternalLayoutGDNodes {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationExternalLayoutGDNodes {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use super::GD1SpecialAnimationImageResources::GD1SpecialAnimationImageResources;
use super::GD1SpecialAnimationGDResources::GD1SpecialAnimationGDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutExternalEvent name=Title
pub struct GD1SpecialAnimationExternalLayoutGDNodes {
    pub base: SpecialAnimation,
    pub globals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub layoutNameList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;,
    pub layoutGDNodeList: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt;,
}

pub static mut GD1SpecialAnimationExternalLayoutGDNodes_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| crate::java_into_object(({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone()));

impl GD1SpecialAnimationExternalLayoutGDNodes {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationExternalLayoutGDNodes&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1SpecialAnimationExternalLayoutGDNodes_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1SpecialAnimationExternalLayoutGDNodes_instance = crate::java_into_object(GD1SpecialAnimationExternalLayoutGDNodes::new()) };
        }
        return { let java_object = (unsafe { GD1SpecialAnimationExternalLayoutGDNodes_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationExternalLayoutGDNodes&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn createSpecialAnimationImageResources(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt; {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(GD1SpecialAnimationImageResources::getInstanceOrCreate());
        })) {
            Ok(java_return) =&gt; java_return,
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(format!("{}{}", ({ let java_field = jcall!(self.commonStrings).EXCEPTION_LABEL.clone(); java_field }), String::from("GD1SpecialAnimationImageResources")), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        return None;
    }
    

    pub fn createSpecialAnimationGDResources(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt; {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            return Some(GD1SpecialAnimationGDResources::getInstanceOrCreate());
        })) {
            Ok(java_return) =&gt; java_return,
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }
        return None;
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: SpecialAnimation::new_struct1(AnimationBehavior::getInstance()),
            globals: None,
            layoutNameList: None,
            layoutGDNodeList: None,
        };
        this.globals = GD1SpecialAnimationGlobals::getInstance();
        this.layoutNameList = BasicArrayListD::new();
        this.layoutGDNodeList = BasicArrayListD::new();
        // super(...) is in the struct literal above
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
            let mut imageResources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationImageResources&gt;&gt;&gt; = this.createSpecialAnimationImageResources();
            let mut resources: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGDResources&gt;&gt;&gt; = this.createSpecialAnimationGDResources();
            jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).END.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(this.logUtil).put(({ let java_field = jcall!(this.commonStrings).EXCEPTION.clone(); java_field }).clone(), (|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), e.clone());
            }
        }
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
}
impl std::ops::Deref for GD1SpecialAnimationExternalLayoutGDNodes {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationExternalLayoutGDNodes {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
