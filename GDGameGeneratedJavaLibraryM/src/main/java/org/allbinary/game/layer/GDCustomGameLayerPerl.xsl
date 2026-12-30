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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify

package org::allbinary::game::layer::GDCustomGameLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::GDGameLayer','org::allbinary::game::behavior::topview::TopViewCharacterInterface';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{basicGeographicMapUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil'))-&gt;getInstance();
    $self-&gt;{gdBehaviorUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::behavior::GDBehaviorUtil'} // java::lang::Object::jload('org::allbinary::game::layer::behavior::GDBehaviorUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{groupCommonFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::identification::GroupCommonFactory'} // java::lang::Object::jload('org::allbinary::game::identification::GroupCommonFactory'))-&gt;getInstance();
    $self-&gt;{scale} = 0.0 unless exists $self-&gt;{scale};
}


sub new {
    my ($class, $layoutIndex, $primitiveDrawing, $gameLayerList, $gameLayerDestroyedList, $behaviorList, $remoteInfo, $groupInterface, $gdName, $animationInterfaceFactoryInterfaceArray, $proceduralAnimationInterfaceFactoryInterfaceArray, $layerInfo, $rectangleArrayOfArrays, $gdObject, $animationBehavior, $resetAnimationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'scale'} = (0.0); my $self = $class-&gt;SUPER::new($primitiveDrawing, $gameLayerList, $gameLayerDestroyedList, $behaviorList, ($java::lang::Object::jloaded{'org::allbinary::game::physics::velocity::VelocityProperties'} // java::lang::Object::jload('org::allbinary::game::physics::velocity::VelocityProperties'))-&gt;new(9600, 9600), $remoteInfo, $groupInterface, $gdName, $animationInterfaceFactoryInterfaceArray, $proceduralAnimationInterfaceFactoryInterfaceArray, $layerInfo, $rectangleArrayOfArrays, ($java::lang::Object::jloaded{'org::allbinary::view::ViewPosition'} // java::lang::Object::jload('org::allbinary::view::ViewPosition'))-&gt;getInstanceD(), $gdObject, $animationBehavior, $resetAnimationBehavior);
    _init_fields($self);
        # super(...) made $self above
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))-&gt;getInstance();
        my $openGLFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))-&gt;getInstance();
        my $isThreed = 0;
        if ($features-&gt;isFeature($openGLFeatureFactory-&gt;{OPENGL_2D_AND_3D}) || $features-&gt;isFeature($openGLFeatureFactory-&gt;{OPENGL_3D})) {
            $isThreed = 1;
        }
        if ($layoutIndex == 0) {
            $self-&gt;handleLayout0();
            $self-&gt;{scale} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getScaleThreed(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale});
        }
        if ($layoutIndex == 1) {
            $self-&gt;handleLayout1();
            $self-&gt;{scale} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getScaleThreed(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale});
        }
    return $self;
}


sub onMeasure {
    my ($self) = @_;
    return $self-&gt;SUPER::onMeasure(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::onMeasure');
        my $textInterface = ($self-&gt;{initIndexedAnimationInterfaceArrayP}-&gt;[0]);
        do { my $jo = $self-&gt;{gdObject}; $jo-&gt;{width} = java::lang::Object::jd2i((do { my $jl = $textInterface-&gt;getWidth(); my $jr = $self-&gt;{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })) };
        do { my $jo = $self-&gt;{gdObject}; $jo-&gt;{height} = $textInterface-&gt;getFontHeight() };
        $self-&gt;setWidth($self-&gt;{gdObject}-&gt;{width});
        $self-&gt;setHeight($self-&gt;{gdObject}-&gt;{height});
}


sub upp {
    my ($self) = @_;
    return $self-&gt;SUPER::upp(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::upp');
}


sub leftp {
    my ($self) = @_;
    return $self-&gt;SUPER::leftp(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::leftp');
}


sub rightp {
    my ($self) = @_;
    return $self-&gt;SUPER::rightp(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::rightp');
}


# throws Exception
sub reset {
    my ($self) = @_;
    return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
}


sub terrainMove {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $dx, $dy) = @_;
    return $self-&gt;SUPER::terrainMove(@_[1..$#_]) if (@_ != 5) &amp;&amp; __PACKAGE__-&gt;can('SUPER::terrainMove');
}


# throws Exception
sub terrainEvent {
    my ($self, $dx, $dy, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition) = @_;
    return $self-&gt;SUPER::terrainEvent(@_[1..$#_]) if (@_ != 6 || (defined($_[5]) &amp;&amp; !UNIVERSAL::isa($_[5], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::terrainEvent');
}


sub setValue {
    my ($self, $value) = @_;
    return $self-&gt;SUPER::setValue(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setValue');
        ($self-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior())-&gt;setValue($value);
}


sub Value {
    my ($self) = @_;
    return $self-&gt;SUPER::Value(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::Value');
        return ($self-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior())-&gt;Value();
}


sub handleLayout0 {
    my ($self) = @_;
    return $self-&gt;SUPER::handleLayout0(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::handleLayout0');
}


sub handleLayout1 {
    my ($self) = @_;
    return $self-&gt;SUPER::handleLayout1(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::handleLayout1');
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Canvas ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::game::TiledLayer ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::IndexedAnimationInterface ();
# lazy: use org::allbinary::animation::BasicAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::text::TextInterface ();
# lazy: use org::allbinary::direction::Direction ();
# lazy: use org::allbinary::direction::DirectionFactory ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::GameTypeFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::InputFeatureFactory ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::identification::GroupCommonFactory ();
# lazy: use org::allbinary::game::layer::form::GDSliderAnimationBehavior ();
# lazy: use org::allbinary::game::layer::form::GDTextInputAnimationBehavior ();
# lazy: use org::allbinary::game::layer::behavior::GDBehaviorUtil ();
# lazy: use org::allbinary::game::input::GameInputProcessor ();
# lazy: use org::allbinary::game::input::GameInputProcessorUtil ();
# lazy: use org::allbinary::game::input::GameKeyEventSourceInterface ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::game::input::PlayerGameInput ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::input::event::GameKeyEventHandler ();
# lazy: use org::allbinary::game::layer::special::Special1GameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::Special2GameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialFireGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialLeftGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialRightGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialUpGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::TempMapMovementBehavior ();
# lazy: use org::allbinary::game::layer::special::TempMovementBehaviorFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::multiplayer::layer::RemoteInfo ();
# lazy: use org::allbinary::game::physics::acceleration::BasicAccelerationProperties ();
# lazy: use org::allbinary::game::physics::velocity::VelocityProperties ();
# lazy: use org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text># lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapEventHandler ();
# lazy: use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::view::ViewPosition ();
# lazy: use org::allbinary::view::ViewPositionBase ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
use org::allbinary::game::behavior::topview::TopViewCharacterInterface ();
use org::allbinary::game::layer::GDGameLayer ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
