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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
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
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/><xsl:call-template name="fragment41"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment42"/><xsl:call-template name="fragment43"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment44"/><xsl:call-template name="fragment45"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify

#selectedNodeIdSet=1
package org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))-&gt;getInstance();
    $self-&gt;{gameTickDisplayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))-&gt;getInstance();
    $self-&gt;{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{imageResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationImageResources'))-&gt;getInstance();
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode'-&gt;new() };
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode'-&gt;new() };
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode'-&gt;new() };
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode'-&gt;new() };
    $self-&gt;{NODE_17722} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD17722GDNode'-&gt;new() };
    $self-&gt;{NODE_17773} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD17773GDNode'-&gt;new() };
    $self-&gt;{NODE_17801} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD17801GDNode'-&gt;new() };
    $self-&gt;{NODE_17831} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD17831GDNode'-&gt;new() };
    $self-&gt;{NODE_17910} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD17910GDNode'-&gt;new() };
    $self-&gt;{NODE_18211} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18211GDNode'-&gt;new() };
    $self-&gt;{NODE_18241} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18241GDNode'-&gt;new() };
    $self-&gt;{NODE_18301} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18301GDNode'-&gt;new() };
    $self-&gt;{NODE_18551} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18551GDNode'-&gt;new() };
    $self-&gt;{NODE_18610} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18610GDNode'-&gt;new() };
    $self-&gt;{NODE_18701} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18701GDNode'-&gt;new() };
    $self-&gt;{NODE_18711} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18711GDNode'-&gt;new() };
    $self-&gt;{NODE_18770} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18770GDNode'-&gt;new() };
    $self-&gt;{NODE_18890} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18890GDNode'-&gt;new() };
    $self-&gt;{NODE_18970} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18970GDNode'-&gt;new() };
    $self-&gt;{NODE_19072} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19072GDNode'-&gt;new() };
    $self-&gt;{NODE_19652} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19652GDNode'-&gt;new() };
    $self-&gt;{NODE_19743} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19743GDNode'-&gt;new() };
    $self-&gt;{NODE_19810} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19810GDNode'-&gt;new() };
    $self-&gt;{NODE_19883} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19883GDNode'-&gt;new() };
    $self-&gt;{NODE_20030} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20030GDNode'-&gt;new() };
    $self-&gt;{NODE_20121} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20121GDNode'-&gt;new() };
    $self-&gt;{NODE_20144} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20144GDNode'-&gt;new() };
    $self-&gt;{NODE_20354} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20354GDNode'-&gt;new() };
    $self-&gt;{NODE_20432} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20432GDNode'-&gt;new() };
    $self-&gt;{NODE_20520} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20520GDNode'-&gt;new() };
    $self-&gt;{NODE_20543} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20543GDNode'-&gt;new() };
    $self-&gt;{NODE_20603} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20603GDNode'-&gt;new() };
    $self-&gt;{NODE_20722} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20722GDNode'-&gt;new() };
    $self-&gt;{NODE_20744} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20744GDNode'-&gt;new() };
    $self-&gt;{NODE_20991} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20991GDNode'-&gt;new() };
    $self-&gt;{NODE_21014} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD21014GDNode'-&gt;new() };
    $self-&gt;{NODE_21072} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD21072GDNode'-&gt;new() };
    $self-&gt;{NODE_21142} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD21142GDNode'-&gt;new() };
    $self-&gt;{NODE_21172} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD21172GDNode'-&gt;new() };
    $self-&gt;{NODE_21241} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD21241GDNode'-&gt;new() };
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes::instance = 'org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes'-&gt;new();
        }
        return $org::allbinary::game::canvas::node::builtin::GD0BuiltIn0GDNodes::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}
{
    #BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node17091"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>} = "Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(</xsl:text><xsl:value-of select="$node17091"/><xsl:text>);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            return 1;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17114"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>} = "Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(</xsl:text><xsl:value-of select="$node17114"/><xsl:text>);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17688}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17831}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17956}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18127}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>}]-&gt;processIndex($index3);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17688}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17831}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17956}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18127}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17688}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17831}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17956}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18127}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>}]-&gt;processGD($gameLayerArray);
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17688}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17831}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17956}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18127}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17688}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17831}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17956}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18127}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17461"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>} = "Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(</xsl:text><xsl:value-of select="$node17461"/><xsl:text>);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{RightGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{RightGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $RightGDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $RightGDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[11] = $RightGDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17551"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>} = "Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(</xsl:text><xsl:value-of select="$node17551"/><xsl:text>);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{ShipGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{ShipGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $ShipGDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $ShipGDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[7] = $ShipGDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=17722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD17722GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_17722} = "Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(17722);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $BackgroundGDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $BackgroundGDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[8] = $BackgroundGDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17727}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17748}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=17773 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD17773GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_17773} = "Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(17773);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{BaseGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{BaseGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $BaseGDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $BaseGDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[19] = $BaseGDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17778}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::Comment - //nodeId=17801 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD17801GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(17801);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=17831 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD17831GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_17831} = "Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(17831);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17859}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17910}]-&gt;process();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>}]-&gt;processIndex($index3);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17859}]-&gt;processIndex($index3);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17910}]-&gt;processIndex($index3);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17859}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17910}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>}]-&gt;processGD($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17859}]-&gt;processGD($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17910}]-&gt;processGD($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>}]-&gt;processReleased();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17859}]-&gt;processReleased();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17910}]-&gt;processReleased();
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=17910 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD17910GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        $self-&gt;{EVENT_AS_STRING_17910} = "Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(17910);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{BaseGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{BaseGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $BaseGDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $BaseGDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[19] = $BaseGDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17915}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17933}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::Comment - //nodeId=18211 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18211GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18211);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=18241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18241GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_18241} = "Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18241);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18246}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18264}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18282}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18246}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18264}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18282}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18246}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18264}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18282}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18246}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18264}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18282}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18246}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18264}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18282}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=18301 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18301GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_18301} = "Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18301);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18306}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18324}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18338}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18350}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18362}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18306}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18324}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18338}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18350}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18362}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18306}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18324}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18338}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18350}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18362}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18306}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18324}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18338}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18350}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18362}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18306}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18324}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18338}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18350}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18362}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=18551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18551GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_18551} = "Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18551);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{Invader2GDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{Invader2GDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $Invader2GDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $Invader2GDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[5] = $Invader2GDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18574}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18592}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18610}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18701}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=18610 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18610GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_18610} = "Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18610);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18615}]-&gt;process();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18615}]-&gt;processIndex($index3);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18615}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18615}]-&gt;processGD($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18615}]-&gt;processReleased();
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=18701 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18701GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_18701} = "Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18701);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=18711 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18711GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_18711} = "Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18711);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{Invader3GDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{Invader3GDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $Invader3GDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $Invader3GDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[6] = $Invader3GDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18716}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18734}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18752}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18770}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=18770 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18770GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_18770} = "Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18770);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18775}]-&gt;process();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18775}]-&gt;processIndex($index3);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18775}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18775}]-&gt;processGD($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18775}]-&gt;processReleased();
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=18890 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18890GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_18890} = "Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18890);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18895}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18909}]-&gt;process();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18895}]-&gt;processIndex($index3);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18909}]-&gt;processIndex($index3);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18895}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18909}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18895}]-&gt;processGD($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18909}]-&gt;processGD($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18895}]-&gt;processReleased();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18909}]-&gt;processReleased();
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=18970 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18970GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_18970} = "Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18970);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18975}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18993}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19011}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19029}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18975}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18993}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19011}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19029}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18975}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18993}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19011}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19029}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18975}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18993}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19011}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19029}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18975}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18993}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19011}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19029}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19072GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19072} = "Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19072);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19077}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19095}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19113}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19077}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19095}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19113}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19077}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19095}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19113}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19077}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19095}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19113}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19077}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19095}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19113}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19652 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19652GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19652} = "Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19652);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19657}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19676}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19657}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19676}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19657}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19676}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19743 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19743GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19743} = "Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19743);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19748}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19748}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19748}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19748}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19748}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>}]-&gt;processReleased();
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19810 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19810GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19810} = "Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19810);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19815}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19833}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19855}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19833}]-&gt;processEnd();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19815}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19833}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19855}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19833}]-&gt;processEnd();
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19815}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19833}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19855}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19833}]-&gt;processEnd();
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19815}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19833}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19855}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19833}]-&gt;processEnd();
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19815}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19855}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19833}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Group - //nodeId=19883 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19883GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19883} = "Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19883);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            return 1;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=20030 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20030GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20030} = "Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20030);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20035}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20049}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20035}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20049}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20035}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20049}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Group - //nodeId=20121 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20121GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20121} = "Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20121);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            return 1;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=20144 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20144GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20144} = "Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20144);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20149}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20168}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20182}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20196}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20232}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20149}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20168}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20182}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20196}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20232}]-&gt;processIndex($index3);
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20149}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20168}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20182}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20196}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20232}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20149}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20168}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20182}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20196}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20232}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20149}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20168}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20182}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20196}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20232}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=20354 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20354GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20354} = "Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20354);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20359}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20378}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20392}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20406}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20359}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20378}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20392}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20406}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20359}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20378}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20392}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20406}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20359}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20378}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20392}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20406}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20359}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20378}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20392}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20406}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=20432 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20432GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20432} = "Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20432);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{BulletGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{BulletGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $BulletGDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $BulletGDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[9] = $BulletGDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20437}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20455}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=20520 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20520GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20520} = "Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20520);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{BombGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{BombGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $BombGDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $BombGDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[16] = $BombGDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20525}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20543}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=20543 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20543GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20543} = "Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20543);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20548}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20566}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20580}]-&gt;process();
            }
            return 1;
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20548}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20566}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20580}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20548}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20566}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20580}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20548}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20566}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20580}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20548}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20566}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20580}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=20603 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20603GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20603} = "Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20603);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20608}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20627}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20641}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20655}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20673}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20608}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20627}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20641}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20655}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20673}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20608}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20627}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20641}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20655}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20673}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20608}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20627}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20641}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20655}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20673}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20608}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20627}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20641}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20655}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20673}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=20722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20722GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20722} = "Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20722);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20727}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20744}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20727}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20744}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20727}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20744}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20727}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20744}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20727}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20744}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=20744 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20744GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20744} = "Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20744);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20749}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20767}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20789}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20767}]-&gt;processEnd();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20749}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20767}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20789}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20767}]-&gt;processEnd();
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20749}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20767}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20789}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20767}]-&gt;processEnd();
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20749}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20767}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20789}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20767}]-&gt;processEnd();
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20749}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20789}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20767}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Group - //nodeId=20991 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20991GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20991} = "Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20991);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            return 1;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=21014 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD21014GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_21014} = "Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(21014);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21019}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21037}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21019}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21037}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21019}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21037}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21019}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21037}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21019}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21037}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Group - //nodeId=21072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD21072GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_21072} = "Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(21072);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            return 1;
    }
    }

