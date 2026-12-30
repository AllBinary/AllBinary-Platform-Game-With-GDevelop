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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::canvas::GDGameGlobals::GDGameGlobals;
use crate::org::allbinary::game::canvas::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals;
use crate::org::allbinary::game::canvas::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals;
use crate::org::allbinary::game::collision::CollidableBaseBehavior::CollidableBaseBehavior;
use crate::org::allbinary::game::collision::CollidableInterfaceCompositeInterface::CollidableInterfaceCompositeInterface;
use crate::org::allbinary::game::identification::Group::Group;
use crate::org::allbinary::game::identification::GroupInterface::GroupInterface;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer;
use crate::org::allbinary::game::layer::GDCustomGameLayer::GDCustomGameLayer;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::logic::communication::log::ForcedLogUtil::ForcedLogUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellPosition::GeographicMapCellPosition;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCellType::GeographicMapCellType;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface::GeographicMapCompositeInterface;
use crate::org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::SimpleGeographicMapCellPositionFactory;
use crate::java::lang::Exception::*;
use crate::java::lang::RuntimeException::*;
use super::GDConditionWithGroupActions::GDConditionWithGroupActions;
use super::CollidableDestroyableDamageableLayer::CollidableDestroyableDamageableLayer;
use super::TempGameLayerUtil::TempGameLayerUtil;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDCustomCollidableBehavior {
    pub base: CollidableBaseBehavior,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub conditionWIthGroupActions: Option&lt;Rc&lt;RefCell&lt;GDConditionWithGroupActions&gt;&gt;&gt;,
}


impl GDCustomCollidableBehavior {
    

    pub fn new_struct(mut collidableBehavior: Option&lt;Rc&lt;RefCell&lt;GDConditionWithGroupActions&gt;&gt;&gt;, mut collidable: bool) -&gt; Self {
        let mut this = Self {
            base: CollidableBaseBehavior::new_struct1(collidable.clone()),
            stringUtil: None,
            conditionWIthGroupActions: None,
        };
        this.stringUtil = StringUtil::getInstance();
        // super(...) is in the struct literal above
        this.conditionWIthGroupActions = collidableBehavior.clone();
        this
    }

