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
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify

#LayoutAction name=Phase1
package org::allbinary::game::canvas::GD0SpecialAnimationActionGDNodes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{abeClientInformation} = ($org::allbinary::game::canvas::GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION // java::lang::Object::jstatic('org::allbinary::game::canvas::GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'));
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0SpecialAnimationActionGDNodes::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0SpecialAnimationActionGDNodes::instance = 'org::allbinary::game::canvas::GD0SpecialAnimationActionGDNodes'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0SpecialAnimationActionGDNodes::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))-&gt;getInstance());
    _init_fields($self);
        # super(...) made $self above
        try {
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = 1.0;
            my $globalImageResources = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGlobalSpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGlobalSpecialAnimationImageResources'))-&gt;getInstanceOrCreate();
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17130"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17144"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17158"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17176"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17194"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17212"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17230"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17248"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17266"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17284"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>}])) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17302"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17320"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17338"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17421"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17439"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17466"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17484"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17511"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17529"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17556"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17574"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17634}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17634");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17634}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_17634} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17699}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17699");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17699}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_17699} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17727}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17727");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17727}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_17727} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17748}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17748");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17748}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_17748} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17778}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17778");
            }
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17778}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_17778} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17836"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17864}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17864");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17864}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_17864} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17885}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17885");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17885}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_17885} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17915}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17915");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17915}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_17915} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17933}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17933");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17933}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_17933} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node18005"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18027}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18027");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18027}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_18027} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18045}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18045");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18045}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_18045} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18067}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18067");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18067}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_18067} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18085}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18085");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18085}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_18085} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18107}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18107");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18107}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_18107} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18132}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18132");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18132}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18132} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18150}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18150");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18150}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18150} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18168}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18168");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18168}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_18168} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18264}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18264");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18264}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18264} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18282}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18282");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18282}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18282} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18324}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18324");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18324}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18324} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18338}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18338");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18338}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_18338} };
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18350}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18350");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18350}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18350} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18362}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18362");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18362}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18362} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18402}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18402");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18402}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18402} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18420}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18420");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18420}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18420} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18438}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18438");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18438}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_18438} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18506}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18506");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18506}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_18506} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18528}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18528");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18528}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_18528} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node18556"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18574}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18574");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18574}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18574} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18592}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18592");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18592}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18592} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18660}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18660");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18660}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18660} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18682}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18682");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18682}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18682} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18716}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18716");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18716}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_18716} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18734}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18734");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18734}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18734} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18752}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18752");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18752}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18752} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node18820"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18842}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18842");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18842}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18842} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18860}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18860");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18860}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18860} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18895}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18895");
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18895}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_18895} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18909}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18909");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18909}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_18909} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18993}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18993");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18993}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_18993} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19011}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19011");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19011}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_19011} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19052}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19052");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19052}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_19052} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19095}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19095");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19095}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19095} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19113}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19113");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19113}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_19113} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19190}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19190");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19190}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_19190} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19259}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19259");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19259}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19259} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19277}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19277");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19277}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19277} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19319}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19319");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19319}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19319} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19337}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19337");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19337}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19337} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19379}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19379");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19379}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19379} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19397}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19397");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19397}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19397} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19439}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19439");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19439}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19439} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19457}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19457");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19457}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19457} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19499}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19499");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19499}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19499} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19517}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19517");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19517}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19517} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19578}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19578");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19578}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19578} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19592}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19592");
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19592}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_19592} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19606}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19606");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19606}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19606} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19620}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19620");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19620}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_19620} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19634}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19634");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19634}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_19634} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19699}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19699");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19699}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19699} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node19766"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19833}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19833");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19833}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_19833} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19855}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19855");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19855}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19855} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19948}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19948");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19948}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_19948} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20010}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20010");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20010}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_20010} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20072}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20072");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20072}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_20072} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20094}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20094");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20094}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_20094} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20168}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20168");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20168}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20168} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20182}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20182");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20182}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_20182} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20196}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20196");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20196}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20196} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node20214"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20232}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20232");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20232}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_20232} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20282}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20282");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20282}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_20282} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20296}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20296");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20296}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20296} };
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node20310"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20328}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20328");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20328}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20328} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20378}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20378");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20378}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20378} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20392}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20392");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20392}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_20392} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20406}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20406");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20406}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20406} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20437}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20437");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20437}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20437} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20478}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20478");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20478}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20478} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20525}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20525");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20525}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20525} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20566}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20566");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20566}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20566} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20580}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20580");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20580}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_20580} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20627}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20627");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20627}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20627} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20641}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20641");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20641}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_20641} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20655}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20655");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20655}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20655} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20673}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20673");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20673}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_20673} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20767}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20767");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20767}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20767} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20789}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20789");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20789}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20789} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20810}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20810");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20810}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_20810} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20847}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20847");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20847}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20847} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20901}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20901");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20901}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_20901} };
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20915}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20915");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20915}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20915} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20929}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20929");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20929}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20929} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20947}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20947");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20947}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20947} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20965}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20965");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20965}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_20965} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21037}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21037");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_21037}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_21037} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node21053"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21100}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21100");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_21100}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_21100} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21224}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21224");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_21224}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_21224} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21272}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21272");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_21272}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_21272} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21290}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21290");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_21290}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD0Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD0Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_21290} };
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Canvas ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::json::me::JSONTokener ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::canvas::GameGlobalsFactory ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::game::GDGameCommandFactory ();
# lazy: use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::GDStructure ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::game::input::GameInputProcessor ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layout::GDObjectFactory ();
# lazy: use org::allbinary::game::layer::GDGameLayerFactory ();
# lazy: use org::allbinary::game::layer::identification::GroupLayerManagerListener ();
# lazy: use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawing ();
# lazy: use org::allbinary::game::layer::GDRectOnlyPrimitiveDrawing ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawingLinesOnlyAnimationFactory ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawingAnimationFactory ();
# lazy: use org::allbinary::game::layer::GDRectOnlyPrimitiveDrawingAnimationFactory ();
# lazy: use org::allbinary::game::physics::velocity::DragVelocityBehavior ();
# lazy: use org::allbinary::game::physics::velocity::NoDragVelocityBehavior ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::game::score::BasicHighScoresFactory ();
# lazy: use org::allbinary::game::score::HighScore ();
# lazy: use org::allbinary::game::score::HighScoreNamePersistanceSingleton ();
# lazy: use org::allbinary::game::score::HighScores ();
# lazy: use org::allbinary::game::score::HighScoresHelperBase ();
# lazy: use org::allbinary::game::score::HighScoresResultsListener ();
# lazy: use org::allbinary::game::score::displayable::HighScoreUtil ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::SmallBasicColorCacheFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::command::MyCommandsFactory ();
# lazy: use org::allbinary::input::event::VirtualKeyboardEventHandler ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::io::file::FileSystem ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::media::audio::Sound ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text># lazy: use org::allbinary::math::NoDecimalTrigTable ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::media::audio::PlayerComposite ();
# lazy: use org::allbinary::thread::SecondaryThreadPool ();
# lazy: use org::allbinary::game::layer::behavior::GDBehaviorUtil ();
# lazy: use org::allbinary::game::layer::behavior::PathFindingBehavior ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::thread::PathFindingThreadPool ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD0Action0GDNodes ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text># lazy: use org::allbinary::game::canvas::GDGameGlobals ();
use org::allbinary::game::canvas::GDGameSoftwareInfo ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GDGlobalSpecialAnimationImageResources ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify

#LayoutAction name=Title
package org::allbinary::game::canvas::GD1SpecialAnimationActionGDNodes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{abeClientInformation} = ($org::allbinary::game::canvas::GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION // java::lang::Object::jstatic('org::allbinary::game::canvas::GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'));
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1SpecialAnimationActionGDNodes::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1SpecialAnimationActionGDNodes::instance = 'org::allbinary::game::canvas::GD1SpecialAnimationActionGDNodes'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD1SpecialAnimationActionGDNodes::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))-&gt;getInstance());
    _init_fields($self);
        # super(...) made $self above
        try {
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
            my $globalImageResources = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGlobalSpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGlobalSpecialAnimationImageResources'))-&gt;getInstanceOrCreate();
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22266}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "22266");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_22266}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD1Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD1Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_22266} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22284}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "22284");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_22284}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD1Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD1Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_22284} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22302}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "22302");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_22302}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD1Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD1Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_22302} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22320}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "22320");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_22320}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD1Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD1Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_22320} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22338}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "22338");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_22338}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD1Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD1Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_22338} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22406}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "22406");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_22406}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD1Action1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD1Action1GDNodes'))-&gt;getInstance()-&gt;{NODE_22406} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22440}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "22440");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_22440}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::action::GD1Action0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::action::GD1Action0GDNodes'))-&gt;getInstance()-&gt;{NODE_22440} };
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Canvas ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::json::me::JSONTokener ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::canvas::GameGlobalsFactory ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::game::GDGameCommandFactory ();
# lazy: use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::GDStructure ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::game::input::GameInputProcessor ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layout::GDObjectFactory ();
# lazy: use org::allbinary::game::layer::GDGameLayerFactory ();
# lazy: use org::allbinary::game::layer::identification::GroupLayerManagerListener ();
# lazy: use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawing ();
# lazy: use org::allbinary::game::layer::GDRectOnlyPrimitiveDrawing ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawingLinesOnlyAnimationFactory ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawingAnimationFactory ();
# lazy: use org::allbinary::game::layer::GDRectOnlyPrimitiveDrawingAnimationFactory ();
# lazy: use org::allbinary::game::physics::velocity::DragVelocityBehavior ();
# lazy: use org::allbinary::game::physics::velocity::NoDragVelocityBehavior ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::game::score::BasicHighScoresFactory ();
# lazy: use org::allbinary::game::score::HighScore ();
# lazy: use org::allbinary::game::score::HighScoreNamePersistanceSingleton ();
# lazy: use org::allbinary::game::score::HighScores ();
# lazy: use org::allbinary::game::score::HighScoresHelperBase ();
# lazy: use org::allbinary::game::score::HighScoresResultsListener ();
# lazy: use org::allbinary::game::score::displayable::HighScoreUtil ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text># lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::SmallBasicColorCacheFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::command::MyCommandsFactory ();
# lazy: use org::allbinary::input::event::VirtualKeyboardEventHandler ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::io::file::FileSystem ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::media::audio::Sound ();
# lazy: use org::allbinary::math::NoDecimalTrigTable ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::media::audio::PlayerComposite ();
# lazy: use org::allbinary::thread::SecondaryThreadPool ();
# lazy: use org::allbinary::game::layer::behavior::GDBehaviorUtil ();
# lazy: use org::allbinary::game::layer::behavior::PathFindingBehavior ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::thread::PathFindingThreadPool ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::game::canvas::node::action::GD1Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD1Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD1Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD1Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD1Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD1Action1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::action::GD1Action0GDNodes ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
use org::allbinary::game::canvas::GDGameSoftwareInfo ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GDGlobalSpecialAnimationImageResources ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