{
    #BuiltinCommonInstructions::Comment - //nodeId=21142 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD21142GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(21142);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=21172 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD21172GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_21172} = "Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(21172);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21177}]-&gt;process();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21177}]-&gt;processIndex($index3);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21177}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21177}]-&gt;processGD($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21177}]-&gt;processReleased();
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Group - //nodeId=21241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD21241GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_21241} = "Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(21241);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::canvas::GameGlobalsFactory ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::GDStructure ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layout::GDStrings ();
# lazy: use org::allbinary::game::layout::GDObjectStrings ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text># lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::FileSystem ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::game::layout::GDUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text># Generated Code Do Not Modify

#selectedNodeIdSet=7
package org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))-&gt;getInstance();
    $self-&gt;{gameTickDisplayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))-&gt;getInstance();
    $self-&gt;{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{imageResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationImageResources'))-&gt;getInstance();
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode'-&gt;new() };
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode'-&gt;new() };
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode'-&gt;new() };
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode'-&gt;new() };
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode'-&gt;new() };
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode'-&gt;new() };
    $self-&gt;{NODE_17658} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD17658GDNode'-&gt;new() };
    $self-&gt;{NODE_17688} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD17688GDNode'-&gt;new() };
    $self-&gt;{NODE_17859} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD17859GDNode'-&gt;new() };
    $self-&gt;{NODE_17956} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD17956GDNode'-&gt;new() };
    $self-&gt;{NODE_17979} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD17979GDNode'-&gt;new() };
    $self-&gt;{NODE_18127} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18127GDNode'-&gt;new() };
    $self-&gt;{NODE_18188} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18188GDNode'-&gt;new() };
    $self-&gt;{NODE_18375} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18375GDNode'-&gt;new() };
    $self-&gt;{NODE_18397} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18397GDNode'-&gt;new() };
    $self-&gt;{NODE_18456} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18456GDNode'-&gt;new() };
    $self-&gt;{NODE_18935} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18935GDNode'-&gt;new() };
    $self-&gt;{NODE_18965} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD18965GDNode'-&gt;new() };
    $self-&gt;{NODE_19029} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19029GDNode'-&gt;new() };
    $self-&gt;{NODE_19136} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19136GDNode'-&gt;new() };
    $self-&gt;{NODE_19166} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19166GDNode'-&gt;new() };
    $self-&gt;{NODE_19206} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19206GDNode'-&gt;new() };
    $self-&gt;{NODE_19236} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19236GDNode'-&gt;new() };
    $self-&gt;{NODE_19296} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19296GDNode'-&gt;new() };
    $self-&gt;{NODE_19356} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19356GDNode'-&gt;new() };
    $self-&gt;{NODE_19416} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19416GDNode'-&gt;new() };
    $self-&gt;{NODE_19476} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19476GDNode'-&gt;new() };
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode'-&gt;new() };
    $self-&gt;{NODE_19559} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19559GDNode'-&gt;new() };
    $self-&gt;{NODE_19676} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19676GDNode'-&gt;new() };
    $self-&gt;{NODE_19719} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19719GDNode'-&gt;new() };
    $self-&gt;{NODE_19786} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19786GDNode'-&gt;new() };
    $self-&gt;{NODE_19906} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19906GDNode'-&gt;new() };
    $self-&gt;{NODE_19925} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19925GDNode'-&gt;new() };
    $self-&gt;{NODE_19968} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19968GDNode'-&gt;new() };
    $self-&gt;{NODE_19987} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD19987GDNode'-&gt;new() };
    $self-&gt;{NODE_20049} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20049GDNode'-&gt;new() };
    $self-&gt;{NODE_20258} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20258GDNode'-&gt;new() };
    $self-&gt;{NODE_20455} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20455GDNode'-&gt;new() };
    $self-&gt;{NODE_20497} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20497GDNode'-&gt;new() };
    $self-&gt;{NODE_20699} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20699GDNode'-&gt;new() };
    $self-&gt;{NODE_20805} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20805GDNode'-&gt;new() };
    $self-&gt;{NODE_20828} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20828GDNode'-&gt;new() };
    $self-&gt;{NODE_20877} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD20877GDNode'-&gt;new() };
    $self-&gt;{NODE_21095} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD21095GDNode'-&gt;new() };
    $self-&gt;{NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode'-&gt;new() };
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    $self-&gt;{NODE_21267} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD21267GDNode'-&gt;new() };
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes::instance = 'org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes'-&gt;new();
        }
        return $org::allbinary::game::canvas::node::builtin::GD0BuiltIn1GDNodes::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}
{
    #BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17356"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(</xsl:text><xsl:value-of select="$node17356"/><xsl:text>);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    #BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17386"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(</xsl:text><xsl:value-of select="$node17386"/><xsl:text>);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17416"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>} = "Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(</xsl:text><xsl:value-of select="$node17416"/><xsl:text>);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{LeftGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{LeftGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $LeftGDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $LeftGDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[10] = $LeftGDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17506"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>        $self-&gt;{EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>} = "Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(</xsl:text><xsl:value-of select="$node17506"/><xsl:text>);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{FireGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{FireGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $FireGDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $FireGDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[12] = $FireGDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17596"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(</xsl:text><xsl:value-of select="$node17596"/><xsl:text>);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17626"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>} = "Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(</xsl:text><xsl:value-of select="$node17626"/><xsl:text>);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    #BuiltinCommonInstructions::Comment - //nodeId=17658 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD17658GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(17658);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=17688 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD17688GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_17688} = "Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(17688);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=17859 - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>    package org::allbinary::game::canvas::node::builtin::GD17859GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_17859} = "Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(17859);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $BackgroundGDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $BackgroundGDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[8] = $BackgroundGDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17864}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17885}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=17956 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD17956GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_17956} = "Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(17956);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17961}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17979}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17961}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17979}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17961}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17979}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17961}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17979}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17961}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17979}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::While - //nodeId=17979 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD17979GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{gdStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDStrings'} // java::lang::Object::jload('org::allbinary::game::layout::GDStrings'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>        $self-&gt;{EVENT_AS_STRING_17979} = "Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=";
        $self-&gt;{iterationTotal} = 0 unless exists $self-&gt;{iterationTotal};
    }
    

    sub new {
        my ($class) = @_;
        @{$java::lang::Object::jpre{$class}}{'iterationTotal'} = (0); my $self = $class-&gt;SUPER::new(17979);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            $self-&gt;{iterationTotal} = 0;
            while ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17981}]-&gt;process()) {
                $self-&gt;{iterationTotal} = do { use integer; $self-&gt;{iterationTotal} + 1 };
                if (do { use integer; $self-&gt;{iterationTotal} % 10000 } == 0) {
                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{EVENT_AS_STRING_17979} // 'null') . ($self-&gt;{gdStrings}-&gt;{LONG_RUNNING_WHILE_LOOP} // 'null') . $self-&gt;{iterationTotal}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                }
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18027}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18045}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18067}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18085}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18107}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>}]-&gt;processEnd();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18045}]-&gt;processEnd();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18085}]-&gt;processEnd();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            $self-&gt;{iterationTotal} = 0;
            while ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17981}]-&gt;processIndex($index3)) {
                $self-&gt;{iterationTotal} = do { use integer; $self-&gt;{iterationTotal} + 1 };
                if (do { use integer; $self-&gt;{iterationTotal} % 10000 } == 0) {
                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{EVENT_AS_STRING_17979} // 'null') . ($self-&gt;{gdStrings}-&gt;{LONG_RUNNING_WHILE_LOOP} // 'null') . $self-&gt;{iterationTotal}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                }
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18027}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18045}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18067}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18085}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18107}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>}]-&gt;processEnd();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18045}]-&gt;processEnd();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18085}]-&gt;processEnd();
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            $self-&gt;{iterationTotal} = 0;
            while ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17981}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{iterationTotal} = do { use integer; $self-&gt;{iterationTotal} + 1 };
                if (do { use integer; $self-&gt;{iterationTotal} % 10000 } == 0) {
                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{EVENT_AS_STRING_17979} // 'null') . ($self-&gt;{gdStrings}-&gt;{LONG_RUNNING_WHILE_LOOP} // 'null') . $self-&gt;{iterationTotal}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                }
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18027}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18045}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18067}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18085}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18107}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>}]-&gt;processEnd();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18045}]-&gt;processEnd();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18085}]-&gt;processEnd();
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            $self-&gt;{iterationTotal} = 0;
            while ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17981}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{iterationTotal} = do { use integer; $self-&gt;{iterationTotal} + 1 };
                if (do { use integer; $self-&gt;{iterationTotal} % 10000 } == 0) {
                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{EVENT_AS_STRING_17979} // 'null') . ($self-&gt;{gdStrings}-&gt;{LONG_RUNNING_WHILE_LOOP} // 'null') . $self-&gt;{iterationTotal}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                }
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18027}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18045}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18067}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18085}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18107}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>}]-&gt;processEnd();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18045}]-&gt;processEnd();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18085}]-&gt;processEnd();
            }
            return 1;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=18127 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18127GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>        $self-&gt;{EVENT_AS_STRING_18127} = "Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18127);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18132}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18150}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18168}]-&gt;process();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18132}]-&gt;processIndex($index3);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18150}]-&gt;processIndex($index3);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18168}]-&gt;processIndex($index3);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18132}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18150}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18168}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18132}]-&gt;processGD($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18150}]-&gt;processGD($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18168}]-&gt;processGD($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18132}]-&gt;processReleased();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18150}]-&gt;processReleased();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18168}]-&gt;processReleased();
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Group - //nodeId=18188 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18188GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_18188} = "Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18188);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            return 1;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=18375 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18375GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_18375} = "Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18375);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18380}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18397}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18551}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18711}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18890}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18965}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19166}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18380}]-&gt;processIndex($index3)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18397}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18551}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18711}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18890}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18965}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19166}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18380}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18397}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18551}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18711}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18890}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18965}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19166}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18380}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18397}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18551}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18711}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18890}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18965}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19166}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18380}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18397}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18551}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18711}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18890}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18965}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19166}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=18397 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18397GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_18397} = "Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18397);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{Invader1GDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{Invader1GDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $Invader1GDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $Invader1GDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[4] = $Invader1GDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18402}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18420}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18438}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18456}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=18456 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18456GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_18456} = "Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18456);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18461}]-&gt;process();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18461}]-&gt;processIndex($index3);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18461}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18461}]-&gt;processGD($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18461}]-&gt;processReleased();
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Comment - //nodeId=18935 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18935GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18935);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=18965 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD18965GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_18965} = "Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(18965);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $size3 = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;size();
            for (my $index3 = 0; $index3 &lt; $size3; $index3++) {
                my $gdGameLayerList = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;get($index3);
                $self-&gt;processList($gdGameLayerList);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $size3 = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;size();
            for (my $index3 = 0; $index3 &lt; $size3; $index3++) {
                my $gdGameLayerList = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;get($index3);
                $self-&gt;processList($gdGameLayerList);
            }
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $EnemyGDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $EnemyGDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $EnemyGDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18970}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19072}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19029 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19029GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>        $self-&gt;{EVENT_AS_STRING_19029} = "Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19029);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19034}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19052}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19034}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19052}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19034}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19052}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19034}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19052}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19034}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19052}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Comment - //nodeId=19136 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19136GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19136);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19166 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19166GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19166} = "Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19166);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19171}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19190}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19171}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19190}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19171}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19190}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19171}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19190}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19171}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19190}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Comment - //nodeId=19206 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19206GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19206);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19236 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19236GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19236} = "Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19236);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19241}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19259}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19277}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19241}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19259}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19277}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19241}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19259}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19277}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19241}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19259}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19277}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19241}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19259}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19277}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19296 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19296GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19296} = "Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19296);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19301}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19319}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19337}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19301}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19319}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19337}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19301}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19319}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19337}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19301}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19319}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19337}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19301}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19319}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19337}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19356GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19356} = "Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19356);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19361}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19379}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19397}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19361}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19379}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19397}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19361}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19379}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19397}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19361}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19379}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19397}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19361}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19379}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19397}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19416GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19416} = "Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19416);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19421}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19439}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19457}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19421}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19439}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19457}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19421}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19439}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19457}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19421}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19439}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19457}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19421}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19439}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19457}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19476 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19476GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19476} = "Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19476);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19481}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19499}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19517}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19481}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19499}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19517}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19481}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19499}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19517}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19481}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19499}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19517}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19481}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19499}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19517}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node19536"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>} = "Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(</xsl:text><xsl:value-of select="$node19536"/><xsl:text>);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>            $self-&gt;SUPER::processReleasedStats();
            return 1;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19559 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19559GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19559} = "Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19559);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19564}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19578}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19592}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19606}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19620}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19634}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19652}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19719}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19786}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19564}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19578}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19592}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19606}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19620}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19634}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19652}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19719}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19786}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19564}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19578}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19592}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19606}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19620}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19634}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19652}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19719}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19786}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19676 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19676GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19676} = "Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19676);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19681}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19699}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19681}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19699}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19681}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19699}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19681}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19699}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19681}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19699}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19719 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19719GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19719} = "Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19719);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19724}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19743}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19724}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19743}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19724}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19743}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19786 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19786GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19786} = "Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19786);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19791}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19810}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19791}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19810}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19791}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19810}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19906 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19906GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19906} = "Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19906);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19911}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19925}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19911}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19925}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19911}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19925}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19925 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19925GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19925} = "Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19925);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19930}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19948}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19930}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19948}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19930}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19948}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19930}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19948}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19930}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19948}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19968 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19968GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19968} = "Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19968);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19973}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19987}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19973}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19987}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19973}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19987}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=19987 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD19987GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_19987} = "Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(19987);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19992}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20010}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19992}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20010}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19992}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20010}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19992}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20010}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19992}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20010}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=20049 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20049GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20049} = "Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20049);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20054}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20072}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20094}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20072}]-&gt;processEnd();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20054}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20072}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20094}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20072}]-&gt;processEnd();
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20054}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20072}]-&gt;processCreate();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20094}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20072}]-&gt;processEnd();
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20054}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20072}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20094}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20072}]-&gt;processEnd();
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20054}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20094}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20072}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=20258 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20258GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20258} = "Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20258);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20263}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20282}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20296}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20328}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20263}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20282}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20296}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20328}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20263}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20282}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20296}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20328}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20263}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20282}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20296}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20328}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20263}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20282}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20296}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20328}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=20455 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20455GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20455} = "Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20455);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20460}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20478}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20460}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20478}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20460}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20478}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20460}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20478}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20460}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20478}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Group - //nodeId=20497 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20497GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20497} = "Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20497);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            return 1;
    }
    }

