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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSounds</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#game
# Generated Code Do Not Modify

package org::allbinary::media::audio::GDGameSounds;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::audio::BaseSoundsFactory';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{soundInterfaceArray} = [(undef) x (0)];
}

sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new();
    _init_fields($self);
    return $self;
}


sub init {
    my ($self) = @_;
    return $self-&gt;SUPER::init(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::init');
        my $index = 0;
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $list-&gt;add(($java::lang::Object::jloaded{'org::allbinary::media::audio::SelectSound'} // java::lang::Object::jload('org::allbinary::media::audio::SelectSound'))-&gt;getInstance());
        $list-&gt;add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))-&gt;getInstance());
        my $gd0GameMusicFactory = ($java::lang::Object::jloaded{'org::allbinary::media::audio::GD0GameMusicFactory'} // java::lang::Object::jload('org::allbinary::media::audio::GD0GameMusicFactory'))-&gt;getInstance();
        $list-&gt;addAllList($gd0GameMusicFactory-&gt;{soundList});
        my $gd0GameSoundsFactory = ($java::lang::Object::jloaded{'org::allbinary::media::audio::GD0GameSoundsFactory'} // java::lang::Object::jload('org::allbinary::media::audio::GD0GameSoundsFactory'))-&gt;getInstance();
        $list-&gt;addAllList($gd0GameSoundsFactory-&gt;{soundList});
        my $gd1GameMusicFactory = ($java::lang::Object::jloaded{'org::allbinary::media::audio::GD1GameMusicFactory'} // java::lang::Object::jload('org::allbinary::media::audio::GD1GameMusicFactory'))-&gt;getInstance();
        $list-&gt;addAllList($gd1GameMusicFactory-&gt;{soundList});
        my $gd1GameSoundsFactory = ($java::lang::Object::jloaded{'org::allbinary::media::audio::GD1GameSoundsFactory'} // java::lang::Object::jload('org::allbinary::media::audio::GD1GameSoundsFactory'))-&gt;getInstance();
        $list-&gt;addAllList($gd1GameSoundsFactory-&gt;{soundList});
        my $size = $list-&gt;size();
        $self-&gt;{soundInterfaceArray} = [(undef) x ($size)];
        for (my $index2 = 0; $index2 &lt; $size; $index2++) {
            do { my $ja = $self-&gt;{soundInterfaceArray}; my $ji = $index2; $ja-&gt;[$ji] = $list-&gt;get($index2) };
        }
}


# throws Exception
sub getSoundInterfaceArray {
    my ($self) = @_;
    return $self-&gt;SUPER::getSoundInterfaceArray(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getSoundInterfaceArray');
        return $self-&gt;{soundInterfaceArray};
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::media::audio::BaseSoundsFactory ();
# lazy: use org::allbinary::media::audio::SelectSound ();
# lazy: use org::allbinary::media::audio::ErrorSound ();
# lazy: use org::allbinary::media::audio::GD0GameMusicFactory ();
# lazy: use org::allbinary::media::audio::GD0GameSoundsFactory ();
# lazy: use org::allbinary::media::audio::GD1GameMusicFactory ();
# lazy: use org::allbinary::media::audio::GD1GameSoundsFactory ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
