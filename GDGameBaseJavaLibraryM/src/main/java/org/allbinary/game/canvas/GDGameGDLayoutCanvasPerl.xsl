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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGDLayoutCanvas</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

package org::allbinary::game::canvas::GDGamePhase1Canvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::combat::canvas::CombatGameCanvas';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{basicColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))-&gt;getInstance();
    $self-&gt;{smallBasicColorCacheFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::SmallBasicColorCacheFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::SmallBasicColorCacheFactory'))-&gt;getInstance();
    $self-&gt;{imageCache} = ($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))-&gt;getInstance();
    $self-&gt;{GD_LAYOUT_COLOR} = "GDLayout1Color";
    $self-&gt;{WAIT} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameSpeed'} // java::lang::Object::jload('org::allbinary::game::configuration::GameSpeed'))-&gt;getInstance()-&gt;getDelay();
    $self-&gt;{portion} = 4;
    $self-&gt;{gdResources} = ($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDResources'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDResources'))-&gt;getInstance();
    $self-&gt;{gdNodeStatsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeStatsFactory'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeStatsFactory'))-&gt;getInstance();
    $self-&gt;{stringBuilder} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
    $self-&gt;{specialAnimation} = ($java::lang::Object::jloaded{'org::allbinary::animation::special::SpecialAnimation'} // java::lang::Object::jload('org::allbinary::animation::special::SpecialAnimation'))-&gt;getInstance();
    $self-&gt;{tileLayerPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))-&gt;getInstance();
    $self-&gt;{gdGameInputProcessor} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameInputProcessor'))-&gt;new();
    $self-&gt;{downKeyEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::DownKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::DownKeyEventHandler'))-&gt;getInstance();
    $self-&gt;{upKeyEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::UpKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::UpKeyEventHandler'))-&gt;getInstance();
    $self-&gt;{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))-&gt;getInstance();
    $self-&gt;{musicManager} = undef unless exists $self-&gt;{musicManager};
    $self-&gt;{abeClientInformation} = undef unless exists $self-&gt;{abeClientInformation};
    $self-&gt;{initGameProcessor} = ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::InitGameProcessor'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::InitGameProcessor'))-&gt;new($self);
    $self-&gt;{gamePerformanceInitUpdatePaintable} = ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::GamePerformanceInitUpdatePaintable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::GamePerformanceInitUpdatePaintable'))-&gt;new();
    $self-&gt;{gyroOrientationSensor} = ($java::lang::Object::jloaded{'org::allbinary::input::gyro::GyroSensorFactory'} // java::lang::Object::jload('org::allbinary::input::gyro::GyroSensorFactory'))-&gt;getInstance();
    $self-&gt;{accelerometerOrientationSensor} = ($java::lang::Object::jloaded{'org::allbinary::input::accelerometer::AccelerometerSensorFactory'} // java::lang::Object::jload('org::allbinary::input::accelerometer::AccelerometerSensorFactory'))-&gt;getInstance();
    $self-&gt;{playerTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))-&gt;new(2000);
    $self-&gt;{primaryPlayerQueue_pGDGamePhase1Canvas} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::PrimaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::PrimaryPlayerQueueFactory'))-&gt;getInstance();
    $self-&gt;{secondaryPlayerQueue_pGDGamePhase1Canvas} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::SecondaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::SecondaryPlayerQueueFactory'))-&gt;getInstance();
    $self-&gt;{features} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))-&gt;getInstance();
    $self-&gt;{soundGameFeature} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))-&gt;getInstance()-&gt;{SOUND};
}