{
    #BuiltinCommonInstructions::Group - //nodeId=20699 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20699GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20699} = "Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20699);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>            $self-&gt;SUPER::processGDStats($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            return 1;
    }
    }

{
    #BuiltinCommonInstructions::ForEach - //nodeId=20805 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20805GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20805} = "Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20805);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{UFOGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return $self-&gt;process();
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            my $gdGameLayerList = $self-&gt;{globals}-&gt;{UFOGDGameLayerList};
            $self-&gt;processList($gdGameLayerList);
            return 1;
    }
    

    # throws Exception
    sub processList {
        my ($self, $gdGameLayerList) = @_;
        return $self-&gt;SUPER::processList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processList');
            my $UFOGDGameLayer = undef;
            my $index = 0;
            while ($index &lt; $gdGameLayerList-&gt;size()) {
                my $initialSize = $gdGameLayerList-&gt;size();
                $UFOGDGameLayer = $gdGameLayerList-&gt;get($index);
                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[15] = $UFOGDGameLayer;
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20810}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20828}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                }
                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
            }
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=20828 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20828GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20828} = "Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20828);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20833}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20847}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20833}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20847}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20833}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20847}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20833}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20847}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20833}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20847}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=20877 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD20877GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_20877} = "Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(20877);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20882}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20901}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20915}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20929}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20947}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20965}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20882}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20901}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20915}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20929}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20947}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20965}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20882}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20901}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20915}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20929}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20947}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20965}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20882}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20901}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20915}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20929}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20947}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20965}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20882}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20901}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20915}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20929}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20947}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20965}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=21095 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD21095GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_21095} = "Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(21095);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21100}]-&gt;process();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21100}]-&gt;processIndex($index3);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21100}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21100}]-&gt;processGD($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21100}]-&gt;processReleased();
</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node21119"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>} = "Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(</xsl:text><xsl:value-of select="$node21119"/><xsl:text>);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            return 1;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=21267 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD21267GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_21267} = "Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(21267);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21272}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21290}]-&gt;process();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21272}]-&gt;processIndex($index3);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21290}]-&gt;processIndex($index3);
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21272}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21290}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21272}]-&gt;processGD($gameLayerArray);
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21290}]-&gt;processGD($gameLayerArray);
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21272}]-&gt;processReleased();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21290}]-&gt;processReleased();
            return 0;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::canvas::GameGlobalsFactory ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::GDStructure ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layout::GDStrings ();
