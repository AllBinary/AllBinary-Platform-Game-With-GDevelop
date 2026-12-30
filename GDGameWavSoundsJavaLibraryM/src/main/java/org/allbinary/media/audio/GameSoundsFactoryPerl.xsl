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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameSoundsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#game
# Generated Code Do Not Modify

#Layout name=Phase1
package org::allbinary::media::audio::GD0GameSoundsFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::audio::GD0GameSoundsFactory'-&gt;new() };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{soundList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::audio::GD0GameSoundsFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        try {
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
            $self-&gt;{soundList}-&gt;add(($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDLowrandomSound'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDLowrandomSound'))-&gt;getInstance());
            $self-&gt;{soundList}-&gt;add(($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDLaserretro004Sound'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDLaserretro004Sound'))-&gt;getInstance());
            $self-&gt;{soundList}-&gt;add(($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDBombLaserretro003Sound'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDBombLaserretro003Sound'))-&gt;getInstance());
            $self-&gt;{soundList}-&gt;add(($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDTwotone2Sound'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDTwotone2Sound'))-&gt;getInstance());
            $self-&gt;{soundList}-&gt;add(($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDRetroExplosionShort07Sound'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDRetroExplosionShort07Sound'))-&gt;getInstance());
            $self-&gt;{soundList}-&gt;add(($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDRetroExplosionShort08Sound'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDRetroExplosionShort08Sound'))-&gt;getInstance());
            $self-&gt;{soundList}-&gt;add(($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDRetroExplosionShort10Sound'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDRetroExplosionShort10Sound'))-&gt;getInstance());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::game::gd::resource::GDLowrandomSound ();
# lazy: use org::allbinary::game::gd::resource::GDLaserretro004Sound ();
# lazy: use org::allbinary::game::gd::resource::GDBombLaserretro003Sound ();
# lazy: use org::allbinary::game::gd::resource::GDTwotone2Sound ();
# lazy: use org::allbinary::game::gd::resource::GDRetroExplosionShort07Sound ();
# lazy: use org::allbinary::game::gd::resource::GDRetroExplosionShort08Sound ();
# lazy: use org::allbinary::game::gd::resource::GDRetroExplosionShort10Sound ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#game
# Generated Code Do Not Modify

#Layout name=Title
package org::allbinary::media::audio::GD1GameSoundsFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::audio::GD1GameSoundsFactory'-&gt;new() };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{soundList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::audio::GD1GameSoundsFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        try {
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
