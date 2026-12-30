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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameMIDlet</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

package org::allbinary::game::GDGameMIDlet;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use Scalar::Util ();
use parent -norequire,'org::allbinary::game::midlet::SpecialDemoGameMidlet';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))-&gt;getInstance();
    $self-&gt;{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))-&gt;getInstance();
}


sub new {
    my ($class, $clientInformationFactory) = @_;
    my $self = $class-&gt;SUPER::new($clientInformationFactory, ($java::lang::Object::jloaded{'org::allbinary::game::midlet::LicenseLoadingTypeFactory'} // java::lang::Object::jload('org::allbinary::game::midlet::LicenseLoadingTypeFactory'))-&gt;getIntance()-&gt;{OTHER}, ($java::lang::Object::jloaded{'org::allbinary::game::midlet::LicensedDemoSetupFactory'} // java::lang::Object::jload('org::allbinary::game::midlet::LicensedDemoSetupFactory'))-&gt;new(), ($java::lang::Object::jloaded{'org::allbinary::game::midlet::LicenseCheckRunnableFactory'} // java::lang::Object::jload('org::allbinary::game::midlet::LicenseCheckRunnableFactory'))-&gt;new());
    _init_fields($self);
        # super(...) made $self above
        my $SIZE = 26;
        my $groupNames = [(undef) x ($SIZE)];
        my $GROUP_ = "Group ";
        my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
        for (my $index = 0; $index &lt; $SIZE; $index++) {
            $stringBuilder-&gt;delete(0, java::lang::Object::jstring_call($stringBuilder, 'length'));
            $groupNames-&gt;[$index] = java::lang::Object::jstring($stringBuilder-&gt;append($GROUP_)-&gt;appendint($index));
        }
        ($java::lang::Object::jloaded{'org::allbinary::game::identification::GroupFactory'} // java::lang::Object::jload('org::allbinary::game::identification::GroupFactory'))-&gt;getInstance()-&gt;init(((int($SIZE) + 32768) % 65536 - 32768), $groupNames);
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::identification::GroupLayerManagerListener'} // java::lang::Object::jload('org::allbinary::game::layer::identification::GroupLayerManagerListener'))-&gt;getInstance()-&gt;init($SIZE);
        my $openGLESImageExclusionUtil = ($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLESImageExclusionUtil'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLESImageExclusionUtil'))-&gt;getInstance();
    return $self;
}


# throws Exception
sub getHelpPaintable {
    my ($self) = @_;
    return $self-&gt;SUPER::getHelpPaintable(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getHelpPaintable');
        return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameInputMappingHelpPaintable'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameInputMappingHelpPaintable'))-&gt;getInstance();
}


# throws Exception
sub createDemoGameCanvasRunnableInterface {
    my ($self) = @_;
    return $self-&gt;SUPER::createDemoGameCanvasRunnableInterface(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createDemoGameCanvasRunnableInterface');
        return $self-&gt;createGDGamePhase1CanvasRunnableInterface();
}


# throws Exception
sub createGDGamePhase1CanvasRunnableInterface_j0 {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGamePhase1Canvas'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGamePhase1Canvas'))-&gt;new(do { my $jc = $self-&gt;{abeClientInformation}; $jc }, $self, $self-&gt;createGameLayerManager());
}


# throws Exception
sub createGDGamePhase1CanvasRunnableInterface_j1 {
    my ($self, $allBinaryGameLayerManager) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGamePhase1Canvas'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGamePhase1Canvas'))-&gt;new($self-&gt;{abeClientInformation}, $self, $allBinaryGameLayerManager);
}

sub createGDGamePhase1CanvasRunnableInterface {
    my ($invocant, @arguments) = @_;
    return createGDGamePhase1CanvasRunnableInterface_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return createGDGamePhase1CanvasRunnableInterface_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant-&gt;SUPER::createGDGamePhase1CanvasRunnableInterface(@arguments) if __PACKAGE__-&gt;can('SUPER::createGDGamePhase1CanvasRunnableInterface');
    die "No method createGDGamePhase1CanvasRunnableInterface takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub setGDGamePhase1CanvasRunnableInterface {
    my ($self) = @_;
    return $self-&gt;SUPER::setGDGamePhase1CanvasRunnableInterface(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setGDGamePhase1CanvasRunnableInterface');
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, "setGDGamePhase1Canvas");
        ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))-&gt;getInstance()-&gt;start();
        my $hashtable = $self-&gt;getStartStateHashtable();
        $self-&gt;setStartStateHashtable(($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))-&gt;getInstance()-&gt;{NULL_TABLE});
        ($java::lang::Object::jloaded{'org::allbinary::thread::PrimaryThreadPool'} // java::lang::Object::jload('org::allbinary::thread::PrimaryThreadPool'))-&gt;getInstance()-&gt;runTask(($java::lang::Object::jloaded{'org::allbinary::game::midlet::GDGamePhase1CanvasRunnable'} // java::lang::Object::jload('org::allbinary::game::midlet::GDGamePhase1CanvasRunnable'))-&gt;new($self, $hashtable));
}