# lazy: use org::allbinary::game::layout::GDObjectStrings ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::FileSystem ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::game::layout::GDUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text># Generated Code Do Not Modify

#selectedNodeIdSet=4
package org::allbinary::game::canvas::node::builtin::GD1BuiltIn0GDNodes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))-&gt;getInstance();
    $self-&gt;{gameTickDisplayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))-&gt;getInstance();
    $self-&gt;{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1GDObjectsFactory'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{imageResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationImageResources'))-&gt;getInstance();
    $self-&gt;{NODE_22250} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD22250GDNode'-&gt;new() };
    $self-&gt;{NODE_22424} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD22424GDNode'-&gt;new() };
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::node::builtin::GD1BuiltIn0GDNodes::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::node::builtin::GD1BuiltIn0GDNodes::instance = 'org::allbinary::game::canvas::node::builtin::GD1BuiltIn0GDNodes'-&gt;new();
        }
        return $org::allbinary::game::canvas::node::builtin::GD1BuiltIn0GDNodes::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}
{
    #BuiltinCommonInstructions::Standard - //nodeId=22250 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD22250GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_22250} = "Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(22250);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22255}]-&gt;process()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22266}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22284}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22302}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22320}]-&gt;process();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22338}]-&gt;process();
            }
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22255}]-&gt;processIndex($index3)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22266}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22284}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22302}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22320}]-&gt;processIndex($index3);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22338}]-&gt;processIndex($index3);
            }
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22255}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22266}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22284}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22302}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22320}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22338}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22255}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22266}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22284}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22302}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22320}]-&gt;processGD($gameLayerArray);
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22338}]-&gt;processGD($gameLayerArray);
            }
