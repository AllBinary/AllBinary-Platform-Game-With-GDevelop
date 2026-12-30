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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExtensionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify

#Current exclusion list (Used by RPG) - TextInputVirtualKeyboard, TouchScreen, PanelSpriteSlider, MirrorFillBarExtension, SpriteMultitouchJoystick'
package org::allbinary::game::canvas::GDExtensionGDNodes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDExtensionGDNodes'-&gt;new() };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdNodeStatsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeStatsFactory'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeStatsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GDExtensionGDNodes::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))-&gt;getInstance());
    _init_fields($self);
        # super(...) made $self above
        try {
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}


sub mod {
    my ($self, $value, $mod) = @_;
    return $self-&gt;SUPER::mod(@_[1..$#_]) if (@_ != 3) &amp;&amp; __PACKAGE__-&gt;can('SUPER::mod');
        return do { use integer; $value % $mod };
}


sub round_j1_1 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *round_jsig_INT = \&amp;round_j1_1; }


sub round_j1_2 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *round_jsig_LONG = \&amp;round_j1_2; }


sub round_j1_3 {
    my ($self, $value) = @_;
        return java::lang::Object::jround_int($value);
}
BEGIN { *round_jsig_FLOAT = \&amp;round_j1_3; }

sub round {
    my ($invocant, @arguments) = @_;
    return round_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant-&gt;SUPER::round(@arguments) if __PACKAGE__-&gt;can('SUPER::round');
    die "No method round takes " . scalar(@arguments) . " arguments";
}

sub round_j1 {
    my ($invocant, @arguments) = @_;
    return round_j1_1($invocant, @arguments) if 1 &amp;&amp; !ref($arguments[0]);
    return round_j1_2($invocant, @arguments) if 1 &amp;&amp; !ref($arguments[0]);
    return round_j1_3($invocant, @arguments);
}


sub GetArgumentAsNumber {
    my ($self, $value) = @_;
    return $self-&gt;SUPER::GetArgumentAsNumber(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::GetArgumentAsNumber');
        return $value;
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
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
