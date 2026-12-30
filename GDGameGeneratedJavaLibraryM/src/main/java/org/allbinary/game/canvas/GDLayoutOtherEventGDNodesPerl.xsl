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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify

#LayoutOtherEvent name=Phase1
package org::allbinary::game::canvas::GD0SpecialAnimationOtherEventGDNodes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gameTickDisplayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))-&gt;getInstance();
    $self-&gt;{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))-&gt;getInstance();
    $self-&gt;{objectStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDObjectStrings'} // java::lang::Object::jload('org::allbinary::game::layout::GDObjectStrings'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
    $self-&gt;{imageResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationImageResources'))-&gt;getInstance();
    $self-&gt;{resources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGDResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGDResources'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0SpecialAnimationOtherEventGDNodes::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0SpecialAnimationOtherEventGDNodes::instance = 'org::allbinary::game::canvas::GD0SpecialAnimationOtherEventGDNodes'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0SpecialAnimationOtherEventGDNodes::instance;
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
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17091"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17114"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17416"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17461"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17506"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17551"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17626"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17688}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17688");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17688}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_17688} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17722}])) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17722");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17722}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_17722} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17773}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17773");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17773}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_17773} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17831}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17831");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17831}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_17831} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17859}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17859");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17859}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_17859} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17910}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17910");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17910}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_17910} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17956}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17956");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17956}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_17956} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17979}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17979");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_17979}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_17979} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18127}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18127");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18127}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_18127} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18188}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18188");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18188}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_18188} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18241}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18241");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18241}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_18241} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18301}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18301");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18301}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_18301} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18375}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18375");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18375}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_18375} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18397}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18397");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18397}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_18397} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18456}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18456");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18456}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_18456} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18551}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18551");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18551}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_18551} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18610}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18610");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18610}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_18610} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18701}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18701");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18701}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_18701} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18711}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18711");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18711}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_18711} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18770}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18770");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18770}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_18770} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18890}])) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18890");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18890}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_18890} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18965}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18965");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18965}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_18965} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18970}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18970");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_18970}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_18970} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19029}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19029");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19029}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19029} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19072}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19072");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19072}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_19072} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19166}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19166");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19166}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19166} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19236}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19236");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19236}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19236} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19296}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19296");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19296}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19296} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19356}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19356");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19356}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19356} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19416}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19416");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19416}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19416} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19476}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19476");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19476}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19476} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node19536"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19559}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19559");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19559}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19559} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19652}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19652");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19652}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_19652} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19676}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19676");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19676}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19676} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19719}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19719");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19719}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19719} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19743}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19743");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19743}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_19743} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19786}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19786");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19786}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19786} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19810}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19810");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19810}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_19810} };
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19883}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19883");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19883}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_19883} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19906}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19906");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19906}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19906} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19925}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19925");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19925}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19925} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19968}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19968");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19968}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19968} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19987}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19987");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19987}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_19987} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20030}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20030");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20030}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_20030} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20049}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20049");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20049}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_20049} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20121}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20121");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20121}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_20121} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20144}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20144");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20144}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_20144} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20258}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20258");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20258}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_20258} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20354}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20354");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20354}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_20354} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20432}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20432");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20432}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_20432} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20455}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20455");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20455}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_20455} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20497}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20497");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20497}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_20497} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20520}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20520");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20520}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_20520} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20543}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20543");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20543}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_20543} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20603}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20603");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20603}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_20603} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20699}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20699");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20699}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_20699} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20722}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20722");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20722}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_20722} };
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20744}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20744");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20744}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_20744} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20805}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20805");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20805}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_20805} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20828}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20828");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20828}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_20828} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20877}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20877");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20877}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_20877} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20991}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20991");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20991}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_20991} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21014}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21014");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_21014}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_21014} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21072}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21072");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_21072}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_21072} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21095}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21095");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_21095}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_21095} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node21119"/><xsl:text>");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21172}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21172");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_21172}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_21172} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21241}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21241");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_21241}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_21241} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21267}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21267");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_21267}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_21267} };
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
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::GDGameLayerFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layout::GDObjectStrings ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::game::layer::identification::GroupLayerManagerListener ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::io::file::FileSystem ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text># lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGDResources ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify

#LayoutOtherEvent name=Title
package org::allbinary::game::canvas::GD1SpecialAnimationOtherEventGDNodes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gameTickDisplayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))-&gt;getInstance();
    $self-&gt;{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))-&gt;getInstance();
    $self-&gt;{objectStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDObjectStrings'} // java::lang::Object::jload('org::allbinary::game::layout::GDObjectStrings'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1GDObjectsFactory'))-&gt;getInstance();
    $self-&gt;{imageResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationImageResources'))-&gt;getInstance();
    $self-&gt;{resources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGDResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGDResources'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1SpecialAnimationOtherEventGDNodes::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1SpecialAnimationOtherEventGDNodes::instance = 'org::allbinary::game::canvas::GD1SpecialAnimationOtherEventGDNodes'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD1SpecialAnimationOtherEventGDNodes::instance;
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
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22250}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "22250");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_22250}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD1BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD1BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_22250} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22387}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "22387");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_22387}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD1BuiltIn1GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD1BuiltIn1GDNodes'))-&gt;getInstance()-&gt;{NODE_22387} };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22424}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "22424");
            }
            do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_22424}; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::node::builtin::GD1BuiltIn0GDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::node::builtin::GD1BuiltIn0GDNodes'))-&gt;getInstance()-&gt;{NODE_22424} };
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
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::GDGameLayerFactory ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layout::GDObjectStrings ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::game::layer::identification::GroupLayerManagerListener ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::io::file::FileSystem ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD1BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD1BuiltIn1GDNodes ();
# lazy: use org::allbinary::game::canvas::node::builtin::GD1BuiltIn0GDNodes ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD1GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGDResources ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