</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22255}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22266}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22284}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22302}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22320}]-&gt;processReleased();
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22338}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=22424 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD22424GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_22424} = "Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(22424);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22429}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22440}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22429}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22440}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22429}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22440}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::canvas::GameGlobalsFactory ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD1GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::GDStructure ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layout::GDStrings ();
# lazy: use org::allbinary::game::layout::GDObjectStrings ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::FileSystem ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::game::layout::GDUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment44">
<xsl:text># Generated Code Do Not Modify

#selectedNodeIdSet=7
package org::allbinary::game::canvas::node::builtin::GD1BuiltIn1GDNodes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))-&gt;getInstance();
    $self-&gt;{gameTickDisplayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))-&gt;getInstance();
    $self-&gt;{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1GDObjectsFactory'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{imageResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationImageResources'))-&gt;getInstance();
    $self-&gt;{NODE_22357} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD22357GDNode'-&gt;new() };
    $self-&gt;{NODE_22387} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::node::builtin::GD22387GDNode'-&gt;new() };
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::node::builtin::GD1BuiltIn1GDNodes::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::node::builtin::GD1BuiltIn1GDNodes::instance = 'org::allbinary::game::canvas::node::builtin::GD1BuiltIn1GDNodes'-&gt;new();
        }
        return $org::allbinary::game::canvas::node::builtin::GD1BuiltIn1GDNodes::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}
{
    #BuiltinCommonInstructions::Comment - //nodeId=22357 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD22357GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(22357);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    #BuiltinCommonInstructions::Standard - //nodeId=22387 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    package org::allbinary::game::canvas::node::builtin::GD22387GDNode;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDNode';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{EVENT_AS_STRING_22387} = "Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    }
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new(22387);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    # throws Exception
    sub process {
        my ($self) = @_;
        return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processIndex {
        my ($self, $index3) = @_;
        return $self-&gt;SUPER::processIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processIndex');
            $self-&gt;SUPER::processStats();
            return 1;
    }
    

    # throws Exception
    sub processMotion {
        my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return $self-&gt;SUPER::processMotion(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotion');
            $self-&gt;SUPER::processMotionStats($motionGestureEvent);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22392}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22406}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            return 1;
    }
    

    # throws Exception
    sub processGD {
        my ($self, $gameLayerArray) = @_;
        return $self-&gt;SUPER::processGD(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processGD');
            $self-&gt;SUPER::processGDStats($gameLayerArray);
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22392}]-&gt;processGD($gameLayerArray)) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22406}]-&gt;processGD($gameLayerArray);
            }
            return 1;
    }
    

    # throws Exception
    sub processReleased {
        my ($self) = @_;
        return $self-&gt;SUPER::processReleased(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processReleased');
            $self-&gt;SUPER::processReleasedStats();
            if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22392}]-&gt;processReleased()) {
                $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22406}]-&gt;processReleased();
                return 1;
            }
            return 0;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::canvas::GameGlobalsFactory ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment45">
<xsl:text># lazy: use org::allbinary::game::canvas::GD1GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::GDStructure ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layout::GDStrings ();
# lazy: use org::allbinary::game::layout::GDObjectStrings ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::FileSystem ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::game::layout::GDUtil ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