sub new {
    my ($class, $abeClientInformation, $commandListener, $allBinaryGameLayerManager) = @_;
    @{$java::lang::Object::jpre{$class}}{'WAIT', 'portion'} = (0, 0); my $self = $class-&gt;SUPER::new($commandListener, $allBinaryGameLayerManager, ($java::lang::Object::jloaded{'org::allbinary::game::score::NoHighScoresFactory'} // java::lang::Object::jload('org::allbinary::game::score::NoHighScoresFactory'))-&gt;getInstance(), ($java::lang::Object::jloaded{'org::allbinary::game::init::GDGameStaticInitializerFactory'} // java::lang::Object::jload('org::allbinary::game::init::GDGameStaticInitializerFactory'))-&gt;new(), 0);
    _init_fields($self);
        # super(...) made $self above
        $self-&gt;{gdResources}-&gt;{currentLayoutRequiredTotal} = 0;
        $self-&gt;{abeClientInformation} = $abeClientInformation;
        $self-&gt;{musicManager} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::music::MusicManagerFactory'} // java::lang::Object::jload('org::allbinary::media::audio::music::MusicManagerFactory'))-&gt;createMusicManager(($java::lang::Object::jloaded{'org::allbinary::media::audio::GD0GameMusicFactory'} // java::lang::Object::jload('org::allbinary::media::audio::GD0GameMusicFactory'))-&gt;getInstance()-&gt;{soundList});
        $self-&gt;cleanupGame();
        ($java::lang::Object::jloaded{'org::allbinary::layer::event::LayerManagerEventHandler'} // java::lang::Object::jload('org::allbinary::layer::event::LayerManagerEventHandler'))-&gt;getInstance()-&gt;addListener(($java::lang::Object::jloaded{'org::allbinary::game::layer::identification::GroupLayerManagerListener'} // java::lang::Object::jload('org::allbinary::game::layer::identification::GroupLayerManagerListener'))-&gt;getInstance());
        my $backgroundBasicColor = $self-&gt;{smallBasicColorCacheFactory}-&gt;getAndOrCreate($self-&gt;{basicColorUtil}-&gt;getARGB(255, 99, 99, 99));
        my $foregroundBasicColor = $self-&gt;{smallBasicColorCacheFactory}-&gt;getAndOrCreate($self-&gt;{basicColorUtil}-&gt;getARGB(255, ((((255 - $backgroundBasicColor-&gt;{red}) &amp; 4294967295) ^ 2147483648) - 2147483648), ((((255 - $backgroundBasicColor-&gt;{green}) &amp; 4294967295) ^ 2147483648) - 2147483648), ((((255 - $backgroundBasicColor-&gt;{blue}) &amp; 4294967295) ^ 2147483648) - 2147483648)));
        $self-&gt;{gameLayerManager}-&gt;setBackgroundBasicColor($backgroundBasicColor);
        $self-&gt;{gameLayerManager}-&gt;setForegroundBasicColor($foregroundBasicColor);
    return $self;
}


sub getInGameMenuBehavior {
    my ($self) = @_;
    return $self-&gt;SUPER::getInGameMenuBehavior(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getInGameMenuBehavior');
        return ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::BaseMenuBehavior'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::BaseMenuBehavior'))-&gt;getInstance();
}


sub setProcessGameProcessorInit {
    my ($self) = @_;
    return $self-&gt;SUPER::setProcessGameProcessorInit(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setProcessGameProcessorInit');
        if (($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))-&gt;getInstance()-&gt;isInGame()) {
            $self-&gt;setProcessGameProcessor(($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::GameProcessor'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::GameProcessor'))-&gt;new($self));
            if (java::lang::Object::jsame($self-&gt;getMainStateProcessor(), $self-&gt;{initGameProcessor})
            ) {
                if (java::lang::Object::jsame($self-&gt;getGameState(), $self-&gt;{gameStateFactory}-&gt;{PLAYING_GAME_STATE})
            ) {
                    $self-&gt;setMainStateProcessor($self-&gt;getProcessGameProcessor());
                }
            }
        } else {
            $self-&gt;setProcessGameProcessor($self-&gt;{initGameProcessor});
        }
}


sub setPlayingGameState {
    my ($self) = @_;
    return $self-&gt;SUPER::setPlayingGameState(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setPlayingGameState');
        $self-&gt;setWait($self-&gt;{WAIT});
        $self-&gt;setGameSpecificPaintableP(do {
            package org::allbinary::game::canvas::GDGamePhase1Canvas::AnonymousN70321 { our @ISA = ('org::allbinary::graphics::paint::Paintable', 'java::lang::Object');
            

            sub paint {
                my ($self, $graphics) = @_;
                $self-&gt;{specialAnimation}-&gt;paintXY($graphics, 0, 0);
            }
            

            sub paintThreed {
                my ($self, $graphics) = @_;
                $self-&gt;{specialAnimation}-&gt;paintThreedXYZ($graphics, 0, 0, 0);
            }
            sub _init_anonymous_fields {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                my ($self) = @_;
                $self-&gt;{specialAnimation} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimation'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimation'))-&gt;getInstance();
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GDGamePhase1Canvas::AnonymousN70321'-&gt;can('new') ? 'org::allbinary::game::canvas::GDGamePhase1Canvas::AnonymousN70321'-&gt;new() : bless({}, 'org::allbinary::game::canvas::GDGamePhase1Canvas::AnonymousN70321'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
        });
}


sub open {
    my ($self) = @_;
    return $self-&gt;SUPER::open(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::open');
        $self-&gt;SUPER::open();
        $self-&gt;{specialAnimation}-&gt;open();
}


sub close {
    my ($self) = @_;
    return $self-&gt;SUPER::close(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::close');
        $self-&gt;SUPER::close();
        $self-&gt;{specialAnimation}-&gt;close();
}


sub initSpecialPaint {
    my ($self) = @_;
    return $self-&gt;SUPER::initSpecialPaint(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::initSpecialPaint');
        $self-&gt;SUPER::initSpecialPaint();
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))-&gt;getInstance()-&gt;{enabled} = 0;
        $self-&gt;setStartIntermissionPaintable(($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullInitUpdatePaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullInitUpdatePaintable'))-&gt;getInstance());
}


# throws Exception
sub mediaInit {
    my ($self) = @_;
    return $self-&gt;SUPER::mediaInit(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::mediaInit');
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, "mediaInit");
        ($java::lang::Object::jloaded{'org::allbinary::media::audio::AllBinaryMediaManager'} // java::lang::Object::jload('org::allbinary::media::audio::AllBinaryMediaManager'))-&gt;init(($java::lang::Object::jloaded{'org::allbinary::media::audio::GDGameSoundsFactory'} // java::lang::Object::jload('org::allbinary::media::audio::GDGameSoundsFactory'))-&gt;getInstance());
}


# throws Exception
sub updateTouch {
    my ($self) = @_;
    return $self-&gt;SUPER::updateTouch(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::updateTouch');
        my $gameInfo = $self-&gt;{gameLayerManager}-&gt;getGameInfo();
}


# throws Exception
sub initConfigurable {
    my ($self, $abeClientInformation) = @_;
    return $self-&gt;SUPER::initConfigurable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::initConfigurable');
        try {
            my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))-&gt;getInstance();
            if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::ChangedGameFeatureListener'} // java::lang::Object::jload('org::allbinary::game::configuration::event::ChangedGameFeatureListener'))-&gt;getInstance()-&gt;isChanged()) {
                $self-&gt;SUPER::initConfigurable($abeClientInformation);
                ($java::lang::Object::jloaded{'org::allbinary::media::AllBinaryVibration'} // java::lang::Object::jload('org::allbinary::media::AllBinaryVibration'))-&gt;init();
                $self-&gt;SUPER::initConfigurablePortion($self-&gt;{portion});
                ($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::ChangedGameFeatureListener'} // java::lang::Object::jload('org::allbinary::game::configuration::event::ChangedGameFeatureListener'))-&gt;getInstance()-&gt;setChanged(0);
                if (!($self-&gt;isRunning())) {
                    return;
                }
            } else {
                $progressCanvas-&gt;addNormalPortion(4, "Skipping Configurable");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, "initConfigurable", $e);
            } else { die $jexception; }}
}


# throws Exception
sub threadInit {
    my ($self) = @_;
    return $self-&gt;SUPER::threadInit(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::threadInit');
        try {
            my $portion = 60;
            $self-&gt;SUPER::initApp($self-&gt;{abeClientInformation});
            if (!($self-&gt;isRunning())) {
                return;
            }
            if (!($self-&gt;isInitialized())) {
                if (!($self-&gt;isRunning())) {
                    return;
                }
                my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))-&gt;getInstance();
                $progressCanvas-&gt;addNormalPortion($self-&gt;{portion}, "Main Processors");
                $self-&gt;setWait($self-&gt;{WAIT});
                $self-&gt;loadState();
                my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
                my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))-&gt;getInstance();
                my $gameFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))-&gt;getInstance();
                if ($features-&gt;isFeature($gameFeatureFactory-&gt;{ARTIFICIAL_INTELLEGENCE_PROCESSOR})) {
                    $list-&gt;add(($java::lang::Object::jloaded{'org::allbinary::ai::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer'} // java::lang::Object::jload('org::allbinary::ai::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer'))-&gt;new());
                }
                if ($features-&gt;isFeature($gameFeatureFactory-&gt;{GAME_INPUT_LAYER_PROCESSOR})) {
                    $list-&gt;add(($java::lang::Object::jloaded{'org::allbinary::game::input::OptimizedGameInputLayerProcessorForCollidableLayer'} // java::lang::Object::jload('org::allbinary::game::input::OptimizedGameInputLayerProcessorForCollidableLayer'))-&gt;new());
                }
                if ($features-&gt;isFeature($gameFeatureFactory-&gt;{TICKABLE_LAYER_PROCESSOR})) {
                    $list-&gt;add(($java::lang::Object::jloaded{'org::allbinary::game::tick::OptimizedTickableLayerProcessor'} // java::lang::Object::jload('org::allbinary::game::tick::OptimizedTickableLayerProcessor'))-&gt;new());
                }
                $self-&gt;{gameLayerManager}-&gt;setLayerProcessorList($list);
                $progressCanvas-&gt;addNormalPortion($self-&gt;{portion}, "Initializing Game");
            }
            $self-&gt;addPlayerGameInput($self-&gt;{gdGameInputProcessor}-&gt;getPlayerGameInput());
            $self-&gt;buildGame_jsig_BOOLEAN(0);
            ($java::lang::Object::jloaded{'org::allbinary::canvas::FullScreenUtil'} // java::lang::Object::jload('org::allbinary::canvas::FullScreenUtil'))-&gt;getInstance()-&gt;initOnRun($self, $self-&gt;getCustomCommandListener());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, "_init", $e);
            } else { die $jexception; }}
}


# throws Exception
sub buildGame_jsig_BOOLEAN {
    my ($self, $isProgress) = @_;
    return $self-&gt;SUPER::buildGame(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::buildGame');
        $self-&gt;{specialAnimation} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimation'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimation'))-&gt;getInstance($self, $self-&gt;{gameLayerManager});
        $self-&gt;setPlayingGameState();
        $self-&gt;loadResources($self-&gt;{gameLayerManager}-&gt;getGameInfo()-&gt;getCurrentLevel());
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))-&gt;getInstance();
        my $portion = 30;
        if ($isProgress &amp;&amp; $self-&gt;isMainCanvas()) {
            $progressCanvas-&gt;start();
            $self-&gt;getCustomCommandListener()-&gt;commandAction(($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::command::MyCommandsFactory'} // java::lang::Object::jload('org::allbinary::graphics::displayable::command::MyCommandsFactory'))-&gt;getInstance()-&gt;{SET_DISPLAYABLE}, $progressCanvas);
            $portion = 4;
        }
        ($java::lang::Object::jloaded{'org::allbinary::media::audio::PrimaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::PrimaryPlayerQueueFactory'))-&gt;getInstance()-&gt;clear();
        ($java::lang::Object::jloaded{'org::allbinary::media::audio::SecondaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::SecondaryPlayerQueueFactory'))-&gt;getInstance()-&gt;clear();
        if (!($self-&gt;isRunning())) {
            return;
        }
        $progressCanvas-&gt;addNormalPortion($self-&gt;{portion}, "Building Game Level");
        my $layerManager = $self-&gt;getLayerManager();
        ($java::lang::Object::jloaded{'org::allbinary::game::level::GDGamePhase1LevelBuilder'} // java::lang::Object::jload('org::allbinary::game::level::GDGamePhase1LevelBuilder'))-&gt;new($layerManager)-&gt;build();
        $progressCanvas-&gt;addNormalPortion($self-&gt;{portion}, "Set Background");
        if (!($self-&gt;isRunning())) {
            return;
        }
        $progressCanvas-&gt;addNormalPortion($self-&gt;{portion}, "Ending Custom Build");
        if (!java::lang::Object::jsame($self-&gt;{gameLayerManager}-&gt;getGameInfo()-&gt;getGameType(), ($java::lang::Object::jloaded{'org::allbinary::game::GameTypeFactory'} // java::lang::Object::jload('org::allbinary::game::GameTypeFactory'))-&gt;getInstance()-&gt;{BOT})
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            ) {
        }
        $self-&gt;SUPER::buildGame($self-&gt;{portion});
        $self-&gt;getStartIntermissionInterface()-&gt;setEnabled(1);
        $self-&gt;getEndLevelIntermissionInterface()-&gt;setEnabled(0);
        $self-&gt;setGameState($self-&gt;{gameStateFactory}-&gt;{PLAYING_GAME_STATE});
}

sub buildGame {
return $_[0]-&gt;buildGame_jsig_BOOLEAN(@_[1..$#_]) if @_ == 2 &amp;&amp; !ref($_[1]);
return $_[0]-&gt;SUPER::buildGame(@_[1..$#_]) if @_ == 2 &amp;&amp; !ref($_[1]);
    return $_[0]-&gt;SUPER::buildGame(@_[1..$#_]) if @_ != 2 &amp;&amp; __PACKAGE__-&gt;can('SUPER::buildGame');
    return $_[0]-&gt;buildGame_jsig_BOOLEAN(@_[1..$#_]);
}


# throws Exception
sub setGameState {
    my ($self, $gameState) = @_;
    return $self-&gt;SUPER::setGameState(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::state::GameState'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setGameState');
        $self-&gt;SUPER::setGameState($gameState);
        my $intermissionFactory = ($java::lang::Object::jloaded{'org::allbinary::game::IntermissionFactory'} // java::lang::Object::jload('org::allbinary::game::IntermissionFactory'))-&gt;getInstance();
        if (java::lang::Object::jsame($self-&gt;getGameState(), $self-&gt;{gameStateFactory}-&gt;{PLAYING_GAME_STATE})
            ) {
            $self-&gt;setMainStateProcessor($self-&gt;getProcessGameProcessor());
        } elsif (java::lang::Object::jsame($self-&gt;getGameState(), $intermissionFactory-&gt;{WAIT_LEVEL_INTERMISSION_GAME_STATE})
             || java::lang::Object::jsame($self-&gt;getGameState(), $intermissionFactory-&gt;{SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE})
             || java::lang::Object::jsame($self-&gt;getGameState(), $intermissionFactory-&gt;{SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE})
            ) {
        } else {
            $self-&gt;setMainStateProcessor($self-&gt;getProcessGameProcessor());
        }
}


sub draw {
    my ($self, $graphics) = @_;
    return $self-&gt;SUPER::draw(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::draw');
        $self-&gt;clear($graphics);
        $self-&gt;{basicSetColorUtil}-&gt;setBasicColorP($graphics, $self-&gt;{gameLayerManager}-&gt;getForegroundBasicColor());
        $self-&gt;{tileLayerPaintable}-&gt;paint($graphics);
        $self-&gt;{gameLayerManager}-&gt;paint($graphics, 0, 0);
        $self-&gt;{nonBotPaintable}-&gt;paint($graphics);
        $self-&gt;{gameSpecificPaintable}-&gt;paint($graphics);
        $self-&gt;{touchPaintable}-&gt;paint($graphics);
        $self-&gt;{screenCapture}-&gt;saveFrame();
        $self-&gt;getTouchPaintableP()-&gt;paint($graphics);
}


# throws Exception
sub processGame {
    my ($self) = @_;
    return $self-&gt;SUPER::processGame(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGame');
        if ($self-&gt;{playerTimeDelayHelper}-&gt;isTimeTNT()) {
            if ($self-&gt;{features}-&gt;isFeature($self-&gt;{soundGameFeature})) {
            }
        }
        $self-&gt;SUPER::processGame();
        $self-&gt;{gamePerformanceInitUpdatePaintable}-&gt;update();
}


# throws Exception
sub processPlayingGame {
    my ($self) = @_;
    return $self-&gt;SUPER::processPlayingGame(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processPlayingGame');
        $self-&gt;{gdNodeStatsFactory}-&gt;reset();
        $self-&gt;{musicManager}-&gt;process();
        $self-&gt;{gdGameInputProcessor}-&gt;process($self-&gt;{gameLayerManager}, $self-&gt;{specialAnimation});
        $self-&gt;SUPER::processPlayingGame();
        $self-&gt;{specialAnimation}-&gt;process();
        $self-&gt;{gdNodeStatsFactory}-&gt;log($self-&gt;{stringBuilder}, $self);
}


sub nextSong {
    my ($self, $nextSongSound, $leftVolume, $rightVolume) = @_;
    return $self-&gt;SUPER::nextSong(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::media::audio::Sound'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::nextSong');
        $self-&gt;{musicManager}-&gt;nextSong($nextSongSound, $leftVolume, $rightVolume);
}


# throws Exception
sub endGameThread {
    my ($self) = @_;
    return $self-&gt;SUPER::endGameThread(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::endGameThread');
        $self-&gt;SUPER::endGameThread();
        $self-&gt;{musicManager}-&gt;stop();
}


sub addCommands {
    my ($self) = @_;
    return $self-&gt;SUPER::addCommands(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addCommands');
        my $gdGameCommandFactory = ($java::lang::Object::jloaded{'org::allbinary::game::GDGameCommandFactory'} // java::lang::Object::jload('org::allbinary::game::GDGameCommandFactory'))-&gt;getInstance();
        my $gameCommandsFactory = ($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))-&gt;getInstance();
        my $myCommandsFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::command::MyCommandsFactory'} // java::lang::Object::jload('org::allbinary::graphics::displayable::command::MyCommandsFactory'))-&gt;getInstance();
        if (!java::lang::Object::jsame(($java::lang::Object::jloaded{'org::allbinary::debug::DebugFactory'} // java::lang::Object::jload('org::allbinary::debug::DebugFactory'))-&gt;getInstance(), ($java::lang::Object::jloaded{'org::allbinary::debug::NoDebug'} // java::lang::Object::jload('org::allbinary::debug::NoDebug'))-&gt;getInstance())
            ) {
            $self-&gt;addCommand($gameCommandsFactory-&gt;{START_TRACE});
        }
        $self-&gt;addCommand($gameCommandsFactory-&gt;{RESTART_COMMAND});
        $self-&gt;addCommand($myCommandsFactory-&gt;{PAUSE_COMMAND});
        $self-&gt;addCommand($gameCommandsFactory-&gt;{QUIT_COMMAND});
}


# throws Exception
sub handleRawKey {
    my ($self, $keyCode, $deviceId, $repeated) = @_;
    return $self-&gt;SUPER::handleRawKey(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::handleRawKey');
}


sub addKeyInputListener {
    my ($self, $playerGameInput) = @_;
    return $self-&gt;SUPER::addKeyInputListener(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::PlayerGameInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addKeyInputListener');
        $self-&gt;SUPER::addKeyInputListener($playerGameInput);
        $self-&gt;{downKeyEventHandler}-&gt;getInstanceForPlayer($playerGameInput-&gt;getPlayerInputId())-&gt;addListenerSingleThreaded($playerGameInput);
        $self-&gt;{upKeyEventHandler}-&gt;getInstanceForPlayer($playerGameInput-&gt;getPlayerInputId())-&gt;addListenerSingleThreaded($playerGameInput);
}


sub removeAllGameKeyInputListenersOnBuild {
    my ($self) = @_;
    return $self-&gt;SUPER::removeAllGameKeyInputListenersOnBuild(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::removeAllGameKeyInputListenersOnBuild');
}


sub removeKeyInputListener {
    my ($self, $playerGameInput) = @_;
    return $self-&gt;SUPER::removeKeyInputListener(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::PlayerGameInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::removeKeyInputListener');
        $self-&gt;SUPER::removeKeyInputListener($playerGameInput);
        $self-&gt;{downKeyEventHandler}-&gt;removeListener($playerGameInput);
        $self-&gt;{upKeyEventHandler}-&gt;removeListener($playerGameInput);
}


sub setRunning {
    my ($self, $running) = @_;
    return $self-&gt;SUPER::setRunning(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setRunning');
        $self-&gt;SUPER::setRunning($running);
        try {
            my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))-&gt;getInstance();
            if (($features-&gt;isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))-&gt;getInstance()-&gt;{OPENGL}) || ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))-&gt;isHTML()) &amp;&amp; !($running)) {
                my $currentDisplayableFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::CurrentDisplayableFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::CurrentDisplayableFactory'))-&gt;getInstance();
                $currentDisplayableFactory-&gt;clearRunnable();
                $self-&gt;end();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{SET_RUNNING}, $e);
            } else { die $jexception; }}
}


sub end2 {
    my ($self) = @_;
    return $self-&gt;SUPER::end2(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::end2');
}


sub end {
    my ($self) = @_;
    return $self-&gt;SUPER::end(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::end');
        try {
            $self-&gt;SUPER::end();
            $self-&gt;{musicManager}-&gt;stop();
            $self-&gt;cleanupManager();
            $self-&gt;{specialAnimation}-&gt;reset();
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance()-&gt;reset();
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{END});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{END}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::init::GDGameStaticInitializerFactory ();
# lazy: use org::allbinary::game::level::GDGamePhase1LevelBuilder ();
# lazy: use org::allbinary::input::accelerometer::AccelerometerSensorFactory ();
# lazy: use org::allbinary::input::gyro::AllBinaryOrientationSensor ();
# lazy: use org::allbinary::input::gyro::GyroSensorFactory ();
# lazy: use org::allbinary::media::audio::GDGameSoundsFactory ();
# lazy: use org::allbinary::util::BasicArrayList ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text># lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::ai::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::game::GameTypeFactory ();
# lazy: use org::allbinary::game::IntermissionFactory ();
# lazy: use org::allbinary::canvas::FullScreenUtil ();
# lazy: use org::allbinary::debug::DebugFactory ();
# lazy: use org::allbinary::debug::NoDebug ();
# lazy: use org::allbinary::game::GDGameCommandFactory ();
# lazy: use org::allbinary::game::collision::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer ();
# lazy: use org::allbinary::game::configuration::GameSpeed ();
# lazy: use org::allbinary::game::configuration::event::ChangedGameFeatureListener ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeature ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
use org::allbinary::game::combat::canvas::CombatGameCanvas ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::game::displayable::canvas::BaseMenuBehavior ();
# lazy: use org::allbinary::game::displayable::canvas::GamePerformanceInitUpdatePaintable ();
# lazy: use org::allbinary::game::displayable::canvas::StartIntermissionPaintable ();
# lazy: use org::allbinary::game::identification::GroupFactory ();
# lazy: use org::allbinary::game::input::PlayerGameInput ();
# lazy: use org::allbinary::game::input::event::DownKeyEventHandler ();
# lazy: use org::allbinary::game::input::event::UpKeyEventHandler ();
# lazy: use org::allbinary::game::input::OptimizedGameInputLayerProcessorForCollidableLayer ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::PaintableLayerComposite ();
# lazy: use org::allbinary::game::layer::PlayerGameInputGameLayer ();
# lazy: use org::allbinary::game::layer::identification::GroupLayerManagerListener ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::map::GDGeographicMap ();
# lazy: use org::allbinary::game::gd::resource::GDResources ();
# lazy: use org::allbinary::game::gd::resource::GDLazyResources ();
# lazy: use org::allbinary::game::score::BasicHighScoresFactory ();
# lazy: use org::allbinary::game::score::NoHighScoresFactory ();
# lazy: use org::allbinary::game::state::GameState ();
# lazy: use org::allbinary::game::tick::OptimizedTickableLayerProcessor ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::SmallBasicColorCacheFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::command::MyCommandsFactory ();
# lazy: use org::allbinary::media::audio::music::MusicManagerFactory ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEventHandler ();
# lazy: use org::allbinary::graphics::opengles::CurrentDisplayableFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::graphics::paint::InitUpdatePaintable ();
# lazy: use org::allbinary::graphics::paint::NullInitUpdatePaintable ();
use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::graphics::paint::PaintableInterface ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::layer::event::LayerManagerEventHandler ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::media::AllBinaryVibration ();
# lazy: use org::allbinary::media::audio::AllBinaryMediaManager ();
# lazy: use org::allbinary::game::displayable::canvas::GameProcessor ();
# lazy: use org::allbinary::game::displayable::canvas::InitGameProcessor ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::media::audio::GD0GameMusicFactory ();
# lazy: use org::allbinary::media::audio::PlayerQueue ();
# lazy: use org::allbinary::media::audio::PrimaryPlayerQueueFactory ();
# lazy: use org::allbinary::media::audio::SecondaryPlayerQueueFactory ();
# lazy: use org::allbinary::media::audio::Sound ();
# lazy: use org::allbinary::media::audio::music::MusicManager ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::game::canvas::GDGameInputProcessor ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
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

package org::allbinary::game::canvas::GDGameTitleCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::combat::canvas::CombatGameCanvas';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{basicColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))-&gt;getInstance();
    $self-&gt;{smallBasicColorCacheFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::SmallBasicColorCacheFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::SmallBasicColorCacheFactory'))-&gt;getInstance();
    $self-&gt;{imageCache} = ($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))-&gt;getInstance();
    $self-&gt;{GD_LAYOUT_COLOR} = "GDLayout2Color";
    $self-&gt;{WAIT} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameSpeed'} // java::lang::Object::jload('org::allbinary::game::configuration::GameSpeed'))-&gt;getInstance()-&gt;getDelay();
    $self-&gt;{portion} = 4;
    $self-&gt;{gdResources} = ($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDResources'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDResources'))-&gt;getInstance();
    $self-&gt;{gdNodeStatsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeStatsFactory'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeStatsFactory'))-&gt;getInstance();
    $self-&gt;{stringBuilder} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
    $self-&gt;{specialAnimation} = ($java::lang::Object::jloaded{'org::allbinary::animation::special::SpecialAnimation'} // java::lang::Object::jload('org::allbinary::animation::special::SpecialAnimation'))-&gt;getInstance();
    $self-&gt;{tileLayerPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))-&gt;getInstance();
    $self-&gt;{gdGameInputProcessor} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameInputProcessor'))-&gt;new();
    $self-&gt;{downKeyEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::DownKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::DownKeyEventHandler'))-&gt;getInstance();
    $self-&gt;{upKeyEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::UpKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::UpKeyEventHandler'))-&gt;getInstance();
    $self-&gt;{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))-&gt;getInstance();
    $self-&gt;{musicManager} = undef unless exists $self-&gt;{musicManager};
    $self-&gt;{abeClientInformation} = undef unless exists $self-&gt;{abeClientInformation};
    $self-&gt;{initGameProcessor} = ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::InitGameProcessor'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::InitGameProcessor'))-&gt;new($self);
    $self-&gt;{gamePerformanceInitUpdatePaintable} = ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::GamePerformanceInitUpdatePaintable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::GamePerformanceInitUpdatePaintable'))-&gt;new();
    $self-&gt;{gyroOrientationSensor} = ($java::lang::Object::jloaded{'org::allbinary::input::gyro::GyroSensorFactory'} // java::lang::Object::jload('org::allbinary::input::gyro::GyroSensorFactory'))-&gt;getInstance();
    $self-&gt;{accelerometerOrientationSensor} = ($java::lang::Object::jloaded{'org::allbinary::input::accelerometer::AccelerometerSensorFactory'} // java::lang::Object::jload('org::allbinary::input::accelerometer::AccelerometerSensorFactory'))-&gt;getInstance();
    $self-&gt;{playerTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))-&gt;new(2000);
    $self-&gt;{primaryPlayerQueue_pGDGameTitleCanvas} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::PrimaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::PrimaryPlayerQueueFactory'))-&gt;getInstance();
    $self-&gt;{secondaryPlayerQueue_pGDGameTitleCanvas} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::SecondaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::SecondaryPlayerQueueFactory'))-&gt;getInstance();
    $self-&gt;{features} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))-&gt;getInstance();
    $self-&gt;{soundGameFeature} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))-&gt;getInstance()-&gt;{SOUND};
}


sub new {
    my ($class, $abeClientInformation, $commandListener, $allBinaryGameLayerManager) = @_;
    @{$java::lang::Object::jpre{$class}}{'WAIT', 'portion'} = (0, 0); my $self = $class-&gt;SUPER::new($commandListener, $allBinaryGameLayerManager, ($java::lang::Object::jloaded{'org::allbinary::game::score::NoHighScoresFactory'} // java::lang::Object::jload('org::allbinary::game::score::NoHighScoresFactory'))-&gt;getInstance(), ($java::lang::Object::jloaded{'org::allbinary::game::init::GDGameStaticInitializerFactory'} // java::lang::Object::jload('org::allbinary::game::init::GDGameStaticInitializerFactory'))-&gt;new(), 0);
    _init_fields($self);
        # super(...) made $self above
        $self-&gt;{imageCache}-&gt;initProgress();
        my $resourceStringArray = $self-&gt;{gdResources}-&gt;{resourceStringArray};
        $self-&gt;{gdResources}-&gt;{currentLayoutRequiredTotal} = scalar(@{$resourceStringArray});
        $self-&gt;{abeClientInformation} = $abeClientInformation;
        $self-&gt;{musicManager} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::music::MusicManagerFactory'} // java::lang::Object::jload('org::allbinary::media::audio::music::MusicManagerFactory'))-&gt;createMusicManager(($java::lang::Object::jloaded{'org::allbinary::media::audio::GD1GameMusicFactory'} // java::lang::Object::jload('org::allbinary::media::audio::GD1GameMusicFactory'))-&gt;getInstance()-&gt;{soundList});
        $self-&gt;cleanupGame();
        ($java::lang::Object::jloaded{'org::allbinary::layer::event::LayerManagerEventHandler'} // java::lang::Object::jload('org::allbinary::layer::event::LayerManagerEventHandler'))-&gt;getInstance()-&gt;addListener(($java::lang::Object::jloaded{'org::allbinary::game::layer::identification::GroupLayerManagerListener'} // java::lang::Object::jload('org::allbinary::game::layer::identification::GroupLayerManagerListener'))-&gt;getInstance());
        my $backgroundBasicColor = $self-&gt;{smallBasicColorCacheFactory}-&gt;getAndOrCreate($self-&gt;{basicColorUtil}-&gt;getARGB(255, 209, 209, 209));
        my $foregroundBasicColor = $self-&gt;{smallBasicColorCacheFactory}-&gt;getAndOrCreate($self-&gt;{basicColorUtil}-&gt;getARGB(255, ((((255 - $backgroundBasicColor-&gt;{red}) &amp; 4294967295) ^ 2147483648) - 2147483648), ((((255 - $backgroundBasicColor-&gt;{green}) &amp; 4294967295) ^ 2147483648) - 2147483648), ((((255 - $backgroundBasicColor-&gt;{blue}) &amp; 4294967295) ^ 2147483648) - 2147483648)));
        $self-&gt;{gameLayerManager}-&gt;setBackgroundBasicColor($backgroundBasicColor);
        $self-&gt;{gameLayerManager}-&gt;setForegroundBasicColor($foregroundBasicColor);
    return $self;
}


sub getInGameMenuBehavior {
    my ($self) = @_;
    return $self-&gt;SUPER::getInGameMenuBehavior(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getInGameMenuBehavior');
        return ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::BaseMenuBehavior'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::BaseMenuBehavior'))-&gt;getInstance();
}


sub setProcessGameProcessorInit {
    my ($self) = @_;
    return $self-&gt;SUPER::setProcessGameProcessorInit(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setProcessGameProcessorInit');
        if (($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))-&gt;getInstance()-&gt;isInGame()) {
            $self-&gt;setProcessGameProcessor(($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::GameProcessor'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::GameProcessor'))-&gt;new($self));
            if (java::lang::Object::jsame($self-&gt;getMainStateProcessor(), $self-&gt;{initGameProcessor})
            ) {
                if (java::lang::Object::jsame($self-&gt;getGameState(), $self-&gt;{gameStateFactory}-&gt;{PLAYING_GAME_STATE})
            ) {
                    $self-&gt;setMainStateProcessor($self-&gt;getProcessGameProcessor());
                }
            }
        } else {
            $self-&gt;setProcessGameProcessor($self-&gt;{initGameProcessor});
        }
}


sub setPlayingGameState {
    my ($self) = @_;
    return $self-&gt;SUPER::setPlayingGameState(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setPlayingGameState');
        $self-&gt;setWait($self-&gt;{WAIT});
        $self-&gt;setGameSpecificPaintableP(do {
            package org::allbinary::game::canvas::GDGameTitleCanvas::AnonymousN70414 { our @ISA = ('org::allbinary::graphics::paint::Paintable', 'java::lang::Object');
            

            sub paint {
                my ($self, $graphics) = @_;
                $self-&gt;{specialAnimation}-&gt;paintXY($graphics, 0, 0);
            }
            

            sub paintThreed {
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                my ($self, $graphics) = @_;
                $self-&gt;{specialAnimation}-&gt;paintThreedXYZ($graphics, 0, 0, 0);
            }
            sub _init_anonymous_fields {
                my ($self) = @_;
                $self-&gt;{specialAnimation} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimation'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimation'))-&gt;getInstance();
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GDGameTitleCanvas::AnonymousN70414'-&gt;can('new') ? 'org::allbinary::game::canvas::GDGameTitleCanvas::AnonymousN70414'-&gt;new() : bless({}, 'org::allbinary::game::canvas::GDGameTitleCanvas::AnonymousN70414'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
        });
}


sub open {
    my ($self) = @_;
    return $self-&gt;SUPER::open(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::open');
        $self-&gt;SUPER::open();
        $self-&gt;{specialAnimation}-&gt;open();
}


sub close {
    my ($self) = @_;
    return $self-&gt;SUPER::close(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::close');
        $self-&gt;SUPER::close();
        $self-&gt;{specialAnimation}-&gt;close();
}


sub initSpecialPaint {
    my ($self) = @_;
    return $self-&gt;SUPER::initSpecialPaint(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::initSpecialPaint');
        $self-&gt;SUPER::initSpecialPaint();
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))-&gt;getInstance()-&gt;{enabled} = 0;
        $self-&gt;setStartIntermissionPaintable(($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullInitUpdatePaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullInitUpdatePaintable'))-&gt;getInstance());
}


# throws Exception
sub mediaInit {
    my ($self) = @_;
    return $self-&gt;SUPER::mediaInit(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::mediaInit');
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, "mediaInit");
        ($java::lang::Object::jloaded{'org::allbinary::media::audio::AllBinaryMediaManager'} // java::lang::Object::jload('org::allbinary::media::audio::AllBinaryMediaManager'))-&gt;init(($java::lang::Object::jloaded{'org::allbinary::media::audio::GDGameSoundsFactory'} // java::lang::Object::jload('org::allbinary::media::audio::GDGameSoundsFactory'))-&gt;getInstance());
}


# throws Exception
sub updateTouch {
    my ($self) = @_;
    return $self-&gt;SUPER::updateTouch(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::updateTouch');
        my $gameInfo = $self-&gt;{gameLayerManager}-&gt;getGameInfo();
}


# throws Exception
sub initConfigurable {
    my ($self, $abeClientInformation) = @_;
    return $self-&gt;SUPER::initConfigurable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::initConfigurable');
        try {
            my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))-&gt;getInstance();
            if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::ChangedGameFeatureListener'} // java::lang::Object::jload('org::allbinary::game::configuration::event::ChangedGameFeatureListener'))-&gt;getInstance()-&gt;isChanged()) {
                $self-&gt;SUPER::initConfigurable($abeClientInformation);
                ($java::lang::Object::jloaded{'org::allbinary::media::AllBinaryVibration'} // java::lang::Object::jload('org::allbinary::media::AllBinaryVibration'))-&gt;init();
                $self-&gt;SUPER::initConfigurablePortion($self-&gt;{portion});
                ($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::ChangedGameFeatureListener'} // java::lang::Object::jload('org::allbinary::game::configuration::event::ChangedGameFeatureListener'))-&gt;getInstance()-&gt;setChanged(0);
                if (!($self-&gt;isRunning())) {
                    return;
                }
            } else {
                $progressCanvas-&gt;addNormalPortion(4, "Skipping Configurable");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, "initConfigurable", $e);
            } else { die $jexception; }}
}


# throws Exception
sub threadInit {
    my ($self) = @_;
    return $self-&gt;SUPER::threadInit(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::threadInit');
        try {
            my $portion = 60;
            $self-&gt;SUPER::initApp($self-&gt;{abeClientInformation});
            if (!($self-&gt;isRunning())) {
                return;
            }
            if (!($self-&gt;isInitialized())) {
                if (!($self-&gt;isRunning())) {
                    return;
                }
                my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))-&gt;getInstance();
                $progressCanvas-&gt;addNormalPortion($self-&gt;{portion}, "Main Processors");
                $self-&gt;setWait($self-&gt;{WAIT});
                $self-&gt;loadState();
                my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
                my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))-&gt;getInstance();
                my $gameFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))-&gt;getInstance();
                if ($features-&gt;isFeature($gameFeatureFactory-&gt;{ARTIFICIAL_INTELLEGENCE_PROCESSOR})) {
                    $list-&gt;add(($java::lang::Object::jloaded{'org::allbinary::ai::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer'} // java::lang::Object::jload('org::allbinary::ai::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer'))-&gt;new());
                }
                if ($features-&gt;isFeature($gameFeatureFactory-&gt;{GAME_INPUT_LAYER_PROCESSOR})) {
                    $list-&gt;add(($java::lang::Object::jloaded{'org::allbinary::game::input::OptimizedGameInputLayerProcessorForCollidableLayer'} // java::lang::Object::jload('org::allbinary::game::input::OptimizedGameInputLayerProcessorForCollidableLayer'))-&gt;new());
                }
                if ($features-&gt;isFeature($gameFeatureFactory-&gt;{TICKABLE_LAYER_PROCESSOR})) {
                    $list-&gt;add(($java::lang::Object::jloaded{'org::allbinary::game::tick::OptimizedTickableLayerProcessor'} // java::lang::Object::jload('org::allbinary::game::tick::OptimizedTickableLayerProcessor'))-&gt;new());
                }
                $self-&gt;{gameLayerManager}-&gt;setLayerProcessorList($list);
                $progressCanvas-&gt;addNormalPortion($self-&gt;{portion}, "Initializing Game");
            }
            $self-&gt;addPlayerGameInput($self-&gt;{gdGameInputProcessor}-&gt;getPlayerGameInput());
            $self-&gt;buildGame_jsig_BOOLEAN(0);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, "_init", $e);
            } else { die $jexception; }}
}


# throws Exception
sub buildGame_jsig_BOOLEAN {
    my ($self, $isProgress) = @_;
    return $self-&gt;SUPER::buildGame(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::buildGame');
        $self-&gt;{specialAnimation} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimation'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimation'))-&gt;getInstance($self, $self-&gt;{gameLayerManager});
        $self-&gt;setPlayingGameState();
        $self-&gt;loadResources($self-&gt;{gameLayerManager}-&gt;getGameInfo()-&gt;getCurrentLevel());
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))-&gt;getInstance();
        my $portion = 30;
        if ($isProgress &amp;&amp; $self-&gt;isMainCanvas()) {
            $progressCanvas-&gt;start();
            $self-&gt;getCustomCommandListener()-&gt;commandAction(($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::command::MyCommandsFactory'} // java::lang::Object::jload('org::allbinary::graphics::displayable::command::MyCommandsFactory'))-&gt;getInstance()-&gt;{SET_DISPLAYABLE}, $progressCanvas);
            $portion = 4;
        }
        ($java::lang::Object::jloaded{'org::allbinary::media::audio::PrimaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::PrimaryPlayerQueueFactory'))-&gt;getInstance()-&gt;clear();
        ($java::lang::Object::jloaded{'org::allbinary::media::audio::SecondaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::SecondaryPlayerQueueFactory'))-&gt;getInstance()-&gt;clear();
        if (!($self-&gt;isRunning())) {
            return;
        }
        $progressCanvas-&gt;addNormalPortion($self-&gt;{portion}, "Building Game Level");
        my $layerManager = $self-&gt;getLayerManager();
        ($java::lang::Object::jloaded{'org::allbinary::game::level::GDGameTitleLevelBuilder'} // java::lang::Object::jload('org::allbinary::game::level::GDGameTitleLevelBuilder'))-&gt;new($layerManager)-&gt;build();
        $progressCanvas-&gt;addNormalPortion($self-&gt;{portion}, "Set Background");
        if (!($self-&gt;isRunning())) {
            return;
        }
        $progressCanvas-&gt;addNormalPortion($self-&gt;{portion}, "Ending Custom Build");
        if (!java::lang::Object::jsame($self-&gt;{gameLayerManager}-&gt;getGameInfo()-&gt;getGameType(), ($java::lang::Object::jloaded{'org::allbinary::game::GameTypeFactory'} // java::lang::Object::jload('org::allbinary::game::GameTypeFactory'))-&gt;getInstance()-&gt;{BOT})
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            ) {
        }
        $self-&gt;SUPER::buildGame($self-&gt;{portion});
        $self-&gt;getStartIntermissionInterface()-&gt;setEnabled(1);
        $self-&gt;getEndLevelIntermissionInterface()-&gt;setEnabled(0);
        $self-&gt;setGameState($self-&gt;{gameStateFactory}-&gt;{PLAYING_GAME_STATE});
}

sub buildGame {
return $_[0]-&gt;buildGame_jsig_BOOLEAN(@_[1..$#_]) if @_ == 2 &amp;&amp; !ref($_[1]);
return $_[0]-&gt;SUPER::buildGame(@_[1..$#_]) if @_ == 2 &amp;&amp; !ref($_[1]);
    return $_[0]-&gt;SUPER::buildGame(@_[1..$#_]) if @_ != 2 &amp;&amp; __PACKAGE__-&gt;can('SUPER::buildGame');
    return $_[0]-&gt;buildGame_jsig_BOOLEAN(@_[1..$#_]);
}


# throws Exception
sub setGameState {
    my ($self, $gameState) = @_;
    return $self-&gt;SUPER::setGameState(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::state::GameState'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setGameState');
        $self-&gt;SUPER::setGameState($gameState);
        my $intermissionFactory = ($java::lang::Object::jloaded{'org::allbinary::game::IntermissionFactory'} // java::lang::Object::jload('org::allbinary::game::IntermissionFactory'))-&gt;getInstance();
        if (java::lang::Object::jsame($self-&gt;getGameState(), $self-&gt;{gameStateFactory}-&gt;{PLAYING_GAME_STATE})
            ) {
            $self-&gt;setMainStateProcessor($self-&gt;getProcessGameProcessor());
        } elsif (java::lang::Object::jsame($self-&gt;getGameState(), $intermissionFactory-&gt;{WAIT_LEVEL_INTERMISSION_GAME_STATE})
             || java::lang::Object::jsame($self-&gt;getGameState(), $intermissionFactory-&gt;{SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE})
             || java::lang::Object::jsame($self-&gt;getGameState(), $intermissionFactory-&gt;{SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE})
            ) {
        } else {
            $self-&gt;setMainStateProcessor($self-&gt;getProcessGameProcessor());
        }
}


sub draw {
    my ($self, $graphics) = @_;
    return $self-&gt;SUPER::draw(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::draw');
        $self-&gt;clear($graphics);
        $self-&gt;{basicSetColorUtil}-&gt;setBasicColorP($graphics, $self-&gt;{gameLayerManager}-&gt;getForegroundBasicColor());
        $self-&gt;{tileLayerPaintable}-&gt;paint($graphics);
        $self-&gt;{gameLayerManager}-&gt;paint($graphics, 0, 0);
        $self-&gt;{nonBotPaintable}-&gt;paint($graphics);
        $self-&gt;{gameSpecificPaintable}-&gt;paint($graphics);
        $self-&gt;{touchPaintable}-&gt;paint($graphics);
        $self-&gt;{screenCapture}-&gt;saveFrame();
        $self-&gt;getTouchPaintableP()-&gt;paint($graphics);
}


# throws Exception
sub processGame {
    my ($self) = @_;
    return $self-&gt;SUPER::processGame(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGame');
        if ($self-&gt;{playerTimeDelayHelper}-&gt;isTimeTNT()) {
            if ($self-&gt;{features}-&gt;isFeature($self-&gt;{soundGameFeature})) {
            }
        }
        $self-&gt;SUPER::processGame();
        $self-&gt;{gamePerformanceInitUpdatePaintable}-&gt;update();
}


# throws Exception
sub processPlayingGame {
    my ($self) = @_;
    return $self-&gt;SUPER::processPlayingGame(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processPlayingGame');
        $self-&gt;{gdNodeStatsFactory}-&gt;reset();
        $self-&gt;{musicManager}-&gt;process();
        $self-&gt;{gdGameInputProcessor}-&gt;process($self-&gt;{gameLayerManager}, $self-&gt;{specialAnimation});
        $self-&gt;SUPER::processPlayingGame();
        $self-&gt;{specialAnimation}-&gt;process();
        $self-&gt;{gdNodeStatsFactory}-&gt;log($self-&gt;{stringBuilder}, $self);
}


sub nextSong {
    my ($self, $nextSongSound, $leftVolume, $rightVolume) = @_;
    return $self-&gt;SUPER::nextSong(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::media::audio::Sound'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::nextSong');
        $self-&gt;{musicManager}-&gt;nextSong($nextSongSound, $leftVolume, $rightVolume);
}


# throws Exception
sub endGameThread {
    my ($self) = @_;
    return $self-&gt;SUPER::endGameThread(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::endGameThread');
        $self-&gt;SUPER::endGameThread();
        $self-&gt;{musicManager}-&gt;stop();
}


sub addCommands {
    my ($self) = @_;
    return $self-&gt;SUPER::addCommands(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addCommands');
        my $gdGameCommandFactory = ($java::lang::Object::jloaded{'org::allbinary::game::GDGameCommandFactory'} // java::lang::Object::jload('org::allbinary::game::GDGameCommandFactory'))-&gt;getInstance();
        my $gameCommandsFactory = ($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))-&gt;getInstance();
        my $myCommandsFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::command::MyCommandsFactory'} // java::lang::Object::jload('org::allbinary::graphics::displayable::command::MyCommandsFactory'))-&gt;getInstance();
        if (!java::lang::Object::jsame(($java::lang::Object::jloaded{'org::allbinary::debug::DebugFactory'} // java::lang::Object::jload('org::allbinary::debug::DebugFactory'))-&gt;getInstance(), ($java::lang::Object::jloaded{'org::allbinary::debug::NoDebug'} // java::lang::Object::jload('org::allbinary::debug::NoDebug'))-&gt;getInstance())
            ) {
            $self-&gt;addCommand($gameCommandsFactory-&gt;{START_TRACE});
        }
        $self-&gt;addCommand($gameCommandsFactory-&gt;{RESTART_COMMAND});
        $self-&gt;addCommand($myCommandsFactory-&gt;{PAUSE_COMMAND});
        $self-&gt;addCommand($gameCommandsFactory-&gt;{QUIT_COMMAND});
}


# throws Exception
sub handleRawKey {
    my ($self, $keyCode, $deviceId, $repeated) = @_;
    return $self-&gt;SUPER::handleRawKey(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::handleRawKey');
}


sub addKeyInputListener {
    my ($self, $playerGameInput) = @_;
    return $self-&gt;SUPER::addKeyInputListener(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::PlayerGameInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addKeyInputListener');
        $self-&gt;SUPER::addKeyInputListener($playerGameInput);
        $self-&gt;{downKeyEventHandler}-&gt;getInstanceForPlayer($playerGameInput-&gt;getPlayerInputId())-&gt;addListenerSingleThreaded($playerGameInput);
        $self-&gt;{upKeyEventHandler}-&gt;getInstanceForPlayer($playerGameInput-&gt;getPlayerInputId())-&gt;addListenerSingleThreaded($playerGameInput);
}


sub removeKeyInputListener {
    my ($self, $playerGameInput) = @_;
    return $self-&gt;SUPER::removeKeyInputListener(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::PlayerGameInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::removeKeyInputListener');
        $self-&gt;SUPER::removeKeyInputListener($playerGameInput);
        $self-&gt;{downKeyEventHandler}-&gt;removeListener($playerGameInput);
        $self-&gt;{upKeyEventHandler}-&gt;removeListener($playerGameInput);
}


sub setRunning {
    my ($self, $running) = @_;
    return $self-&gt;SUPER::setRunning(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setRunning');
        $self-&gt;SUPER::setRunning($running);
        try {
            my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))-&gt;getInstance();
            if (($features-&gt;isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))-&gt;getInstance()-&gt;{OPENGL}) || ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))-&gt;isHTML()) &amp;&amp; !($running)) {
                my $currentDisplayableFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::CurrentDisplayableFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::CurrentDisplayableFactory'))-&gt;getInstance();
                $currentDisplayableFactory-&gt;clearRunnable();
                $self-&gt;end();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{SET_RUNNING}, $e);
            } else { die $jexception; }}
}


sub end2 {
    my ($self) = @_;
    return $self-&gt;SUPER::end2(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::end2');
}


sub end {
    my ($self) = @_;
    return $self-&gt;SUPER::end(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::end');
        try {
            $self-&gt;SUPER::end();
            $self-&gt;{musicManager}-&gt;stop();
            $self-&gt;cleanupManager();
            $self-&gt;{specialAnimation}-&gt;reset();
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance()-&gt;reset();
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{END});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{END}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::init::GDGameStaticInitializerFactory ();
# lazy: use org::allbinary::game::level::GDGameTitleLevelBuilder ();
# lazy: use org::allbinary::input::accelerometer::AccelerometerSensorFactory ();
# lazy: use org::allbinary::input::gyro::AllBinaryOrientationSensor ();
# lazy: use org::allbinary::input::gyro::GyroSensorFactory ();
# lazy: use org::allbinary::media::audio::GDGameSoundsFactory ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text># lazy: use org::allbinary::ai::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::game::GameTypeFactory ();
# lazy: use org::allbinary::game::IntermissionFactory ();
# lazy: use org::allbinary::canvas::FullScreenUtil ();
# lazy: use org::allbinary::debug::DebugFactory ();
# lazy: use org::allbinary::debug::NoDebug ();
# lazy: use org::allbinary::game::GDGameCommandFactory ();
# lazy: use org::allbinary::game::collision::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer ();
# lazy: use org::allbinary::game::configuration::GameSpeed ();
# lazy: use org::allbinary::game::configuration::event::ChangedGameFeatureListener ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeature ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
use org::allbinary::game::combat::canvas::CombatGameCanvas ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::game::displayable::canvas::BaseMenuBehavior ();
# lazy: use org::allbinary::game::displayable::canvas::GamePerformanceInitUpdatePaintable ();
# lazy: use org::allbinary::game::displayable::canvas::StartIntermissionPaintable ();
# lazy: use org::allbinary::game::identification::GroupFactory ();
# lazy: use org::allbinary::game::input::PlayerGameInput ();
# lazy: use org::allbinary::game::input::event::DownKeyEventHandler ();
# lazy: use org::allbinary::game::input::event::UpKeyEventHandler ();
# lazy: use org::allbinary::game::input::OptimizedGameInputLayerProcessorForCollidableLayer ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::PaintableLayerComposite ();
# lazy: use org::allbinary::game::layer::PlayerGameInputGameLayer ();
# lazy: use org::allbinary::game::layer::identification::GroupLayerManagerListener ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::map::GDGeographicMap ();
# lazy: use org::allbinary::game::gd::resource::GDResources ();
# lazy: use org::allbinary::game::gd::resource::GDLazyResources ();
# lazy: use org::allbinary::game::score::BasicHighScoresFactory ();
# lazy: use org::allbinary::game::score::NoHighScoresFactory ();
# lazy: use org::allbinary::game::state::GameState ();
# lazy: use org::allbinary::game::tick::OptimizedTickableLayerProcessor ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::SmallBasicColorCacheFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::command::MyCommandsFactory ();
# lazy: use org::allbinary::media::audio::music::MusicManagerFactory ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEventHandler ();
# lazy: use org::allbinary::graphics::opengles::CurrentDisplayableFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::graphics::paint::InitUpdatePaintable ();
# lazy: use org::allbinary::graphics::paint::NullInitUpdatePaintable ();
use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::graphics::paint::PaintableInterface ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::layer::event::LayerManagerEventHandler ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::media::AllBinaryVibration ();
# lazy: use org::allbinary::media::audio::AllBinaryMediaManager ();
# lazy: use org::allbinary::game::displayable::canvas::GameProcessor ();
# lazy: use org::allbinary::game::displayable::canvas::InitGameProcessor ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
# lazy: use org::allbinary::media::audio::GD1GameMusicFactory ();
# lazy: use org::allbinary::media::audio::PlayerQueue ();
# lazy: use org::allbinary::media::audio::PrimaryPlayerQueueFactory ();
# lazy: use org::allbinary::media::audio::SecondaryPlayerQueueFactory ();
# lazy: use org::allbinary::media::audio::Sound ();
# lazy: use org::allbinary::media::audio::music::MusicManager ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::game::canvas::GDGameInputProcessor ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