    pub fn new(mut collidableBehavior: Option&lt;Rc&lt;RefCell&lt;GDConditionWithGroupActions&gt;&gt;&gt;, mut collidable: bool) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(collidableBehavior, collidable))))
    }
    

    pub fn isCollision(&amp;mut self, mut ownerLayer: Option&lt;Rc&lt;RefCell&lt;CollidableCompositeLayer&gt;&gt;&gt;, mut collisionLayer: Option&lt;Rc&lt;RefCell&lt;CollidableCompositeLayer&gt;&gt;&gt;) -&gt; bool {
        let mut collisionMaskCustomGameLayer: Option&lt;Rc&lt;RefCell&lt;GDCustomGameLayer&gt;&gt;&gt; = ((collisionLayer).clone());
        return { let java_arguments = (ownerLayer.clone(), collisionLayer.clone(),); self.base.isCollision(java_arguments.0, java_arguments.1) };
    }
    

    pub fn isCollision2(&amp;mut self, mut ownerLayer: Option&lt;Rc&lt;RefCell&lt;CollidableCompositeLayer&gt;&gt;&gt;, mut collisionLayer: Option&lt;Rc&lt;RefCell&lt;CollidableCompositeLayer&gt;&gt;&gt;) -&gt; bool {
        if jcall!(({ let java_field = jcall!(({ let java_field = jcall!(((jcall!(collisionLayer).getCollidableInferface()).clone())).conditionWIthGroupActions.clone(); java_field })).groupWithActionsList.clone(); java_field })).size() &gt; 0 {
            if !match (&amp;jcall!(ownerLayer).getGroupInterface()[(0) as usize], &amp;jcall!(collisionLayer).getGroupInterface()[(0) as usize]) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                return { let java_arguments = (ownerLayer.clone(), collisionLayer.clone(),); self.base.isCollision(java_arguments.0, java_arguments.1) };
            }
        } else {
        }
        return false;
    }
    

    // throws Exception
    pub fn collide(&amp;mut self, mut ownerLayer: Option&lt;Rc&lt;RefCell&lt;CollidableCompositeLayer&gt;&gt;&gt;, mut collisionLayer: Option&lt;Rc&lt;RefCell&lt;CollidableCompositeLayer&gt;&gt;&gt;) {
        if jcall!(((collisionLayer).clone() /* as CollidableDestroyableDamageableLayer */)).isDestroyed() {
            return;
        }
        if jcall!(((ownerLayer).clone() /* as CollidableDestroyableDamageableLayer */)).isDestroyed() {
            return;
        }
        if jcall!(({ let java_field = jcall!(self.conditionWIthGroupActions).groupWithActionsList.clone(); java_field })).size() &gt; 0 {
            let mut groupInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;&gt; = jcall!(collisionLayer).getGroupInterface();
            let mut size: i32 = (groupInterfaceArray.len() as i32).clone();
            let mut indexOfGroup: i32 = 0;
            let mut node: Option&lt;Rc&lt;RefCell&lt;GDNode&gt;&gt;&gt; = None;
            for index in (0..size) {
                indexOfGroup = { let java_value = (jcall!(({ let java_field = jcall!(self.conditionWIthGroupActions).groupWithActionsList.clone(); java_field })).indexOf(groupInterfaceArray[(index) as usize].clone())).clone(); java_value };
                if indexOfGroup &gt;= 0 {
                    node = { let java_value = (((jcall!(({ let java_field = jcall!(self.conditionWIthGroupActions).actionForGroupsList.clone(); java_field })).get(indexOfGroup.clone())).clone() /* as GDNode */)).clone(); java_value };
                    if true {
                        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
                    }
                    let mut tempGameLayerUtil: Option&lt;Rc&lt;RefCell&lt;TempGameLayerUtil&gt;&gt;&gt; = TempGameLayerUtil::getInstance();
                    jcall!(tempGameLayerUtil).clear();
                    jcall!(tempGameLayerUtil).gameLayerArray[(0) as usize] = ownerLayer.clone();
                    jcall!(tempGameLayerUtil).gameLayerArray[(1) as usize] = collisionLayer.clone();
                    jcall!(tempGameLayerUtil).clear2();
                }
            }
        } else {
        }
    }
    

    pub fn isCollisionInterface(&amp;mut self, mut ownerLayer: Option&lt;Rc&lt;RefCell&lt;CollidableCompositeLayer&gt;&gt;&gt;, mut collidableInterfaceCompositeInterface: Option&lt;Rc&lt;RefCell&lt;dyn CollidableInterfaceCompositeInterface&gt;&gt;&gt;) -&gt; bool {
        ForcedLogUtil::log(String::from("No Longer Used"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())));
        return false;
    }
    

    // throws Exception
    pub fn collideInterface(&amp;mut self, mut ownerLayer: Option&lt;Rc&lt;RefCell&lt;CollidableCompositeLayer&gt;&gt;&gt;, mut collidableInterfaceCompositeInterface: Option&lt;Rc&lt;RefCell&lt;dyn CollidableInterfaceCompositeInterface&gt;&gt;&gt;) {
        ForcedLogUtil::log(String::from("No Longer Used"), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())));
    }
    

    pub fn toString(&amp;mut self, mut ownerLayer: Option&lt;Rc&lt;RefCell&lt;CollidableCompositeLayer&gt;&gt;&gt;, mut collisionLayer: Option&lt;Rc&lt;RefCell&lt;CollidableCompositeLayer&gt;&gt;&gt;, mut stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt;) -&gt; String {
        let mut size: i32 = (jcall!(ownerLayer).getGroupInterface().len() as i32).clone();
        for index in (0..size) {
            jcall!(stringBuilder).append({ let java_receiver = self.stringUtil.clone(); let java_arguments = (jcall!(ownerLayer).getGroupInterface()[(index) as usize].clone(),); let java_result = jcall!(java_receiver).toString(java_arguments.0); java_result });
        }
        jcall!(stringBuilder).append(String::from(" != "));
        size = { let java_value = ((jcall!(collisionLayer).getGroupInterface().len() as i32)).clone(); java_value }.clone();
        for index in (0..size) {
            jcall!(stringBuilder).append({ let java_receiver = self.stringUtil.clone(); let java_arguments = (jcall!(collisionLayer).getGroupInterface()[(index) as usize].clone(),); let java_result = jcall!(java_receiver).toString(java_arguments.0); java_result });
        }
        return jcall!(stringBuilder).toString();
    }
}
impl std::ops::Deref for GDCustomCollidableBehavior {
    type Target = CollidableBaseBehavior;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDCustomCollidableBehavior {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