# throws Exception
sub createGameCanvasRunnable {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self-&gt;SUPER::createGameCanvasRunnable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createGameCanvasRunnable');
        return $self-&gt;createGDGameTitleCanvasRunnableInterface($allBinaryGameLayerManager);
}


# throws Exception
sub createGDGameTitleCanvasRunnableInterface_j0 {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameTitleCanvas'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameTitleCanvas'))-&gt;new(do { my $jc = $self-&gt;{abeClientInformation}; $jc }, $self, $self-&gt;createGameLayerManager());
}


# throws Exception
sub createGDGameTitleCanvasRunnableInterface_j1 {
    my ($self, $allBinaryGameLayerManager) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameTitleCanvas'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameTitleCanvas'))-&gt;new($self-&gt;{abeClientInformation}, $self, $allBinaryGameLayerManager);
}

sub createGDGameTitleCanvasRunnableInterface {
    my ($invocant, @arguments) = @_;
    return createGDGameTitleCanvasRunnableInterface_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return createGDGameTitleCanvasRunnableInterface_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant-&gt;SUPER::createGDGameTitleCanvasRunnableInterface(@arguments) if __PACKAGE__-&gt;can('SUPER::createGDGameTitleCanvasRunnableInterface');
    die "No method createGDGameTitleCanvasRunnableInterface takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub setGDGameTitleCanvasRunnableInterface {
    my ($self) = @_;
    return $self-&gt;SUPER::setGDGameTitleCanvasRunnableInterface(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setGDGameTitleCanvasRunnableInterface');
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, "setGDGameTitleCanvas");
        ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))-&gt;getInstance()-&gt;start();
        my $hashtable = $self-&gt;getStartStateHashtable();
        $self-&gt;setStartStateHashtable(($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))-&gt;getInstance()-&gt;{NULL_TABLE});
        ($java::lang::Object::jloaded{'org::allbinary::thread::PrimaryThreadPool'} // java::lang::Object::jload('org::allbinary::thread::PrimaryThreadPool'))-&gt;getInstance()-&gt;runTask(($java::lang::Object::jloaded{'org::allbinary::game::midlet::GDGameTitleCanvasRunnable'} // java::lang::Object::jload('org::allbinary::game::midlet::GDGameTitleCanvasRunnable'))-&gt;new($self, $hashtable));
}


