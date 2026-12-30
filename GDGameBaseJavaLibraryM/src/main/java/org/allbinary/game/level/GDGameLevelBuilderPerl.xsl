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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameLevelBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify

package org::allbinary::game::level::GDGamePhase1LevelBuilder;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::layer::LayerInterfaceVisitor';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance();
    $self-&gt;{COLORS} = [($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))-&gt;getInstance()-&gt;{RED}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))-&gt;getInstance()-&gt;{GREEN}];
    $self-&gt;{gdResources} = ($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDResources'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDResources'))-&gt;getInstance();
    $self-&gt;{layerManager} = undef unless exists $self-&gt;{layerManager};
    $self-&gt;{generatedWidth} = 0 unless exists $self-&gt;{generatedWidth};
    $self-&gt;{generatedHeight} = 0 unless exists $self-&gt;{generatedHeight};
}


sub new {
    my ($class, $layerManager) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self-&gt;{layerManager} = $layerManager;
    return $self;
}


# throws Exception
sub init {
    my ($self) = @_;
        my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
        my $scaleLayout = 1;
        my $scaleTouchButtons = 1.0;
        my $layerInterfaceFactory = ($java::lang::Object::jloaded{'org::allbinary::layer::LayerInterfaceFactory'} // java::lang::Object::jload('org::allbinary::layer::LayerInterfaceFactory'))-&gt;getInstance();
        $layerInterfaceFactory-&gt;init();
        do { my $jo = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::TempMovementBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::special::TempMovementBehaviorFactory'))-&gt;getInstance(); $jo-&gt;{movementBehavior} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::TempNoMapMovementBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::special::TempNoMapMovementBehavior'))-&gt;getInstance() };
        my $artificialIntelligenceInterfaceFactoryInterfaceFactory = ($java::lang::Object::jloaded{'org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory'))-&gt;getInstance();
        $artificialIntelligenceInterfaceFactoryInterfaceFactory-&gt;clear();
}


# throws Exception
sub build {
    my ($self) = @_;
        $self-&gt;init();
}


# throws Exception
sub visit {
    my ($self, $layerInterface) = @_;
        $layerInterface-&gt;setVisible(1);
        $self-&gt;{layerManager}-&gt;append($layerInterface);
}

use java::lang::Object ();
use java::io::ByteArrayInputStream ();
use java::io::InputStream ();
# use java::util::Arrays ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use javax::microedition::lcdui::game::TiledLayer ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationResources ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::AllBinaryJ2METiledLayer ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::game::layer::GDCustomGameLayer ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::special::TempMapMovementBehavior ();
# lazy: use org::allbinary::game::layer::special::TempNoMapMovementBehavior ();
# lazy: use org::allbinary::game::layer::special::TempMovementBehaviorFactory ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::map::GDGeographicMap ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::game::gd::resource::GDResources ();
# lazy: use org::allbinary::game::gd::resource::GDLazyResources ();
# lazy: use org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEvent ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEventHandler ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEventListener ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::LayerInterfaceFactory ();
use org::allbinary::layer::LayerInterfaceVisitor ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::PlatformAssetManager ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::platform::TileSetToGeographicMapUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::mapeditor::loader::TiledMapLoaderFromJSONFactory ();
# lazy: use org::mapeditor::core::TileLayer ();
# lazy: use org::mapeditor::core::TileSet ();
# lazy: use org::mapeditor::core::TiledMap ();
# lazy: use org::mapeditor::io::GDJSONMapReader ();
# lazy: use org::mapeditor::io::TiledJSONUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify

package org::allbinary::game::level::GDGameTitleLevelBuilder;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::layer::LayerInterfaceVisitor';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance();
    $self-&gt;{COLORS} = [($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))-&gt;getInstance()-&gt;{RED}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))-&gt;getInstance()-&gt;{GREEN}];
    $self-&gt;{gdResources} = ($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDResources'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDResources'))-&gt;getInstance();
    $self-&gt;{layerManager} = undef unless exists $self-&gt;{layerManager};
    $self-&gt;{generatedWidth} = 0 unless exists $self-&gt;{generatedWidth};
    $self-&gt;{generatedHeight} = 0 unless exists $self-&gt;{generatedHeight};
}


sub new {
    my ($class, $layerManager) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self-&gt;{layerManager} = $layerManager;
    return $self;
}


# throws Exception
sub init {
    my ($self) = @_;
        my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale};
        my $scaleLayout = 1;
        my $scaleTouchButtons = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
        my $layerInterfaceFactory = ($java::lang::Object::jloaded{'org::allbinary::layer::LayerInterfaceFactory'} // java::lang::Object::jload('org::allbinary::layer::LayerInterfaceFactory'))-&gt;getInstance();
        $layerInterfaceFactory-&gt;init();
        do { my $jo = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::TempMovementBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::special::TempMovementBehaviorFactory'))-&gt;getInstance(); $jo-&gt;{movementBehavior} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::TempNoMapMovementBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::special::TempNoMapMovementBehavior'))-&gt;getInstance() };
        my $artificialIntelligenceInterfaceFactoryInterfaceFactory = ($java::lang::Object::jloaded{'org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory'))-&gt;getInstance();
        $artificialIntelligenceInterfaceFactoryInterfaceFactory-&gt;clear();
}


# throws Exception
sub build {
    my ($self) = @_;
        $self-&gt;init();
}


# throws Exception
sub visit {
    my ($self, $layerInterface) = @_;
        $layerInterface-&gt;setVisible(1);
        $self-&gt;{layerManager}-&gt;append($layerInterface);
}

use java::lang::Object ();
use java::io::ByteArrayInputStream ();
use java::io::InputStream ();
# use java::util::Arrays ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use javax::microedition::lcdui::game::TiledLayer ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD1GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationResources ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::AllBinaryJ2METiledLayer ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::game::layer::GDCustomGameLayer ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::special::TempMapMovementBehavior ();
# lazy: use org::allbinary::game::layer::special::TempNoMapMovementBehavior ();
# lazy: use org::allbinary::game::layer::special::TempMovementBehaviorFactory ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::map::GDGeographicMap ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::game::gd::resource::GDResources ();
# lazy: use org::allbinary::game::gd::resource::GDLazyResources ();
# lazy: use org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEvent ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEventHandler ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEventListener ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::LayerInterfaceFactory ();
use org::allbinary::layer::LayerInterfaceVisitor ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::PlatformAssetManager ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::platform::TileSetToGeographicMapUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::mapeditor::loader::TiledMapLoaderFromJSONFactory ();
# lazy: use org::mapeditor::core::TileLayer ();
# lazy: use org::mapeditor::core::TileSet ();
# lazy: use org::mapeditor::core::TiledMap ();
# lazy: use org::mapeditor::io::GDJSONMapReader ();
# lazy: use org::mapeditor::io::TiledJSONUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
