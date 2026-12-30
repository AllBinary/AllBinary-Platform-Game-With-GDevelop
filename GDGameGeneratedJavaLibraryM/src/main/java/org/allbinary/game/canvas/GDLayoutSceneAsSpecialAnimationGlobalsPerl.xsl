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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutSceneAsSpecialAnimationGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#game
# Generated Code Do Not Modify

#LayoutGlobals name=Phase1
package org::allbinary::game::canvas::GD0SpecialAnimationGlobals;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::canvas::GDSceneGlobals';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{EMPTY_STRING} = $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{groupFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::identification::GroupFactory'} // java::lang::Object::jload('org::allbinary::game::identification::GroupFactory'))-&gt;getInstance();
    $self-&gt;{gameTickDisplayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))-&gt;getInstance();
    $self-&gt;{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))-&gt;getInstance();
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{gdNodeUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeUtil'))-&gt;getInstance();
    $self-&gt;{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))-&gt;getInstance();
    $self-&gt;{PROCESS_RELEASE} = "processReleased";
    $self-&gt;{highscoreSubmissionComplete} = 0;
    $self-&gt;{LandscapeBasesGDNode} = $self-&gt;{gdNodeUtil}-&gt;{NULL_GDNODE};
    $self-&gt;{PortraitBasesGDNode} = $self-&gt;{gdNodeUtil}-&gt;{NULL_GDNODE};
    $self-&gt;{graphics} = ($java::lang::Object::jloaded{'javax::microedition::lcdui::Graphics'} // java::lang::Object::jload('javax::microedition::lcdui::Graphics'))-&gt;new();
    $self-&gt;{ENEMY_OBJECT_GROUPS_NAME} = "Enemy";
    $self-&gt;{EnemyGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{ENEMY_OBJECT_GROUPS_NAME});
    $self-&gt;{EnemyGDGameLayerListOfList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{EnemyGDGameLayerRemoveListOfList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{EnemyCacheGDGameLayerListOfList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{EnemyGDConditionWithGroupActionsList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Invader1GDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Invader1RemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Invader1RectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{INVADER} = "Invader";
    $self-&gt;{Invader2GDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Invader2RemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Invader2RectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Invader3GDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Invader3RemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Invader3RectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{ShipGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{ShipRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{ShipRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{SHIP} = "Ship";
    $self-&gt;{BackgroundGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BackgroundRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BackgroundRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BulletGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BulletRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BulletRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{LeftGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{LeftRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{LeftRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{RightGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{RightRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{RightRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{FireGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{FireRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{FireRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{ScoreTEXTGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{ScoreTEXTRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{ScoreTEXTRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{ScoreNUMGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{ScoreNUMRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{ScoreNUMRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{UFOGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{UFORemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    $self-&gt;{UFORectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BombGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BombRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BombRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{CountGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{CountRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{CountRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BombTextNUMGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BombTextNUMRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BombTextNUMRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BaseGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BaseRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BaseRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{ShipGDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BackgroundGDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{LeftGDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{RightGDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{FireGDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{ScoreTEXTGDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{ScoreNUMGDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{CountGDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BombTextNUMGDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BaseGDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{destroyOutsideBehavior} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::behavior::DestroyOutsideBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::behavior::DestroyOutsideBehavior'))-&gt;new();
    $self-&gt;{Invader1CacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{Invader2CacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{Invader3CacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{ShipCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BackgroundCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BulletCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{LeftCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{RightCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{FireCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{ScoreTEXTCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{ScoreNUMCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{UFOCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BombCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{CountCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BombTextNUMCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BaseCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{INVADER1_OBJECT_NAME} = "Invader1";
    $self-&gt;{INVADER2_OBJECT_NAME} = "Invader2";
    $self-&gt;{INVADER3_OBJECT_NAME} = "Invader3";
    $self-&gt;{SHIP_OBJECT_NAME} = "Ship";
    $self-&gt;{BACKGROUND_OBJECT_NAME} = "Background";
    $self-&gt;{BULLET_OBJECT_NAME} = "Bullet";
    $self-&gt;{LEFT_OBJECT_NAME} = "Left";
    $self-&gt;{RIGHT_OBJECT_NAME} = "Right";
    $self-&gt;{FIRE_OBJECT_NAME} = "Fire";
    $self-&gt;{SCORETEXT_OBJECT_NAME} = "ScoreTEXT";
    $self-&gt;{SCORENUM_OBJECT_NAME} = "ScoreNUM";
    $self-&gt;{UFO_OBJECT_NAME} = "UFO";
    $self-&gt;{BOMB_OBJECT_NAME} = "Bomb";
    $self-&gt;{COUNT_OBJECT_NAME} = "Count";
    $self-&gt;{BOMBTEXTNUM_OBJECT_NAME} = "BombTextNUM";
    $self-&gt;{BASE_OBJECT_NAME} = "Base";
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{SPRITE} = $self-&gt;{gameGlobals}-&gt;{SPRITE};
    $self-&gt;{TEXTOBJECT__TEXT} = $self-&gt;{gameGlobals}-&gt;{TEXTOBJECT__TEXT};
    $self-&gt;{enemyDirection} = 0;
    $self-&gt;{enemyCount} = 0;
    $self-&gt;{delayNominator} = 0;
    $self-&gt;{enemyRow} = 0;
    $self-&gt;{invader1Count} = 0;
    $self-&gt;{invader2Count} = 0;
    $self-&gt;{invader3Count} = 0;
    $self-&gt;{UFOTime} = 0;
    $self-&gt;{bombCount} = 0;
    $self-&gt;{randomValue} = 0;
    $self-&gt;{BOMB_MAX} = 0;
    $self-&gt;{bombFrequency} = 0;
    $self-&gt;{InvaderTimerTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))-&gt;new(int((((((1000 * $self-&gt;{gdUtil}-&gt;Variable($self-&gt;{delayNominator})) &amp; 4294967295) ^ 2147483648) - 2147483648) / $self-&gt;{gdUtil}-&gt;GlobalVariable($self-&gt;{gameGlobals}-&gt;{defaultDenominator}))));
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    $self-&gt;{mouseButtonGDNode_19564} = $self-&gt;{gdNodeUtil}-&gt;{NULL_GDNODE};
    $self-&gt;{UFOTimerTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))-&gt;new((((((1000 * 15) &amp; 4294967295) ^ 2147483648) - 2147483648)));
    $self-&gt;{eventListenerInterfaceLastPoint} = ($org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener::NULL_GD_MOTION_GESTURE_EVENT_LISTENER // java::lang::Object::jstatic('org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener', 'NULL_GD_MOTION_GESTURE_EVENT_LISTENER'));
    $self-&gt;{lastPointGDNode} = $self-&gt;{gdNodeUtil}-&gt;{NULL_GDNODE};
    $self-&gt;{inUseMotionEventListIndex} = 0;
    $self-&gt;{processingMotionEventListIndex} = 0;
    $self-&gt;{motionEventListOfList} = [($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new()];
    $self-&gt;{inUseScrollingMotionEventListIndex} = 0;
    $self-&gt;{processingScrollingMotionEventListIndex} = 0;
    $self-&gt;{scrollingMotionEventListOfList} = [($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new()];
    $self-&gt;{lastMotionGestureInput} = $self-&gt;{touchMotionGestureFactory}-&gt;{NO_MOTION};
    $self-&gt;{lastScrollingMotionGestureInput} = $self-&gt;{touchMotionGestureFactory}-&gt;{NO_MOTION};
    $self-&gt;{Invader1GroupInterface} = undef unless exists $self-&gt;{Invader1GroupInterface};
    $self-&gt;{Invader2GroupInterface} = undef unless exists $self-&gt;{Invader2GroupInterface};
    $self-&gt;{Invader3GroupInterface} = undef unless exists $self-&gt;{Invader3GroupInterface};
    $self-&gt;{ShipGroupInterface} = undef unless exists $self-&gt;{ShipGroupInterface};
    $self-&gt;{BackgroundGroupInterface} = undef unless exists $self-&gt;{BackgroundGroupInterface};
    $self-&gt;{BulletGroupInterface} = undef unless exists $self-&gt;{BulletGroupInterface};
    $self-&gt;{LeftGroupInterface} = undef unless exists $self-&gt;{LeftGroupInterface};
    $self-&gt;{RightGroupInterface} = undef unless exists $self-&gt;{RightGroupInterface};
    $self-&gt;{FireGroupInterface} = undef unless exists $self-&gt;{FireGroupInterface};
    $self-&gt;{ScoreTEXTGroupInterface} = undef unless exists $self-&gt;{ScoreTEXTGroupInterface};
    $self-&gt;{ScoreNUMGroupInterface} = undef unless exists $self-&gt;{ScoreNUMGroupInterface};
    $self-&gt;{UFOGroupInterface} = undef unless exists $self-&gt;{UFOGroupInterface};
    $self-&gt;{BombGroupInterface} = undef unless exists $self-&gt;{BombGroupInterface};
    $self-&gt;{CountGroupInterface} = undef unless exists $self-&gt;{CountGroupInterface};
    $self-&gt;{BombTextNUMGroupInterface} = undef unless exists $self-&gt;{BombTextNUMGroupInterface};
    $self-&gt;{BaseGroupInterface} = undef unless exists $self-&gt;{BaseGroupInterface};
    $self-&gt;{Invader1GDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{Invader2GDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{Invader3GDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{ShipGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BackgroundGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BulletGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{LeftGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{RightGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{FireGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{ScoreTEXTGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{ScoreNUMGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{UFOGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BombGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{CountGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BombTextNUMGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BaseGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{layerManagerEventListener} = undef unless exists $self-&gt;{layerManagerEventListener};
}


sub getInstanceOrCreate {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0SpecialAnimationGlobals::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0SpecialAnimationGlobals::instance = 'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0SpecialAnimationGlobals::instance;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GD0SpecialAnimationGlobals::instance;
}


sub reset {
    my ($self) = @_;
    return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
        $self-&gt;{enemyDirection} = 0;
        $self-&gt;{enemyCount} = 0;
        $self-&gt;{delayNominator} = 0;
        $self-&gt;{enemyRow} = 0;
        $self-&gt;{invader1Count} = 0;
        $self-&gt;{invader2Count} = 0;
        $self-&gt;{invader3Count} = 0;
        $self-&gt;{UFOTime} = 0;
        $self-&gt;{bombCount} = 0;
        $self-&gt;{randomValue} = 0;
        $self-&gt;{BOMB_MAX} = 0;
        $self-&gt;{bombFrequency} = 0;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'highscoreSubmissionComplete', 'enemyDirection', 'enemyCount', 'delayNominator', 'enemyRow', 'invader1Count', 'invader2Count', 'invader3Count', 'UFOTime', 'bombCount', 'randomValue', 'BOMB_MAX', 'bombFrequency', 'inUseMotionEventListIndex', 'processingMotionEventListIndex', 'inUseScrollingMotionEventListIndex', 'processingScrollingMotionEventListIndex'} = (0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0); my $self = $class-&gt;SUPER::new();
    _init_fields($self);
        my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
        my $scaleLayout = 1;
        my $scaleTouchButtons = 1.0;
        $self-&gt;{Invader1GroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{INVADER1_OBJECT_NAME});
        $self-&gt;{Invader2GroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{INVADER2_OBJECT_NAME});
        $self-&gt;{Invader3GroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{INVADER3_OBJECT_NAME});
        $self-&gt;{ShipGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{SHIP_OBJECT_NAME});
        $self-&gt;{BackgroundGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{BACKGROUND_OBJECT_NAME});
        $self-&gt;{BulletGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{BULLET_OBJECT_NAME});
        $self-&gt;{LeftGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{LEFT_OBJECT_NAME});
        $self-&gt;{RightGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{RIGHT_OBJECT_NAME});
        $self-&gt;{FireGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{FIRE_OBJECT_NAME});
        $self-&gt;{ScoreTEXTGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{SCORETEXT_OBJECT_NAME});
        $self-&gt;{ScoreNUMGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{SCORENUM_OBJECT_NAME});
        $self-&gt;{UFOGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{UFO_OBJECT_NAME});
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        $self-&gt;{BombGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{BOMB_OBJECT_NAME});
        $self-&gt;{CountGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{COUNT_OBJECT_NAME});
        $self-&gt;{BombTextNUMGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{BOMBTEXTNUM_OBJECT_NAME});
        $self-&gt;{BaseGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{BASE_OBJECT_NAME});
        $self-&gt;{EnemyGDGameLayerListOfList}-&gt;add($self-&gt;{Invader1GDGameLayerList});
        $self-&gt;{EnemyGDGameLayerRemoveListOfList}-&gt;add($self-&gt;{Invader1RemoveList});
        $self-&gt;{EnemyCacheGDGameLayerListOfList}-&gt;add($self-&gt;{Invader1CacheGDGameLayerList});
        $self-&gt;{EnemyGDGameLayerListOfList}-&gt;add($self-&gt;{Invader2GDGameLayerList});
        $self-&gt;{EnemyGDGameLayerRemoveListOfList}-&gt;add($self-&gt;{Invader2RemoveList});
        $self-&gt;{EnemyCacheGDGameLayerListOfList}-&gt;add($self-&gt;{Invader2CacheGDGameLayerList});
        $self-&gt;{EnemyGDGameLayerListOfList}-&gt;add($self-&gt;{Invader3GDGameLayerList});
        $self-&gt;{EnemyGDGameLayerRemoveListOfList}-&gt;add($self-&gt;{Invader3RemoveList});
        $self-&gt;{EnemyCacheGDGameLayerListOfList}-&gt;add($self-&gt;{Invader3CacheGDGameLayerList});
        my $layerManagerEventHandler = ($java::lang::Object::jloaded{'org::allbinary::layer::event::LayerManagerEventHandler'} // java::lang::Object::jload('org::allbinary::layer::event::LayerManagerEventHandler'))-&gt;getInstance();
        {
        package org::allbinary::game::canvas::LayoutSceneLayerManagerEventListener;
        use strict;
        use warnings;
        use feature 'try';
        no warnings 'experimental::try';
        use parent -norequire,'org::allbinary::layer::event::LayerManagerEventListener';
        

        sub _init_fields {
            my ($self) = @_;
            $self-&gt;{gdGameGlobals} = undef unless exists $self-&gt;{gdGameGlobals};
        }
        

        sub new {
            my ($class, $gdGameGlobals) = @_;
            my $self = $class-&gt;SUPER::new();
        $self-&gt;{jcaptures} = $java::lang::Object::jcaptures;
            _init_fields($self);
                $self-&gt;{gdGameGlobals} = $gdGameGlobals;
            return $self;
        }
        

        # throws Exception
        sub onDeleteLayerManagerEvent {
            my ($self, $layerManagerEvent) = @_;
            return $self-&gt;SUPER::onDeleteLayerManagerEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::layer::event::LayerManagerEvent'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::onDeleteLayerManagerEvent');
                my $layerInterface = $layerManagerEvent-&gt;getLayerInterface();
                $self-&gt;{gdGameGlobals}-&gt;layerManagerEventListenerRemove($layerInterface);
        }
        }

        $self-&gt;{layerManagerEventListener} = do { local $java::lang::Object::jcaptures = {}; local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::LayoutSceneLayerManagerEventListener'-&gt;new($self) };
        $layerManagerEventHandler-&gt;addListener($self-&gt;{layerManagerEventListener});
    return $self;
}


sub layerManagerEventListenerRemove {
    my ($self, $layerInterface) = @_;
    return $self-&gt;SUPER::layerManagerEventListenerRemove(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::layerManagerEventListenerRemove');
        if ($self-&gt;{Invader1GDGameLayerDestroyedList}-&gt;contains($layerInterface)) {
            $self-&gt;{Invader1GDGameLayerDestroyedList}-&gt;remove($layerInterface);
            if (!($self-&gt;{Invader1CacheGDGameLayerList}-&gt;contains($layerInterface))) {
                $self-&gt;{Invader1CacheGDGameLayerList}-&gt;add($layerInterface);
            } else {
            }
        }
        if ($self-&gt;{Invader2GDGameLayerDestroyedList}-&gt;contains($layerInterface)) {
            $self-&gt;{Invader2GDGameLayerDestroyedList}-&gt;remove($layerInterface);
            if (!($self-&gt;{Invader2CacheGDGameLayerList}-&gt;contains($layerInterface))) {
                $self-&gt;{Invader2CacheGDGameLayerList}-&gt;add($layerInterface);
            } else {
            }
        }
        if ($self-&gt;{Invader3GDGameLayerDestroyedList}-&gt;contains($layerInterface)) {
            $self-&gt;{Invader3GDGameLayerDestroyedList}-&gt;remove($layerInterface);
            if (!($self-&gt;{Invader3CacheGDGameLayerList}-&gt;contains($layerInterface))) {
                $self-&gt;{Invader3CacheGDGameLayerList}-&gt;add($layerInterface);
            } else {
            }
        }
        if ($self-&gt;{ShipGDGameLayerDestroyedList}-&gt;contains($layerInterface)) {
            $self-&gt;{ShipGDGameLayerDestroyedList}-&gt;remove($layerInterface);
            if (!($self-&gt;{ShipCacheGDGameLayerList}-&gt;contains($layerInterface))) {
                $self-&gt;{ShipCacheGDGameLayerList}-&gt;add($layerInterface);
            } else {
            }
        }
        if ($self-&gt;{BackgroundGDGameLayerDestroyedList}-&gt;contains($layerInterface)) {
            $self-&gt;{BackgroundGDGameLayerDestroyedList}-&gt;remove($layerInterface);
            if (!($self-&gt;{BackgroundCacheGDGameLayerList}-&gt;contains($layerInterface))) {
                $self-&gt;{BackgroundCacheGDGameLayerList}-&gt;add($layerInterface);
            } else {
            }
        }
        if ($self-&gt;{BulletGDGameLayerDestroyedList}-&gt;contains($layerInterface)) {
            $self-&gt;{BulletGDGameLayerDestroyedList}-&gt;remove($layerInterface);
            if (!($self-&gt;{BulletCacheGDGameLayerList}-&gt;contains($layerInterface))) {
                $self-&gt;{BulletCacheGDGameLayerList}-&gt;add($layerInterface);
            } else {
            }
        }
        if ($self-&gt;{LeftGDGameLayerDestroyedList}-&gt;contains($layerInterface)) {
            $self-&gt;{LeftGDGameLayerDestroyedList}-&gt;remove($layerInterface);
            if (!($self-&gt;{LeftCacheGDGameLayerList}-&gt;contains($layerInterface))) {
                $self-&gt;{LeftCacheGDGameLayerList}-&gt;add($layerInterface);
            } else {
            }
        }
        if ($self-&gt;{RightGDGameLayerDestroyedList}-&gt;contains($layerInterface)) {
            $self-&gt;{RightGDGameLayerDestroyedList}-&gt;remove($layerInterface);
            if (!($self-&gt;{RightCacheGDGameLayerList}-&gt;contains($layerInterface))) {
                $self-&gt;{RightCacheGDGameLayerList}-&gt;add($layerInterface);
            } else {
            }
        }
        if ($self-&gt;{FireGDGameLayerDestroyedList}-&gt;contains($layerInterface)) {
            $self-&gt;{FireGDGameLayerDestroyedList}-&gt;remove($layerInterface);
            if (!($self-&gt;{FireCacheGDGameLayerList}-&gt;contains($layerInterface))) {
                $self-&gt;{FireCacheGDGameLayerList}-&gt;add($layerInterface);
            } else {
            }
        }
        if ($self-&gt;{UFOGDGameLayerDestroyedList}-&gt;contains($layerInterface)) {
            $self-&gt;{UFOGDGameLayerDestroyedList}-&gt;remove($layerInterface);
            if (!($self-&gt;{UFOCacheGDGameLayerList}-&gt;contains($layerInterface))) {
                $self-&gt;{UFOCacheGDGameLayerList}-&gt;add($layerInterface);
            } else {
            }
        }
        if ($self-&gt;{BombGDGameLayerDestroyedList}-&gt;contains($layerInterface)) {
            $self-&gt;{BombGDGameLayerDestroyedList}-&gt;remove($layerInterface);
            if (!($self-&gt;{BombCacheGDGameLayerList}-&gt;contains($layerInterface))) {
                $self-&gt;{BombCacheGDGameLayerList}-&gt;add($layerInterface);
            } else {
            }
        }
        if ($self-&gt;{BaseGDGameLayerDestroyedList}-&gt;contains($layerInterface)) {
            $self-&gt;{BaseGDGameLayerDestroyedList}-&gt;remove($layerInterface);
            if (!($self-&gt;{BaseCacheGDGameLayerList}-&gt;contains($layerInterface))) {
                $self-&gt;{BaseCacheGDGameLayerList}-&gt;add($layerInterface);
            } else {
            }
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::json::me::JSONTokener ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::animation::text::CustomTextAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::GDStructure ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::identification::GroupFactory ();
# lazy: use org::allbinary::game::input::GameInputProcessor ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::game::layer::behavior::DestroyOutsideBehavior ();
# lazy: use org::allbinary::game::layer::behavior::GDBehavior ();
# lazy: use org::allbinary::game::layer::SWTUtil ();
# lazy: use org::allbinary::game::layer::GDGameLayerStrings ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDNodes ();
# lazy: use org::allbinary::game::layout::GDNodeUtil ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener ();
use org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::event::LayerManagerEvent ();
# lazy: use org::allbinary::layer::event::LayerManagerEventHandler ();
use org::allbinary::layer::event::LayerManagerEventListener ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::event::EventListenerInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text># lazy: use org::allbinary::media::audio::Sound ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDUtil ();
use org::allbinary::game::canvas::GDSceneGlobals ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>#game
# Generated Code Do Not Modify

#LayoutGlobals name=Title
package org::allbinary::game::canvas::GD1SpecialAnimationGlobals;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::canvas::GDSceneGlobals';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{EMPTY_STRING} = $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{groupFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::identification::GroupFactory'} // java::lang::Object::jload('org::allbinary::game::identification::GroupFactory'))-&gt;getInstance();
    $self-&gt;{gameTickDisplayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))-&gt;getInstance();
    $self-&gt;{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))-&gt;getInstance();
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{gdNodeUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeUtil'))-&gt;getInstance();
    $self-&gt;{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))-&gt;getInstance();
    $self-&gt;{PROCESS_RELEASE} = "processReleased";
    $self-&gt;{highscoreSubmissionComplete} = 0;
    $self-&gt;{graphics} = ($java::lang::Object::jloaded{'javax::microedition::lcdui::Graphics'} // java::lang::Object::jload('javax::microedition::lcdui::Graphics'))-&gt;new();
    $self-&gt;{BackgroundGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BackgroundRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BackgroundRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{TitleGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{TitleRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{TitleRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Instruction1GDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Instruction1RemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Instruction1RectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Instruction2GDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Instruction2RemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Instruction2RectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Instruction1bGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Instruction1bRemoveList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Instruction1bRectangleList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{BackgroundGDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{TitleGDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{Instruction1GDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{Instruction2GDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{Instruction1bGDInstanceGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BackgroundCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{TitleCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{Instruction1CacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{Instruction2CacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{Instruction1bCacheGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{BACKGROUND_OBJECT_NAME} = "Background";
    $self-&gt;{TITLE_OBJECT_NAME} = "Title";
    $self-&gt;{INSTRUCTION1_OBJECT_NAME} = "Instruction1";
    $self-&gt;{INSTRUCTION2_OBJECT_NAME} = "Instruction2";
    $self-&gt;{INSTRUCTION1B_OBJECT_NAME} = "Instruction1b";
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{SPRITE} = $self-&gt;{gameGlobals}-&gt;{SPRITE};
    $self-&gt;{TEXTOBJECT__TEXT} = $self-&gt;{gameGlobals}-&gt;{TEXTOBJECT__TEXT};
    $self-&gt;{mouseButtonGDNode_22392} = $self-&gt;{gdNodeUtil}-&gt;{NULL_GDNODE};
    $self-&gt;{eventListenerInterfaceLastPoint} = ($org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener::NULL_GD_MOTION_GESTURE_EVENT_LISTENER // java::lang::Object::jstatic('org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener', 'NULL_GD_MOTION_GESTURE_EVENT_LISTENER'));
    $self-&gt;{lastPointGDNode} = $self-&gt;{gdNodeUtil}-&gt;{NULL_GDNODE};
    $self-&gt;{inUseMotionEventListIndex} = 0;
    $self-&gt;{processingMotionEventListIndex} = 0;
    $self-&gt;{motionEventListOfList} = [($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new()];
    $self-&gt;{inUseScrollingMotionEventListIndex} = 0;
    $self-&gt;{processingScrollingMotionEventListIndex} = 0;
    $self-&gt;{scrollingMotionEventListOfList} = [($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new()];
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    $self-&gt;{lastMotionGestureInput} = $self-&gt;{touchMotionGestureFactory}-&gt;{NO_MOTION};
    $self-&gt;{lastScrollingMotionGestureInput} = $self-&gt;{touchMotionGestureFactory}-&gt;{NO_MOTION};
    $self-&gt;{BackgroundGroupInterface} = undef unless exists $self-&gt;{BackgroundGroupInterface};
    $self-&gt;{TitleGroupInterface} = undef unless exists $self-&gt;{TitleGroupInterface};
    $self-&gt;{Instruction1GroupInterface} = undef unless exists $self-&gt;{Instruction1GroupInterface};
    $self-&gt;{Instruction2GroupInterface} = undef unless exists $self-&gt;{Instruction2GroupInterface};
    $self-&gt;{Instruction1bGroupInterface} = undef unless exists $self-&gt;{Instruction1bGroupInterface};
    $self-&gt;{BackgroundGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{TitleGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{Instruction1GDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{Instruction2GDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{Instruction1bGDGameLayerDestroyedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayList'} // java::lang::Object::jload('org::allbinary::util::BasicArrayList'))-&gt;new($self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY});
    $self-&gt;{layerManagerEventListener} = undef unless exists $self-&gt;{layerManagerEventListener};
}


sub getInstanceOrCreate {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1SpecialAnimationGlobals::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1SpecialAnimationGlobals::instance = 'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD1SpecialAnimationGlobals::instance;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GD1SpecialAnimationGlobals::instance;
}


sub reset {
    my ($self) = @_;
    return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'highscoreSubmissionComplete', 'inUseMotionEventListIndex', 'processingMotionEventListIndex', 'inUseScrollingMotionEventListIndex', 'processingScrollingMotionEventListIndex'} = (0, 0, 0, 0, 0); my $self = $class-&gt;SUPER::new();
    _init_fields($self);
        my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale};
        my $scaleLayout = 1;
        my $scaleTouchButtons = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
        $self-&gt;{BackgroundGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{BACKGROUND_OBJECT_NAME});
        $self-&gt;{TitleGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{TITLE_OBJECT_NAME});
        $self-&gt;{Instruction1GroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{INSTRUCTION1_OBJECT_NAME});
        $self-&gt;{Instruction2GroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{INSTRUCTION2_OBJECT_NAME});
        $self-&gt;{Instruction1bGroupInterface} = $self-&gt;{groupFactory}-&gt;getNextGroupByName($self-&gt;{INSTRUCTION1B_OBJECT_NAME});
        my $layerManagerEventHandler = ($java::lang::Object::jloaded{'org::allbinary::layer::event::LayerManagerEventHandler'} // java::lang::Object::jload('org::allbinary::layer::event::LayerManagerEventHandler'))-&gt;getInstance();
        {
        package org::allbinary::game::canvas::LayoutSceneLayerManagerEventListener;
        use strict;
        use warnings;
        use feature 'try';
        no warnings 'experimental::try';
        use parent -norequire,'org::allbinary::layer::event::LayerManagerEventListener';
        

        sub _init_fields {
            my ($self) = @_;
            $self-&gt;{gdGameGlobals} = undef unless exists $self-&gt;{gdGameGlobals};
        }
        

        sub new {
            my ($class, $gdGameGlobals) = @_;
            my $self = $class-&gt;SUPER::new();
        $self-&gt;{jcaptures} = $java::lang::Object::jcaptures;
            _init_fields($self);
                $self-&gt;{gdGameGlobals} = $gdGameGlobals;
            return $self;
        }
        

        # throws Exception
        sub onDeleteLayerManagerEvent {
            my ($self, $layerManagerEvent) = @_;
            return $self-&gt;SUPER::onDeleteLayerManagerEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::layer::event::LayerManagerEvent'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::onDeleteLayerManagerEvent');
                my $layerInterface = $layerManagerEvent-&gt;getLayerInterface();
                $self-&gt;{gdGameGlobals}-&gt;layerManagerEventListenerRemove($layerInterface);
        }
        }

        $self-&gt;{layerManagerEventListener} = do { local $java::lang::Object::jcaptures = {}; local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::LayoutSceneLayerManagerEventListener'-&gt;new($self) };
        $layerManagerEventHandler-&gt;addListener($self-&gt;{layerManagerEventListener});
    return $self;
}


sub layerManagerEventListenerRemove {
    my ($self, $layerInterface) = @_;
    return $self-&gt;SUPER::layerManagerEventListenerRemove(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::layerManagerEventListenerRemove');
        if ($self-&gt;{BackgroundGDGameLayerDestroyedList}-&gt;contains($layerInterface)) {
            $self-&gt;{BackgroundGDGameLayerDestroyedList}-&gt;remove($layerInterface);
            if (!($self-&gt;{BackgroundCacheGDGameLayerList}-&gt;contains($layerInterface))) {
                $self-&gt;{BackgroundCacheGDGameLayerList}-&gt;add($layerInterface);
            } else {
            }
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::json::me::JSONTokener ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::animation::text::CustomTextAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::GDStructure ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::identification::GroupFactory ();
# lazy: use org::allbinary::game::input::GameInputProcessor ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::game::layer::behavior::DestroyOutsideBehavior ();
# lazy: use org::allbinary::game::layer::behavior::GDBehavior ();
# lazy: use org::allbinary::game::layer::SWTUtil ();
# lazy: use org::allbinary::game::layer::GDGameLayerStrings ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDNodes ();
# lazy: use org::allbinary::game::layout::GDNodeUtil ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener ();
use org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::event::LayerManagerEvent ();
# lazy: use org::allbinary::layer::event::LayerManagerEventHandler ();
use org::allbinary::layer::event::LayerManagerEventListener ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::event::EventListenerInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::media::audio::Sound ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDUtil ();
use org::allbinary::game::canvas::GDSceneGlobals ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