# throws Exception
sub createHighScoresCanvas {
    my ($self) = @_;
    return $self-&gt;SUPER::createHighScoresCanvas(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createHighScoresCanvas');
        my $layerManager = $self-&gt;createGameLayerManager();
        return ($java::lang::Object::jloaded{'org::allbinary::game::score::displayable::HighScoresCanvas'} // java::lang::Object::jload('org::allbinary::game::score::displayable::HighScoresCanvas'))-&gt;new($self, $layerManager, $layerManager-&gt;getGameInfo(), ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScoresPaintable'} // java::lang::Object::jload('org::allbinary::game::score::HighScoresPaintable'))-&gt;new(), ($java::lang::Object::jloaded{'org::allbinary::game::score::NoHighScoresFactory'} // java::lang::Object::jload('org::allbinary::game::score::NoHighScoresFactory'))-&gt;getInstance(), ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScoresCanvasNoInputProcessorFactory'} // java::lang::Object::jload('org::allbinary::game::score::HighScoresCanvasNoInputProcessorFactory'))-&gt;new());
}


sub getHighestLevel {
    my ($self) = @_;
    return $self-&gt;SUPER::getHighestLevel(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getHighestLevel');
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))-&gt;put("******************Demo Level Limited To: 6", $self, "getMaxLevel");
        return ($java::lang::Object::jloaded{'org::allbinary::game::midlet::LicenseLevelUtil'} // java::lang::Object::jload('org::allbinary::game::midlet::LicenseLevelUtil'))-&gt;getInstance()-&gt;getMaxLevel(($org::allbinary::game::layer::GDGameLayerManager::MAX_LEVEL // java::lang::Object::jstatic('org::allbinary::game::layer::GDGameLayerManager', 'MAX_LEVEL')), 6);
}


sub createGameLayerManager {
    my ($self) = @_;
    return $self-&gt;SUPER::createGameLayerManager(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createGameLayerManager');
        my $gameInfo = ($java::lang::Object::jloaded{'org::allbinary::game::GameInfo'} // java::lang::Object::jload('org::allbinary::game::GameInfo'))-&gt;new(($java::lang::Object::jloaded{'org::allbinary::game::GameTypeFactory'} // java::lang::Object::jload('org::allbinary::game::GameTypeFactory'))-&gt;getInstance()-&gt;{SINGLE_PLAYER}, ($org::allbinary::game::GameMode::SERVER // java::lang::Object::jstatic('org::allbinary::game::GameMode', 'SERVER')), ($java::lang::Object::jloaded{'org::allbinary::game::PlayerTypesFactory'} // java::lang::Object::jload('org::allbinary::game::PlayerTypesFactory'))-&gt;getInstance()-&gt;{PLAYER_TYPE_ONE}, $self-&gt;getHighestLevel(), 1);
        my $basicColorFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))-&gt;getInstance();
        my $backgroundBasicColor = $basicColorFactory-&gt;{BLACK};
        my $foregroundBasicColor = $basicColorFactory-&gt;{WHITE};
        return 'org::allbinary::game::layer::GDGameLayerManager'-&gt;new($backgroundBasicColor, $foregroundBasicColor, $gameInfo);
}


# throws Exception
sub mediaShutdown {
    my ($self) = @_;
    return $self-&gt;SUPER::mediaShutdown(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::mediaShutdown');
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, "mediaShutdown - postStopGameCanvasRunnableInterface");
        ($java::lang::Object::jloaded{'org::allbinary::media::audio::AllBinaryMediaManagerShutdown'} // java::lang::Object::jload('org::allbinary::media::audio::AllBinaryMediaManagerShutdown'))-&gt;shutdown(($java::lang::Object::jloaded{'org::allbinary::media::audio::EarlySoundsFactory'} // java::lang::Object::jload('org::allbinary::media::audio::EarlySoundsFactory'))-&gt;getInstance());
        ($java::lang::Object::jloaded{'org::allbinary::media::audio::AllBinaryMediaManagerShutdown'} // java::lang::Object::jload('org::allbinary::media::audio::AllBinaryMediaManagerShutdown'))-&gt;shutdown(($java::lang::Object::jloaded{'org::allbinary::media::audio::GDGameSoundsFactory'} // java::lang::Object::jload('org::allbinary::media::audio::GDGameSoundsFactory'))-&gt;getInstance());
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, "mediaShutdown - postStopGameCanvasRunnableInterface");
}


sub setDisplay {
    my ($self, $newDisplay) = @_;
    return $self-&gt;SUPER::setDisplay(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setDisplay');
        do { my $jo = $self-&gt;{gameGlobalsFactory}; $jo-&gt;{newDisplaybleTime} = int(Time::HiRes::time() * 1000) };
        $self-&gt;SUPER::setDisplay($newDisplay);
}


# throws Exception
sub startGameCanvasRunnableInterface {
    my ($self) = @_;
    return $self-&gt;SUPER::startGameCanvasRunnableInterface(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::startGameCanvasRunnableInterface');
        $self-&gt;{gameGlobalsFactory}-&gt;{newCanvas} = 1;
        $self-&gt;SUPER::startGameCanvasRunnableInterface();
}


sub commandAction {
    my ($self, $command, $displayable2) = @_;
    return $self-&gt;SUPER::commandAction(@_[1..$#_]) if (@_ != 3) &amp;&amp; __PACKAGE__-&gt;can('SUPER::commandAction');
        try {
            my $gdGameCommandFactory = ($java::lang::Object::jloaded{'org::allbinary::game::GDGameCommandFactory'} // java::lang::Object::jload('org::allbinary::game::GDGameCommandFactory'))-&gt;getInstance();
            my $displayable = $self-&gt;getCurrentDisplayable();
            if ((Scalar::Util::blessed($displayable) &amp;&amp; $displayable-&gt;isa('org::allbinary::canvas::RunnableCanvas'))) {
                my $runnableCanvas = $displayable;
                $runnableCanvas-&gt;end2();
            }
            if (java::lang::Object::jequals($command, $gdGameCommandFactory-&gt;{PHASE1_GD_LAYOUT})) {
                if ($self-&gt;{gameStartTimeHelper}-&gt;isTimeTNT()) {
                    $self-&gt;setGDGamePhase1CanvasRunnableInterface();
                } else {
                    $self-&gt;{logUtil}-&gt;putF("Starting Game Too Often", $self, ($java::lang::Object::jloaded{'org::allbinary::midlet::MidletStrings'} // java::lang::Object::jload('org::allbinary::midlet::MidletStrings'))-&gt;getInstance()-&gt;{COMMAND_ACTION});
                }
            } elsif (java::lang::Object::jequals($command, $gdGameCommandFactory-&gt;{TITLE_GD_LAYOUT})) {
                if ($self-&gt;{gameStartTimeHelper}-&gt;isTimeTNT()) {
                    $self-&gt;setGDGameTitleCanvasRunnableInterface();
                } else {
                    $self-&gt;{logUtil}-&gt;putF("Starting Game Too Often", $self, ($java::lang::Object::jloaded{'org::allbinary::midlet::MidletStrings'} // java::lang::Object::jload('org::allbinary::midlet::MidletStrings'))-&gt;getInstance()-&gt;{COMMAND_ACTION});
                }
            } else {
                $self-&gt;SUPER::commandAction($command, $displayable2);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, ($java::lang::Object::jloaded{'org::allbinary::midlet::MidletStrings'} // java::lang::Object::jload('org::allbinary::midlet::MidletStrings'))-&gt;getInstance()-&gt;{COMMAND_ACTION}, $e);
            if (!java::lang::Object::jsame($command, ($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))-&gt;getInstance()-&gt;{EXIT_COMMAND})
            ) {
                $self-&gt;exitProgress(0);
            }
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::Displayable ();
# lazy: use org::allbinary::game::canvas::GDGamePhase1Canvas ();
# lazy: use org::allbinary::game::midlet::GDGamePhase1CanvasRunnable ();
# lazy: use org::allbinary::game::canvas::GDGameTitleCanvas ();
# lazy: use org::allbinary::game::midlet::GDGameTitleCanvasRunnable ();
# lazy: use org::allbinary::canvas::RunnableCanvas ();
# lazy: use org::allbinary::game::canvas::GDGameInputMappingHelpPaintable ();
# lazy: use org::allbinary::game::canvas::GDGameSoftwareInfo ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
use org::allbinary::game::layer::GDGameLayerManager ();
# lazy: use org::allbinary::media::audio::GDGameSoundsFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::canvas::GameGlobalsFactory ();
# lazy: use org::allbinary::game::GameInfo ();
use org::allbinary::game::GameMode ();
# lazy: use org::allbinary::game::GameTypeFactory ();
# lazy: use org::allbinary::game::midlet::LicenseCheckRunnableFactory ();
# lazy: use org::allbinary::game::midlet::LicensedDemoSetupFactory ();
# lazy: use org::allbinary::game::PlayerTypesFactory ();
# lazy: use org::allbinary::game::score::HighScoresCanvasNoInputProcessorFactory ();
# lazy: use org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface ();
# lazy: use org::allbinary::game::identification::GroupFactory ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::identification::GroupLayerManagerListener ();
# lazy: use org::allbinary::game::midlet::LicenseLevelUtil ();
# lazy: use org::allbinary::game::midlet::LicenseLoadingTypeFactory ();
use org::allbinary::game::midlet::SpecialDemoGameMidlet ();
# lazy: use org::allbinary::game::paint::help::HelpPaintable ();
# lazy: use org::allbinary::game::score::BasicHighScoresFactory ();
# lazy: use org::allbinary::game::score::NoHighScoresFactory ();
# lazy: use org::allbinary::game::score::HighScoresPaintable ();
# lazy: use org::allbinary::game::score::displayable::HighScoresCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::image::opengles::OpenGLESImageExclusionUtil ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::ClientInformationFactory ();
# lazy: use org::allbinary::media::audio::AllBinaryMediaManagerShutdown ();
# lazy: use org::allbinary::media::audio::EarlySoundsFactory ();
# lazy: use org::allbinary::midlet::MidletStrings ();
# lazy: use org::allbinary::thread::PrimaryThreadPool ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::util::ABHashtable ();
use java::lang::System ();
# lazy: use org::allbinary::game::GDGameCommandFactory ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
