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
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify

#CreateInstance name=Phase1
package org::allbinary::game::canvas::GD0Game0CreateInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0Game0CreateInstance::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0Game0CreateInstance::instance = 'org::allbinary::game::canvas::GD0Game0CreateInstance'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0Game0CreateInstance::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = 1.0;
            my $baseLayerScale = $scale;
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
            my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
            if (1) {
                my $width = $imageResources-&gt;{ShipRectangle}-&gt;getWidth();
                my $height = $imageResources-&gt;{ShipRectangle}-&gt;getHeight();
                my $customScale = 1.0;
                my $tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * $baseLayerScale;
                my $tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * $baseLayerScale;
                my $ShipX = java::lang::Object::jd2i($tempX);
                my $ShipY = java::lang::Object::jd2i($tempY);
                if (java::lang::Object::jsame($self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                    $self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;ensureCapacity(1);
                }
                my $Ship = $self-&gt;{gdObjectsFactory}-&gt;{ShipGDObjectFactory}-&gt;get($width, $height, $self-&gt;{globals}-&gt;{SHIP_OBJECT_NAME});
                $Ship-&gt;set(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING}, $ShipX, $ShipY, </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>);
                $Ship-&gt;{customScale} = $customScale;
                my $index = $self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;size();
                my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
                my $ShipGDGameLayer = $resources-&gt;{ShipGDGameLayerFactory}-&gt;create(0, java::lang::Object::jstring($stringBuilder-&gt;append($self-&gt;{globals}-&gt;{SHIP_OBJECT_NAME})-&gt;append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance()-&gt;{UNDERSCORE})-&gt;appendint($index)), $Ship, $scale, $scale, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
                $ShipGDGameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
                $self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;add($ShipGDGameLayer);
                $self-&gt;{globals}-&gt;{ShipGDInstanceGDGameLayerList}-&gt;add($ShipGDGameLayer);
                $ShipGDGameLayer-&gt;updateGDObject($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                $allBinaryGameLayerManager-&gt;insert($ShipGDGameLayer);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify

#CreateInstance name=Phase1
package org::allbinary::game::canvas::GD0Game1CreateInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0Game1CreateInstance::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0Game1CreateInstance::instance = 'org::allbinary::game::canvas::GD0Game1CreateInstance'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0Game1CreateInstance::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = 1.0;
            my $baseLayerScale = $scale;
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
            my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
            if (1) {
                my $width = 128;
                my $height = 128;
                my $customScale = 1.0;
                my $tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * $baseLayerScale;
                my $tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * $baseLayerScale;
                my $LeftX = java::lang::Object::jd2i($tempX);
                my $LeftY = java::lang::Object::jd2i($tempY);
                if (java::lang::Object::jsame($self-&gt;{globals}-&gt;{LeftGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                    $self-&gt;{globals}-&gt;{LeftGDGameLayerList}-&gt;ensureCapacity(1);
                }
                my $Left = $self-&gt;{gdObjectsFactory}-&gt;{LeftGDObjectFactory}-&gt;get($width, $height, $self-&gt;{globals}-&gt;{LEFT_OBJECT_NAME});
                $Left-&gt;set(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING}, $LeftX, $LeftY, 604);
                $Left-&gt;{customScale} = $customScale;
                my $index = $self-&gt;{globals}-&gt;{LeftGDGameLayerList}-&gt;size();
                my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
                my $LeftGDGameLayer = $resources-&gt;{LeftGDGameLayerFactory}-&gt;create(0, java::lang::Object::jstring($stringBuilder-&gt;append($self-&gt;{globals}-&gt;{LEFT_OBJECT_NAME})-&gt;append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance()-&gt;{UNDERSCORE})-&gt;appendint($index)), $Left, $scale, $scale, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
                $LeftGDGameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
                $self-&gt;{globals}-&gt;{LeftGDGameLayerList}-&gt;add($LeftGDGameLayer);
                $self-&gt;{globals}-&gt;{LeftGDInstanceGDGameLayerList}-&gt;add($LeftGDGameLayer);
                $LeftGDGameLayer-&gt;updateGDObject($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                $allBinaryGameLayerManager-&gt;insert($LeftGDGameLayer);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify

#CreateInstance name=Phase1
package org::allbinary::game::canvas::GD0Game2CreateInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0Game2CreateInstance::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0Game2CreateInstance::instance = 'org::allbinary::game::canvas::GD0Game2CreateInstance'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0Game2CreateInstance::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = 1.0;
            my $baseLayerScale = $scale;
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
            my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
            if (1) {
                my $width = 128;
                my $height = 128;
                my $customScale = 1.0;
                my $tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * $baseLayerScale;
                my $tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * $baseLayerScale;
                my $RightX = java::lang::Object::jd2i($tempX);
                my $RightY = java::lang::Object::jd2i($tempY);
                if (java::lang::Object::jsame($self-&gt;{globals}-&gt;{RightGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                    $self-&gt;{globals}-&gt;{RightGDGameLayerList}-&gt;ensureCapacity(1);
                }
                my $Right = $self-&gt;{gdObjectsFactory}-&gt;{RightGDObjectFactory}-&gt;get($width, $height, $self-&gt;{globals}-&gt;{RIGHT_OBJECT_NAME});
                $Right-&gt;set(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING}, $RightX, $RightY, 604);
                $Right-&gt;{customScale} = $customScale;
                my $index = $self-&gt;{globals}-&gt;{RightGDGameLayerList}-&gt;size();
                my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
                my $RightGDGameLayer = $resources-&gt;{RightGDGameLayerFactory}-&gt;create(0, java::lang::Object::jstring($stringBuilder-&gt;append($self-&gt;{globals}-&gt;{RIGHT_OBJECT_NAME})-&gt;append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance()-&gt;{UNDERSCORE})-&gt;appendint($index)), $Right, $scale, $scale, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
                $RightGDGameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
                $self-&gt;{globals}-&gt;{RightGDGameLayerList}-&gt;add($RightGDGameLayer);
                $self-&gt;{globals}-&gt;{RightGDInstanceGDGameLayerList}-&gt;add($RightGDGameLayer);
                $RightGDGameLayer-&gt;updateGDObject($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                $allBinaryGameLayerManager-&gt;insert($RightGDGameLayer);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify

#CreateInstance name=Phase1
package org::allbinary::game::canvas::GD0Game3CreateInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0Game3CreateInstance::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0Game3CreateInstance::instance = 'org::allbinary::game::canvas::GD0Game3CreateInstance'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0Game3CreateInstance::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = 1.0;
            my $baseLayerScale = $scale;
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
            my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
            if (1) {
                my $width = 128;
                my $height = 128;
                my $customScale = 1.0;
                my $tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * $baseLayerScale;
                my $tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * $baseLayerScale;
                my $FireX = java::lang::Object::jd2i($tempX);
                my $FireY = java::lang::Object::jd2i($tempY);
                if (java::lang::Object::jsame($self-&gt;{globals}-&gt;{FireGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                    $self-&gt;{globals}-&gt;{FireGDGameLayerList}-&gt;ensureCapacity(1);
                }
                my $Fire = $self-&gt;{gdObjectsFactory}-&gt;{FireGDObjectFactory}-&gt;get($width, $height, $self-&gt;{globals}-&gt;{FIRE_OBJECT_NAME});
                $Fire-&gt;set(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING}, $FireX, $FireY, 604);
                $Fire-&gt;{customScale} = $customScale;
                my $index = $self-&gt;{globals}-&gt;{FireGDGameLayerList}-&gt;size();
                my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
                my $FireGDGameLayer = $resources-&gt;{FireGDGameLayerFactory}-&gt;create(0, java::lang::Object::jstring($stringBuilder-&gt;append($self-&gt;{globals}-&gt;{FIRE_OBJECT_NAME})-&gt;append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance()-&gt;{UNDERSCORE})-&gt;appendint($index)), $Fire, $scale, $scale, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
                $FireGDGameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
                $self-&gt;{globals}-&gt;{FireGDGameLayerList}-&gt;add($FireGDGameLayer);
                $self-&gt;{globals}-&gt;{FireGDInstanceGDGameLayerList}-&gt;add($FireGDGameLayer);
                $FireGDGameLayer-&gt;updateGDObject($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                $allBinaryGameLayerManager-&gt;insert($FireGDGameLayer);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify

#CreateInstance name=Phase1
package org::allbinary::game::canvas::GD0Game4CreateInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0Game4CreateInstance::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0Game4CreateInstance::instance = 'org::allbinary::game::canvas::GD0Game4CreateInstance'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0Game4CreateInstance::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = 1.0;
            my $baseLayerScale = $scale;
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
            my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
            if (1) {
                my $width = $imageResources-&gt;{CountRectangle}-&gt;getWidth();
                my $height = $imageResources-&gt;{CountRectangle}-&gt;getHeight();
                my $customScale = 1.0;
                my $tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * $baseLayerScale;
                my $tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * $baseLayerScale;
                my $CountX = java::lang::Object::jd2i($tempX);
                my $CountY = java::lang::Object::jd2i($tempY);
                if (java::lang::Object::jsame($self-&gt;{globals}-&gt;{CountGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                    $self-&gt;{globals}-&gt;{CountGDGameLayerList}-&gt;ensureCapacity(1);
                }
                my $Count = $self-&gt;{gdObjectsFactory}-&gt;{CountGDObjectFactory}-&gt;get($width, $height, $self-&gt;{globals}-&gt;{COUNT_OBJECT_NAME});
                $Count-&gt;set(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING}, $CountX, $CountY, </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>);
                $Count-&gt;{customScale} = $customScale;
                my $index = $self-&gt;{globals}-&gt;{CountGDGameLayerList}-&gt;size();
                my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
                my $CountGDGameLayer = $resources-&gt;{CountGDGameLayerFactory}-&gt;create(0, java::lang::Object::jstring($stringBuilder-&gt;append($self-&gt;{globals}-&gt;{COUNT_OBJECT_NAME})-&gt;append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance()-&gt;{UNDERSCORE})-&gt;appendint($index)), $Count, $scale, $scale, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
                $CountGDGameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
                $self-&gt;{globals}-&gt;{CountGDGameLayerList}-&gt;add($CountGDGameLayer);
                $self-&gt;{globals}-&gt;{CountGDInstanceGDGameLayerList}-&gt;add($CountGDGameLayer);
                $CountGDGameLayer-&gt;updateGDObject($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                $allBinaryGameLayerManager-&gt;insert($CountGDGameLayer);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify

#CreateInstance name=Phase1
package org::allbinary::game::canvas::GD0Game5CreateInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0Game5CreateInstance::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0Game5CreateInstance::instance = 'org::allbinary::game::canvas::GD0Game5CreateInstance'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0Game5CreateInstance::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = 1.0;
            my $baseLayerScale = $scale;
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
            my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
            if (1) {
                my $width = 89;
                my $height = 20;
                my $customScale = 1.0;
                my $tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * $baseLayerScale;
                my $tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * $baseLayerScale;
                my $ScoreNUMX = java::lang::Object::jd2i($tempX);
                my $ScoreNUMY = java::lang::Object::jd2i($tempY);
                if (java::lang::Object::jsame($self-&gt;{globals}-&gt;{ScoreNUMGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                    $self-&gt;{globals}-&gt;{ScoreNUMGDGameLayerList}-&gt;ensureCapacity(1);
                }
                my $ScoreNUM = $self-&gt;{gdObjectsFactory}-&gt;{ScoreNUMGDObjectFactory}-&gt;get($width, $height, $self-&gt;{globals}-&gt;{SCORENUM_OBJECT_NAME});
                $ScoreNUM-&gt;set(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING}, $ScoreNUMX, $ScoreNUMY, </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>);
                $ScoreNUM-&gt;{customScale} = $customScale;
                my $index = $self-&gt;{globals}-&gt;{ScoreNUMGDGameLayerList}-&gt;size();
                my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
                my $ScoreNUMGDGameLayer = $resources-&gt;{ScoreNUMGDGameLayerFactory}-&gt;create(0, java::lang::Object::jstring($stringBuilder-&gt;append($self-&gt;{globals}-&gt;{SCORENUM_OBJECT_NAME})-&gt;append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance()-&gt;{UNDERSCORE})-&gt;appendint($index)), $ScoreNUM, $scale, $scale, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
                $ScoreNUMGDGameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
                $self-&gt;{globals}-&gt;{ScoreNUMGDGameLayerList}-&gt;add($ScoreNUMGDGameLayer);
                $self-&gt;{globals}-&gt;{ScoreNUMGDInstanceGDGameLayerList}-&gt;add($ScoreNUMGDGameLayer);
                $ScoreNUMGDGameLayer-&gt;updateGDObject($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                $allBinaryGameLayerManager-&gt;insert($ScoreNUMGDGameLayer);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify

#CreateInstance name=Phase1
package org::allbinary::game::canvas::GD0Game6CreateInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0Game6CreateInstance::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0Game6CreateInstance::instance = 'org::allbinary::game::canvas::GD0Game6CreateInstance'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0Game6CreateInstance::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = 1.0;
            my $baseLayerScale = $scale;
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
            my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
            if (1) {
                my $width = $imageResources-&gt;{ScoreTEXTRectangle}-&gt;getWidth();
                my $height = $imageResources-&gt;{ScoreTEXTRectangle}-&gt;getHeight();
                my $customScale = 1.0;
                my $tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * $baseLayerScale;
                my $tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * $baseLayerScale;
                my $ScoreTEXTX = java::lang::Object::jd2i($tempX);
                my $ScoreTEXTY = java::lang::Object::jd2i($tempY);
                if (java::lang::Object::jsame($self-&gt;{globals}-&gt;{ScoreTEXTGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                    $self-&gt;{globals}-&gt;{ScoreTEXTGDGameLayerList}-&gt;ensureCapacity(1);
                }
                my $ScoreTEXT = $self-&gt;{gdObjectsFactory}-&gt;{ScoreTEXTGDObjectFactory}-&gt;get($width, $height, $self-&gt;{globals}-&gt;{SCORETEXT_OBJECT_NAME});
                $ScoreTEXT-&gt;set(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING}, $ScoreTEXTX, $ScoreTEXTY, </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>);
                $ScoreTEXT-&gt;{customScale} = $customScale;
                my $index = $self-&gt;{globals}-&gt;{ScoreTEXTGDGameLayerList}-&gt;size();
                my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
                my $ScoreTEXTGDGameLayer = $resources-&gt;{ScoreTEXTGDGameLayerFactory}-&gt;create(0, java::lang::Object::jstring($stringBuilder-&gt;append($self-&gt;{globals}-&gt;{SCORETEXT_OBJECT_NAME})-&gt;append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance()-&gt;{UNDERSCORE})-&gt;appendint($index)), $ScoreTEXT, $scale, $scale, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
                $ScoreTEXTGDGameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
                $self-&gt;{globals}-&gt;{ScoreTEXTGDGameLayerList}-&gt;add($ScoreTEXTGDGameLayer);
                $self-&gt;{globals}-&gt;{ScoreTEXTGDInstanceGDGameLayerList}-&gt;add($ScoreTEXTGDGameLayer);
                $ScoreTEXTGDGameLayer-&gt;updateGDObject($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                $allBinaryGameLayerManager-&gt;insert($ScoreTEXTGDGameLayer);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify

#CreateInstance name=Phase1
package org::allbinary::game::canvas::GD0Game7CreateInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0Game7CreateInstance::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0Game7CreateInstance::instance = 'org::allbinary::game::canvas::GD0Game7CreateInstance'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0Game7CreateInstance::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = 1.0;
            my $baseLayerScale = $scale;
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
            my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
            if (1) {
                my $width = $imageResources-&gt;{BombTextNUMRectangle}-&gt;getWidth();
                my $height = $imageResources-&gt;{BombTextNUMRectangle}-&gt;getHeight();
                my $customScale = 1.0;
                my $tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * $baseLayerScale;
                my $tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * $baseLayerScale;
                my $BombTextNUMX = java::lang::Object::jd2i($tempX);
                my $BombTextNUMY = java::lang::Object::jd2i($tempY);
                if (java::lang::Object::jsame($self-&gt;{globals}-&gt;{BombTextNUMGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                    $self-&gt;{globals}-&gt;{BombTextNUMGDGameLayerList}-&gt;ensureCapacity(1);
                }
                my $BombTextNUM = $self-&gt;{gdObjectsFactory}-&gt;{BombTextNUMGDObjectFactory}-&gt;get($width, $height, $self-&gt;{globals}-&gt;{BOMBTEXTNUM_OBJECT_NAME});
                $BombTextNUM-&gt;set(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING}, $BombTextNUMX, $BombTextNUMY, </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>);
                $BombTextNUM-&gt;{customScale} = $customScale;
                my $index = $self-&gt;{globals}-&gt;{BombTextNUMGDGameLayerList}-&gt;size();
                my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
                my $BombTextNUMGDGameLayer = $resources-&gt;{BombTextNUMGDGameLayerFactory}-&gt;create(0, java::lang::Object::jstring($stringBuilder-&gt;append($self-&gt;{globals}-&gt;{BOMBTEXTNUM_OBJECT_NAME})-&gt;append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance()-&gt;{UNDERSCORE})-&gt;appendint($index)), $BombTextNUM, $scale, $scale, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
                $BombTextNUMGDGameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
                $self-&gt;{globals}-&gt;{BombTextNUMGDGameLayerList}-&gt;add($BombTextNUMGDGameLayer);
                $self-&gt;{globals}-&gt;{BombTextNUMGDInstanceGDGameLayerList}-&gt;add($BombTextNUMGDGameLayer);
                $BombTextNUMGDGameLayer-&gt;updateGDObject($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                $allBinaryGameLayerManager-&gt;insert($BombTextNUMGDGameLayer);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify

#CreateInstance name=Phase1
package org::allbinary::game::canvas::GD0Game8CreateInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0Game8CreateInstance::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0Game8CreateInstance::instance = 'org::allbinary::game::canvas::GD0Game8CreateInstance'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0Game8CreateInstance::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = 1.0;
            my $baseLayerScale = $scale;
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
            my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
            if (1) {
                my $width = 1000;
                my $height = 600;
                my $customScale = 1.0;
                my $tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> * $baseLayerScale;
                my $tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> * $baseLayerScale;
                my $BackgroundX = java::lang::Object::jd2i($tempX);
                my $BackgroundY = java::lang::Object::jd2i($tempY);
                if (java::lang::Object::jsame($self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                    $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;ensureCapacity(1);
                }
                my $Background = $self-&gt;{gdObjectsFactory}-&gt;{BackgroundGDObjectFactory}-&gt;get($width, $height, $self-&gt;{globals}-&gt;{BACKGROUND_OBJECT_NAME});
                $Background-&gt;set(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING}, $BackgroundX, $BackgroundY, 0);
                $Background-&gt;{customScale} = $customScale;
                my $index = $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;size();
                my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
                my $BackgroundGDGameLayer = $resources-&gt;{BackgroundGDGameLayerFactory}-&gt;create(0, java::lang::Object::jstring($stringBuilder-&gt;append($self-&gt;{globals}-&gt;{BACKGROUND_OBJECT_NAME})-&gt;append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance()-&gt;{UNDERSCORE})-&gt;appendint($index)), $Background, $scale, $scale, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
                $BackgroundGDGameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
                $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;add($BackgroundGDGameLayer);
                $self-&gt;{globals}-&gt;{BackgroundGDInstanceGDGameLayerList}-&gt;add($BackgroundGDGameLayer);
                $BackgroundGDGameLayer-&gt;updateGDObject($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                $allBinaryGameLayerManager-&gt;insert($BackgroundGDGameLayer);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify

#CreateInstance name=Title
package org::allbinary::game::canvas::GD1Game0CreateInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1Game0CreateInstance::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1Game0CreateInstance::instance = 'org::allbinary::game::canvas::GD1Game0CreateInstance'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD1Game0CreateInstance::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
            my $baseLayerScale = $scale;
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
            my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
            if (1) {
                my $width = 339;
                my $height = 40;
                my $customScale = 1.0;
                my $tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * $baseLayerScale;
                my $tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * $baseLayerScale;
                my $TitleX = java::lang::Object::jd2i($tempX);
                my $TitleY = java::lang::Object::jd2i($tempY);
                if (java::lang::Object::jsame($self-&gt;{globals}-&gt;{TitleGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                    $self-&gt;{globals}-&gt;{TitleGDGameLayerList}-&gt;ensureCapacity(1);
                }
                my $Title = $self-&gt;{gdObjectsFactory}-&gt;{TitleGDObjectFactory}-&gt;get($width, $height, $self-&gt;{globals}-&gt;{TITLE_OBJECT_NAME});
                $Title-&gt;set(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING}, $TitleX, $TitleY, </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>);
                $Title-&gt;{customScale} = $customScale;
                my $index = $self-&gt;{globals}-&gt;{TitleGDGameLayerList}-&gt;size();
                my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
                my $TitleGDGameLayer = $resources-&gt;{TitleGDGameLayerFactory}-&gt;create(1, java::lang::Object::jstring($stringBuilder-&gt;append($self-&gt;{globals}-&gt;{TITLE_OBJECT_NAME})-&gt;append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance()-&gt;{UNDERSCORE})-&gt;appendint($index)), $Title, $scale, $scale, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
                $TitleGDGameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
                $self-&gt;{globals}-&gt;{TitleGDGameLayerList}-&gt;add($TitleGDGameLayer);
                $self-&gt;{globals}-&gt;{TitleGDInstanceGDGameLayerList}-&gt;add($TitleGDGameLayer);
                $TitleGDGameLayer-&gt;updateGDObject($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                $allBinaryGameLayerManager-&gt;insert($TitleGDGameLayer);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD1GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify

#CreateInstance name=Title
package org::allbinary::game::canvas::GD1Game1CreateInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1Game1CreateInstance::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1Game1CreateInstance::instance = 'org::allbinary::game::canvas::GD1Game1CreateInstance'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD1Game1CreateInstance::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
            my $baseLayerScale = $scale;
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
            my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
            if (1) {
                my $width = $imageResources-&gt;{Instruction2Rectangle}-&gt;getWidth();
                my $height = $imageResources-&gt;{Instruction2Rectangle}-&gt;getHeight();
                my $customScale = 1.0;
                my $tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * $baseLayerScale;
                my $tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * $baseLayerScale;
                my $Instruction2X = java::lang::Object::jd2i($tempX);
                my $Instruction2Y = java::lang::Object::jd2i($tempY);
                if (java::lang::Object::jsame($self-&gt;{globals}-&gt;{Instruction2GDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                    $self-&gt;{globals}-&gt;{Instruction2GDGameLayerList}-&gt;ensureCapacity(1);
                }
                my $Instruction2 = $self-&gt;{gdObjectsFactory}-&gt;{Instruction2GDObjectFactory}-&gt;get($width, $height, $self-&gt;{globals}-&gt;{INSTRUCTION2_OBJECT_NAME});
                $Instruction2-&gt;set(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING}, $Instruction2X, $Instruction2Y, </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>);
                $Instruction2-&gt;{customScale} = $customScale;
                my $index = $self-&gt;{globals}-&gt;{Instruction2GDGameLayerList}-&gt;size();
                my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
                my $Instruction2GDGameLayer = $resources-&gt;{Instruction2GDGameLayerFactory}-&gt;create(1, java::lang::Object::jstring($stringBuilder-&gt;append($self-&gt;{globals}-&gt;{INSTRUCTION2_OBJECT_NAME})-&gt;append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance()-&gt;{UNDERSCORE})-&gt;appendint($index)), $Instruction2, $scale, $scale, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
                $Instruction2GDGameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
                $self-&gt;{globals}-&gt;{Instruction2GDGameLayerList}-&gt;add($Instruction2GDGameLayer);
                $self-&gt;{globals}-&gt;{Instruction2GDInstanceGDGameLayerList}-&gt;add($Instruction2GDGameLayer);
                $Instruction2GDGameLayer-&gt;updateGDObject($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                $allBinaryGameLayerManager-&gt;insert($Instruction2GDGameLayer);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD1GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify

#CreateInstance name=Title
package org::allbinary::game::canvas::GD1Game2CreateInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1Game2CreateInstance::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1Game2CreateInstance::instance = 'org::allbinary::game::canvas::GD1Game2CreateInstance'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD1Game2CreateInstance::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
            my $baseLayerScale = $scale;
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
            my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
            if (1) {
                my $width = 1077;
                my $height = 557;
                my $customScale = 1.0;
                my $tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> * $baseLayerScale;
                my $tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> * $baseLayerScale;
                my $BackgroundX = java::lang::Object::jd2i($tempX);
                my $BackgroundY = java::lang::Object::jd2i($tempY);
                if (java::lang::Object::jsame($self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                    $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;ensureCapacity(1);
                }
                my $Background = $self-&gt;{gdObjectsFactory}-&gt;{BackgroundGDObjectFactory}-&gt;get($width, $height, $self-&gt;{globals}-&gt;{BACKGROUND_OBJECT_NAME});
                $Background-&gt;set(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING}, $BackgroundX, $BackgroundY, 197);
                $Background-&gt;{customScale} = $customScale;
                my $index = $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;size();
                my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
                my $BackgroundGDGameLayer = $resources-&gt;{BackgroundGDGameLayerFactory}-&gt;create(1, java::lang::Object::jstring($stringBuilder-&gt;append($self-&gt;{globals}-&gt;{BACKGROUND_OBJECT_NAME})-&gt;append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance()-&gt;{UNDERSCORE})-&gt;appendint($index)), $Background, $scale, $scale, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
                $BackgroundGDGameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
                $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;add($BackgroundGDGameLayer);
                $self-&gt;{globals}-&gt;{BackgroundGDInstanceGDGameLayerList}-&gt;add($BackgroundGDGameLayer);
                $BackgroundGDGameLayer-&gt;updateGDObject($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                $allBinaryGameLayerManager-&gt;insert($BackgroundGDGameLayer);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD1GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify

#CreateInstance name=Title
package org::allbinary::game::canvas::GD1Game3CreateInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1Game3CreateInstance::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1Game3CreateInstance::instance = 'org::allbinary::game::canvas::GD1Game3CreateInstance'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD1Game3CreateInstance::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
            my $baseLayerScale = $scale;
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
            my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
            if (1) {
                my $width = $imageResources-&gt;{Instruction1Rectangle}-&gt;getWidth();
                my $height = $imageResources-&gt;{Instruction1Rectangle}-&gt;getHeight();
                my $customScale = 1.0;
                my $tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * $baseLayerScale;
                my $tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * $baseLayerScale;
                my $Instruction1X = java::lang::Object::jd2i($tempX);
                my $Instruction1Y = java::lang::Object::jd2i($tempY);
                if (java::lang::Object::jsame($self-&gt;{globals}-&gt;{Instruction1GDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                    $self-&gt;{globals}-&gt;{Instruction1GDGameLayerList}-&gt;ensureCapacity(1);
                }
                my $Instruction1 = $self-&gt;{gdObjectsFactory}-&gt;{Instruction1GDObjectFactory}-&gt;get($width, $height, $self-&gt;{globals}-&gt;{INSTRUCTION1_OBJECT_NAME});
                $Instruction1-&gt;set(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING}, $Instruction1X, $Instruction1Y, </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>);
                $Instruction1-&gt;{customScale} = $customScale;
                my $index = $self-&gt;{globals}-&gt;{Instruction1GDGameLayerList}-&gt;size();
                my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
                my $Instruction1GDGameLayer = $resources-&gt;{Instruction1GDGameLayerFactory}-&gt;create(1, java::lang::Object::jstring($stringBuilder-&gt;append($self-&gt;{globals}-&gt;{INSTRUCTION1_OBJECT_NAME})-&gt;append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance()-&gt;{UNDERSCORE})-&gt;appendint($index)), $Instruction1, $scale, $scale, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
                $Instruction1GDGameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
                $self-&gt;{globals}-&gt;{Instruction1GDGameLayerList}-&gt;add($Instruction1GDGameLayer);
                $self-&gt;{globals}-&gt;{Instruction1GDInstanceGDGameLayerList}-&gt;add($Instruction1GDGameLayer);
                $Instruction1GDGameLayer-&gt;updateGDObject($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                $allBinaryGameLayerManager-&gt;insert($Instruction1GDGameLayer);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD1GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify

#CreateInstance name=Title
package org::allbinary::game::canvas::GD1Game4CreateInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1Game4CreateInstance::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1Game4CreateInstance::instance = 'org::allbinary::game::canvas::GD1Game4CreateInstance'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD1Game4CreateInstance::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
            my $baseLayerScale = $scale;
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
            my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
            if (1) {
                my $width = $imageResources-&gt;{Instruction1bRectangle}-&gt;getWidth();
                my $height = $imageResources-&gt;{Instruction1bRectangle}-&gt;getHeight();
                my $customScale = 1.0;
                my $tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * $baseLayerScale;
                my $tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * $baseLayerScale;
                my $Instruction1bX = java::lang::Object::jd2i($tempX);
                my $Instruction1bY = java::lang::Object::jd2i($tempY);
                if (java::lang::Object::jsame($self-&gt;{globals}-&gt;{Instruction1bGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                    $self-&gt;{globals}-&gt;{Instruction1bGDGameLayerList}-&gt;ensureCapacity(1);
                }
                my $Instruction1b = $self-&gt;{gdObjectsFactory}-&gt;{Instruction1bGDObjectFactory}-&gt;get($width, $height, $self-&gt;{globals}-&gt;{INSTRUCTION1B_OBJECT_NAME});
                $Instruction1b-&gt;set(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING}, $Instruction1bX, $Instruction1bY, </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>);
                $Instruction1b-&gt;{customScale} = $customScale;
                my $index = $self-&gt;{globals}-&gt;{Instruction1bGDGameLayerList}-&gt;size();
                my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
                my $Instruction1bGDGameLayer = $resources-&gt;{Instruction1bGDGameLayerFactory}-&gt;create(1, java::lang::Object::jstring($stringBuilder-&gt;append($self-&gt;{globals}-&gt;{INSTRUCTION1B_OBJECT_NAME})-&gt;append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance()-&gt;{UNDERSCORE})-&gt;appendint($index)), $Instruction1b, $scale, $scale, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
                $Instruction1bGDGameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
                $self-&gt;{globals}-&gt;{Instruction1bGDGameLayerList}-&gt;add($Instruction1bGDGameLayer);
                $self-&gt;{globals}-&gt;{Instruction1bGDInstanceGDGameLayerList}-&gt;add($Instruction1bGDGameLayer);
                $Instruction1bGDGameLayer-&gt;updateGDObject($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                $allBinaryGameLayerManager-&gt;insert($Instruction1bGDGameLayer);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD1GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
