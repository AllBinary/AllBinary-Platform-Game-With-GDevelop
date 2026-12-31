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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17765" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18101" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="node18161" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="node18179" select="number(substring(generate-id($actions[38]),2)) - 65536"/>
<xsl:variable name="node18275" select="number(substring(generate-id($actions[43]),2)) - 65536"/>
<xsl:variable name="node18293" select="number(substring(generate-id($actions[44]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18745" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node18830" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="node19447" select="number(substring(generate-id($actions[77]),2)) - 65536"/>
<xsl:variable name="node19507" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="node19531" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19603" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="node19710" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node19780" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="node19865" select="number(substring(generate-id($actions[86]),2)) - 65536"/>
<xsl:variable name="node20113" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node20403" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="node20577" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="node20683" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="node20869" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="node20955" select="number(substring(generate-id($actions[121]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//game
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Font::Font;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::json::me::JSONTokener::JSONTokener;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layer::SWTUtil::SWTUtil;
use crate::org::allbinary::animation::text::CustomTextAnimation::CustomTextAnimation;
use crate::org::allbinary::game::identification::Group::Group;
use crate::org::allbinary::game::identification::GroupFactory::GroupFactory;
use crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor;
use crate::org::allbinary::game::input::InputFactory::InputFactory;
use crate::org::allbinary::game::layer::GDGameLayerStrings::GDGameLayerStrings;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layer::behavior::DestroyOutsideBehavior::DestroyOutsideBehavior;
use crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehavior;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::game::score::HighScoresHelper2::HighScoresHelper2;
use crate::org::allbinary::game::score::HighScoresHelperBase::HighScoresHelperBase;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::SmallBasicColorCacheFactory::SmallBasicColorCacheFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener::BaseMotionGestureEventListener;
use crate::org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener::GDMotionGestureEventListener;
use crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer;
use crate::org::allbinary::layer::event::LayerManagerEvent::LayerManagerEvent;
use crate::org::allbinary::layer::event::LayerManagerEventHandler::LayerManagerEventHandler;
use crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::java::lang::Exception::*;
use super::GDGlobals::GDGlobals;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//GameGlobals name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
pub struct GDGameGlobals {
    pub base: GDGlobals,
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub smallBasicColorCacheFactory: Option&lt;Rc&lt;RefCell&lt;SmallBasicColorCacheFactory&gt;&gt;&gt;,
    pub gameLayerStrings: Option&lt;Rc&lt;RefCell&lt;GDGameLayerStrings&gt;&gt;&gt;,
    pub highScoresHelper: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::score::HighScoresHelperBase::HighScoresHelperBaseDyn&gt;&gt;&gt;,
    pub NODE_106: i32,
    pub NODE_7074: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>: i32,
    pub PARAM_NODE_17138: i32,
    pub PARAM_NODE_17140: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>: i32,
    pub PARAM_NODE_17152: i32,
    pub PARAM_NODE_17154: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>: i32,
    pub PARAM_NODE_17166: i32,
    pub PARAM_NODE_17169: i32,
    pub PARAM_NODE_17172: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>: i32,
    pub PARAM_NODE_17184: i32,
    pub PARAM_NODE_17187: i32,
    pub PARAM_NODE_17190: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>: i32,
    pub PARAM_NODE_17202: i32,
    pub PARAM_NODE_17205: i32,
    pub PARAM_NODE_17208: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>: i32,
    pub PARAM_NODE_17220: i32,
    pub PARAM_NODE_17223: i32,
    pub PARAM_NODE_17226: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>: i32,
    pub PARAM_NODE_17238: i32,
    pub PARAM_NODE_17241: i32,
    pub PARAM_NODE_17244: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>: i32,
    pub PARAM_NODE_17256: i32,
    pub PARAM_NODE_17259: i32,
    pub PARAM_NODE_17262: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>: i32,
    pub PARAM_NODE_17274: i32,
    pub PARAM_NODE_17277: i32,
    pub PARAM_NODE_17280: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>: i32,
    pub PARAM_NODE_17292: i32,
    pub PARAM_NODE_17295: i32,
    pub PARAM_NODE_17298: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>: i32,
    pub PARAM_NODE_17310: i32,
    pub PARAM_NODE_17313: i32,
    pub PARAM_NODE_17316: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>: i32,
    pub PARAM_NODE_17328: i32,
    pub PARAM_NODE_17331: i32,
    pub PARAM_NODE_17334: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>: i32,
    pub PARAM_NODE_17346: i32,
    pub PARAM_NODE_17349: i32,
    pub PARAM_NODE_17352: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>: i32,
    pub PARAM_NODE_17429: i32,
    pub PARAM_NODE_17432: i32,
    pub PARAM_NODE_17435: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>: i32,
    pub PARAM_NODE_17447: i32,
    pub PARAM_NODE_17450: i32,
    pub PARAM_NODE_17453: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>: i32,
    pub PARAM_NODE_17474: i32,
    pub PARAM_NODE_17477: i32,
    pub PARAM_NODE_17480: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>: i32,
    pub PARAM_NODE_17492: i32,
    pub PARAM_NODE_17495: i32,
    pub PARAM_NODE_17498: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>: i32,
    pub PARAM_NODE_17519: i32,
    pub PARAM_NODE_17522: i32,
    pub PARAM_NODE_17525: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>: i32,
    pub PARAM_NODE_17537: i32,
    pub PARAM_NODE_17540: i32,
    pub PARAM_NODE_17543: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>: i32,
    pub PARAM_NODE_17564: i32,
    pub PARAM_NODE_17567: i32,
    pub PARAM_NODE_17570: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>: i32,
    pub PARAM_NODE_17582: i32,
    pub PARAM_NODE_17585: i32,
    pub PARAM_NODE_17588: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>: i32,
    pub NODE_17634: i32,
    pub PARAM_NODE_17642: i32,
    pub PARAM_NODE_17644: i32,
    pub PARAM_NODE_17647: i32,
    pub PARAM_NODE_17650: i32,
    pub PARAM_NODE_17653: i32,
    pub NODE_17658: i32,
    pub NODE_17688: i32,
    pub NODE_17699: i32,
    pub PARAM_NODE_17707: i32,
    pub PARAM_NODE_17709: i32,
    pub PARAM_NODE_17712: i32,
    pub PARAM_NODE_17715: i32,
    pub PARAM_NODE_17718: i32,
    pub NODE_17722: i32,
    pub NODE_17727: i32,
    pub PARAM_NODE_17735: i32,
    pub PARAM_NODE_17738: i32,
    pub PARAM_NODE_17741: i32,
    pub PARAM_NODE_17744: i32,
    pub NODE_17748: i32,
    pub PARAM_NODE_17756: i32,
    pub PARAM_NODE_17759: i32,
    pub PARAM_NODE_17762: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text>: i32,
    pub NODE_17773: i32,
    pub NODE_17778: i32,
    pub PARAM_NODE_17786: i32,
    pub PARAM_NODE_17789: i32,
    pub PARAM_NODE_17792: i32,
    pub NODE_17801: i32,
    pub NODE_17831: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>: i32,
    pub PARAM_NODE_17844: i32,
    pub PARAM_NODE_17846: i32,
    pub PARAM_NODE_17849: i32,
    pub PARAM_NODE_17852: i32,
    pub PARAM_NODE_17855: i32,
    pub NODE_17859: i32,
    pub NODE_17864: i32,
    pub PARAM_NODE_17872: i32,
    pub PARAM_NODE_17875: i32,
    pub PARAM_NODE_17878: i32,
    pub PARAM_NODE_17881: i32,
    pub NODE_17885: i32,
    pub PARAM_NODE_17893: i32,
    pub PARAM_NODE_17896: i32,
    pub PARAM_NODE_17899: i32,
    pub PARAM_NODE_17902: i32,
    pub NODE_17910: i32,
    pub NODE_17915: i32,
    pub PARAM_NODE_17923: i32,
    pub PARAM_NODE_17926: i32,
    pub PARAM_NODE_17929: i32,
    pub NODE_17933: i32,
    pub PARAM_NODE_17941: i32,
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    pub PARAM_NODE_17944: i32,
    pub PARAM_NODE_17947: i32,
    pub NODE_17956: i32,
    pub NODE_17961: i32,
    pub NODE_17979: i32,
    pub NODE_17981: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>: i32,
    pub PARAM_NODE_18013: i32,
    pub PARAM_NODE_18015: i32,
    pub PARAM_NODE_18018: i32,
    pub PARAM_NODE_18021: i32,
    pub PARAM_NODE_18024: i32,
    pub NODE_18027: i32,
    pub PARAM_NODE_18035: i32,
    pub PARAM_NODE_18038: i32,
    pub PARAM_NODE_18041: i32,
    pub NODE_18045: i32,
    pub PARAM_NODE_18053: i32,
    pub PARAM_NODE_18055: i32,
    pub PARAM_NODE_18058: i32,
    pub PARAM_NODE_18061: i32,
    pub PARAM_NODE_18064: i32,
    pub NODE_18067: i32,
    pub PARAM_NODE_18075: i32,
    pub PARAM_NODE_18078: i32,
    pub PARAM_NODE_18081: i32,
    pub NODE_18085: i32,
    pub PARAM_NODE_18093: i32,
    pub PARAM_NODE_18095: i32,
    pub PARAM_NODE_18098: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text>: i32,
    pub PARAM_NODE_18104: i32,
    pub NODE_18107: i32,
    pub PARAM_NODE_18115: i32,
    pub PARAM_NODE_18118: i32,
    pub PARAM_NODE_18121: i32,
    pub NODE_18127: i32,
    pub NODE_18132: i32,
    pub PARAM_NODE_18140: i32,
    pub PARAM_NODE_18143: i32,
    pub PARAM_NODE_18146: i32,
    pub NODE_18150: i32,
    pub PARAM_NODE_18158: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text>: i32,
    pub PARAM_NODE_18164: i32,
    pub NODE_18168: i32,
    pub PARAM_NODE_18176: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text>: i32,
    pub PARAM_NODE_18182: i32,
    pub NODE_18188: i32,
    pub NODE_18211: i32,
    pub NODE_18241: i32,
    pub NODE_18246: i32,
    pub NODE_18264: i32,
    pub PARAM_NODE_18272: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text>: i32,
    pub PARAM_NODE_18278: i32,
    pub NODE_18282: i32,
    pub PARAM_NODE_18290: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text>: i32,
    pub PARAM_NODE_18296: i32,
    pub NODE_18301: i32,
    pub NODE_18306: i32,
    pub NODE_18324: i32,
    pub PARAM_NODE_18332: i32,
    pub PARAM_NODE_18334: i32,
    pub NODE_18338: i32,
    pub PARAM_NODE_18346: i32,
    pub NODE_18350: i32,
    pub PARAM_NODE_18358: i32,
    pub NODE_18362: i32,
    pub PARAM_NODE_18370: i32,
    pub NODE_18375: i32,
    pub NODE_18380: i32,
    pub NODE_18397: i32,
    pub NODE_18402: i32,
    pub PARAM_NODE_18410: i32,
    pub PARAM_NODE_18413: i32,
    pub PARAM_NODE_18416: i32,
    pub NODE_18420: i32,
    pub PARAM_NODE_18428: i32,
    pub PARAM_NODE_18431: i32,
    pub PARAM_NODE_18434: i32,
    pub NODE_18438: i32,
    pub PARAM_NODE_18446: i32,
    pub PARAM_NODE_18449: i32,
    pub PARAM_NODE_18452: i32,
    pub NODE_18456: i32,
    pub NODE_18461: i32,
    pub NODE_18463: i32,
    pub NODE_18481: i32,
    pub NODE_18506: i32,
    pub PARAM_NODE_18514: i32,
    pub PARAM_NODE_18516: i32,
    pub PARAM_NODE_18519: i32,
    pub PARAM_NODE_18522: i32,
    pub PARAM_NODE_18525: i32,
    pub NODE_18528: i32,
    pub PARAM_NODE_18536: i32,
    pub PARAM_NODE_18539: i32,
    pub PARAM_NODE_18542: i32,
    pub NODE_18551: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>: i32,
    pub PARAM_NODE_18564: i32,
    pub PARAM_NODE_18567: i32,
    pub PARAM_NODE_18570: i32,
    pub NODE_18574: i32,
    pub PARAM_NODE_18582: i32,
    pub PARAM_NODE_18585: i32,
    pub PARAM_NODE_18588: i32,
    pub NODE_18592: i32,
    pub PARAM_NODE_18600: i32,
    pub PARAM_NODE_18603: i32,
    pub PARAM_NODE_18606: i32,
    pub NODE_18610: i32,
    pub NODE_18615: i32,
    pub NODE_18617: i32,
    pub NODE_18635: i32,
    pub NODE_18660: i32,
    pub PARAM_NODE_18668: i32,
    pub PARAM_NODE_18670: i32,
    pub PARAM_NODE_18673: i32,
    pub PARAM_NODE_18676: i32,
    pub PARAM_NODE_18679: i32,
    pub NODE_18682: i32,
    pub PARAM_NODE_18690: i32,
    pub PARAM_NODE_18693: i32,
    pub PARAM_NODE_18696: i32,
    pub NODE_18701: i32,
    pub NODE_18711: i32,
    pub NODE_18716: i32,
    pub PARAM_NODE_18724: i32,
    pub PARAM_NODE_18727: i32,
    pub PARAM_NODE_18730: i32,
    pub NODE_18734: i32,
    pub PARAM_NODE_18742: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text>: i32,
    pub PARAM_NODE_18748: i32,
    pub NODE_18752: i32,
    pub PARAM_NODE_18760: i32,
    pub PARAM_NODE_18763: i32,
    pub PARAM_NODE_18766: i32,
    pub NODE_18770: i32,
    pub NODE_18775: i32,
    pub NODE_18777: i32,
    pub NODE_18795: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>: i32,
    pub PARAM_NODE_18828: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text>: i32,
    pub PARAM_NODE_18833: i32,
    pub PARAM_NODE_18836: i32,
    pub PARAM_NODE_18839: i32,
    pub NODE_18842: i32,
    pub PARAM_NODE_18850: i32,
    pub PARAM_NODE_18853: i32,
    pub PARAM_NODE_18856: i32,
    pub NODE_18860: i32,
    pub PARAM_NODE_18868: i32,
    pub PARAM_NODE_18870: i32,
    pub PARAM_NODE_18873: i32,
    pub PARAM_NODE_18876: i32,
    pub PARAM_NODE_18879: i32,
    pub PARAM_NODE_18882: i32,
    pub NODE_18890: i32,
    pub NODE_18895: i32,
    pub PARAM_NODE_18903: i32,
    pub PARAM_NODE_18905: i32,
    pub NODE_18909: i32,
    pub PARAM_NODE_18917: i32,
    pub PARAM_NODE_18919: i32,
    pub PARAM_NODE_18922: i32,
    pub PARAM_NODE_18925: i32,
    pub PARAM_NODE_18928: i32,
    pub PARAM_NODE_18931: i32,
    pub NODE_18935: i32,
    pub NODE_18965: i32,
    pub NODE_18970: i32,
    pub NODE_18975: i32,
    pub NODE_18993: i32,
    pub PARAM_NODE_19001: i32,
    pub PARAM_NODE_19004: i32,
    pub PARAM_NODE_19007: i32,
    pub NODE_19011: i32,
    pub PARAM_NODE_19019: i32,
    pub PARAM_NODE_19022: i32,
    pub PARAM_NODE_19025: i32,
    pub NODE_19029: i32,
    pub NODE_19034: i32,
    pub NODE_19052: i32,
    pub PARAM_NODE_19060: i32,
    pub PARAM_NODE_19063: i32,
    pub PARAM_NODE_19066: i32,
    pub NODE_19072: i32,
    pub NODE_19077: i32,
    pub NODE_19095: i32,
    pub PARAM_NODE_19103: i32,
    pub PARAM_NODE_19106: i32,
    pub PARAM_NODE_19109: i32,
    pub NODE_19113: i32,
    pub PARAM_NODE_19121: i32,
    pub PARAM_NODE_19124: i32,
    pub PARAM_NODE_19127: i32,
    pub NODE_19136: i32,
    pub NODE_19166: i32,
    pub NODE_19171: i32,
    pub NODE_19190: i32,
    pub PARAM_NODE_19198: i32,
    pub PARAM_NODE_19201: i32,
    pub NODE_19206: i32,
    pub NODE_19236: i32,
    pub NODE_19241: i32,
    pub NODE_19259: i32,
    pub PARAM_NODE_19267: i32,
    pub PARAM_NODE_19270: i32,
    pub PARAM_NODE_19273: i32,
    pub NODE_19277: i32,
    pub PARAM_NODE_19285: i32,
    pub PARAM_NODE_19288: i32,
    pub PARAM_NODE_19291: i32,
    pub NODE_19296: i32,
    pub NODE_19301: i32,
    pub NODE_19319: i32,
    pub PARAM_NODE_19327: i32,
    pub PARAM_NODE_19330: i32,
    pub PARAM_NODE_19333: i32,
    pub NODE_19337: i32,
    pub PARAM_NODE_19345: i32,
    pub PARAM_NODE_19348: i32,
    pub PARAM_NODE_19351: i32,
    pub NODE_19356: i32,
    pub NODE_19361: i32,
    pub NODE_19379: i32,
    pub PARAM_NODE_19387: i32,
    pub PARAM_NODE_19390: i32,
    pub PARAM_NODE_19393: i32,
    pub NODE_19397: i32,
    pub PARAM_NODE_19405: i32,
    pub PARAM_NODE_19408: i32,
    pub PARAM_NODE_19411: i32,
    pub NODE_19416: i32,
    pub NODE_19421: i32,
    pub NODE_19439: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text>: i32,
    pub PARAM_NODE_19450: i32,
    pub PARAM_NODE_19453: i32,
    pub NODE_19457: i32,
    pub PARAM_NODE_19465: i32,
    pub PARAM_NODE_19468: i32,
    pub PARAM_NODE_19471: i32,
    pub NODE_19476: i32,
    pub NODE_19481: i32,
    pub NODE_19499: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text>: i32,
    pub PARAM_NODE_19510: i32,
    pub PARAM_NODE_19513: i32,
    pub NODE_19517: i32,
    pub PARAM_NODE_19525: i32,
    pub PARAM_NODE_19528: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text>: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>: i32,
    pub NODE_19559: i32,
    pub NODE_19564: i32,
    pub NODE_19578: i32,
    pub PARAM_NODE_19586: i32,
    pub PARAM_NODE_19588: i32,
    pub NODE_19592: i32,
    pub PARAM_NODE_19600: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text>: i32,
    pub NODE_19606: i32,
    pub PARAM_NODE_19614: i32,
    pub PARAM_NODE_19617: i32,
    pub NODE_19620: i32,
    pub PARAM_NODE_19628: i32,
    pub PARAM_NODE_19631: i32,
    pub NODE_19634: i32,
    pub PARAM_NODE_19642: i32,
    pub PARAM_NODE_19645: i32,
    pub PARAM_NODE_19648: i32,
    pub NODE_19652: i32,
    pub NODE_19657: i32,
    pub NODE_19676: i32,
    pub NODE_19681: i32,
    pub NODE_19699: i32,
    pub PARAM_NODE_19707: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text>: i32,
    pub PARAM_NODE_19713: i32,
    pub NODE_19719: i32,
    pub NODE_19724: i32,
    pub NODE_19743: i32,
    pub NODE_19748: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>: i32,
    pub PARAM_NODE_19774: i32,
    pub PARAM_NODE_19777: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text>: i32,
    pub NODE_19786: i32,
    pub NODE_19791: i32,
    pub NODE_19810: i32,
    pub NODE_19815: i32,
    pub NODE_19833: i32,
    pub PARAM_NODE_19841: i32,
    pub PARAM_NODE_19843: i32,
    pub PARAM_NODE_19846: i32,
    pub PARAM_NODE_19849: i32,
    pub PARAM_NODE_19852: i32,
    pub NODE_19855: i32,
    pub PARAM_NODE_19863: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text>: i32,
    pub PARAM_NODE_19868: i32,
    pub PARAM_NODE_19871: i32,
    pub PARAM_NODE_19874: i32,
    pub PARAM_NODE_19877: i32,
    pub NODE_19883: i32,
    pub NODE_19906: i32,
    pub NODE_19911: i32,
    pub NODE_19925: i32,
    pub NODE_19930: i32,
    pub NODE_19948: i32,
    pub PARAM_NODE_19956: i32,
    pub PARAM_NODE_19959: i32,
    pub PARAM_NODE_19962: i32,
    pub NODE_19968: i32,
    pub NODE_19973: i32,
    pub NODE_19987: i32,
    pub NODE_19992: i32,
    pub NODE_20010: i32,
    pub PARAM_NODE_20018: i32,
    pub PARAM_NODE_20021: i32,
    pub PARAM_NODE_20024: i32,
    pub NODE_20030: i32,
    pub NODE_20035: i32,
    pub NODE_20049: i32,
    pub NODE_20054: i32,
    pub NODE_20072: i32,
    pub PARAM_NODE_20080: i32,
    pub PARAM_NODE_20082: i32,
    pub PARAM_NODE_20085: i32,
    pub PARAM_NODE_20088: i32,
    pub PARAM_NODE_20091: i32,
    pub NODE_20094: i32,
    pub PARAM_NODE_20102: i32,
    pub PARAM_NODE_20104: i32,
    pub PARAM_NODE_20107: i32,
    pub PARAM_NODE_20110: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text>: i32,
    pub PARAM_NODE_20116: i32,
    pub NODE_20121: i32,
    pub NODE_20144: i32,
    pub NODE_20149: i32,
    pub NODE_20168: i32,
    pub PARAM_NODE_20176: i32,
    pub PARAM_NODE_20179: i32,
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    pub NODE_20182: i32,
    pub PARAM_NODE_20190: i32,
    pub PARAM_NODE_20193: i32,
    pub NODE_20196: i32,
    pub PARAM_NODE_20204: i32,
    pub PARAM_NODE_20207: i32,
    pub PARAM_NODE_20210: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>: i32,
    pub PARAM_NODE_20222: i32,
    pub PARAM_NODE_20225: i32,
    pub PARAM_NODE_20228: i32,
    pub NODE_20232: i32,
    pub PARAM_NODE_20240: i32,
    pub PARAM_NODE_20242: i32,
    pub PARAM_NODE_20245: i32,
    pub PARAM_NODE_20248: i32,
    pub PARAM_NODE_20251: i32,
    pub PARAM_NODE_20254: i32,
    pub NODE_20258: i32,
    pub NODE_20263: i32,
    pub NODE_20282: i32,
    pub PARAM_NODE_20290: i32,
    pub PARAM_NODE_20293: i32,
    pub NODE_20296: i32,
    pub PARAM_NODE_20304: i32,
    pub PARAM_NODE_20307: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>: i32,
    pub PARAM_NODE_20318: i32,
    pub PARAM_NODE_20321: i32,
    pub PARAM_NODE_20324: i32,
    pub NODE_20328: i32,
    pub PARAM_NODE_20336: i32,
    pub PARAM_NODE_20338: i32,
    pub PARAM_NODE_20341: i32,
    pub PARAM_NODE_20344: i32,
    pub PARAM_NODE_20347: i32,
    pub PARAM_NODE_20350: i32,
    pub NODE_20354: i32,
    pub NODE_20359: i32,
    pub NODE_20378: i32,
    pub PARAM_NODE_20386: i32,
    pub PARAM_NODE_20389: i32,
    pub NODE_20392: i32,
    pub PARAM_NODE_20400: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text>: i32,
    pub NODE_20406: i32,
    pub PARAM_NODE_20414: i32,
    pub PARAM_NODE_20416: i32,
    pub PARAM_NODE_20419: i32,
    pub PARAM_NODE_20422: i32,
    pub PARAM_NODE_20425: i32,
    pub PARAM_NODE_20428: i32,
    pub NODE_20432: i32,
    pub NODE_20437: i32,
    pub PARAM_NODE_20445: i32,
    pub PARAM_NODE_20448: i32,
    pub PARAM_NODE_20451: i32,
    pub NODE_20455: i32,
    pub NODE_20460: i32,
    pub NODE_20478: i32,
    pub PARAM_NODE_20486: i32,
    pub PARAM_NODE_20489: i32,
    pub NODE_20497: i32,
    pub NODE_20520: i32,
    pub NODE_20525: i32,
    pub PARAM_NODE_20533: i32,
    pub PARAM_NODE_20536: i32,
    pub PARAM_NODE_20539: i32,
    pub NODE_20543: i32,
    pub NODE_20548: i32,
    pub NODE_20566: i32,
    pub PARAM_NODE_20574: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text>: i32,
    pub NODE_20580: i32,
    pub PARAM_NODE_20588: i32,
    pub PARAM_NODE_20591: i32,
    pub PARAM_NODE_20594: i32,
    pub NODE_20603: i32,
    pub NODE_20608: i32,
    pub NODE_20627: i32,
    pub PARAM_NODE_20635: i32,
    pub PARAM_NODE_20638: i32,
    pub NODE_20641: i32,
    pub PARAM_NODE_20649: i32,
    pub PARAM_NODE_20652: i32,
    pub NODE_20655: i32,
    pub PARAM_NODE_20663: i32,
    pub PARAM_NODE_20666: i32,
    pub PARAM_NODE_20669: i32,
    pub NODE_20673: i32,
    pub PARAM_NODE_20681: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text>: i32,
    pub PARAM_NODE_20686: i32,
    pub PARAM_NODE_20689: i32,
    pub PARAM_NODE_20692: i32,
    pub PARAM_NODE_20695: i32,
    pub NODE_20699: i32,
    pub NODE_20722: i32,
    pub NODE_20727: i32,
    pub NODE_20744: i32,
    pub NODE_20749: i32,
    pub NODE_20767: i32,
    pub PARAM_NODE_20775: i32,
    pub PARAM_NODE_20777: i32,
    pub PARAM_NODE_20780: i32,
    pub PARAM_NODE_20783: i32,
    pub PARAM_NODE_20786: i32,
    pub NODE_20789: i32,
    pub PARAM_NODE_20797: i32,
    pub PARAM_NODE_20799: i32,
    pub NODE_20805: i32,
    pub NODE_20810: i32,
    pub PARAM_NODE_20818: i32,
    pub PARAM_NODE_20821: i32,
    pub PARAM_NODE_20824: i32,
    pub NODE_20828: i32,
    pub NODE_20833: i32,
    pub NODE_20847: i32,
    pub PARAM_NODE_20855: i32,
    pub PARAM_NODE_20857: i32,
    pub PARAM_NODE_20860: i32,
    pub PARAM_NODE_20863: i32,
    pub PARAM_NODE_20866: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text>: i32,
    pub NODE_20877: i32,
    pub NODE_20882: i32,
    pub NODE_20901: i32,
    pub PARAM_NODE_20909: i32,
    pub PARAM_NODE_20912: i32,
    pub NODE_20915: i32,
    pub PARAM_NODE_20923: i32,
    pub PARAM_NODE_20926: i32,
    pub NODE_20929: i32,
    pub PARAM_NODE_20937: i32,
    pub PARAM_NODE_20940: i32,
    pub PARAM_NODE_20943: i32,
    pub NODE_20947: i32,
    pub PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text>: i32,
    pub PARAM_NODE_20958: i32,
    pub PARAM_NODE_20961: i32,
    pub NODE_20965: i32,
    pub PARAM_NODE_20973: i32,
    pub PARAM_NODE_20975: i32,
    pub PARAM_NODE_20978: i32,
    pub PARAM_NODE_20981: i32,
    pub PARAM_NODE_20984: i32,
    pub PARAM_NODE_20987: i32,
    pub NODE_20991: i32,
    pub NODE_21014: i32,
    pub NODE_21019: i32,
    pub NODE_21037: i32,
    pub PARAM_NODE_21045: i32,
    pub PARAM_NODE_21047: i32,
    pub PARAM_NODE_21050: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>: i32,
    pub PARAM_NODE_21061: i32,
    pub PARAM_NODE_21064: i32,
    pub PARAM_NODE_21067: i32,
    pub NODE_21072: i32,
    pub NODE_21095: i32,
    pub NODE_21100: i32,
    pub PARAM_NODE_21108: i32,
    pub PARAM_NODE_21111: i32,
    pub PARAM_NODE_21114: i32,
    pub NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>: i32,
    pub NODE_21142: i32,
    pub NODE_21172: i32,
    pub NODE_21177: i32,
    pub NODE_21179: i32,
    pub NODE_21198: i32,
    pub NODE_21224: i32,
    pub PARAM_NODE_21232: i32,
    pub PARAM_NODE_21234: i32,
    pub PARAM_NODE_21237: i32,
    pub NODE_21241: i32,
    pub NODE_21267: i32,
    pub NODE_21272: i32,
    pub PARAM_NODE_21280: i32,
    pub PARAM_NODE_21283: i32,
    pub PARAM_NODE_21286: i32,
    pub NODE_21290: i32,
    pub PARAM_NODE_21298: i32,
    pub PARAM_NODE_21301: i32,
    pub PARAM_NODE_21304: i32,
    pub NODE_22250: i32,
    pub NODE_22255: i32,
    pub NODE_22266: i32,
    pub PARAM_NODE_22274: i32,
    pub PARAM_NODE_22277: i32,
    pub PARAM_NODE_22280: i32,
    pub NODE_22284: i32,
    pub PARAM_NODE_22292: i32,
    pub PARAM_NODE_22295: i32,
    pub PARAM_NODE_22298: i32,
    pub NODE_22302: i32,
    pub PARAM_NODE_22310: i32,
    pub PARAM_NODE_22313: i32,
    pub PARAM_NODE_22316: i32,
    pub NODE_22320: i32,
    pub PARAM_NODE_22328: i32,
    pub PARAM_NODE_22331: i32,
    pub PARAM_NODE_22334: i32,
    pub NODE_22338: i32,
    pub PARAM_NODE_22346: i32,
    pub PARAM_NODE_22349: i32,
    pub PARAM_NODE_22352: i32,
    pub NODE_22357: i32,
    pub NODE_22387: i32,
    pub NODE_22392: i32,
    pub NODE_22406: i32,
    pub PARAM_NODE_22414: i32,
    pub PARAM_NODE_22416: i32,
    pub PARAM_NODE_22419: i32,
    pub NODE_22424: i32,
    pub NODE_22429: i32,
    pub NODE_22440: i32,
    pub PARAM_NODE_22448: i32,
    pub PARAM_NODE_22450: i32,
    pub PARAM_NODE_22453: i32,
    pub MAX_NODES: i32,
    pub nodeArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt;&gt;,
    pub channelSoundArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;,
    pub SPRITE: String,
    pub TEXTOBJECT__TEXT: String,
    pub eventListenerInterfaceLastPoint: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener::GDMotionGestureEventListenerDyn&gt;&gt;&gt;,
    pub scoreLong: i64,
    pub difficultyNominator: i32,
    pub defaultDenominator: i32,
    pub controlsTimeoutTime: i64,
    pub player_hold_num0_key: String,
    pub player_turnright_key: String,
    pub player_turnleft_key: String,
    pub tempGameLayerArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn&gt;&gt;&gt;&gt;,
    pub creationIndex: Vec&lt;i32&gt;,
    pub layerManagerEventListener: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;&gt;&gt;,
}

pub static GDGameGlobals_instance: crate::JavaStatic&lt;Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;&gt; = crate::JavaStatic::new(|| GDGameGlobals::new());

impl GDGameGlobals {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt; {
        return GDGameGlobals_instance.with(Clone::clone).clone();
    }
    

    pub fn new_struct() -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self) {
        let this: &amp;mut Self = self;
    this.base = GDGlobals::new_struct();
        this.logUtil = LogUtil::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory::getInstance();
        this.gameLayerStrings = GDGameLayerStrings::getInstance();
        this.highScoresHelper = HighScoresHelper2::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::score::HighScoresHelperBase::HighScoresHelperBaseDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::score::HighScoresHelperBase::HighScoresHelperBaseDyn&gt;&gt;);
        this.NODE_106 = 0;
        this.NODE_7074 = 1;
        this.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = 2;
        this.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = 3;
        this.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = 4;
        this.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> = 5;
        this.PARAM_NODE_17138 = 6;
        this.PARAM_NODE_17140 = 7;
        this.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> = 8;
        this.PARAM_NODE_17152 = 9;
        this.PARAM_NODE_17154 = 10;
        this.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> = 11;
        this.PARAM_NODE_17166 = 12;
        this.PARAM_NODE_17169 = 13;
        this.PARAM_NODE_17172 = 14;
        this.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> = 15;
        this.PARAM_NODE_17184 = 16;
        this.PARAM_NODE_17187 = 17;
        this.PARAM_NODE_17190 = 18;
        this.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> = 19;
        this.PARAM_NODE_17202 = 20;
        this.PARAM_NODE_17205 = 21;
        this.PARAM_NODE_17208 = 22;
        this.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> = 23;
        this.PARAM_NODE_17220 = 24;
        this.PARAM_NODE_17223 = 25;
        this.PARAM_NODE_17226 = 26;
        this.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> = 27;
        this.PARAM_NODE_17238 = 28;
        this.PARAM_NODE_17241 = 29;
        this.PARAM_NODE_17244 = 30;
        this.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> = 31;
        this.PARAM_NODE_17256 = 32;
        this.PARAM_NODE_17259 = 33;
        this.PARAM_NODE_17262 = 34;
        this.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> = 35;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        this.PARAM_NODE_17274 = 36;
        this.PARAM_NODE_17277 = 37;
        this.PARAM_NODE_17280 = 38;
        this.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> = 39;
        this.PARAM_NODE_17292 = 40;
        this.PARAM_NODE_17295 = 41;
        this.PARAM_NODE_17298 = 42;
        this.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> = 43;
        this.PARAM_NODE_17310 = 44;
        this.PARAM_NODE_17313 = 45;
        this.PARAM_NODE_17316 = 46;
        this.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> = 47;
        this.PARAM_NODE_17328 = 48;
        this.PARAM_NODE_17331 = 49;
        this.PARAM_NODE_17334 = 50;
        this.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> = 51;
        this.PARAM_NODE_17346 = 52;
        this.PARAM_NODE_17349 = 53;
        this.PARAM_NODE_17352 = 54;
        this.NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> = 55;
        this.NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> = 56;
        this.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = 57;
        this.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> = 58;
        this.PARAM_NODE_17429 = 59;
        this.PARAM_NODE_17432 = 60;
        this.PARAM_NODE_17435 = 61;
        this.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> = 62;
        this.PARAM_NODE_17447 = 63;
        this.PARAM_NODE_17450 = 64;
        this.PARAM_NODE_17453 = 65;
        this.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = 66;
        this.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> = 67;
        this.PARAM_NODE_17474 = 68;
        this.PARAM_NODE_17477 = 69;
        this.PARAM_NODE_17480 = 70;
        this.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> = 71;
        this.PARAM_NODE_17492 = 72;
        this.PARAM_NODE_17495 = 73;
        this.PARAM_NODE_17498 = 74;
        this.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = 75;
        this.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> = 76;
        this.PARAM_NODE_17519 = 77;
        this.PARAM_NODE_17522 = 78;
        this.PARAM_NODE_17525 = 79;
        this.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> = 80;
        this.PARAM_NODE_17537 = 81;
        this.PARAM_NODE_17540 = 82;
        this.PARAM_NODE_17543 = 83;
        this.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = 84;
        this.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> = 85;
        this.PARAM_NODE_17564 = 86;
        this.PARAM_NODE_17567 = 87;
        this.PARAM_NODE_17570 = 88;
        this.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> = 89;
        this.PARAM_NODE_17582 = 90;
        this.PARAM_NODE_17585 = 91;
        this.PARAM_NODE_17588 = 92;
        this.NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> = 93;
        this.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = 94;
        this.NODE_17634 = 95;
        this.PARAM_NODE_17642 = 96;
        this.PARAM_NODE_17644 = 97;
        this.PARAM_NODE_17647 = 98;
        this.PARAM_NODE_17650 = 99;
        this.PARAM_NODE_17653 = 100;
        this.NODE_17658 = 101;
        this.NODE_17688 = 102;
        this.NODE_17699 = 103;
        this.PARAM_NODE_17707 = 104;
        this.PARAM_NODE_17709 = 105;
        this.PARAM_NODE_17712 = 106;
        this.PARAM_NODE_17715 = 107;
        this.PARAM_NODE_17718 = 108;
        this.NODE_17722 = 109;
        this.NODE_17727 = 110;
        this.PARAM_NODE_17735 = 111;
        this.PARAM_NODE_17738 = 112;
        this.PARAM_NODE_17741 = 113;
        this.PARAM_NODE_17744 = 114;
        this.NODE_17748 = 115;
        this.PARAM_NODE_17756 = 116;
        this.PARAM_NODE_17759 = 117;
        this.PARAM_NODE_17762 = 118;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text> = 119;
        this.NODE_17773 = 120;
        this.NODE_17778 = 121;
        this.PARAM_NODE_17786 = 122;
        this.PARAM_NODE_17789 = 123;
        this.PARAM_NODE_17792 = 124;
        this.NODE_17801 = 125;
        this.NODE_17831 = 126;
        this.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> = 127;
        this.PARAM_NODE_17844 = 128;
        this.PARAM_NODE_17846 = 129;
        this.PARAM_NODE_17849 = 130;
        this.PARAM_NODE_17852 = 131;
        this.PARAM_NODE_17855 = 132;
        this.NODE_17859 = 133;
        this.NODE_17864 = 134;
        this.PARAM_NODE_17872 = 135;
        this.PARAM_NODE_17875 = 136;
        this.PARAM_NODE_17878 = 137;
        this.PARAM_NODE_17881 = 138;
        this.NODE_17885 = 139;
        this.PARAM_NODE_17893 = 140;
        this.PARAM_NODE_17896 = 141;
        this.PARAM_NODE_17899 = 142;
        this.PARAM_NODE_17902 = 143;
        this.NODE_17910 = 144;
        this.NODE_17915 = 145;
        this.PARAM_NODE_17923 = 146;
        this.PARAM_NODE_17926 = 147;
        this.PARAM_NODE_17929 = 148;
        this.NODE_17933 = 149;
        this.PARAM_NODE_17941 = 150;
        this.PARAM_NODE_17944 = 151;
        this.PARAM_NODE_17947 = 152;
        this.NODE_17956 = 153;
        this.NODE_17961 = 154;
        this.NODE_17979 = 155;
        this.NODE_17981 = 156;
        this.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> = 157;
        this.PARAM_NODE_18013 = 158;
        this.PARAM_NODE_18015 = 159;
        this.PARAM_NODE_18018 = 160;
        this.PARAM_NODE_18021 = 161;
        this.PARAM_NODE_18024 = 162;
        this.NODE_18027 = 163;
        this.PARAM_NODE_18035 = 164;
        this.PARAM_NODE_18038 = 165;
        this.PARAM_NODE_18041 = 166;
        this.NODE_18045 = 167;
        this.PARAM_NODE_18053 = 168;
        this.PARAM_NODE_18055 = 169;
        this.PARAM_NODE_18058 = 170;
        this.PARAM_NODE_18061 = 171;
        this.PARAM_NODE_18064 = 172;
        this.NODE_18067 = 173;
        this.PARAM_NODE_18075 = 174;
        this.PARAM_NODE_18078 = 175;
        this.PARAM_NODE_18081 = 176;
        this.NODE_18085 = 177;
        this.PARAM_NODE_18093 = 178;
        this.PARAM_NODE_18095 = 179;
        this.PARAM_NODE_18098 = 180;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text> = 181;
        this.PARAM_NODE_18104 = 182;
        this.NODE_18107 = 183;
        this.PARAM_NODE_18115 = 184;
        this.PARAM_NODE_18118 = 185;
        this.PARAM_NODE_18121 = 186;
        this.NODE_18127 = 187;
        this.NODE_18132 = 188;
        this.PARAM_NODE_18140 = 189;
        this.PARAM_NODE_18143 = 190;
        this.PARAM_NODE_18146 = 191;
        this.NODE_18150 = 192;
        this.PARAM_NODE_18158 = 193;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text> = 194;
        this.PARAM_NODE_18164 = 195;
        this.NODE_18168 = 196;
        this.PARAM_NODE_18176 = 197;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text> = 198;
        this.PARAM_NODE_18182 = 199;
        this.NODE_18188 = 200;
        this.NODE_18211 = 201;
        this.NODE_18241 = 202;
        this.NODE_18246 = 203;
        this.NODE_18264 = 204;
        this.PARAM_NODE_18272 = 205;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text> = 206;
        this.PARAM_NODE_18278 = 207;
        this.NODE_18282 = 208;
        this.PARAM_NODE_18290 = 209;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text> = 210;
        this.PARAM_NODE_18296 = 211;
        this.NODE_18301 = 212;
        this.NODE_18306 = 213;
        this.NODE_18324 = 214;
        this.PARAM_NODE_18332 = 215;
        this.PARAM_NODE_18334 = 216;
        this.NODE_18338 = 217;
        this.PARAM_NODE_18346 = 218;
        this.NODE_18350 = 219;
        this.PARAM_NODE_18358 = 220;
        this.NODE_18362 = 221;
        this.PARAM_NODE_18370 = 222;
        this.NODE_18375 = 223;
        this.NODE_18380 = 224;
        this.NODE_18397 = 225;
        this.NODE_18402 = 226;
        this.PARAM_NODE_18410 = 227;
        this.PARAM_NODE_18413 = 228;
        this.PARAM_NODE_18416 = 229;
        this.NODE_18420 = 230;
        this.PARAM_NODE_18428 = 231;
        this.PARAM_NODE_18431 = 232;
        this.PARAM_NODE_18434 = 233;
        this.NODE_18438 = 234;
        this.PARAM_NODE_18446 = 235;
        this.PARAM_NODE_18449 = 236;
        this.PARAM_NODE_18452 = 237;
        this.NODE_18456 = 238;
        this.NODE_18461 = 239;
        this.NODE_18463 = 240;
        this.NODE_18481 = 241;
        this.NODE_18506 = 242;
        this.PARAM_NODE_18514 = 243;
        this.PARAM_NODE_18516 = 244;
        this.PARAM_NODE_18519 = 245;
        this.PARAM_NODE_18522 = 246;
        this.PARAM_NODE_18525 = 247;
        this.NODE_18528 = 248;
        this.PARAM_NODE_18536 = 249;
        this.PARAM_NODE_18539 = 250;
        this.PARAM_NODE_18542 = 251;
        this.NODE_18551 = 252;
        this.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> = 253;
        this.PARAM_NODE_18564 = 254;
        this.PARAM_NODE_18567 = 255;
        this.PARAM_NODE_18570 = 256;
        this.NODE_18574 = 257;
        this.PARAM_NODE_18582 = 258;
        this.PARAM_NODE_18585 = 259;
        this.PARAM_NODE_18588 = 260;
        this.NODE_18592 = 261;
        this.PARAM_NODE_18600 = 262;
        this.PARAM_NODE_18603 = 263;
        this.PARAM_NODE_18606 = 264;
        this.NODE_18610 = 265;
        this.NODE_18615 = 266;
        this.NODE_18617 = 267;
        this.NODE_18635 = 268;
        this.NODE_18660 = 269;
        this.PARAM_NODE_18668 = 270;
        this.PARAM_NODE_18670 = 271;
        this.PARAM_NODE_18673 = 272;
        this.PARAM_NODE_18676 = 273;
        this.PARAM_NODE_18679 = 274;
        this.NODE_18682 = 275;
        this.PARAM_NODE_18690 = 276;
        this.PARAM_NODE_18693 = 277;
        this.PARAM_NODE_18696 = 278;
        this.NODE_18701 = 279;
        this.NODE_18711 = 280;
        this.NODE_18716 = 281;
        this.PARAM_NODE_18724 = 282;
        this.PARAM_NODE_18727 = 283;
        this.PARAM_NODE_18730 = 284;
        this.NODE_18734 = 285;
        this.PARAM_NODE_18742 = 286;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text> = 287;
        this.PARAM_NODE_18748 = 288;
        this.NODE_18752 = 289;
        this.PARAM_NODE_18760 = 290;
        this.PARAM_NODE_18763 = 291;
        this.PARAM_NODE_18766 = 292;
        this.NODE_18770 = 293;
        this.NODE_18775 = 294;
        this.NODE_18777 = 295;
        this.NODE_18795 = 296;
        this.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> = 297;
        this.PARAM_NODE_18828 = 298;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text> = 299;
        this.PARAM_NODE_18833 = 300;
        this.PARAM_NODE_18836 = 301;
        this.PARAM_NODE_18839 = 302;
        this.NODE_18842 = 303;
        this.PARAM_NODE_18850 = 304;
        this.PARAM_NODE_18853 = 305;
        this.PARAM_NODE_18856 = 306;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        this.NODE_18860 = 307;
        this.PARAM_NODE_18868 = 308;
        this.PARAM_NODE_18870 = 309;
        this.PARAM_NODE_18873 = 310;
        this.PARAM_NODE_18876 = 311;
        this.PARAM_NODE_18879 = 312;
        this.PARAM_NODE_18882 = 313;
        this.NODE_18890 = 314;
        this.NODE_18895 = 315;
        this.PARAM_NODE_18903 = 316;
        this.PARAM_NODE_18905 = 317;
        this.NODE_18909 = 318;
        this.PARAM_NODE_18917 = 319;
        this.PARAM_NODE_18919 = 320;
        this.PARAM_NODE_18922 = 321;
        this.PARAM_NODE_18925 = 322;
        this.PARAM_NODE_18928 = 323;
        this.PARAM_NODE_18931 = 324;
        this.NODE_18935 = 325;
        this.NODE_18965 = 326;
        this.NODE_18970 = 327;
        this.NODE_18975 = 328;
        this.NODE_18993 = 329;
        this.PARAM_NODE_19001 = 330;
        this.PARAM_NODE_19004 = 331;
        this.PARAM_NODE_19007 = 332;
        this.NODE_19011 = 333;
        this.PARAM_NODE_19019 = 334;
        this.PARAM_NODE_19022 = 335;
        this.PARAM_NODE_19025 = 336;
        this.NODE_19029 = 337;
        this.NODE_19034 = 338;
        this.NODE_19052 = 339;
        this.PARAM_NODE_19060 = 340;
        this.PARAM_NODE_19063 = 341;
        this.PARAM_NODE_19066 = 342;
        this.NODE_19072 = 343;
        this.NODE_19077 = 344;
        this.NODE_19095 = 345;
        this.PARAM_NODE_19103 = 346;
        this.PARAM_NODE_19106 = 347;
        this.PARAM_NODE_19109 = 348;
        this.NODE_19113 = 349;
        this.PARAM_NODE_19121 = 350;
        this.PARAM_NODE_19124 = 351;
        this.PARAM_NODE_19127 = 352;
        this.NODE_19136 = 353;
        this.NODE_19166 = 354;
        this.NODE_19171 = 355;
        this.NODE_19190 = 356;
        this.PARAM_NODE_19198 = 357;
        this.PARAM_NODE_19201 = 358;
        this.NODE_19206 = 359;
        this.NODE_19236 = 360;
        this.NODE_19241 = 361;
        this.NODE_19259 = 362;
        this.PARAM_NODE_19267 = 363;
        this.PARAM_NODE_19270 = 364;
        this.PARAM_NODE_19273 = 365;
        this.NODE_19277 = 366;
        this.PARAM_NODE_19285 = 367;
        this.PARAM_NODE_19288 = 368;
        this.PARAM_NODE_19291 = 369;
        this.NODE_19296 = 370;
        this.NODE_19301 = 371;
        this.NODE_19319 = 372;
        this.PARAM_NODE_19327 = 373;
        this.PARAM_NODE_19330 = 374;
        this.PARAM_NODE_19333 = 375;
        this.NODE_19337 = 376;
        this.PARAM_NODE_19345 = 377;
        this.PARAM_NODE_19348 = 378;
        this.PARAM_NODE_19351 = 379;
        this.NODE_19356 = 380;
        this.NODE_19361 = 381;
        this.NODE_19379 = 382;
        this.PARAM_NODE_19387 = 383;
        this.PARAM_NODE_19390 = 384;
        this.PARAM_NODE_19393 = 385;
        this.NODE_19397 = 386;
        this.PARAM_NODE_19405 = 387;
        this.PARAM_NODE_19408 = 388;
        this.PARAM_NODE_19411 = 389;
        this.NODE_19416 = 390;
        this.NODE_19421 = 391;
        this.NODE_19439 = 392;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text> = 393;
        this.PARAM_NODE_19450 = 394;
        this.PARAM_NODE_19453 = 395;
        this.NODE_19457 = 396;
        this.PARAM_NODE_19465 = 397;
        this.PARAM_NODE_19468 = 398;
        this.PARAM_NODE_19471 = 399;
        this.NODE_19476 = 400;
        this.NODE_19481 = 401;
        this.NODE_19499 = 402;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text> = 403;
        this.PARAM_NODE_19510 = 404;
        this.PARAM_NODE_19513 = 405;
        this.NODE_19517 = 406;
        this.PARAM_NODE_19525 = 407;
        this.PARAM_NODE_19528 = 408;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text> = 409;
        this.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = 410;
        this.NODE_19559 = 411;
        this.NODE_19564 = 412;
        this.NODE_19578 = 413;
        this.PARAM_NODE_19586 = 414;
        this.PARAM_NODE_19588 = 415;
        this.NODE_19592 = 416;
        this.PARAM_NODE_19600 = 417;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text> = 418;
        this.NODE_19606 = 419;
        this.PARAM_NODE_19614 = 420;
        this.PARAM_NODE_19617 = 421;
        this.NODE_19620 = 422;
        this.PARAM_NODE_19628 = 423;
        this.PARAM_NODE_19631 = 424;
        this.NODE_19634 = 425;
        this.PARAM_NODE_19642 = 426;
        this.PARAM_NODE_19645 = 427;
        this.PARAM_NODE_19648 = 428;
        this.NODE_19652 = 429;
        this.NODE_19657 = 430;
        this.NODE_19676 = 431;
        this.NODE_19681 = 432;
        this.NODE_19699 = 433;
        this.PARAM_NODE_19707 = 434;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text> = 435;
        this.PARAM_NODE_19713 = 436;
        this.NODE_19719 = 437;
        this.NODE_19724 = 438;
        this.NODE_19743 = 439;
        this.NODE_19748 = 440;
        this.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> = 441;
        this.PARAM_NODE_19774 = 442;
        this.PARAM_NODE_19777 = 443;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text> = 444;
        this.NODE_19786 = 445;
        this.NODE_19791 = 446;
        this.NODE_19810 = 447;
        this.NODE_19815 = 448;
        this.NODE_19833 = 449;
        this.PARAM_NODE_19841 = 450;
        this.PARAM_NODE_19843 = 451;
        this.PARAM_NODE_19846 = 452;
        this.PARAM_NODE_19849 = 453;
        this.PARAM_NODE_19852 = 454;
        this.NODE_19855 = 455;
        this.PARAM_NODE_19863 = 456;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text> = 457;
        this.PARAM_NODE_19868 = 458;
        this.PARAM_NODE_19871 = 459;
        this.PARAM_NODE_19874 = 460;
        this.PARAM_NODE_19877 = 461;
        this.NODE_19883 = 462;
        this.NODE_19906 = 463;
        this.NODE_19911 = 464;
        this.NODE_19925 = 465;
        this.NODE_19930 = 466;
        this.NODE_19948 = 467;
        this.PARAM_NODE_19956 = 468;
        this.PARAM_NODE_19959 = 469;
        this.PARAM_NODE_19962 = 470;
        this.NODE_19968 = 471;
        this.NODE_19973 = 472;
        this.NODE_19987 = 473;
        this.NODE_19992 = 474;
        this.NODE_20010 = 475;
        this.PARAM_NODE_20018 = 476;
        this.PARAM_NODE_20021 = 477;
        this.PARAM_NODE_20024 = 478;
        this.NODE_20030 = 479;
        this.NODE_20035 = 480;
        this.NODE_20049 = 481;
        this.NODE_20054 = 482;
        this.NODE_20072 = 483;
        this.PARAM_NODE_20080 = 484;
        this.PARAM_NODE_20082 = 485;
        this.PARAM_NODE_20085 = 486;
        this.PARAM_NODE_20088 = 487;
        this.PARAM_NODE_20091 = 488;
        this.NODE_20094 = 489;
        this.PARAM_NODE_20102 = 490;
        this.PARAM_NODE_20104 = 491;
        this.PARAM_NODE_20107 = 492;
        this.PARAM_NODE_20110 = 493;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text> = 494;
        this.PARAM_NODE_20116 = 495;
        this.NODE_20121 = 496;
        this.NODE_20144 = 497;
        this.NODE_20149 = 498;
        this.NODE_20168 = 499;
        this.PARAM_NODE_20176 = 500;
        this.PARAM_NODE_20179 = 501;
        this.NODE_20182 = 502;
        this.PARAM_NODE_20190 = 503;
        this.PARAM_NODE_20193 = 504;
        this.NODE_20196 = 505;
        this.PARAM_NODE_20204 = 506;
        this.PARAM_NODE_20207 = 507;
        this.PARAM_NODE_20210 = 508;
        this.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> = 509;
        this.PARAM_NODE_20222 = 510;
        this.PARAM_NODE_20225 = 511;
        this.PARAM_NODE_20228 = 512;
        this.NODE_20232 = 513;
        this.PARAM_NODE_20240 = 514;
        this.PARAM_NODE_20242 = 515;
        this.PARAM_NODE_20245 = 516;
        this.PARAM_NODE_20248 = 517;
        this.PARAM_NODE_20251 = 518;
        this.PARAM_NODE_20254 = 519;
        this.NODE_20258 = 520;
        this.NODE_20263 = 521;
        this.NODE_20282 = 522;
        this.PARAM_NODE_20290 = 523;
        this.PARAM_NODE_20293 = 524;
        this.NODE_20296 = 525;
        this.PARAM_NODE_20304 = 526;
        this.PARAM_NODE_20307 = 527;
        this.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> = 528;
        this.PARAM_NODE_20318 = 529;
        this.PARAM_NODE_20321 = 530;
        this.PARAM_NODE_20324 = 531;
        this.NODE_20328 = 532;
        this.PARAM_NODE_20336 = 533;
        this.PARAM_NODE_20338 = 534;
        this.PARAM_NODE_20341 = 535;
        this.PARAM_NODE_20344 = 536;
        this.PARAM_NODE_20347 = 537;
        this.PARAM_NODE_20350 = 538;
        this.NODE_20354 = 539;
        this.NODE_20359 = 540;
        this.NODE_20378 = 541;
        this.PARAM_NODE_20386 = 542;
        this.PARAM_NODE_20389 = 543;
        this.NODE_20392 = 544;
        this.PARAM_NODE_20400 = 545;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text> = 546;
        this.NODE_20406 = 547;
        this.PARAM_NODE_20414 = 548;
        this.PARAM_NODE_20416 = 549;
        this.PARAM_NODE_20419 = 550;
        this.PARAM_NODE_20422 = 551;
        this.PARAM_NODE_20425 = 552;
        this.PARAM_NODE_20428 = 553;
        this.NODE_20432 = 554;
        this.NODE_20437 = 555;
        this.PARAM_NODE_20445 = 556;
        this.PARAM_NODE_20448 = 557;
        this.PARAM_NODE_20451 = 558;
        this.NODE_20455 = 559;
        this.NODE_20460 = 560;
        this.NODE_20478 = 561;
        this.PARAM_NODE_20486 = 562;
        this.PARAM_NODE_20489 = 563;
        this.NODE_20497 = 564;
        this.NODE_20520 = 565;
        this.NODE_20525 = 566;
        this.PARAM_NODE_20533 = 567;
        this.PARAM_NODE_20536 = 568;
        this.PARAM_NODE_20539 = 569;
        this.NODE_20543 = 570;
        this.NODE_20548 = 571;
        this.NODE_20566 = 572;
        this.PARAM_NODE_20574 = 573;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text> = 574;
        this.NODE_20580 = 575;
        this.PARAM_NODE_20588 = 576;
        this.PARAM_NODE_20591 = 577;
        this.PARAM_NODE_20594 = 578;
        this.NODE_20603 = 579;
        this.NODE_20608 = 580;
        this.NODE_20627 = 581;
        this.PARAM_NODE_20635 = 582;
        this.PARAM_NODE_20638 = 583;
        this.NODE_20641 = 584;
        this.PARAM_NODE_20649 = 585;
        this.PARAM_NODE_20652 = 586;
        this.NODE_20655 = 587;
        this.PARAM_NODE_20663 = 588;
        this.PARAM_NODE_20666 = 589;
        this.PARAM_NODE_20669 = 590;
        this.NODE_20673 = 591;
        this.PARAM_NODE_20681 = 592;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text> = 593;
        this.PARAM_NODE_20686 = 594;
        this.PARAM_NODE_20689 = 595;
        this.PARAM_NODE_20692 = 596;
        this.PARAM_NODE_20695 = 597;
        this.NODE_20699 = 598;
        this.NODE_20722 = 599;
        this.NODE_20727 = 600;
        this.NODE_20744 = 601;
        this.NODE_20749 = 602;
        this.NODE_20767 = 603;
        this.PARAM_NODE_20775 = 604;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        this.PARAM_NODE_20777 = 605;
        this.PARAM_NODE_20780 = 606;
        this.PARAM_NODE_20783 = 607;
        this.PARAM_NODE_20786 = 608;
        this.NODE_20789 = 609;
        this.PARAM_NODE_20797 = 610;
        this.PARAM_NODE_20799 = 611;
        this.NODE_20805 = 612;
        this.NODE_20810 = 613;
        this.PARAM_NODE_20818 = 614;
        this.PARAM_NODE_20821 = 615;
        this.PARAM_NODE_20824 = 616;
        this.NODE_20828 = 617;
        this.NODE_20833 = 618;
        this.NODE_20847 = 619;
        this.PARAM_NODE_20855 = 620;
        this.PARAM_NODE_20857 = 621;
        this.PARAM_NODE_20860 = 622;
        this.PARAM_NODE_20863 = 623;
        this.PARAM_NODE_20866 = 624;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text> = 625;
        this.NODE_20877 = 626;
        this.NODE_20882 = 627;
        this.NODE_20901 = 628;
        this.PARAM_NODE_20909 = 629;
        this.PARAM_NODE_20912 = 630;
        this.NODE_20915 = 631;
        this.PARAM_NODE_20923 = 632;
        this.PARAM_NODE_20926 = 633;
        this.NODE_20929 = 634;
        this.PARAM_NODE_20937 = 635;
        this.PARAM_NODE_20940 = 636;
        this.PARAM_NODE_20943 = 637;
        this.NODE_20947 = 638;
        this.PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text> = 639;
        this.PARAM_NODE_20958 = 640;
        this.PARAM_NODE_20961 = 641;
        this.NODE_20965 = 642;
        this.PARAM_NODE_20973 = 643;
        this.PARAM_NODE_20975 = 644;
        this.PARAM_NODE_20978 = 645;
        this.PARAM_NODE_20981 = 646;
        this.PARAM_NODE_20984 = 647;
        this.PARAM_NODE_20987 = 648;
        this.NODE_20991 = 649;
        this.NODE_21014 = 650;
        this.NODE_21019 = 651;
        this.NODE_21037 = 652;
        this.PARAM_NODE_21045 = 653;
        this.PARAM_NODE_21047 = 654;
        this.PARAM_NODE_21050 = 655;
        this.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> = 656;
        this.PARAM_NODE_21061 = 657;
        this.PARAM_NODE_21064 = 658;
        this.PARAM_NODE_21067 = 659;
        this.NODE_21072 = 660;
        this.NODE_21095 = 661;
        this.NODE_21100 = 662;
        this.PARAM_NODE_21108 = 663;
        this.PARAM_NODE_21111 = 664;
        this.PARAM_NODE_21114 = 665;
        this.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = 666;
        this.NODE_21142 = 667;
        this.NODE_21172 = 668;
        this.NODE_21177 = 669;
        this.NODE_21179 = 670;
        this.NODE_21198 = 671;
        this.NODE_21224 = 672;
        this.PARAM_NODE_21232 = 673;
        this.PARAM_NODE_21234 = 674;
        this.PARAM_NODE_21237 = 675;
        this.NODE_21241 = 676;
        this.NODE_21267 = 677;
        this.NODE_21272 = 678;
        this.PARAM_NODE_21280 = 679;
        this.PARAM_NODE_21283 = 680;
        this.PARAM_NODE_21286 = 681;
        this.NODE_21290 = 682;
        this.PARAM_NODE_21298 = 683;
        this.PARAM_NODE_21301 = 684;
        this.PARAM_NODE_21304 = 685;
        this.NODE_22250 = 686;
        this.NODE_22255 = 687;
        this.NODE_22266 = 688;
        this.PARAM_NODE_22274 = 689;
        this.PARAM_NODE_22277 = 690;
        this.PARAM_NODE_22280 = 691;
        this.NODE_22284 = 692;
        this.PARAM_NODE_22292 = 693;
        this.PARAM_NODE_22295 = 694;
        this.PARAM_NODE_22298 = 695;
        this.NODE_22302 = 696;
        this.PARAM_NODE_22310 = 697;
        this.PARAM_NODE_22313 = 698;
        this.PARAM_NODE_22316 = 699;
        this.NODE_22320 = 700;
        this.PARAM_NODE_22328 = 701;
        this.PARAM_NODE_22331 = 702;
        this.PARAM_NODE_22334 = 703;
        this.NODE_22338 = 704;
        this.PARAM_NODE_22346 = 705;
        this.PARAM_NODE_22349 = 706;
        this.PARAM_NODE_22352 = 707;
        this.NODE_22357 = 708;
        this.NODE_22387 = 709;
        this.NODE_22392 = 710;
        this.NODE_22406 = 711;
        this.PARAM_NODE_22414 = 712;
        this.PARAM_NODE_22416 = 713;
        this.PARAM_NODE_22419 = 714;
        this.NODE_22424 = 715;
        this.NODE_22429 = 716;
        this.NODE_22440 = 717;
        this.PARAM_NODE_22448 = 718;
        this.PARAM_NODE_22450 = 719;
        this.PARAM_NODE_22453 = 720;
        this.MAX_NODES = 721;
        this.nodeArray = vec![None; (this.MAX_NODES) as usize];
        this.channelSoundArray = vec![None; (16) as usize];
        this.SPRITE = String::from("Sprite");
        this.TEXTOBJECT__TEXT = String::from("TextObject::Text");
        this.eventListenerInterfaceLastPoint = crate::org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener::GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER.with(Clone::clone).clone();
        this.scoreLong = 0_i64;
        this.difficultyNominator = 1000;
        this.defaultDenominator = 1000;
        this.controlsTimeoutTime = ((-1) as i64);
        this.player_hold_num0_key = ({ let java_field = jcall!(this.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        this.player_turnright_key = ({ let java_field = jcall!(this.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        this.player_turnleft_key = ({ let java_field = jcall!(this.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        this.tempGameLayerArray = vec![None; (51) as usize];
        this.creationIndex = vec![0; (26) as usize];
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
        let mut size: i32 = (this.channelSoundArray.len() as i32).clone();
        for index in (0..size) {
            { let java_index = (index) as usize; this.channelSoundArray[java_index] = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;); };
        }
        let mut layerManagerEventHandler: Option&lt;Rc&lt;RefCell&lt;LayerManagerEventHandler&gt;&gt;&gt; = LayerManagerEventHandler::getInstance();
        this.layerManagerEventListener = GlobalsLayerManagerEventListener::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GDGameGlobals::GDGameGlobals&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this)), crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GDGameGlobals::GDGameGlobals&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;&gt;);
        jcall!(layerManagerEventHandler).addListener(this.layerManagerEventListener.clone());
        jcall!(this.logUtil).putF(({ let java_field = jcall!(this.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(this.commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }
    

    pub fn layerManagerEventListenerRemove(&amp;mut self, mut layerInterface: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;&gt;) {
    }
    

    pub fn reset(&amp;mut self) {
    }
    

    pub fn VariableString(&amp;mut self, mut string: String) -&gt; String {
        return string.clone();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameGlobals GDGlobals ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameGlobals GDGlobals ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDGlobals::default_struct(),
            logUtil: None,
            stringUtil: None,
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            gameLayerStrings: None,
            highScoresHelper: None,
            NODE_106: 0,
            NODE_7074: 0,
            NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>: 0,
            NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>: 0,
            NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>: 0,
            NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>: 0,
            PARAM_NODE_17138: 0,
            PARAM_NODE_17140: 0,
            NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>: 0,
            PARAM_NODE_17152: 0,
            PARAM_NODE_17154: 0,
            NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>: 0,
            PARAM_NODE_17166: 0,
            PARAM_NODE_17169: 0,
            PARAM_NODE_17172: 0,
            NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>: 0,
            PARAM_NODE_17184: 0,
            PARAM_NODE_17187: 0,
            PARAM_NODE_17190: 0,
            NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>: 0,
            PARAM_NODE_17202: 0,
            PARAM_NODE_17205: 0,
            PARAM_NODE_17208: 0,
            NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>: 0,
            PARAM_NODE_17220: 0,
            PARAM_NODE_17223: 0,
            PARAM_NODE_17226: 0,
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>: 0,
            PARAM_NODE_17238: 0,
            PARAM_NODE_17241: 0,
            PARAM_NODE_17244: 0,
            NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>: 0,
            PARAM_NODE_17256: 0,
            PARAM_NODE_17259: 0,
            PARAM_NODE_17262: 0,
            NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>: 0,
            PARAM_NODE_17274: 0,
            PARAM_NODE_17277: 0,
            PARAM_NODE_17280: 0,
            NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>: 0,
            PARAM_NODE_17292: 0,
            PARAM_NODE_17295: 0,
            PARAM_NODE_17298: 0,
            NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>: 0,
            PARAM_NODE_17310: 0,
            PARAM_NODE_17313: 0,
            PARAM_NODE_17316: 0,
            NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>: 0,
            PARAM_NODE_17328: 0,
            PARAM_NODE_17331: 0,
            PARAM_NODE_17334: 0,
            NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>: 0,
            PARAM_NODE_17346: 0,
            PARAM_NODE_17349: 0,
            PARAM_NODE_17352: 0,
            NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>: 0,
            NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>: 0,
            NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>: 0,
            NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>: 0,
            PARAM_NODE_17429: 0,
            PARAM_NODE_17432: 0,
            PARAM_NODE_17435: 0,
            NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>: 0,
            PARAM_NODE_17447: 0,
            PARAM_NODE_17450: 0,
            PARAM_NODE_17453: 0,
            NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>: 0,
            NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>: 0,
            PARAM_NODE_17474: 0,
            PARAM_NODE_17477: 0,
            PARAM_NODE_17480: 0,
            NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>: 0,
            PARAM_NODE_17492: 0,
            PARAM_NODE_17495: 0,
            PARAM_NODE_17498: 0,
            NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>: 0,
            NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>: 0,
            PARAM_NODE_17519: 0,
            PARAM_NODE_17522: 0,
            PARAM_NODE_17525: 0,
            NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>: 0,
            PARAM_NODE_17537: 0,
            PARAM_NODE_17540: 0,
            PARAM_NODE_17543: 0,
            NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>: 0,
            NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>: 0,
            PARAM_NODE_17564: 0,
            PARAM_NODE_17567: 0,
            PARAM_NODE_17570: 0,
            NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>: 0,
            PARAM_NODE_17582: 0,
            PARAM_NODE_17585: 0,
            PARAM_NODE_17588: 0,
            NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>: 0,
            NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>: 0,
            NODE_17634: 0,
            PARAM_NODE_17642: 0,
            PARAM_NODE_17644: 0,
            PARAM_NODE_17647: 0,
            PARAM_NODE_17650: 0,
            PARAM_NODE_17653: 0,
            NODE_17658: 0,
            NODE_17688: 0,
            NODE_17699: 0,
            PARAM_NODE_17707: 0,
            PARAM_NODE_17709: 0,
            PARAM_NODE_17712: 0,
            PARAM_NODE_17715: 0,
            PARAM_NODE_17718: 0,
            NODE_17722: 0,
            NODE_17727: 0,
            PARAM_NODE_17735: 0,
            PARAM_NODE_17738: 0,
            PARAM_NODE_17741: 0,
            PARAM_NODE_17744: 0,
            NODE_17748: 0,
            PARAM_NODE_17756: 0,
            PARAM_NODE_17759: 0,
            PARAM_NODE_17762: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text>: 0,
            NODE_17773: 0,
            NODE_17778: 0,
            PARAM_NODE_17786: 0,
            PARAM_NODE_17789: 0,
            PARAM_NODE_17792: 0,
            NODE_17801: 0,
            NODE_17831: 0,
            NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>: 0,
            PARAM_NODE_17844: 0,
            PARAM_NODE_17846: 0,
            PARAM_NODE_17849: 0,
            PARAM_NODE_17852: 0,
            PARAM_NODE_17855: 0,
            NODE_17859: 0,
            NODE_17864: 0,
            PARAM_NODE_17872: 0,
            PARAM_NODE_17875: 0,
            PARAM_NODE_17878: 0,
            PARAM_NODE_17881: 0,
            NODE_17885: 0,
            PARAM_NODE_17893: 0,
            PARAM_NODE_17896: 0,
            PARAM_NODE_17899: 0,
            PARAM_NODE_17902: 0,
            NODE_17910: 0,
            NODE_17915: 0,
            PARAM_NODE_17923: 0,
            PARAM_NODE_17926: 0,
            PARAM_NODE_17929: 0,
            NODE_17933: 0,
            PARAM_NODE_17941: 0,
            PARAM_NODE_17944: 0,
            PARAM_NODE_17947: 0,
            NODE_17956: 0,
            NODE_17961: 0,
            NODE_17979: 0,
            NODE_17981: 0,
            NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>: 0,
            PARAM_NODE_18013: 0,
            PARAM_NODE_18015: 0,
            PARAM_NODE_18018: 0,
            PARAM_NODE_18021: 0,
            PARAM_NODE_18024: 0,
            NODE_18027: 0,
            PARAM_NODE_18035: 0,
            PARAM_NODE_18038: 0,
            PARAM_NODE_18041: 0,
            NODE_18045: 0,
            PARAM_NODE_18053: 0,
            PARAM_NODE_18055: 0,
            PARAM_NODE_18058: 0,
            PARAM_NODE_18061: 0,
            PARAM_NODE_18064: 0,
            NODE_18067: 0,
            PARAM_NODE_18075: 0,
            PARAM_NODE_18078: 0,
            PARAM_NODE_18081: 0,
            NODE_18085: 0,
            PARAM_NODE_18093: 0,
            PARAM_NODE_18095: 0,
            PARAM_NODE_18098: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text>: 0,
            PARAM_NODE_18104: 0,
            NODE_18107: 0,
            PARAM_NODE_18115: 0,
            PARAM_NODE_18118: 0,
            PARAM_NODE_18121: 0,
            NODE_18127: 0,
            NODE_18132: 0,
            PARAM_NODE_18140: 0,
            PARAM_NODE_18143: 0,
            PARAM_NODE_18146: 0,
            NODE_18150: 0,
            PARAM_NODE_18158: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text>: 0,
            PARAM_NODE_18164: 0,
            NODE_18168: 0,
            PARAM_NODE_18176: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text>: 0,
            PARAM_NODE_18182: 0,
            NODE_18188: 0,
            NODE_18211: 0,
            NODE_18241: 0,
            NODE_18246: 0,
            NODE_18264: 0,
            PARAM_NODE_18272: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text>: 0,
            PARAM_NODE_18278: 0,
            NODE_18282: 0,
            PARAM_NODE_18290: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text>: 0,
            PARAM_NODE_18296: 0,
            NODE_18301: 0,
            NODE_18306: 0,
            NODE_18324: 0,
            PARAM_NODE_18332: 0,
            PARAM_NODE_18334: 0,
            NODE_18338: 0,
            PARAM_NODE_18346: 0,
            NODE_18350: 0,
            PARAM_NODE_18358: 0,
            NODE_18362: 0,
            PARAM_NODE_18370: 0,
            NODE_18375: 0,
            NODE_18380: 0,
            NODE_18397: 0,
            NODE_18402: 0,
            PARAM_NODE_18410: 0,
            PARAM_NODE_18413: 0,
            PARAM_NODE_18416: 0,
            NODE_18420: 0,
            PARAM_NODE_18428: 0,
            PARAM_NODE_18431: 0,
            PARAM_NODE_18434: 0,
            NODE_18438: 0,
            PARAM_NODE_18446: 0,
            PARAM_NODE_18449: 0,
            PARAM_NODE_18452: 0,
            NODE_18456: 0,
            NODE_18461: 0,
            NODE_18463: 0,
            NODE_18481: 0,
            NODE_18506: 0,
            PARAM_NODE_18514: 0,
            PARAM_NODE_18516: 0,
            PARAM_NODE_18519: 0,
            PARAM_NODE_18522: 0,
            PARAM_NODE_18525: 0,
            NODE_18528: 0,
            PARAM_NODE_18536: 0,
            PARAM_NODE_18539: 0,
            PARAM_NODE_18542: 0,
            NODE_18551: 0,
            NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>: 0,
            PARAM_NODE_18564: 0,
            PARAM_NODE_18567: 0,
            PARAM_NODE_18570: 0,
            NODE_18574: 0,
            PARAM_NODE_18582: 0,
            PARAM_NODE_18585: 0,
            PARAM_NODE_18588: 0,
            NODE_18592: 0,
            PARAM_NODE_18600: 0,
            PARAM_NODE_18603: 0,
            PARAM_NODE_18606: 0,
            NODE_18610: 0,
            NODE_18615: 0,
            NODE_18617: 0,
            NODE_18635: 0,
            NODE_18660: 0,
            PARAM_NODE_18668: 0,
            PARAM_NODE_18670: 0,
            PARAM_NODE_18673: 0,
            PARAM_NODE_18676: 0,
            PARAM_NODE_18679: 0,
            NODE_18682: 0,
            PARAM_NODE_18690: 0,
            PARAM_NODE_18693: 0,
            PARAM_NODE_18696: 0,
            NODE_18701: 0,
            NODE_18711: 0,
            NODE_18716: 0,
            PARAM_NODE_18724: 0,
            PARAM_NODE_18727: 0,
            PARAM_NODE_18730: 0,
            NODE_18734: 0,
            PARAM_NODE_18742: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text>: 0,
            PARAM_NODE_18748: 0,
            NODE_18752: 0,
            PARAM_NODE_18760: 0,
            PARAM_NODE_18763: 0,
            PARAM_NODE_18766: 0,
            NODE_18770: 0,
            NODE_18775: 0,
            NODE_18777: 0,
            NODE_18795: 0,
            NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>: 0,
            PARAM_NODE_18828: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text>: 0,
            PARAM_NODE_18833: 0,
            PARAM_NODE_18836: 0,
            PARAM_NODE_18839: 0,
            NODE_18842: 0,
            PARAM_NODE_18850: 0,
            PARAM_NODE_18853: 0,
            PARAM_NODE_18856: 0,
            NODE_18860: 0,
            PARAM_NODE_18868: 0,
            PARAM_NODE_18870: 0,
            PARAM_NODE_18873: 0,
            PARAM_NODE_18876: 0,
            PARAM_NODE_18879: 0,
            PARAM_NODE_18882: 0,
            NODE_18890: 0,
            NODE_18895: 0,
            PARAM_NODE_18903: 0,
            PARAM_NODE_18905: 0,
            NODE_18909: 0,
            PARAM_NODE_18917: 0,
            PARAM_NODE_18919: 0,
            PARAM_NODE_18922: 0,
            PARAM_NODE_18925: 0,
            PARAM_NODE_18928: 0,
            PARAM_NODE_18931: 0,
            NODE_18935: 0,
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            NODE_18965: 0,
            NODE_18970: 0,
            NODE_18975: 0,
            NODE_18993: 0,
            PARAM_NODE_19001: 0,
            PARAM_NODE_19004: 0,
            PARAM_NODE_19007: 0,
            NODE_19011: 0,
            PARAM_NODE_19019: 0,
            PARAM_NODE_19022: 0,
            PARAM_NODE_19025: 0,
            NODE_19029: 0,
            NODE_19034: 0,
            NODE_19052: 0,
            PARAM_NODE_19060: 0,
            PARAM_NODE_19063: 0,
            PARAM_NODE_19066: 0,
            NODE_19072: 0,
            NODE_19077: 0,
            NODE_19095: 0,
            PARAM_NODE_19103: 0,
            PARAM_NODE_19106: 0,
            PARAM_NODE_19109: 0,
            NODE_19113: 0,
            PARAM_NODE_19121: 0,
            PARAM_NODE_19124: 0,
            PARAM_NODE_19127: 0,
            NODE_19136: 0,
            NODE_19166: 0,
            NODE_19171: 0,
            NODE_19190: 0,
            PARAM_NODE_19198: 0,
            PARAM_NODE_19201: 0,
            NODE_19206: 0,
            NODE_19236: 0,
            NODE_19241: 0,
            NODE_19259: 0,
            PARAM_NODE_19267: 0,
            PARAM_NODE_19270: 0,
            PARAM_NODE_19273: 0,
            NODE_19277: 0,
            PARAM_NODE_19285: 0,
            PARAM_NODE_19288: 0,
            PARAM_NODE_19291: 0,
            NODE_19296: 0,
            NODE_19301: 0,
            NODE_19319: 0,
            PARAM_NODE_19327: 0,
            PARAM_NODE_19330: 0,
            PARAM_NODE_19333: 0,
            NODE_19337: 0,
            PARAM_NODE_19345: 0,
            PARAM_NODE_19348: 0,
            PARAM_NODE_19351: 0,
            NODE_19356: 0,
            NODE_19361: 0,
            NODE_19379: 0,
            PARAM_NODE_19387: 0,
            PARAM_NODE_19390: 0,
            PARAM_NODE_19393: 0,
            NODE_19397: 0,
            PARAM_NODE_19405: 0,
            PARAM_NODE_19408: 0,
            PARAM_NODE_19411: 0,
            NODE_19416: 0,
            NODE_19421: 0,
            NODE_19439: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text>: 0,
            PARAM_NODE_19450: 0,
            PARAM_NODE_19453: 0,
            NODE_19457: 0,
            PARAM_NODE_19465: 0,
            PARAM_NODE_19468: 0,
            PARAM_NODE_19471: 0,
            NODE_19476: 0,
            NODE_19481: 0,
            NODE_19499: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text>: 0,
            PARAM_NODE_19510: 0,
            PARAM_NODE_19513: 0,
            NODE_19517: 0,
            PARAM_NODE_19525: 0,
            PARAM_NODE_19528: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text>: 0,
            NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>: 0,
            NODE_19559: 0,
            NODE_19564: 0,
            NODE_19578: 0,
            PARAM_NODE_19586: 0,
            PARAM_NODE_19588: 0,
            NODE_19592: 0,
            PARAM_NODE_19600: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text>: 0,
            NODE_19606: 0,
            PARAM_NODE_19614: 0,
            PARAM_NODE_19617: 0,
            NODE_19620: 0,
            PARAM_NODE_19628: 0,
            PARAM_NODE_19631: 0,
            NODE_19634: 0,
            PARAM_NODE_19642: 0,
            PARAM_NODE_19645: 0,
            PARAM_NODE_19648: 0,
            NODE_19652: 0,
            NODE_19657: 0,
            NODE_19676: 0,
            NODE_19681: 0,
            NODE_19699: 0,
            PARAM_NODE_19707: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text>: 0,
            PARAM_NODE_19713: 0,
            NODE_19719: 0,
            NODE_19724: 0,
            NODE_19743: 0,
            NODE_19748: 0,
            NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>: 0,
            PARAM_NODE_19774: 0,
            PARAM_NODE_19777: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text>: 0,
            NODE_19786: 0,
            NODE_19791: 0,
            NODE_19810: 0,
            NODE_19815: 0,
            NODE_19833: 0,
            PARAM_NODE_19841: 0,
            PARAM_NODE_19843: 0,
            PARAM_NODE_19846: 0,
            PARAM_NODE_19849: 0,
            PARAM_NODE_19852: 0,
            NODE_19855: 0,
            PARAM_NODE_19863: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text>: 0,
            PARAM_NODE_19868: 0,
            PARAM_NODE_19871: 0,
            PARAM_NODE_19874: 0,
            PARAM_NODE_19877: 0,
            NODE_19883: 0,
            NODE_19906: 0,
            NODE_19911: 0,
            NODE_19925: 0,
            NODE_19930: 0,
            NODE_19948: 0,
            PARAM_NODE_19956: 0,
            PARAM_NODE_19959: 0,
            PARAM_NODE_19962: 0,
            NODE_19968: 0,
            NODE_19973: 0,
            NODE_19987: 0,
            NODE_19992: 0,
            NODE_20010: 0,
            PARAM_NODE_20018: 0,
            PARAM_NODE_20021: 0,
            PARAM_NODE_20024: 0,
            NODE_20030: 0,
            NODE_20035: 0,
            NODE_20049: 0,
            NODE_20054: 0,
            NODE_20072: 0,
            PARAM_NODE_20080: 0,
            PARAM_NODE_20082: 0,
            PARAM_NODE_20085: 0,
            PARAM_NODE_20088: 0,
            PARAM_NODE_20091: 0,
            NODE_20094: 0,
            PARAM_NODE_20102: 0,
            PARAM_NODE_20104: 0,
            PARAM_NODE_20107: 0,
            PARAM_NODE_20110: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text>: 0,
            PARAM_NODE_20116: 0,
            NODE_20121: 0,
            NODE_20144: 0,
            NODE_20149: 0,
            NODE_20168: 0,
            PARAM_NODE_20176: 0,
            PARAM_NODE_20179: 0,
            NODE_20182: 0,
            PARAM_NODE_20190: 0,
            PARAM_NODE_20193: 0,
            NODE_20196: 0,
            PARAM_NODE_20204: 0,
            PARAM_NODE_20207: 0,
            PARAM_NODE_20210: 0,
            NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>: 0,
            PARAM_NODE_20222: 0,
            PARAM_NODE_20225: 0,
            PARAM_NODE_20228: 0,
            NODE_20232: 0,
            PARAM_NODE_20240: 0,
            PARAM_NODE_20242: 0,
            PARAM_NODE_20245: 0,
            PARAM_NODE_20248: 0,
            PARAM_NODE_20251: 0,
            PARAM_NODE_20254: 0,
            NODE_20258: 0,
            NODE_20263: 0,
            NODE_20282: 0,
            PARAM_NODE_20290: 0,
            PARAM_NODE_20293: 0,
            NODE_20296: 0,
            PARAM_NODE_20304: 0,
            PARAM_NODE_20307: 0,
            NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>: 0,
            PARAM_NODE_20318: 0,
            PARAM_NODE_20321: 0,
            PARAM_NODE_20324: 0,
            NODE_20328: 0,
            PARAM_NODE_20336: 0,
            PARAM_NODE_20338: 0,
            PARAM_NODE_20341: 0,
            PARAM_NODE_20344: 0,
            PARAM_NODE_20347: 0,
            PARAM_NODE_20350: 0,
            NODE_20354: 0,
            NODE_20359: 0,
            NODE_20378: 0,
            PARAM_NODE_20386: 0,
            PARAM_NODE_20389: 0,
            NODE_20392: 0,
            PARAM_NODE_20400: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text>: 0,
            NODE_20406: 0,
            PARAM_NODE_20414: 0,
            PARAM_NODE_20416: 0,
            PARAM_NODE_20419: 0,
            PARAM_NODE_20422: 0,
            PARAM_NODE_20425: 0,
            PARAM_NODE_20428: 0,
            NODE_20432: 0,
            NODE_20437: 0,
            PARAM_NODE_20445: 0,
            PARAM_NODE_20448: 0,
            PARAM_NODE_20451: 0,
            NODE_20455: 0,
            NODE_20460: 0,
            NODE_20478: 0,
            PARAM_NODE_20486: 0,
            PARAM_NODE_20489: 0,
            NODE_20497: 0,
            NODE_20520: 0,
            NODE_20525: 0,
            PARAM_NODE_20533: 0,
            PARAM_NODE_20536: 0,
            PARAM_NODE_20539: 0,
            NODE_20543: 0,
            NODE_20548: 0,
            NODE_20566: 0,
            PARAM_NODE_20574: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text>: 0,
            NODE_20580: 0,
            PARAM_NODE_20588: 0,
            PARAM_NODE_20591: 0,
            PARAM_NODE_20594: 0,
            NODE_20603: 0,
            NODE_20608: 0,
            NODE_20627: 0,
            PARAM_NODE_20635: 0,
            PARAM_NODE_20638: 0,
            NODE_20641: 0,
            PARAM_NODE_20649: 0,
            PARAM_NODE_20652: 0,
            NODE_20655: 0,
            PARAM_NODE_20663: 0,
            PARAM_NODE_20666: 0,
            PARAM_NODE_20669: 0,
            NODE_20673: 0,
            PARAM_NODE_20681: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text>: 0,
            PARAM_NODE_20686: 0,
            PARAM_NODE_20689: 0,
            PARAM_NODE_20692: 0,
            PARAM_NODE_20695: 0,
            NODE_20699: 0,
            NODE_20722: 0,
            NODE_20727: 0,
            NODE_20744: 0,
            NODE_20749: 0,
            NODE_20767: 0,
            PARAM_NODE_20775: 0,
            PARAM_NODE_20777: 0,
            PARAM_NODE_20780: 0,
            PARAM_NODE_20783: 0,
            PARAM_NODE_20786: 0,
            NODE_20789: 0,
            PARAM_NODE_20797: 0,
            PARAM_NODE_20799: 0,
            NODE_20805: 0,
            NODE_20810: 0,
            PARAM_NODE_20818: 0,
            PARAM_NODE_20821: 0,
            PARAM_NODE_20824: 0,
            NODE_20828: 0,
            NODE_20833: 0,
            NODE_20847: 0,
            PARAM_NODE_20855: 0,
            PARAM_NODE_20857: 0,
            PARAM_NODE_20860: 0,
            PARAM_NODE_20863: 0,
            PARAM_NODE_20866: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text>: 0,
            NODE_20877: 0,
            NODE_20882: 0,
            NODE_20901: 0,
            PARAM_NODE_20909: 0,
            PARAM_NODE_20912: 0,
            NODE_20915: 0,
            PARAM_NODE_20923: 0,
            PARAM_NODE_20926: 0,
            NODE_20929: 0,
            PARAM_NODE_20937: 0,
            PARAM_NODE_20940: 0,
            PARAM_NODE_20943: 0,
            NODE_20947: 0,
            PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text>: 0,
            PARAM_NODE_20958: 0,
            PARAM_NODE_20961: 0,
            NODE_20965: 0,
            PARAM_NODE_20973: 0,
            PARAM_NODE_20975: 0,
            PARAM_NODE_20978: 0,
            PARAM_NODE_20981: 0,
            PARAM_NODE_20984: 0,
            PARAM_NODE_20987: 0,
            NODE_20991: 0,
            NODE_21014: 0,
            NODE_21019: 0,
            NODE_21037: 0,
            PARAM_NODE_21045: 0,
            PARAM_NODE_21047: 0,
            PARAM_NODE_21050: 0,
            NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>: 0,
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            PARAM_NODE_21061: 0,
            PARAM_NODE_21064: 0,
            PARAM_NODE_21067: 0,
            NODE_21072: 0,
            NODE_21095: 0,
            NODE_21100: 0,
            PARAM_NODE_21108: 0,
            PARAM_NODE_21111: 0,
            PARAM_NODE_21114: 0,
            NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>: 0,
            NODE_21142: 0,
            NODE_21172: 0,
            NODE_21177: 0,
            NODE_21179: 0,
            NODE_21198: 0,
            NODE_21224: 0,
            PARAM_NODE_21232: 0,
            PARAM_NODE_21234: 0,
            PARAM_NODE_21237: 0,
            NODE_21241: 0,
            NODE_21267: 0,
            NODE_21272: 0,
            PARAM_NODE_21280: 0,
            PARAM_NODE_21283: 0,
            PARAM_NODE_21286: 0,
            NODE_21290: 0,
            PARAM_NODE_21298: 0,
            PARAM_NODE_21301: 0,
            PARAM_NODE_21304: 0,
            NODE_22250: 0,
            NODE_22255: 0,
            NODE_22266: 0,
            PARAM_NODE_22274: 0,
            PARAM_NODE_22277: 0,
            PARAM_NODE_22280: 0,
            NODE_22284: 0,
            PARAM_NODE_22292: 0,
            PARAM_NODE_22295: 0,
            PARAM_NODE_22298: 0,
            NODE_22302: 0,
            PARAM_NODE_22310: 0,
            PARAM_NODE_22313: 0,
            PARAM_NODE_22316: 0,
            NODE_22320: 0,
            PARAM_NODE_22328: 0,
            PARAM_NODE_22331: 0,
            PARAM_NODE_22334: 0,
            NODE_22338: 0,
            PARAM_NODE_22346: 0,
            PARAM_NODE_22349: 0,
            PARAM_NODE_22352: 0,
            NODE_22357: 0,
            NODE_22387: 0,
            NODE_22392: 0,
            NODE_22406: 0,
            PARAM_NODE_22414: 0,
            PARAM_NODE_22416: 0,
            PARAM_NODE_22419: 0,
            NODE_22424: 0,
            NODE_22429: 0,
            NODE_22440: 0,
            PARAM_NODE_22448: 0,
            PARAM_NODE_22450: 0,
            PARAM_NODE_22453: 0,
            MAX_NODES: 0,
            nodeArray: Vec::new(),
            channelSoundArray: Vec::new(),
            SPRITE: String::new(),
            TEXTOBJECT__TEXT: String::new(),
            eventListenerInterfaceLastPoint: None,
            scoreLong: 0_i64,
            difficultyNominator: 0,
            defaultDenominator: 0,
            controlsTimeoutTime: 0_i64,
            player_hold_num0_key: String::new(),
            player_turnright_key: String::new(),
            player_turnleft_key: String::new(),
            tempGameLayerArray: Vec::new(),
            creationIndex: Vec::new(),
            layerManagerEventListener: None,
        }
    }
}
impl std::ops::Deref for GDGameGlobals {
    type Target = GDGlobals;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDGameGlobals {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn for GDGameGlobals {
    fn as_GDGlobals(&amp;self) -&gt; &amp;crate::org::allbinary::game::canvas::GDGlobals::GDGlobals { &amp;self.base }
    fn as_GDGlobals_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::canvas::GDGlobals::GDGlobals { &amp;mut self.base }
}


pub struct GlobalsLayerManagerEventListener {
    pub base: LayerManagerEventListener,
    pub gdGameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub jouter: *mut GDGameGlobals,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
}

impl EventListenerInterface for GlobalsLayerManagerEventListener {
    fn onEvent(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn&gt;&gt;&gt;) { crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener::onEvent(crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn::as_LayerManagerEventListener_mut(self), p1) }
}
impl crate::org::allbinary::layer::event::LayerManagerEventListenerInterface::LayerManagerEventListenerInterface for GlobalsLayerManagerEventListener {
    fn onCreateLayerManagerEvent(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::layer::event::LayerManagerEvent::LayerManagerEvent&gt;&gt;&gt;) { crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener::onCreateLayerManagerEvent(crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn::as_LayerManagerEventListener_mut(self), p1) }
    fn onDeleteLayerManagerEvent(&amp;mut self, mut layerManagerEvent: Option&lt;Rc&lt;RefCell&lt;LayerManagerEvent&gt;&gt;&gt;) { Self::onDeleteLayerManagerEvent(self, layerManagerEvent) }
}

impl GlobalsLayerManagerEventListener {
        

        pub fn new_struct(jouter: *mut GDGameGlobals, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;, mut gdGameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: LayerManagerEventListener::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdGameGlobals: None,
            };
            this.gdGameGlobals = gdGameGlobals.clone();
            this
        }

        pub fn new(jouter: *mut GDGameGlobals, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;, mut gdGameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), gdGameGlobals)))))
        }
        

        // throws Exception
        pub fn onDeleteLayerManagerEvent(&amp;mut self, mut layerManagerEvent: Option&lt;Rc&lt;RefCell&lt;LayerManagerEvent&gt;&gt;&gt;) {
            let mut layerInterface: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;&gt; = jcall!(layerManagerEvent).getLayerInterface();
            jcall!(self.gdGameGlobals).layerManagerEventListenerRemove(layerInterface.clone());
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn EventListenerInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn EventListenerInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListenerInterface::LayerManagerEventListenerInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListenerInterface::LayerManagerEventListenerInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GlobalsLayerManagerEventListener LayerManagerEventListener ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GlobalsLayerManagerEventListener LayerManagerEventListener ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for GlobalsLayerManagerEventListener {
    type Target = LayerManagerEventListener;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GlobalsLayerManagerEventListener {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn for GlobalsLayerManagerEventListener {
    fn as_LayerManagerEventListener(&amp;self) -&gt; &amp;crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener { &amp;self.base }
    fn as_LayerManagerEventListener_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener { &amp;mut self.base }
    fn onDeleteLayerManagerEvent(&amp;mut self, mut layerManagerEvent: Option&lt;Rc&lt;RefCell&lt;LayerManagerEvent&gt;&gt;&gt;) { Self::onDeleteLayerManagerEvent(self, layerManagerEvent) }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
