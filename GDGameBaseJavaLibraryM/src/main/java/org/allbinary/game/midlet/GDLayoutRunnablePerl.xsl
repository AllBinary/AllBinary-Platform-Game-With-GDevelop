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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutRunnable</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

package org::allbinary::game::midlet::GDGamePhase1CanvasRunnable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{demoGameMidlet} = undef unless exists $self-&gt;{demoGameMidlet};
    $self-&gt;{hashtable} = undef unless exists $self-&gt;{hashtable};
    $self-&gt;{startGameMidletEvent} = undef unless exists $self-&gt;{startGameMidletEvent};
}


sub new {
    my ($class, $demoGameMidlet, $hashtable) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self-&gt;{demoGameMidlet} = $demoGameMidlet;
        $self-&gt;{hashtable} = $hashtable;
        $self-&gt;{startGameMidletEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::midlet::DemoGameMidletEvent'} // java::lang::Object::jload('org::allbinary::game::midlet::DemoGameMidletEvent'))-&gt;new($self, ($java::lang::Object::jloaded{'org::allbinary::game::midlet::DemoGameMidletStateFactory'} // java::lang::Object::jload('org::allbinary::game::midlet::DemoGameMidletStateFactory'))-&gt;getInstance()-&gt;{START_GAME});
    return $self;
}


sub run {
    my ($self) = @_;
        try {
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START_RUNNABLE}, $self, $self-&gt;{commonStrings}-&gt;{RUN});
            $self-&gt;{demoGameMidlet}-&gt;commandAction(($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::command::MyCommandsFactory'} // java::lang::Object::jload('org::allbinary::graphics::displayable::command::MyCommandsFactory'))-&gt;getInstance()-&gt;{SET_DISPLAYABLE}, ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))-&gt;getInstance());
            $self-&gt;{demoGameMidlet}-&gt;stopGameCanvasRunnableInterface();
            $self-&gt;{demoGameMidlet}-&gt;setGameCanvasRunnableInterface($self-&gt;{demoGameMidlet}-&gt;createGDGamePhase1CanvasRunnableInterface());
            $self-&gt;{demoGameMidlet}-&gt;getGameCanvasRunnableInterface()-&gt;setLoadStateHashtable($self-&gt;{hashtable});
            $self-&gt;{demoGameMidlet}-&gt;startGameCanvasRunnableInterface();
            ($java::lang::Object::jloaded{'org::allbinary::game::midlet::DemoGameMidletEventHandler'} // java::lang::Object::jload('org::allbinary::game::midlet::DemoGameMidletEventHandler'))-&gt;getInstance()-&gt;fireEvent($self-&gt;{startGameMidletEvent});
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END_RUNNABLE}, $self, $self-&gt;{commonStrings}-&gt;{RUN});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{RUN}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::game::GDGameMIDlet ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::graphics::displayable::command::MyCommandsFactory ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::midlet::DemoGameMidletEvent ();
# lazy: use org::allbinary::game::midlet::DemoGameMidletStateFactory ();
# lazy: use org::allbinary::game::midlet::DemoGameMidletEventHandler ();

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

package org::allbinary::game::midlet::GDGameTitleCanvasRunnable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{demoGameMidlet} = undef unless exists $self-&gt;{demoGameMidlet};
    $self-&gt;{hashtable} = undef unless exists $self-&gt;{hashtable};
    $self-&gt;{startGameMidletEvent} = undef unless exists $self-&gt;{startGameMidletEvent};
}


sub new {
    my ($class, $demoGameMidlet, $hashtable) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self-&gt;{demoGameMidlet} = $demoGameMidlet;
        $self-&gt;{hashtable} = $hashtable;
        $self-&gt;{startGameMidletEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::midlet::DemoGameMidletEvent'} // java::lang::Object::jload('org::allbinary::game::midlet::DemoGameMidletEvent'))-&gt;new($self, ($java::lang::Object::jloaded{'org::allbinary::game::midlet::DemoGameMidletStateFactory'} // java::lang::Object::jload('org::allbinary::game::midlet::DemoGameMidletStateFactory'))-&gt;getInstance()-&gt;{START_GAME});
    return $self;
}


sub run {
    my ($self) = @_;
        try {
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START_RUNNABLE}, $self, $self-&gt;{commonStrings}-&gt;{RUN});
            $self-&gt;{demoGameMidlet}-&gt;commandAction(($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::command::MyCommandsFactory'} // java::lang::Object::jload('org::allbinary::graphics::displayable::command::MyCommandsFactory'))-&gt;getInstance()-&gt;{SET_DISPLAYABLE}, ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))-&gt;getInstance());
            $self-&gt;{demoGameMidlet}-&gt;stopGameCanvasRunnableInterface();
            $self-&gt;{demoGameMidlet}-&gt;setGameCanvasRunnableInterface($self-&gt;{demoGameMidlet}-&gt;createGDGameTitleCanvasRunnableInterface());
            $self-&gt;{demoGameMidlet}-&gt;getGameCanvasRunnableInterface()-&gt;setLoadStateHashtable($self-&gt;{hashtable});
            $self-&gt;{demoGameMidlet}-&gt;startGameCanvasRunnableInterface();
            ($java::lang::Object::jloaded{'org::allbinary::game::midlet::DemoGameMidletEventHandler'} // java::lang::Object::jload('org::allbinary::game::midlet::DemoGameMidletEventHandler'))-&gt;getInstance()-&gt;fireEvent($self-&gt;{startGameMidletEvent});
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END_RUNNABLE}, $self, $self-&gt;{commonStrings}-&gt;{RUN});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{RUN}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::game::GDGameMIDlet ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::graphics::displayable::command::MyCommandsFactory ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::midlet::DemoGameMidletEvent ();
# lazy: use org::allbinary::game::midlet::DemoGameMidletStateFactory ();
# lazy: use org::allbinary::game::midlet::DemoGameMidletEventHandler ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
