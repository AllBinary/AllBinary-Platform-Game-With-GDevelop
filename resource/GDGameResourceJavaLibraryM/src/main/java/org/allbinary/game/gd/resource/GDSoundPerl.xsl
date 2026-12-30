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
<xsl:when test="$GDNAME='BombLaserretro003'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$GDNAME='Laserretro004'"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$GDNAME='Lowrandom'"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort07'"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort08'"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort10'"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$GDNAME='Twotone2'"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDSound</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify

package org::allbinary::game::gd::resource::GDBombLaserretro003Sound;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::audio::CompositeSound';

tie our $soundInterface, 'java::lang::LazyStatic', sub { 'org::allbinary::game::gd::resource::GDBombLaserretro003Sound'-&gt;new() };


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        # super(...) made $self above
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::gd::resource::GDBombLaserretro003Sound::soundInterface;
}


sub getDuration {
    my ($self) = @_;
    return $self-&gt;SUPER::getDuration(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getDuration');
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::media::audio::Sound ();
use org::allbinary::media::audio::CompositeSound ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text># Generated Code Do Not Modify

package org::allbinary::game::gd::resource::GDLaserretro004Sound;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::audio::CompositeSound';

tie our $soundInterface, 'java::lang::LazyStatic', sub { 'org::allbinary::game::gd::resource::GDLaserretro004Sound'-&gt;new() };


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        # super(...) made $self above
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::gd::resource::GDLaserretro004Sound::soundInterface;
}


sub getDuration {
    my ($self) = @_;
    return $self-&gt;SUPER::getDuration(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getDuration');
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::media::audio::Sound ();
use org::allbinary::media::audio::CompositeSound ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text># Generated Code Do Not Modify

package org::allbinary::game::gd::resource::GDLowrandomSound;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::audio::CompositeSound';

tie our $soundInterface, 'java::lang::LazyStatic', sub { 'org::allbinary::game::gd::resource::GDLowrandomSound'-&gt;new() };


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        # super(...) made $self above
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::gd::resource::GDLowrandomSound::soundInterface;
}


sub getDuration {
    my ($self) = @_;
    return $self-&gt;SUPER::getDuration(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getDuration');
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::media::audio::Sound ();
use org::allbinary::media::audio::CompositeSound ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text># Generated Code Do Not Modify

package org::allbinary::game::gd::resource::GDRetroExplosionShort07Sound;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::audio::CompositeSound';

tie our $soundInterface, 'java::lang::LazyStatic', sub { 'org::allbinary::game::gd::resource::GDRetroExplosionShort07Sound'-&gt;new() };


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        # super(...) made $self above
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::gd::resource::GDRetroExplosionShort07Sound::soundInterface;
}


sub getDuration {
    my ($self) = @_;
    return $self-&gt;SUPER::getDuration(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getDuration');
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::media::audio::Sound ();
use org::allbinary::media::audio::CompositeSound ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text># Generated Code Do Not Modify

package org::allbinary::game::gd::resource::GDRetroExplosionShort08Sound;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::audio::CompositeSound';

tie our $soundInterface, 'java::lang::LazyStatic', sub { 'org::allbinary::game::gd::resource::GDRetroExplosionShort08Sound'-&gt;new() };


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        # super(...) made $self above
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::gd::resource::GDRetroExplosionShort08Sound::soundInterface;
}


sub getDuration {
    my ($self) = @_;
    return $self-&gt;SUPER::getDuration(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getDuration');
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::media::audio::Sound ();
use org::allbinary::media::audio::CompositeSound ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text># Generated Code Do Not Modify

package org::allbinary::game::gd::resource::GDRetroExplosionShort10Sound;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::audio::CompositeSound';

tie our $soundInterface, 'java::lang::LazyStatic', sub { 'org::allbinary::game::gd::resource::GDRetroExplosionShort10Sound'-&gt;new() };


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        # super(...) made $self above
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::gd::resource::GDRetroExplosionShort10Sound::soundInterface;
}


sub getDuration {
    my ($self) = @_;
    return $self-&gt;SUPER::getDuration(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getDuration');
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::media::audio::Sound ();
use org::allbinary::media::audio::CompositeSound ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text># Generated Code Do Not Modify

package org::allbinary::game::gd::resource::GDTwotone2Sound;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::audio::CompositeSound';

tie our $soundInterface, 'java::lang::LazyStatic', sub { 'org::allbinary::game::gd::resource::GDTwotone2Sound'-&gt;new() };


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        # super(...) made $self above
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::gd::resource::GDTwotone2Sound::soundInterface;
}


sub getDuration {
    my ($self) = @_;
    return $self-&gt;SUPER::getDuration(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getDuration');
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::media::audio::Sound ();
use org::allbinary::media::audio::CompositeSound ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
