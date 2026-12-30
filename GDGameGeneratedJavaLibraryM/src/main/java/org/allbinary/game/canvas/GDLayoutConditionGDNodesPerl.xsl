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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify

#LayoutCondition name=Phase1
package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{EMPTY_STRING} = $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    $self-&gt;{touchScreenFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchScreenFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchScreenFactory'))-&gt;getInstance();
    $self-&gt;{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))-&gt;getInstance();
    $self-&gt;{rectangleCollisionUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))-&gt;getInstance();
    $self-&gt;{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))-&gt;getInstance();
    $self-&gt;{groupLayerManagerListener} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::identification::GroupLayerManagerListener'} // java::lang::Object::jload('org::allbinary::game::layer::identification::GroupLayerManagerListener'))-&gt;getInstance();
    $self-&gt;{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))-&gt;getInstance();
    $self-&gt;{gdNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeUtil'))-&gt;getInstance()-&gt;getOrCreateInstance(0);
    $self-&gt;{objectStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDObjectStrings'} // java::lang::Object::jload('org::allbinary::game::layout::GDObjectStrings'))-&gt;getInstance();
    $self-&gt;{gdNodeStatsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeStatsFactory'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeStatsFactory'))-&gt;getInstance();
    $self-&gt;{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))-&gt;getInstance();
    $self-&gt;{gameTickDisplayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))-&gt;getInstance();
    $self-&gt;{gdBehaviorUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::behavior::GDBehaviorUtil'} // java::lang::Object::jload('org::allbinary::game::layer::behavior::GDBehaviorUtil'))-&gt;getInstance();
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
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::instance = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::instance;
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
            my $NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN69197 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ($self-&gt;{gameGlobalsFactory}-&gt;{newCanvas}) {
                        $self-&gt;{logUtil}-&gt;putF($self-&gt;{CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                        return 1;
                    }
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>} = "Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN69197'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN69197'-&gt;new(</xsl:text><xsl:value-of select="$node17119"/><xsl:text>) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN69197'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "</xsl:text><xsl:value-of select="$node17119"/><xsl:text>");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>}] = $NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>;
            my $NODE_17961 = do {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN70384 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ($self-&gt;{globals}-&gt;{invader1Count} &lt; 9) {
                        $self-&gt;SUPER::processStatsE();
                        return 1;
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        if ($self-&gt;{globals}-&gt;{invader1Count} &lt; 9) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_17961} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_17961} = "Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: ";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN70384'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN70384'-&gt;new(17961) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN70384'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17961}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17961");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17961}] = $NODE_17961;
            my $NODE_17981 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN71695 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ($self-&gt;{globals}-&gt;{invader1Count} &lt; 9) {
                        $self-&gt;SUPER::processStatsE();
                        return 1;
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        if ($self-&gt;{globals}-&gt;{invader1Count} &lt; 9) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_17981} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_17981} = "Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: ";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN71695'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN71695'-&gt;new(17981) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN71695'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17981}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "17981");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_17981}] = $NODE_17981;
            my $NODE_18246 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN73006 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    if ($self-&gt;{gameGlobals}-&gt;{controlsTimeoutTime} == -1) {
                        $result = 1;
                    } else {
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processIndex {
                    my ($self, $index) = @_;
                    $self-&gt;SUPER::processIndexStats($index);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_18246} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_18246} = "Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN73006'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN73006'-&gt;new(18246) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN73006'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18246}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18246");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18246}] = $NODE_18246;
            my $NODE_18306 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN74534 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    if ($self-&gt;{gameGlobals}-&gt;{controlsTimeoutTime} &lt; do { use integer; $self-&gt;{gameTickTimeDelayHelper}-&gt;{startTime} - 3000 }) {
                        $result = 1;
                    } else {
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processIndex {
                    my ($self, $index) = @_;
                    $self-&gt;SUPER::processIndexStats($index);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_18306} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))-&gt;getInstance();
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_18306} = "Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN74534'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN74534'-&gt;new(18306) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN74534'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18306}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18306");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18306}] = $NODE_18306;
            my $NODE_18380 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN76078 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    do { my $jo = $self-&gt;{globals}-&gt;{InvaderTimerTimeDelayHelper}; $jo-&gt;{delay} = int((((((1000 * $self-&gt;{gdUtil}-&gt;Variable($self-&gt;{globals}-&gt;{delayNominator})) &amp; 4294967295) ^ 2147483648) - 2147483648) / $self-&gt;{gdUtil}-&gt;GlobalVariable($self-&gt;{gameGlobals}-&gt;{defaultDenominator}))) };
                    if ($self-&gt;{globals}-&gt;{InvaderTimerTimeDelayHelper}-&gt;isTime($self-&gt;{gameTickTimeDelayHelper}-&gt;{startTime})) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_18380} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))-&gt;getInstance();
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{resources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGDResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGDResources'))-&gt;getInstance();
                    $self-&gt;{EVENT_AS_STRING_18375} = "Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable=";
                    $self-&gt;{CONDITION_AS_STRING_18380} = "Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,";
                }
                }
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN76078'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN76078'-&gt;new(18380) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN76078'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18380}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18380");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18380}] = $NODE_18380;
            my $NODE_18461 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN77637 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 1;
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18463}]-&gt;process())) {
                        $result = 0;
                    }
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18481}]-&gt;process())) {
                        $result = 0;
                    }
                    if ($result) {
                        $self-&gt;processSub();
                    }
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    my $result = 1;
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18463}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput))) {
                        $result = 0;
                    }
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18481}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput))) {
                        $result = 0;
                    }
                    if ($result) {
                        $self-&gt;processMotionSub($motionGestureEvent, $lastMotionGestureInput);
                    }
                    return $result;
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    my $result = 1;
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18463}]-&gt;processGD($gameLayerArray))) {
                        $result = 0;
                    }
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18481}]-&gt;processGD($gameLayerArray))) {
                        $result = 0;
                    }
                    if ($result) {
                        $self-&gt;processArraySub($gameLayerArray);
                    }
                    return $result;
                }
                

                # throws Exception
                sub processSub {
                    my ($self) = @_;
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18506}]-&gt;processCreate();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18528}]-&gt;process();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18506}]-&gt;processEnd();
                }
                

                # throws Exception
                sub processMotionSub {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18506}]-&gt;processCreate();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18528}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18506}]-&gt;processEnd();
                }
                

                # throws Exception
                sub processArraySub {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18506}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18528}]-&gt;processGD($gameLayerArray);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18506}]-&gt;processEnd();
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_18461} = "Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters=";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN77637'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN77637'-&gt;new(18461) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN77637'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18461}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18461");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18461}] = $NODE_18461;
            my $NODE_18463 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN80293 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ((0 + $self-&gt;{globals}-&gt;{bombCount}) &lt; $self-&gt;{gdUtil}-&gt;Variable($self-&gt;{globals}-&gt;{BOMB_MAX})) {
                        $self-&gt;SUPER::processStatsE();
                        return 1;
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        my $Invader1GDGameLayer = $gameLayerArray-&gt;[4];
                        my $Invader1 = $Invader1GDGameLayer-&gt;{gdObject};
                        if ((0 + $self-&gt;{globals}-&gt;{bombCount}) &lt; $self-&gt;{gdUtil}-&gt;Variable($self-&gt;{globals}-&gt;{BOMB_MAX})) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_18463} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_18463} = "Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
                }
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN80293'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN80293'-&gt;new(18463) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN80293'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18463}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18463");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18463}] = $NODE_18463;
            my $NODE_18481 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN81810 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ((0 + $self-&gt;{globals}-&gt;{randomValue}) &lt; $self-&gt;{gdUtil}-&gt;Variable($self-&gt;{globals}-&gt;{bombFrequency})) {
                        $self-&gt;SUPER::processStatsE();
                        return 1;
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        my $Invader1GDGameLayer = $gameLayerArray-&gt;[4];
                        my $Invader1 = $Invader1GDGameLayer-&gt;{gdObject};
                        if ((0 + $self-&gt;{globals}-&gt;{randomValue}) &lt; $self-&gt;{gdUtil}-&gt;Variable($self-&gt;{globals}-&gt;{bombFrequency})) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_18481} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_18481} = "Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN81810'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN81810'-&gt;new(18481) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN81810'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18481}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18481");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18481}] = $NODE_18481;
            my $NODE_18615 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN83327 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 1;
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18617}]-&gt;process())) {
                        $result = 0;
                    }
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18635}]-&gt;process())) {
                        $result = 0;
                    }
                    if ($result) {
                        $self-&gt;processSub();
                    }
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    my $result = 1;
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18617}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput))) {
                        $result = 0;
                    }
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18635}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput))) {
                        $result = 0;
                    }
                    if ($result) {
                        $self-&gt;processMotionSub($motionGestureEvent, $lastMotionGestureInput);
                    }
                    return $result;
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    my $result = 1;
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18617}]-&gt;processGD($gameLayerArray))) {
                        $result = 0;
                    }
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18635}]-&gt;processGD($gameLayerArray))) {
                        $result = 0;
                    }
                    if ($result) {
                        $self-&gt;processArraySub($gameLayerArray);
                    }
                    return $result;
                }
                

                # throws Exception
                sub processSub {
                    my ($self) = @_;
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18660}]-&gt;processCreate();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18682}]-&gt;process();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18660}]-&gt;processEnd();
                }
                

                # throws Exception
                sub processMotionSub {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18660}]-&gt;processCreate();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18682}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18660}]-&gt;processEnd();
                }
                

                # throws Exception
                sub processArraySub {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18660}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18682}]-&gt;processGD($gameLayerArray);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18660}]-&gt;processEnd();
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_18615} = "Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters=";
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN83327'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN83327'-&gt;new(18615) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN83327'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18615}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18615");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18615}] = $NODE_18615;
            my $NODE_18617 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN85983 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ((0 + $self-&gt;{globals}-&gt;{bombCount}) &lt; $self-&gt;{gdUtil}-&gt;Variable($self-&gt;{globals}-&gt;{BOMB_MAX})) {
                        $self-&gt;SUPER::processStatsE();
                        return 1;
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        my $Invader2GDGameLayer = $gameLayerArray-&gt;[5];
                        my $Invader2 = $Invader2GDGameLayer-&gt;{gdObject};
                        if ((0 + $self-&gt;{globals}-&gt;{bombCount}) &lt; $self-&gt;{gdUtil}-&gt;Variable($self-&gt;{globals}-&gt;{BOMB_MAX})) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_18617} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_18617} = "Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN85983'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN85983'-&gt;new(18617) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN85983'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18617}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18617");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18617}] = $NODE_18617;
            my $NODE_18635 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN87500 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ((0 + $self-&gt;{globals}-&gt;{randomValue}) &lt; $self-&gt;{gdUtil}-&gt;Variable($self-&gt;{globals}-&gt;{bombFrequency})) {
                        $self-&gt;SUPER::processStatsE();
                        return 1;
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        my $Invader2GDGameLayer = $gameLayerArray-&gt;[5];
                        my $Invader2 = $Invader2GDGameLayer-&gt;{gdObject};
                        if ((0 + $self-&gt;{globals}-&gt;{randomValue}) &lt; $self-&gt;{gdUtil}-&gt;Variable($self-&gt;{globals}-&gt;{bombFrequency})) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_18635} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_18635} = "Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN87500'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN87500'-&gt;new(18635) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN87500'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18635}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18635");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18635}] = $NODE_18635;
            my $NODE_18775 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN89017 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 1;
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18777}]-&gt;process())) {
                        $result = 0;
                    }
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18795}]-&gt;process())) {
                        $result = 0;
                    }
                    if ($result) {
                        $self-&gt;processSub();
                    }
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    my $result = 1;
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18777}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput))) {
                        $result = 0;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                    }
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18795}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput))) {
                        $result = 0;
                    }
                    if ($result) {
                        $self-&gt;processMotionSub($motionGestureEvent, $lastMotionGestureInput);
                    }
                    return $result;
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    my $result = 1;
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18777}]-&gt;processGD($gameLayerArray))) {
                        $result = 0;
                    }
                    if (!($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18795}]-&gt;processGD($gameLayerArray))) {
                        $result = 0;
                    }
                    if ($result) {
                        $self-&gt;processArraySub($gameLayerArray);
                    }
                    return $result;
                }
                

                # throws Exception
                sub processSub {
                    my ($self) = @_;
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>}]-&gt;processCreate();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18842}]-&gt;process();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18860}]-&gt;process();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>}]-&gt;processEnd();
                }
                

                # throws Exception
                sub processMotionSub {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>}]-&gt;processCreate();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18842}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18860}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>}]-&gt;processEnd();
                }
                

                # throws Exception
                sub processArraySub {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>}]-&gt;processGD($self-&gt;{gameGlobals}-&gt;{tempGameLayerArray});
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18842}]-&gt;processGD($gameLayerArray);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18860}]-&gt;processGD($gameLayerArray);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>}]-&gt;processEnd();
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_18775} = "Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters=";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN89017'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN89017'-&gt;new(18775) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN89017'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18775}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18775");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18775}] = $NODE_18775;
            my $NODE_18777 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN91877 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ((0 + $self-&gt;{globals}-&gt;{bombCount}) &lt; $self-&gt;{gdUtil}-&gt;Variable($self-&gt;{globals}-&gt;{BOMB_MAX})) {
                        $self-&gt;SUPER::processStatsE();
                        return 1;
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        my $Invader3GDGameLayer = $gameLayerArray-&gt;[6];
                        my $Invader3 = $Invader3GDGameLayer-&gt;{gdObject};
                        if ((0 + $self-&gt;{globals}-&gt;{bombCount}) &lt; $self-&gt;{gdUtil}-&gt;Variable($self-&gt;{globals}-&gt;{BOMB_MAX})) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_18777} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_18777} = "Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN91877'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN91877'-&gt;new(18777) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN91877'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18777}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18777");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18777}] = $NODE_18777;
            my $NODE_18795 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN93394 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ((0 + $self-&gt;{globals}-&gt;{randomValue}) &lt; $self-&gt;{gdUtil}-&gt;Variable($self-&gt;{globals}-&gt;{bombFrequency})) {
                        $self-&gt;SUPER::processStatsE();
                        return 1;
                    }
                    $self-&gt;SUPER::processStatsE();
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        my $Invader3GDGameLayer = $gameLayerArray-&gt;[6];
                        my $Invader3 = $Invader3GDGameLayer-&gt;{gdObject};
                        if ((0 + $self-&gt;{globals}-&gt;{randomValue}) &lt; $self-&gt;{gdUtil}-&gt;Variable($self-&gt;{globals}-&gt;{bombFrequency})) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_18795} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_18795} = "Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN93394'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN93394'-&gt;new(18795) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN93394'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18795}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18795");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18795}] = $NODE_18795;
            my $NODE_18975 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN94911 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        my $EnemyGDGameLayer = $gameLayerArray-&gt;[0];
                        my $Enemy = $EnemyGDGameLayer-&gt;{gdObject};
                        if ($EnemyGDGameLayer-&gt;getXP() &lt; 60) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_18975} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_18975} = "Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN94911'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN94911'-&gt;new(18975) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN94911'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18975}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "18975");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18975}] = $NODE_18975;
            my $NODE_19034 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN96335 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ($self-&gt;{globals}-&gt;{delayNominator} &gt; 0.1) {
                        $self-&gt;SUPER::processStatsE();
                        return 1;
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        my $EnemyGDGameLayer = $gameLayerArray-&gt;[0];
                        my $Enemy = $EnemyGDGameLayer-&gt;{gdObject};
                        if ($self-&gt;{globals}-&gt;{delayNominator} &gt; 0.1) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19034} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                    $self-&gt;{CONDITION_AS_STRING_19034} = "Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN96335'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN96335'-&gt;new(19034) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN96335'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19034}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19034");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19034}] = $NODE_19034;
            my $NODE_19077 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN97778 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        my $EnemyGDGameLayer = $gameLayerArray-&gt;[0];
                        my $Enemy = $EnemyGDGameLayer-&gt;{gdObject};
                        if ($EnemyGDGameLayer-&gt;getXP() &gt; $self-&gt;{gdUtil}-&gt;SceneWindowWidth()) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19077} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19077} = "Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN97778'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN97778'-&gt;new(19077) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN97778'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19077}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19077");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19077}] = $NODE_19077;
            my $NODE_19171 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN99217 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $EnemySize2 = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;size();
                    for (my $EnemyIndex2 = 0; $EnemyIndex2 &lt; $EnemySize2; $EnemyIndex2++) {
                        my $gdGameLayerList2 = ($self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;get($EnemyIndex2));
                        my $gdGameLayerList = $self-&gt;{globals}-&gt;{BaseGDGameLayerList};
                        my $index2 = 0;
                        while ($index2 &lt; $gdGameLayerList2-&gt;size()) {
                            my $initialSize2 = $gdGameLayerList2-&gt;size();
                            my $gameLayer2 = $gdGameLayerList2-&gt;get($index2);
                            my $index = 0;
                            while ($index &lt; $gdGameLayerList-&gt;size()) {
                                my $initialSize = $gdGameLayerList-&gt;size();
                                my $gameLayer = $gdGameLayerList-&gt;get($index);
                                if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                                    if ($gameLayer2-&gt;isDestroyed()) {
                                        $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_19171} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                        return $result;
                                    }
                                    $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                                    $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                                    $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                                    $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[44] = $gameLayer;
                                    $result = 1;
                                }
                                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                                }
                                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                            }
                            if ($initialSize2 &gt; $gdGameLayerList2-&gt;size()) {
                                (--$index2 &lt; -2147483648 &amp;&amp; ($index2 = 2147483647));
                            }
                            (++$index2 &gt; 2147483647 &amp;&amp; ($index2 = -2147483648));
                        }
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processIndex {
                    my ($self, $index3) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $EnemySize2 = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;size();
                    for (my $EnemyIndex2 = 0; $EnemyIndex2 &lt; $EnemySize2; $EnemyIndex2++) {
                        my $gdGameLayerList2 = ($self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;get($EnemyIndex2));
                        my $gdGameLayerList = $self-&gt;{globals}-&gt;{BaseGDGameLayerList};
                        my $gameLayer2 = $gdGameLayerList2-&gt;get($index3);
                        my $index = 0;
                        while ($index &lt; $gdGameLayerList-&gt;size()) {
                            my $initialSize = $gdGameLayerList-&gt;size();
                            my $gameLayer = $gdGameLayerList-&gt;get($index);
                            if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                                if ($gameLayer2-&gt;isDestroyed()) {
                                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_19171} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                    return $result;
                                }
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[44] = $gameLayer;
                                $result = 1;
                            }
                            if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                                (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                            }
                            (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                        }
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    my $result = 0;
                    try {
                        my $BaseGDGameLayerList = $self-&gt;{globals}-&gt;{BaseGDGameLayerList};
                        if ($BaseGDGameLayerList-&gt;size() == 0) {
                            return 0;
                        }
                        my $BaseGDGameLayer25 = $BaseGDGameLayerList-&gt;get(0);
                        my $Base25 = $BaseGDGameLayer25-&gt;{gdObject};
                        my $sizeG = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;size();
                        for (my $indexG = 0; $indexG &lt; $sizeG; $indexG++) {
                            my $EnemyGDGameLayerList = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;get($indexG);
                            if ($EnemyGDGameLayerList-&gt;size() == 0) {
                                return 0;
                            }
                            my $EnemyGDGameLayer = $EnemyGDGameLayerList-&gt;get(0);
                            my $Enemy = $EnemyGDGameLayer-&gt;{gdObject};
                            if ($BaseGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision($BaseGDGameLayer25, $EnemyGDGameLayer)) {
                                if ($BaseGDGameLayer25-&gt;isDestroyed()) {
                                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_19171} // 'null') . " GD Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                    return $result;
                                }
                                $gameLayerArray-&gt;[0] = $EnemyGDGameLayer;
                                $gameLayerArray-&gt;[44] = $BaseGDGameLayer25;
                                $result = 1;
                            }
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19171} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return $result;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19171} = "Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN99217'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN99217'-&gt;new(19171) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN99217'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19171}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19171");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19171}] = $NODE_19171;
            my $NODE_19241 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN103682 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ($self-&gt;{globals}-&gt;{enemyCount} &lt; 3) {
                        $self-&gt;SUPER::processStatsE();
                        return 1;
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        if ($self-&gt;{globals}-&gt;{enemyCount} &lt; 3) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19241} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19241} = "Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: ";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN103682'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN103682'-&gt;new(19241) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN103682'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19241}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19241");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19241}] = $NODE_19241;
            my $NODE_19301 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN104993 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ($self-&gt;{globals}-&gt;{enemyCount} &lt; 7) {
                        $self-&gt;SUPER::processStatsE();
                        return 1;
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        if ($self-&gt;{globals}-&gt;{enemyCount} &lt; 7) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19301} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19301} = "Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: ";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN104993'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN104993'-&gt;new(19301) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN104993'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19301}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19301");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19301}] = $NODE_19301;
            my $NODE_19361 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN106304 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ($self-&gt;{globals}-&gt;{enemyCount} &lt; 12) {
                        $self-&gt;SUPER::processStatsE();
                        return 1;
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        if ($self-&gt;{globals}-&gt;{enemyCount} &lt; 12) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19361} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19361} = "Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: ";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN106304'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN106304'-&gt;new(19361) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN106304'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19361}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19361");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19361}] = $NODE_19361;
            my $NODE_19421 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN107615 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ($self-&gt;{globals}-&gt;{enemyCount} &lt; 18) {
                        $self-&gt;SUPER::processStatsE();
                        return 1;
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        if ($self-&gt;{globals}-&gt;{enemyCount} &lt; 18) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19421} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19421} = "Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: ";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN107615'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN107615'-&gt;new(19421) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN107615'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19421}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19421");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19421}] = $NODE_19421;
            my $NODE_19481 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN108926 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ($self-&gt;{globals}-&gt;{enemyCount} &lt; 23) {
                        $self-&gt;SUPER::processStatsE();
                        return 1;
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>
                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        if ($self-&gt;{globals}-&gt;{enemyCount} &lt; 23) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19481} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19481} = "Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: ";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN108926'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN108926'-&gt;new(19481) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN108926'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19481}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19481");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19481}] = $NODE_19481;
            my $NODE_19564 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN110237 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19578}]-&gt;process();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19592}]-&gt;process();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19606}]-&gt;process();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19620}]-&gt;process();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19634}]-&gt;process();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19652}]-&gt;process();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19719}]-&gt;process();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19786}]-&gt;process();
                    return 1;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    if (java::lang::Object::jsame($motionGestureEvent-&gt;getMotionGesture(), $self-&gt;{touchMotionGestureFactory}-&gt;{RELEASED})
            ) {
                        $self-&gt;{released} = 1;
                        return 0;
                    }
                    if (java::lang::Object::jsame($motionGestureEvent-&gt;getMotionGesture(), $self-&gt;{touchMotionGestureFactory}-&gt;{PRESSED})
            ) {
                        $self-&gt;{released} = 0;
                    }
                    if ($self-&gt;{released}) {
                        return 0;
                    }
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19578}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19592}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19606}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19620}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19634}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19652}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19719}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19786}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                    return 1;
                }
                

                # throws Exception
                sub processReleased {
                    my ($self) = @_;
                    $self-&gt;processReleasedStats();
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
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19564} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))-&gt;getInstance();
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19564} = "Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,";
                    $self-&gt;{released} = 1;
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN110237'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN110237'-&gt;new(19564) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN110237'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19564}])) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19564");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19564}] = $NODE_19564;
            my $NODE_19657 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN113263 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    $self-&gt;{currentRunnable} = $self-&gt;{runnable};
                    return 1;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    my $size = $self-&gt;{globals}-&gt;{LeftGDGameLayerList}-&gt;size();
                    my $gameLayer = undef;
                    for (my $index = 0; $index &lt; $size; $index++) {
                        $gameLayer = $self-&gt;{globals}-&gt;{LeftGDGameLayerList}-&gt;get($index);
                        my $point = $motionGestureEvent-&gt;getCurrentPoint();
                        if ($self-&gt;{rectangleCollisionUtil}-&gt;isInside($gameLayer-&gt;getXP(), (((($gameLayer-&gt;getYP() - 2) &amp; 4294967295) ^ 2147483648) - 2147483648), $gameLayer-&gt;getX2(), (((($gameLayer-&gt;getY2() + 2) &amp; 4294967295) ^ 2147483648) - 2147483648), $point-&gt;getX(), $point-&gt;getY())) {
                            if (java::lang::Object::jsame($lastMotionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{PRESSED})
            ) {
                                return $self-&gt;process();
                            } elsif (java::lang::Object::jsame($lastMotionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{RELEASED})
            ) {
                                $self-&gt;processReleased();
                            }
                        } else {
                            $self-&gt;processReleased();
                        }
                    }
                    return 0;
                }
                

                # throws Exception
                sub processReleased {
                    my ($self) = @_;
                    $self-&gt;SUPER::processReleasedStats();
                    if (!java::lang::Object::jsame(do { my $jc = $self-&gt;{currentRunnable}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))-&gt;getInstance())
            ) {
                        $self-&gt;{currentRunnable} = ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))-&gt;getInstance();
                        $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19676}]-&gt;processReleased();
                    } else {
                    }
                    return 1;
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19657} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))-&gt;getInstance();
                    $self-&gt;{rectangleCollisionUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))-&gt;getInstance();
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19657} = "Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,";
                    $self-&gt;{runnable} = do {
                    package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN113587 { our @ISA = ('org::allbinary::thread::ABRunnable', 'java::lang::Object');
                    

                    sub run {
                        my ($self) = @_;
                        try {
                            $self-&gt;{gdNodeStatsFactory}-&gt;push(0, 19657);
                            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19676}]-&gt;process();
                            $self-&gt;{gdNodeStatsFactory}-&gt;push(1, 19657);
                        } catch ($jexception) {
                            $jexception = java::lang::Throwable::jwrap($jexception);
                            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                            $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . "Runnable", $self, $self-&gt;{commonStrings}-&gt;{RUN}, $e);
                            } else { die $jexception; }
            }
                    }
                    sub _init_anonymous_fields {
                        my ($self) = @_;
                        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                        $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
                        $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
                        $self-&gt;{gdNodeStatsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeStatsFactory'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeStatsFactory'))-&gt;getInstance();
                        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    }
                    }
                    my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN113587'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN113587'-&gt;new() : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN113587'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
                };
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN113263'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN113263'-&gt;new(19657) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN113263'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19657}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19657");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19657}] = $NODE_19657;
            $self-&gt;{gdNodes}-&gt;{runnableList}-&gt;add($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19657}]);
            my $NODE_19681 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN116121 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $size = $self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;size();
                    my $ShipGDGameLayer = undef;
                    my $Ship = undef;
                    for (my $index = 0; $index &lt; $size; $index++) {
                        $ShipGDGameLayer = $self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;get($index);
                        $Ship = $ShipGDGameLayer-&gt;{gdObject};
                        if ($ShipGDGameLayer-&gt;getXP() &gt; 50) {
                            return 1;
                        }
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>
                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        if (1) {
                            die java::lang::Throwable::jnew('java::lang::RuntimeException');
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19681} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19681} = "Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN116121'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN116121'-&gt;new(19681) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN116121'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19681}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19681");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19681}] = $NODE_19681;
            my $NODE_19724 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN117726 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    $self-&gt;{currentRunnable} = $self-&gt;{runnable};
                    return 1;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    my $size = $self-&gt;{globals}-&gt;{RightGDGameLayerList}-&gt;size();
                    my $gameLayer = undef;
                    for (my $index = 0; $index &lt; $size; $index++) {
                        $gameLayer = $self-&gt;{globals}-&gt;{RightGDGameLayerList}-&gt;get($index);
                        my $point = $motionGestureEvent-&gt;getCurrentPoint();
                        if ($self-&gt;{rectangleCollisionUtil}-&gt;isInside($gameLayer-&gt;getXP(), (((($gameLayer-&gt;getYP() - 2) &amp; 4294967295) ^ 2147483648) - 2147483648), $gameLayer-&gt;getX2(), (((($gameLayer-&gt;getY2() + 2) &amp; 4294967295) ^ 2147483648) - 2147483648), $point-&gt;getX(), $point-&gt;getY())) {
                            if (java::lang::Object::jsame($lastMotionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{PRESSED})
            ) {
                                return $self-&gt;process();
                            } elsif (java::lang::Object::jsame($lastMotionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{RELEASED})
            ) {
                                $self-&gt;processReleased();
                            }
                        } else {
                            $self-&gt;processReleased();
                        }
                    }
                    return 0;
                }
                

                # throws Exception
                sub processReleased {
                    my ($self) = @_;
                    $self-&gt;SUPER::processReleasedStats();
                    if (!java::lang::Object::jsame(do { my $jc = $self-&gt;{currentRunnable}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))-&gt;getInstance())
            ) {
                        $self-&gt;{currentRunnable} = ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))-&gt;getInstance();
                        $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19743}]-&gt;processReleased();
                    } else {
                    }
                    return 1;
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19724} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))-&gt;getInstance();
                    $self-&gt;{rectangleCollisionUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))-&gt;getInstance();
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19724} = "Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,";
                    $self-&gt;{runnable} = do {
                    package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN118050 { our @ISA = ('org::allbinary::thread::ABRunnable', 'java::lang::Object');
                    

                    sub run {
                        my ($self) = @_;
                        try {
                            $self-&gt;{gdNodeStatsFactory}-&gt;push(0, 19724);
                            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19743}]-&gt;process();
                            $self-&gt;{gdNodeStatsFactory}-&gt;push(1, 19724);
                        } catch ($jexception) {
                            $jexception = java::lang::Throwable::jwrap($jexception);
                            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                            $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . "Runnable", $self, $self-&gt;{commonStrings}-&gt;{RUN}, $e);
                            } else { die $jexception; }
            }
                    }
                    sub _init_anonymous_fields {
                        my ($self) = @_;
                        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                        $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>                        $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
                        $self-&gt;{gdNodeStatsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeStatsFactory'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeStatsFactory'))-&gt;getInstance();
                        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    }
                    }
                    my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN118050'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN118050'-&gt;new() : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN118050'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
                };
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN117726'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN117726'-&gt;new(19724) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN117726'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19724}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19724");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19724}] = $NODE_19724;
            $self-&gt;{gdNodes}-&gt;{runnableList}-&gt;add($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19724}]);
            my $NODE_19748 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN120584 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $size = $self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;size();
                    my $ShipGDGameLayer = undef;
                    my $Ship = undef;
                    for (my $index = 0; $index &lt; $size; $index++) {
                        $ShipGDGameLayer = $self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;get($index);
                        $Ship = $ShipGDGameLayer-&gt;{gdObject};
                        if ($ShipGDGameLayer-&gt;getXP() &lt; $self-&gt;{gdUtil}-&gt;SceneWindowWidth()) {
                            return 1;
                        }
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        if (1) {
                            die java::lang::Throwable::jnew('java::lang::RuntimeException');
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19748} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19748} = "Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN120584'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN120584'-&gt;new(19748) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN120584'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19748}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19748");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19748}] = $NODE_19748;
            my $NODE_19791 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN122204 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    $self-&gt;{currentRunnable} = $self-&gt;{runnable};
                    return 1;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    my $size = $self-&gt;{globals}-&gt;{FireGDGameLayerList}-&gt;size();
                    my $gameLayer = undef;
                    for (my $index = 0; $index &lt; $size; $index++) {
                        $gameLayer = $self-&gt;{globals}-&gt;{FireGDGameLayerList}-&gt;get($index);
                        my $point = $motionGestureEvent-&gt;getCurrentPoint();
                        if ($self-&gt;{rectangleCollisionUtil}-&gt;isInside($gameLayer-&gt;getXP(), (((($gameLayer-&gt;getYP() - 2) &amp; 4294967295) ^ 2147483648) - 2147483648), $gameLayer-&gt;getX2(), (((($gameLayer-&gt;getY2() + 2) &amp; 4294967295) ^ 2147483648) - 2147483648), $point-&gt;getX(), $point-&gt;getY())) {
                            if (java::lang::Object::jsame($lastMotionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{PRESSED})
            ) {
                                return $self-&gt;process();
                            } elsif (java::lang::Object::jsame($lastMotionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{RELEASED})
            ) {
                                $self-&gt;processReleased();
                            }
                        } else {
                            $self-&gt;processReleased();
                        }
                    }
                    return 0;
                }
                

                # throws Exception
                sub processReleased {
                    my ($self) = @_;
                    $self-&gt;SUPER::processReleasedStats();
                    if (!java::lang::Object::jsame(do { my $jc = $self-&gt;{currentRunnable}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))-&gt;getInstance())
            ) {
                        $self-&gt;{currentRunnable} = ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))-&gt;getInstance();
                        $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19810}]-&gt;processReleased();
                    } else {
                    }
                    return 1;
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19791} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))-&gt;getInstance();
                    $self-&gt;{rectangleCollisionUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))-&gt;getInstance();
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19791} = "Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,";
                    $self-&gt;{runnable} = do {
                    package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN122528 { our @ISA = ('org::allbinary::thread::ABRunnable', 'java::lang::Object');
                    

                    sub run {
                        my ($self) = @_;
                        try {
                            $self-&gt;{gdNodeStatsFactory}-&gt;push(0, 19791);
                            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19810}]-&gt;process();
                            $self-&gt;{gdNodeStatsFactory}-&gt;push(1, 19791);
                        } catch ($jexception) {
                            $jexception = java::lang::Throwable::jwrap($jexception);
                            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                            $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . "Runnable", $self, $self-&gt;{commonStrings}-&gt;{RUN}, $e);
                            } else { die $jexception; }
            }
                    }
                    sub _init_anonymous_fields {
                        my ($self) = @_;
                        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                        $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
                        $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
                        $self-&gt;{gdNodeStatsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeStatsFactory'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeStatsFactory'))-&gt;getInstance();
                        $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                        $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    }
                    }
                    my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN122528'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN122528'-&gt;new() : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN122528'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
                };
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN122204'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN122204'-&gt;new(19791) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN122204'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19791}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19791");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19791}] = $NODE_19791;
            $self-&gt;{gdNodes}-&gt;{runnableList}-&gt;add($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19791}]);
            my $NODE_19815 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN125062 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = $self-&gt;processC();
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19815} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                # throws Exception
                sub processC {
                    my ($self) = @_;
                    my $size = $self-&gt;{groupLayerManagerListener}-&gt;getGroupSize($self-&gt;{globals}-&gt;{BulletGroupInterface});
                    if ($size &lt; 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{groupLayerManagerListener} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::identification::GroupLayerManagerListener'} // java::lang::Object::jload('org::allbinary::game::layer::identification::GroupLayerManagerListener'))-&gt;getInstance();
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19815} = "Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN125062'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN125062'-&gt;new(19815) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN125062'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19815}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19815");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19815}] = $NODE_19815;
            my $NODE_19911 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN126552 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    $self-&gt;{logUtil}-&gt;putF($self-&gt;{CONDITION_AS_STRING_19911}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                    do { my $ja = $self-&gt;{globals}-&gt;{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')); $ja-&gt;[$ji] = do {
                        package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN126881 { our @ISA = ('org::allbinary::game::input::GDRGameInputProcessor', 'java::lang::Object');
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>                        

                        # throws Exception
                        sub processEvent {
                            my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                            $self-&gt;{releasedGameInputProcessor}-&gt;processEvent($allbinaryLayerManager, $gameKeyEvent);
                            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19925}]-&gt;process();
                        }
                        

                        # throws Exception
                        sub processReleasedEvent {
                            my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19925}]-&gt;processReleased();
                            $self-&gt;{releasedGameInputProcessor}-&gt;processReleasedEvent($allbinaryLayerManager, $gameKeyEvent);
                        }
                        sub _init_anonymous_fields {
                            my ($self) = @_;
                            $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                            $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                            $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                            $self-&gt;{hasPressed} = 0;
                        }
                        }
                        my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN126881'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN126881'-&gt;new() : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN126881'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
                    } };
                    my $size = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))-&gt;getInstance()-&gt;{MAX};
                    for (my $index = 0; $index &lt; $size; $index++) {
                        if ($index != ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'))) {
                            do { my $ja = $self-&gt;{globals}-&gt;{unmappedInputProcessorArray}; my $ji = $index; $ja-&gt;[$ji] = do {
                                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN127615 { our @ISA = ('org::allbinary::game::input::GameInputProcessor', 'java::lang::Object');
                                

                                # throws Exception
                                sub processEvent {
                                    my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                                }
                                

                                # throws Exception
                                sub processReleasedEvent {
                                    my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                                }
                                

                                # throws Exception
                                sub process {
                                    my ($self, $allbinaryLayerManager, $keyAsInteger) = @_;
                                }
                                

                                # throws Exception
                                sub processReleased {
                                    my ($self, $allbinaryLayerManager, $keyAsInteger) = @_;
                                }
                                sub _init_anonymous_fields {
                                    my ($self) = @_;
                                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                                    $self-&gt;{hasPressed} = 0;
                                }
                                }
                                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN127615'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN127615'-&gt;new() : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN127615'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
                            } };
                        }
                    }
                    do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19911}; $ja-&gt;[$ji] = 'org::allbinary::game::layout::GDNode'-&gt;new(19911) };
                    return 1;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19911} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19911} = "Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN126552'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN126552'-&gt;new(19911) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN126552'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19911}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19911");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19911}] = $NODE_19911;
            my $NODE_19930 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN129236 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $size = $self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;size();
                    my $ShipGDGameLayer = undef;
                    my $Ship = undef;
                    for (my $index = 0; $index &lt; $size; $index++) {
                        $ShipGDGameLayer = $self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;get($index);
                        $Ship = $ShipGDGameLayer-&gt;{gdObject};
                        if ($ShipGDGameLayer-&gt;getXP() &gt; 50) {
                            return 1;
                        }
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        if (1) {
                            die java::lang::Throwable::jnew('java::lang::RuntimeException');
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19930} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19930} = "Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN129236'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN129236'-&gt;new(19930) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN129236'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19930}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19930");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19930}] = $NODE_19930;
            my $NODE_19973 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN130841 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    $self-&gt;{logUtil}-&gt;putF($self-&gt;{CONDITION_AS_STRING_19973}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                    do { my $ja = $self-&gt;{globals}-&gt;{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT')); $ja-&gt;[$ji] = do {
                        package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN131170 { our @ISA = ('org::allbinary::game::input::GDRGameInputProcessor', 'java::lang::Object');
                        

                        # throws Exception
                        sub processEvent {
                            my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                            $self-&gt;{releasedGameInputProcessor}-&gt;processEvent($allbinaryLayerManager, $gameKeyEvent);
                            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19987}]-&gt;process();
                        }
                        

                        # throws Exception
                        sub processReleasedEvent {
                            my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19987}]-&gt;processReleased();
                            $self-&gt;{releasedGameInputProcessor}-&gt;processReleasedEvent($allbinaryLayerManager, $gameKeyEvent);
                        }
                        sub _init_anonymous_fields {
                            my ($self) = @_;
                            $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                            $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                            $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                            $self-&gt;{hasPressed} = 0;
                        }
                        }
                        my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN131170'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN131170'-&gt;new() : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN131170'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
                    } };
                    my $size = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))-&gt;getInstance()-&gt;{MAX};
                    for (my $index = 0; $index &lt; $size; $index++) {
                        if ($index != ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'))) {
                            do { my $ja = $self-&gt;{globals}-&gt;{unmappedInputProcessorArray}; my $ji = $index; $ja-&gt;[$ji] = do {
                                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN131904 { our @ISA = ('org::allbinary::game::input::GameInputProcessor', 'java::lang::Object');
                                

                                # throws Exception
                                sub processEvent {
                                    my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                                }
                                

                                # throws Exception
                                sub processReleasedEvent {
                                    my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                                }
                                

                                # throws Exception
                                sub process {
                                    my ($self, $allbinaryLayerManager, $keyAsInteger) = @_;
                                }
                                

                                # throws Exception
                                sub processReleased {
                                    my ($self, $allbinaryLayerManager, $keyAsInteger) = @_;
                                }
                                sub _init_anonymous_fields {
                                    my ($self) = @_;
                                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                                    $self-&gt;{hasPressed} = 0;
                                }
                                }
                                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN131904'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN131904'-&gt;new() : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN131904'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
                            } };
                        }
                    }
                    do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_19973}; $ja-&gt;[$ji] = 'org::allbinary::game::layout::GDNode'-&gt;new(19973) };
                    return 1;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19973} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19973} = "Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN130841'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN130841'-&gt;new(19973) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN130841'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19973}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19973");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19973}] = $NODE_19973;
            my $NODE_19992 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN133525 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $size = $self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;size();
                    my $ShipGDGameLayer = undef;
                    my $Ship = undef;
                    for (my $index = 0; $index &lt; $size; $index++) {
                        $ShipGDGameLayer = $self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;get($index);
                        $Ship = $ShipGDGameLayer-&gt;{gdObject};
                        if ($ShipGDGameLayer-&gt;getXP() &lt; (((($self-&gt;{gdUtil}-&gt;SceneWindowWidth() - 50) &amp; 4294967295) ^ 2147483648) - 2147483648)) {
                            return 1;
                        }
                    }
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        if (1) {
                            die java::lang::Throwable::jnew('java::lang::RuntimeException');
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_19992} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_19992} = "Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN133525'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN133525'-&gt;new(19992) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN133525'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19992}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "19992");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19992}] = $NODE_19992;
            my $NODE_20035 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN135154 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    $self-&gt;{logUtil}-&gt;putF($self-&gt;{CONDITION_AS_STRING_20035}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                    do { my $ja = $self-&gt;{globals}-&gt;{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0')); $ja-&gt;[$ji] = do {
                        package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN135483 { our @ISA = ('org::allbinary::game::input::GDRGameInputProcessor', 'java::lang::Object');
                        

                        # throws Exception
                        sub processEvent {
                            my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                            $self-&gt;{releasedGameInputProcessor}-&gt;processEvent($allbinaryLayerManager, $gameKeyEvent);
                            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20049}]-&gt;process();
                        }
                        

                        # throws Exception
                        sub processReleasedEvent {
                            my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20049}]-&gt;processReleased();
                            $self-&gt;{releasedGameInputProcessor}-&gt;processReleasedEvent($allbinaryLayerManager, $gameKeyEvent);
                        }
                        sub _init_anonymous_fields {
                            my ($self) = @_;
                            $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                            $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                            $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                            $self-&gt;{hasPressed} = 0;
                        }
                        }
                        my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN135483'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN135483'-&gt;new() : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN135483'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
                    } };
                    my $size = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))-&gt;getInstance()-&gt;{MAX};
                    for (my $index = 0; $index &lt; $size; $index++) {
                        if ($index != ($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0'))) {
                            do { my $ja = $self-&gt;{globals}-&gt;{unmappedInputProcessorArray}; my $ji = $index; $ja-&gt;[$ji] = do {
                                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN136217 { our @ISA = ('org::allbinary::game::input::GameInputProcessor', 'java::lang::Object');
                                

                                # throws Exception
                                sub processEvent {
                                    my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                                }
                                

                                # throws Exception
                                sub processReleasedEvent {
                                    my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                                }
                                

                                # throws Exception
                                sub process {
                                    my ($self, $allbinaryLayerManager, $keyAsInteger) = @_;
                                }
                                

                                # throws Exception
                                sub processReleased {
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                                    my ($self, $allbinaryLayerManager, $keyAsInteger) = @_;
                                }
                                sub _init_anonymous_fields {
                                    my ($self) = @_;
                                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                                    $self-&gt;{hasPressed} = 0;
                                }
                                }
                                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN136217'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN136217'-&gt;new() : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN136217'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
                            } };
                        }
                    }
                    do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_20035}; $ja-&gt;[$ji] = 'org::allbinary::game::layout::GDNode'-&gt;new(20035) };
                    return 1;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_20035} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_20035} = "Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN135154'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN135154'-&gt;new(20035) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN135154'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20035}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20035");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20035}] = $NODE_20035;
            my $NODE_20054 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN137838 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = $self-&gt;processC();
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_20054} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                # throws Exception
                sub processC {
                    my ($self) = @_;
                    my $size = $self-&gt;{groupLayerManagerListener}-&gt;getGroupSize($self-&gt;{globals}-&gt;{BulletGroupInterface});
                    if ($size &lt; 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{groupLayerManagerListener} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::identification::GroupLayerManagerListener'} // java::lang::Object::jload('org::allbinary::game::layer::identification::GroupLayerManagerListener'))-&gt;getInstance();
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_20054} = "Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN137838'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN137838'-&gt;new(20054) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN137838'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20054}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20054");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20054}] = $NODE_20054;
            my $NODE_20149 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN139328 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $gdGameLayerList2 = $self-&gt;{globals}-&gt;{BulletGDGameLayerList};
                    my $EnemySize3 = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;size();
                    for (my $EnemyIndex3 = 0; $EnemyIndex3 &lt; $EnemySize3; $EnemyIndex3++) {
                        my $gdGameLayerList = ($self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;get($EnemyIndex3));
                        my $index2 = 0;
                        while ($index2 &lt; $gdGameLayerList2-&gt;size()) {
                            my $initialSize2 = $gdGameLayerList2-&gt;size();
                            my $gameLayer2 = $gdGameLayerList2-&gt;get($index2);
                            my $index = 0;
                            while ($index &lt; $gdGameLayerList-&gt;size()) {
                                my $initialSize = $gdGameLayerList-&gt;size();
                                my $gameLayer = $gdGameLayerList-&gt;get($index);
                                if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                                    if ($gameLayer2-&gt;isDestroyed()) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>                                        $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20149} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                        return $result;
                                    }
                                    $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                                    $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                                    $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[9] = $gameLayer2;
                                    $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[25] = $gameLayer;
                                    $result = 1;
                                }
                                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                                }
                                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                            }
                            if ($initialSize2 &gt; $gdGameLayerList2-&gt;size()) {
                                (--$index2 &lt; -2147483648 &amp;&amp; ($index2 = 2147483647));
                            }
                            (++$index2 &gt; 2147483647 &amp;&amp; ($index2 = -2147483648));
                        }
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processIndex {
                    my ($self, $index3) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $gdGameLayerList2 = $self-&gt;{globals}-&gt;{BulletGDGameLayerList};
                    my $EnemySize3 = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;size();
                    for (my $EnemyIndex3 = 0; $EnemyIndex3 &lt; $EnemySize3; $EnemyIndex3++) {
                        my $gdGameLayerList = ($self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;get($EnemyIndex3));
                        my $gameLayer2 = $gdGameLayerList2-&gt;get($index3);
                        my $index = 0;
                        while ($index &lt; $gdGameLayerList-&gt;size()) {
                            my $initialSize = $gdGameLayerList-&gt;size();
                            my $gameLayer = $gdGameLayerList-&gt;get($index);
                            if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                                if ($gameLayer2-&gt;isDestroyed()) {
                                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20149} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                    return $result;
                                }
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[9] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[25] = $gameLayer;
                                $result = 1;
                            }
                            if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                                (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                            }
                            (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                        }
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    my $result = 0;
                    try {
                        my $BulletGDGameLayerList = $self-&gt;{globals}-&gt;{BulletGDGameLayerList};
                        if ($BulletGDGameLayerList-&gt;size() == 0) {
                            return 0;
                        }
                        my $BulletGDGameLayer = $BulletGDGameLayerList-&gt;get(0);
                        my $Bullet = $BulletGDGameLayer-&gt;{gdObject};
                        my $sizeG25 = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;size();
                        for (my $indexG25 = 0; $indexG25 &lt; $sizeG25; $indexG25++) {
                            my $EnemyGDGameLayerList25 = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;get($indexG25);
                            if ($EnemyGDGameLayerList25-&gt;size() == 0) {
                                return 0;
                            }
                            my $EnemyGDGameLayer25 = $EnemyGDGameLayerList25-&gt;get(0);
                            my $Enemy25 = $EnemyGDGameLayer25-&gt;{gdObject};
                            if ($EnemyGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision($EnemyGDGameLayer25, $BulletGDGameLayer)) {
                                if ($EnemyGDGameLayer25-&gt;isDestroyed()) {
                                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20149} // 'null') . " GD Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                    return $result;
                                }
                                $gameLayerArray-&gt;[9] = $BulletGDGameLayer;
                                $gameLayerArray-&gt;[25] = $EnemyGDGameLayer25;
                                $result = 1;
                            }
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_20149} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return $result;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_20149} = "Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN139328'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN139328'-&gt;new(20149) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN139328'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20149}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20149");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20149}] = $NODE_20149;
            my $NODE_20263 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN143793 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $gdGameLayerList2 = $self-&gt;{globals}-&gt;{BulletGDGameLayerList};
                    my $gdGameLayerList = $self-&gt;{globals}-&gt;{BombGDGameLayerList};
                    my $index2 = 0;
                    while ($index2 &lt; $gdGameLayerList2-&gt;size()) {
                        my $initialSize2 = $gdGameLayerList2-&gt;size();
                        my $gameLayer2 = $gdGameLayerList2-&gt;get($index2);
                        my $index = 0;
                        while ($index &lt; $gdGameLayerList-&gt;size()) {
                            my $initialSize = $gdGameLayerList-&gt;size();
                            my $gameLayer = $gdGameLayerList-&gt;get($index);
                            if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                                if ($gameLayer2-&gt;isDestroyed()) {
                                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20263} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                    return $result;
                                }
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[9] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[41] = $gameLayer;
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                                $result = 1;
                            }
                            if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                                (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                            }
                            (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                        }
                        if ($initialSize2 &gt; $gdGameLayerList2-&gt;size()) {
                            (--$index2 &lt; -2147483648 &amp;&amp; ($index2 = 2147483647));
                        }
                        (++$index2 &gt; 2147483647 &amp;&amp; ($index2 = -2147483648));
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processIndex {
                    my ($self, $index3) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $gdGameLayerList2 = $self-&gt;{globals}-&gt;{BulletGDGameLayerList};
                    my $gdGameLayerList = $self-&gt;{globals}-&gt;{BombGDGameLayerList};
                    my $gameLayer2 = $gdGameLayerList2-&gt;get($index3);
                    my $index = 0;
                    while ($index &lt; $gdGameLayerList-&gt;size()) {
                        my $initialSize = $gdGameLayerList-&gt;size();
                        my $gameLayer = $gdGameLayerList-&gt;get($index);
                        if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                            if ($gameLayer2-&gt;isDestroyed()) {
                                $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20263} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                return $result;
                            }
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[9] = $gameLayer2;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[41] = $gameLayer;
                            $result = 1;
                        }
                        if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                            (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                        }
                        (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    my $result = 0;
                    try {
                        my $BulletGDGameLayerList = $self-&gt;{globals}-&gt;{BulletGDGameLayerList};
                        if ($BulletGDGameLayerList-&gt;size() == 0) {
                            return 0;
                        }
                        my $BulletGDGameLayer = $BulletGDGameLayerList-&gt;get(0);
                        my $Bullet = $BulletGDGameLayer-&gt;{gdObject};
                        my $BombGDGameLayerList = $self-&gt;{globals}-&gt;{BombGDGameLayerList};
                        if ($BombGDGameLayerList-&gt;size() == 0) {
                            return 0;
                        }
                        my $BombGDGameLayer25 = $BombGDGameLayerList-&gt;get(0);
                        my $Bomb25 = $BombGDGameLayer25-&gt;{gdObject};
                        if ($BombGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision($BombGDGameLayer25, $BulletGDGameLayer)) {
                            if ($BombGDGameLayer25-&gt;isDestroyed()) {
                                $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20263} // 'null') . " GD Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                return $result;
                            }
                            $gameLayerArray-&gt;[9] = $BulletGDGameLayer;
                            $gameLayerArray-&gt;[41] = $BombGDGameLayer25;
                            $result = 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_20263} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return $result;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_20263} = "Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN143793'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN143793'-&gt;new(20263) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN143793'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20263}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20263");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20263}] = $NODE_20263;
            my $NODE_20359 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN147756 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $gdGameLayerList2 = $self-&gt;{globals}-&gt;{BulletGDGameLayerList};
                    my $gdGameLayerList = $self-&gt;{globals}-&gt;{BaseGDGameLayerList};
                    my $index2 = 0;
                    while ($index2 &lt; $gdGameLayerList2-&gt;size()) {
                        my $initialSize2 = $gdGameLayerList2-&gt;size();
                        my $gameLayer2 = $gdGameLayerList2-&gt;get($index2);
                        my $index = 0;
                        while ($index &lt; $gdGameLayerList-&gt;size()) {
                            my $initialSize = $gdGameLayerList-&gt;size();
                            my $gameLayer = $gdGameLayerList-&gt;get($index);
                            if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                                if ($gameLayer2-&gt;isDestroyed()) {
                                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20359} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                    return $result;
                                }
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[9] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[44] = $gameLayer;
                                $result = 1;
                            }
                            if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                                (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                            }
                            (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                        }
                        if ($initialSize2 &gt; $gdGameLayerList2-&gt;size()) {
                            (--$index2 &lt; -2147483648 &amp;&amp; ($index2 = 2147483647));
                        }
                        (++$index2 &gt; 2147483647 &amp;&amp; ($index2 = -2147483648));
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processIndex {
                    my ($self, $index3) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $gdGameLayerList2 = $self-&gt;{globals}-&gt;{BulletGDGameLayerList};
                    my $gdGameLayerList = $self-&gt;{globals}-&gt;{BaseGDGameLayerList};
                    my $gameLayer2 = $gdGameLayerList2-&gt;get($index3);
                    my $index = 0;
                    while ($index &lt; $gdGameLayerList-&gt;size()) {
                        my $initialSize = $gdGameLayerList-&gt;size();
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>                        my $gameLayer = $gdGameLayerList-&gt;get($index);
                        if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                            if ($gameLayer2-&gt;isDestroyed()) {
                                $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20359} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                return $result;
                            }
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[9] = $gameLayer2;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[44] = $gameLayer;
                            $result = 1;
                        }
                        if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                            (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                        }
                        (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    my $result = 0;
                    try {
                        my $BulletGDGameLayerList = $self-&gt;{globals}-&gt;{BulletGDGameLayerList};
                        if ($BulletGDGameLayerList-&gt;size() == 0) {
                            return 0;
                        }
                        my $BulletGDGameLayer = $BulletGDGameLayerList-&gt;get(0);
                        my $Bullet = $BulletGDGameLayer-&gt;{gdObject};
                        my $BaseGDGameLayerList = $self-&gt;{globals}-&gt;{BaseGDGameLayerList};
                        if ($BaseGDGameLayerList-&gt;size() == 0) {
                            return 0;
                        }
                        my $BaseGDGameLayer25 = $BaseGDGameLayerList-&gt;get(0);
                        my $Base25 = $BaseGDGameLayer25-&gt;{gdObject};
                        if ($BaseGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision($BaseGDGameLayer25, $BulletGDGameLayer)) {
                            if ($BaseGDGameLayer25-&gt;isDestroyed()) {
                                $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20359} // 'null') . " GD Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                return $result;
                            }
                            $gameLayerArray-&gt;[9] = $BulletGDGameLayer;
                            $gameLayerArray-&gt;[44] = $BaseGDGameLayer25;
                            $result = 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_20359} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return $result;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_20359} = "Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN147756'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN147756'-&gt;new(20359) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN147756'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20359}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20359");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20359}] = $NODE_20359;
            my $NODE_20460 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN151719 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        my $BulletGDGameLayer = $gameLayerArray-&gt;[9];
                        my $Bullet = $BulletGDGameLayer-&gt;{gdObject};
                        if ($BulletGDGameLayer-&gt;getYP() &lt; -$Bullet-&gt;Height(undef)) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_20460} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_20460} = "Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN151719'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN151719'-&gt;new(20460) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN151719'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20460}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20460");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20460}] = $NODE_20460;
            my $NODE_20548 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN153166 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    $self-&gt;SUPER::processStatsE();
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        my $BombGDGameLayer = $gameLayerArray-&gt;[16];
                        my $Bomb = $BombGDGameLayer-&gt;{gdObject};
                        if ($BombGDGameLayer-&gt;getYP() &gt; $self-&gt;{gdUtil}-&gt;SceneWindowHeight()) {
                            return 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_20548} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 0;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_20548} = "Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN153166'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN153166'-&gt;new(20548) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN153166'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20548}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20548");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20548}] = $NODE_20548;
            my $NODE_20608 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN154605 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $gdGameLayerList2 = $self-&gt;{globals}-&gt;{BombGDGameLayerList};
                    my $gdGameLayerList = $self-&gt;{globals}-&gt;{BaseGDGameLayerList};
                    my $index2 = 0;
                    while ($index2 &lt; $gdGameLayerList2-&gt;size()) {
                        my $initialSize2 = $gdGameLayerList2-&gt;size();
                        my $gameLayer2 = $gdGameLayerList2-&gt;get($index2);
                        my $index = 0;
                        while ($index &lt; $gdGameLayerList-&gt;size()) {
                            my $initialSize = $gdGameLayerList-&gt;size();
                            my $gameLayer = $gdGameLayerList-&gt;get($index);
                            if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                                if ($gameLayer2-&gt;isDestroyed()) {
                                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20608} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                    return $result;
                                }
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[16] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[44] = $gameLayer;
                                $result = 1;
                            }
                            if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                                (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                            }
                            (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                        }
                        if ($initialSize2 &gt; $gdGameLayerList2-&gt;size()) {
                            (--$index2 &lt; -2147483648 &amp;&amp; ($index2 = 2147483647));
                        }
                        (++$index2 &gt; 2147483647 &amp;&amp; ($index2 = -2147483648));
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processIndex {
                    my ($self, $index3) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $gdGameLayerList2 = $self-&gt;{globals}-&gt;{BombGDGameLayerList};
                    my $gdGameLayerList = $self-&gt;{globals}-&gt;{BaseGDGameLayerList};
                    my $gameLayer2 = $gdGameLayerList2-&gt;get($index3);
                    my $index = 0;
                    while ($index &lt; $gdGameLayerList-&gt;size()) {
                        my $initialSize = $gdGameLayerList-&gt;size();
                        my $gameLayer = $gdGameLayerList-&gt;get($index);
                        if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                            if ($gameLayer2-&gt;isDestroyed()) {
                                $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20608} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                return $result;
                            }
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[16] = $gameLayer2;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[44] = $gameLayer;
                            $result = 1;
                        }
                        if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                            (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                        }
                        (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    my $result = 0;
                    try {
                        my $BombGDGameLayerList = $self-&gt;{globals}-&gt;{BombGDGameLayerList};
                        if ($BombGDGameLayerList-&gt;size() == 0) {
                            return 0;
                        }
                        my $BombGDGameLayer = $BombGDGameLayerList-&gt;get(0);
                        my $Bomb = $BombGDGameLayer-&gt;{gdObject};
                        my $BaseGDGameLayerList = $self-&gt;{globals}-&gt;{BaseGDGameLayerList};
                        if ($BaseGDGameLayerList-&gt;size() == 0) {
                            return 0;
                        }
                        my $BaseGDGameLayer25 = $BaseGDGameLayerList-&gt;get(0);
                        my $Base25 = $BaseGDGameLayer25-&gt;{gdObject};
                        if ($BaseGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision($BaseGDGameLayer25, $BombGDGameLayer)) {
                            if ($BaseGDGameLayer25-&gt;isDestroyed()) {
                                $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20608} // 'null') . " GD Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                return $result;
                            }
                            $gameLayerArray-&gt;[16] = $BombGDGameLayer;
                            $gameLayerArray-&gt;[44] = $BaseGDGameLayer25;
                            $result = 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_20608} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>            }
                    return $result;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_20608} = "Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN154605'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN154605'-&gt;new(20608) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN154605'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20608}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20608");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20608}] = $NODE_20608;
            my $NODE_20727 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN158568 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    $self-&gt;{globals}-&gt;{UFOTimerTimeDelayHelper}-&gt;{delay} = (((((1000 * 15) &amp; 4294967295) ^ 2147483648) - 2147483648));
                    if ($self-&gt;{globals}-&gt;{UFOTimerTimeDelayHelper}-&gt;isTime($self-&gt;{gameTickTimeDelayHelper}-&gt;{startTime})) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_20727} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))-&gt;getInstance();
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{resources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGDResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGDResources'))-&gt;getInstance();
                    $self-&gt;{EVENT_AS_STRING_20722} = "Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable=";
                    $self-&gt;{CONDITION_AS_STRING_20727} = "Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN158568'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN158568'-&gt;new(20727) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN158568'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20727}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20727");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20727}] = $NODE_20727;
            my $NODE_20749 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN160044 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = $self-&gt;processC();
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_20749} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                # throws Exception
                sub processC {
                    my ($self) = @_;
                    my $size = $self-&gt;{groupLayerManagerListener}-&gt;getGroupSize($self-&gt;{globals}-&gt;{UFOGroupInterface});
                    if ($size &lt; 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{groupLayerManagerListener} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::identification::GroupLayerManagerListener'} // java::lang::Object::jload('org::allbinary::game::layer::identification::GroupLayerManagerListener'))-&gt;getInstance();
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_20749} = "Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN160044'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN160044'-&gt;new(20749) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN160044'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20749}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20749");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20749}] = $NODE_20749;
            my $NODE_20833 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN161534 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    return 1;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_20833} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{CONDITION_AS_STRING_20833} = "Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN161534'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN161534'-&gt;new(20833) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN161534'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20833}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20833");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20833}] = $NODE_20833;
            my $NODE_20882 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN162578 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $gdGameLayerList2 = $self-&gt;{globals}-&gt;{UFOGDGameLayerList};
                    my $gdGameLayerList = $self-&gt;{globals}-&gt;{BulletGDGameLayerList};
                    my $index2 = 0;
                    while ($index2 &lt; $gdGameLayerList2-&gt;size()) {
                        my $initialSize2 = $gdGameLayerList2-&gt;size();
                        my $gameLayer2 = $gdGameLayerList2-&gt;get($index2);
                        my $index = 0;
                        while ($index &lt; $gdGameLayerList-&gt;size()) {
                            my $initialSize = $gdGameLayerList-&gt;size();
                            my $gameLayer = $gdGameLayerList-&gt;get($index);
                            if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                                if ($gameLayer2-&gt;isDestroyed()) {
                                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20882} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                    return $result;
                                }
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[15] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[34] = $gameLayer;
                                $result = 1;
                            }
                            if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                                (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                            }
                            (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                        }
                        if ($initialSize2 &gt; $gdGameLayerList2-&gt;size()) {
                            (--$index2 &lt; -2147483648 &amp;&amp; ($index2 = 2147483647));
                        }
                        (++$index2 &gt; 2147483647 &amp;&amp; ($index2 = -2147483648));
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processIndex {
                    my ($self, $index3) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $gdGameLayerList2 = $self-&gt;{globals}-&gt;{UFOGDGameLayerList};
                    my $gdGameLayerList = $self-&gt;{globals}-&gt;{BulletGDGameLayerList};
                    my $gameLayer2 = $gdGameLayerList2-&gt;get($index3);
                    my $index = 0;
                    while ($index &lt; $gdGameLayerList-&gt;size()) {
                        my $initialSize = $gdGameLayerList-&gt;size();
                        my $gameLayer = $gdGameLayerList-&gt;get($index);
                        if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                            if ($gameLayer2-&gt;isDestroyed()) {
                                $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20882} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                return $result;
                            }
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[15] = $gameLayer2;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[34] = $gameLayer;
                            $result = 1;
                        }
                        if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                            (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                        }
                        (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    my $result = 0;
                    try {
                        my $BulletGDGameLayerList = $self-&gt;{globals}-&gt;{BulletGDGameLayerList};
                        if ($BulletGDGameLayerList-&gt;size() == 0) {
                            return 0;
                        }
                        my $BulletGDGameLayer25 = $BulletGDGameLayerList-&gt;get(0);
                        my $Bullet25 = $BulletGDGameLayer25-&gt;{gdObject};
                        my $UFOGDGameLayerList = $self-&gt;{globals}-&gt;{UFOGDGameLayerList};
                        if ($UFOGDGameLayerList-&gt;size() == 0) {
                            return 0;
                        }
                        my $UFOGDGameLayer = $UFOGDGameLayerList-&gt;get(0);
                        my $UFO = $UFOGDGameLayer-&gt;{gdObject};
                        if ($BulletGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision($BulletGDGameLayer25, $UFOGDGameLayer)) {
                            if ($BulletGDGameLayer25-&gt;isDestroyed()) {
                                $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_20882} // 'null') . " GD Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                return $result;
                            }
                            $gameLayerArray-&gt;[15] = $UFOGDGameLayer;
                            $gameLayerArray-&gt;[34] = $BulletGDGameLayer25;
                            $result = 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_20882} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return $result;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_20882} = "Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN162578'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN162578'-&gt;new(20882) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN162578'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20882}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "20882");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20882}] = $NODE_20882;
            my $NODE_21019 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN166541 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = $self-&gt;processC();
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_21019} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                # throws Exception
                sub processC {
                    my ($self) = @_;
                    my $size = $self-&gt;{groupLayerManagerListener}-&gt;getGroupSize($self-&gt;{globals}-&gt;{EnemyGroupInterface});
                    if ($size == 0) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{groupLayerManagerListener} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::identification::GroupLayerManagerListener'} // java::lang::Object::jload('org::allbinary::game::layer::identification::GroupLayerManagerListener'))-&gt;getInstance();
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_21019} = "Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN166541'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN166541'-&gt;new(21019) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN166541'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21019}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21019");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21019}] = $NODE_21019;
            my $NODE_21177 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN168031 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21179}]-&gt;process()) {
                        $result = 1;
                    }
                    if ($result) {
                        $self-&gt;processSub();
                        return $result;
                    }
                    if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21198}]-&gt;process()) {
                        $result = 1;
                    }
                    if ($result) {
                        $self-&gt;processSub();
                        return $result;
                    }
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21179}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                        $self-&gt;processMotionSub($motionGestureEvent, $lastMotionGestureInput);
                        return 1;
                    }
                    if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21198}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput)) {
                        $self-&gt;processMotionSub($motionGestureEvent, $lastMotionGestureInput);
                        return 1;
                    }
                    return 0;
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21179}]-&gt;processGD($gameLayerArray)) {
                        $self-&gt;processArraySub($gameLayerArray);
                        return 1;
                    }
                    if ($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21198}]-&gt;processGD($gameLayerArray)) {
                        $self-&gt;processArraySub($gameLayerArray);
                        return 1;
                    }
                    return 0;
                }
                

                # throws Exception
                sub processSub {
                    my ($self) = @_;
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21224}]-&gt;process();
                }
                

                # throws Exception
                sub processMotionSub {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21224}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                }
                

                # throws Exception
                sub processArraySub {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21224}]-&gt;processGD($gameLayerArray);
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_21177} = "Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters=";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN168031'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN168031'-&gt;new(21177) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN168031'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21177}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21177");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21177}] = $NODE_21177;
            my $NODE_21179 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN170257 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $gdGameLayerList2 = $self-&gt;{globals}-&gt;{ShipGDGameLayerList};
                    my $EnemySize3 = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;size();
                    for (my $EnemyIndex3 = 0; $EnemyIndex3 &lt; $EnemySize3; $EnemyIndex3++) {
                        my $gdGameLayerList = ($self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;get($EnemyIndex3));
                        my $index2 = 0;
                        while ($index2 &lt; $gdGameLayerList2-&gt;size()) {
                            my $initialSize2 = $gdGameLayerList2-&gt;size();
                            my $gameLayer2 = $gdGameLayerList2-&gt;get($index2);
                            my $index = 0;
                            while ($index &lt; $gdGameLayerList-&gt;size()) {
                                my $initialSize = $gdGameLayerList-&gt;size();
                                my $gameLayer = $gdGameLayerList-&gt;get($index);
                                if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                                    if ($gameLayer2-&gt;isDestroyed()) {
                                        $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_21179} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                        return $result;
                                    }
                                    $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                                    $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                                    $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[7] = $gameLayer2;
                                    $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[25] = $gameLayer;
                                    $result = 1;
                                }
                                if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                                    (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                                }
                                (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                            }
                            if ($initialSize2 &gt; $gdGameLayerList2-&gt;size()) {
                                (--$index2 &lt; -2147483648 &amp;&amp; ($index2 = 2147483647));
                            }
                            (++$index2 &gt; 2147483647 &amp;&amp; ($index2 = -2147483648));
                        }
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processIndex {
                    my ($self, $index3) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $gdGameLayerList2 = $self-&gt;{globals}-&gt;{ShipGDGameLayerList};
                    my $EnemySize3 = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;size();
                    for (my $EnemyIndex3 = 0; $EnemyIndex3 &lt; $EnemySize3; $EnemyIndex3++) {
                        my $gdGameLayerList = ($self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;get($EnemyIndex3));
                        my $gameLayer2 = $gdGameLayerList2-&gt;get($index3);
                        my $index = 0;
                        while ($index &lt; $gdGameLayerList-&gt;size()) {
                            my $initialSize = $gdGameLayerList-&gt;size();
                            my $gameLayer = $gdGameLayerList-&gt;get($index);
                            if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                                if ($gameLayer2-&gt;isDestroyed()) {
                                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_21179} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                    return $result;
                                }
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[7] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[25] = $gameLayer;
                                $result = 1;
                            }
                            if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                                (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                            }
                            (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                        }
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    my $result = 0;
                    try {
                        my $ShipGDGameLayerList = $self-&gt;{globals}-&gt;{ShipGDGameLayerList};
                        if ($ShipGDGameLayerList-&gt;size() == 0) {
                            return 0;
                        }
                        my $ShipGDGameLayer = $ShipGDGameLayerList-&gt;get(0);
                        my $Ship = $ShipGDGameLayer-&gt;{gdObject};
                        my $sizeG25 = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;size();
                        for (my $indexG25 = 0; $indexG25 &lt; $sizeG25; $indexG25++) {
                            my $EnemyGDGameLayerList25 = $self-&gt;{globals}-&gt;{EnemyGDGameLayerListOfList}-&gt;get($indexG25);
                            if ($EnemyGDGameLayerList25-&gt;size() == 0) {
                                return 0;
                            }
                            my $EnemyGDGameLayer25 = $EnemyGDGameLayerList25-&gt;get(0);
                            my $Enemy25 = $EnemyGDGameLayer25-&gt;{gdObject};
                            if ($EnemyGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision($EnemyGDGameLayer25, $ShipGDGameLayer)) {
                                if ($EnemyGDGameLayer25-&gt;isDestroyed()) {
                                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_21179} // 'null') . " GD Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                    return $result;
                                }
                                $gameLayerArray-&gt;[7] = $ShipGDGameLayer;
                                $gameLayerArray-&gt;[25] = $EnemyGDGameLayer25;
                                $result = 1;
                            }
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_21179} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return $result;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>                    $self-&gt;{CONDITION_AS_STRING_21179} = "Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN170257'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN170257'-&gt;new(21179) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN170257'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21179}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21179");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21179}] = $NODE_21179;
            my $NODE_21198 = do {
                package org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN174722 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $gdGameLayerList2 = $self-&gt;{globals}-&gt;{ShipGDGameLayerList};
                    my $gdGameLayerList = $self-&gt;{globals}-&gt;{BombGDGameLayerList};
                    my $index2 = 0;
                    while ($index2 &lt; $gdGameLayerList2-&gt;size()) {
                        my $initialSize2 = $gdGameLayerList2-&gt;size();
                        my $gameLayer2 = $gdGameLayerList2-&gt;get($index2);
                        my $index = 0;
                        while ($index &lt; $gdGameLayerList-&gt;size()) {
                            my $initialSize = $gdGameLayerList-&gt;size();
                            my $gameLayer = $gdGameLayerList-&gt;get($index);
                            if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                                if ($gameLayer2-&gt;isDestroyed()) {
                                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_21198} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                    return $result;
                                }
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[7] = $gameLayer2;
                                $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[41] = $gameLayer;
                                $result = 1;
                            }
                            if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                                (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                            }
                            (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                        }
                        if ($initialSize2 &gt; $gdGameLayerList2-&gt;size()) {
                            (--$index2 &lt; -2147483648 &amp;&amp; ($index2 = 2147483647));
                        }
                        (++$index2 &gt; 2147483647 &amp;&amp; ($index2 = -2147483648));
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processIndex {
                    my ($self, $index3) = @_;
                    $self-&gt;SUPER::processStats();
                    my $result = 0;
                    my $gdGameLayerList2 = $self-&gt;{globals}-&gt;{ShipGDGameLayerList};
                    my $gdGameLayerList = $self-&gt;{globals}-&gt;{BombGDGameLayerList};
                    my $gameLayer2 = $gdGameLayerList2-&gt;get($index3);
                    my $index = 0;
                    while ($index &lt; $gdGameLayerList-&gt;size()) {
                        my $initialSize = $gdGameLayerList-&gt;size();
                        my $gameLayer = $gdGameLayerList-&gt;get($index);
                        if ($gameLayer2-&gt;getCollidableInferface()-&gt;isCollision($gameLayer2, $gameLayer)) {
                            if ($gameLayer2-&gt;isDestroyed()) {
                                $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_21198} // 'null') . " Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                return $result;
                            }
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[0] = $gameLayer2;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[1] = $gameLayer;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[7] = $gameLayer2;
                            $self-&gt;{gameGlobals}-&gt;{tempGameLayerArray}-&gt;[41] = $gameLayer;
                            $result = 1;
                        }
                        if ($initialSize &gt; $gdGameLayerList-&gt;size()) {
                            (--$index &lt; -2147483648 &amp;&amp; ($index = 2147483647));
                        }
                        (++$index &gt; 2147483647 &amp;&amp; ($index = -2147483648));
                    }
                    $self-&gt;SUPER::processStatsE();
                    return $result;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    my $result = 0;
                    try {
                        my $ShipGDGameLayerList = $self-&gt;{globals}-&gt;{ShipGDGameLayerList};
                        if ($ShipGDGameLayerList-&gt;size() == 0) {
                            return 0;
                        }
                        my $ShipGDGameLayer = $ShipGDGameLayerList-&gt;get(0);
                        my $Ship = $ShipGDGameLayer-&gt;{gdObject};
                        my $BombGDGameLayerList = $self-&gt;{globals}-&gt;{BombGDGameLayerList};
                        if ($BombGDGameLayerList-&gt;size() == 0) {
                            return 0;
                        }
                        my $BombGDGameLayer25 = $BombGDGameLayerList-&gt;get(0);
                        my $Bomb25 = $BombGDGameLayer25-&gt;{gdObject};
                        if ($BombGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision($BombGDGameLayer25, $ShipGDGameLayer)) {
                            if ($BombGDGameLayer25-&gt;isDestroyed()) {
                                $self-&gt;{logUtil}-&gt;putF(($self-&gt;{CONDITION_AS_STRING_21198} // 'null') . " GD Collision not allowed is already destroyed", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                                return $result;
                            }
                            $gameLayerArray-&gt;[7] = $ShipGDGameLayer;
                            $gameLayerArray-&gt;[41] = $BombGDGameLayer25;
                            $result = 1;
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_21198} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return $result;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_21198} = "Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN174722'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN174722'-&gt;new(21198) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes::AnonymousN174722'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21198}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "21198");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21198}] = $NODE_21198;
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Canvas ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::canvas::GameGlobalsFactory ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
use org::allbinary::game::input::GDRGameInputProcessor ();
# lazy: use org::allbinary::game::score::HighScore ();
# lazy: use org::allbinary::game::score::HighScores ();
use org::allbinary::game::input::GameInputProcessor ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::GDCustomGameLayer ();
# lazy: use org::allbinary::game::layer::GDGameLayerFactory ();
use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDNodes ();
# lazy: use org::allbinary::game::layout::GDNodeUtil ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::game::layer::identification::GroupLayerManagerListener ();
# lazy: use org::allbinary::game::layout::GDObjectStrings ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::screen::DisplayPointScalar ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::input::motion::button::TouchScreenFactory ();
# lazy: use org::allbinary::math::LayerDistanceUtil ();
# lazy: use org::allbinary::math::RectangleCollisionUtil ();
# lazy: use org::allbinary::thread::NullRunnable ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::game::layer::behavior::GDBehaviorUtil ();
# lazy: use org::allbinary::game::physics::velocity::VelocityProperties ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::system::os::GenericOperatingSystem ();
# lazy: use org::allbinary::logic::system::os::OperatingSystemFactory ();
use org::allbinary::thread::ABRunnable ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGDResources ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify

#LayoutCondition name=Title
package org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{EMPTY_STRING} = $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    $self-&gt;{touchScreenFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchScreenFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchScreenFactory'))-&gt;getInstance();
    $self-&gt;{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))-&gt;getInstance();
    $self-&gt;{rectangleCollisionUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))-&gt;getInstance();
    $self-&gt;{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))-&gt;getInstance();
    $self-&gt;{groupLayerManagerListener} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::identification::GroupLayerManagerListener'} // java::lang::Object::jload('org::allbinary::game::layer::identification::GroupLayerManagerListener'))-&gt;getInstance();
    $self-&gt;{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))-&gt;getInstance();
    $self-&gt;{gdNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeUtil'))-&gt;getInstance()-&gt;getOrCreateInstance(1);
    $self-&gt;{objectStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDObjectStrings'} // java::lang::Object::jload('org::allbinary::game::layout::GDObjectStrings'))-&gt;getInstance();
    $self-&gt;{gdNodeStatsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeStatsFactory'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeStatsFactory'))-&gt;getInstance();
    $self-&gt;{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))-&gt;getInstance();
    $self-&gt;{gameTickDisplayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))-&gt;getInstance();
    $self-&gt;{gdBehaviorUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::behavior::GDBehaviorUtil'} // java::lang::Object::jload('org::allbinary::game::layer::behavior::GDBehaviorUtil'))-&gt;getInstance();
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
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::instance = 'org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::instance;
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
            my $NODE_22255 = do {
                package org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN69232 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    if ($self-&gt;{gameGlobalsFactory}-&gt;{newCanvas}) {
                        $self-&gt;{logUtil}-&gt;putF($self-&gt;{CONDITION_AS_STRING_22255}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                        return 1;
                    }
                    return 0;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_22255} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_22255} = "Condition nodeId=N87791 - 22255 type=DepartScene parameters=,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN69232'-&gt;can('new') ? 'org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN69232'-&gt;new(22255) : bless({}, 'org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN69232'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22255}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "22255");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22255}] = $NODE_22255;
            my $NODE_22392 = do {
                package org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN70419 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>                    $self-&gt;SUPER::processStats();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22406}]-&gt;process();
                    return 1;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    if (java::lang::Object::jsame($motionGestureEvent-&gt;getMotionGesture(), $self-&gt;{touchMotionGestureFactory}-&gt;{RELEASED})
            ) {
                        $self-&gt;{released} = 1;
                        return 0;
                    }
                    if (java::lang::Object::jsame($motionGestureEvent-&gt;getMotionGesture(), $self-&gt;{touchMotionGestureFactory}-&gt;{PRESSED})
            ) {
                        $self-&gt;{released} = 0;
                    }
                    if ($self-&gt;{released}) {
                        return 0;
                    }
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22406}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
                    return 1;
                }
                

                # throws Exception
                sub processReleased {
                    my ($self) = @_;
                    $self-&gt;processReleasedStats();
                    $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22406}]-&gt;processReleased();
                    return 1;
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_22392} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))-&gt;getInstance();
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_22392} = "Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,";
                    $self-&gt;{released} = 1;
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN70419'-&gt;can('new') ? 'org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN70419'-&gt;new(22392) : bless({}, 'org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN70419'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22392}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "22392");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22392}] = $NODE_22392;
            my $NODE_22429 = do {
                package org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN72094 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;SUPER::processStats();
                    $self-&gt;{logUtil}-&gt;putF($self-&gt;{CONDITION_AS_STRING_22429}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                    do { my $ja = $self-&gt;{globals}-&gt;{anyKeyProcessorArray}; my $ji = 0; $ja-&gt;[$ji] = do {
                        package org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN72411 { our @ISA = ('org::allbinary::game::input::GDRGameInputProcessor', 'java::lang::Object');
                        

                        # throws Exception
                        sub process {
                            my ($self, $allbinaryLayerManager, $keyAsInteger) = @_;
                            $self-&gt;{releasedGameInputProcessor}-&gt;process($allbinaryLayerManager, $keyAsInteger);
                            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22440}]-&gt;process();
                        }
                        

                        # throws Exception
                        sub processReleased {
                            my ($self, $allbinaryLayerManager, $keyAsInteger) = @_;
                            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22440}]-&gt;processReleased();
                            $self-&gt;{releasedGameInputProcessor}-&gt;processReleased($allbinaryLayerManager, $keyAsInteger);
                        }
                        sub _init_anonymous_fields {
                            my ($self) = @_;
                            $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                            $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                            $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
                        }
                        }
                        my $anonymous = 'org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN72411'-&gt;can('new') ? 'org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN72411'-&gt;new() : bless({}, 'org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN72411'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
                    } };
                    do { my $ja = $self-&gt;{gameGlobals}-&gt;{nodeArray}; my $ji = $self-&gt;{gameGlobals}-&gt;{NODE_22429}; $ja-&gt;[$ji] = 'org::allbinary::game::layout::GDNode'-&gt;new(22429) };
                    return 1;
                }
                

                # throws Exception
                sub processMotion {
                    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                    $self-&gt;SUPER::processMotionStats($motionGestureEvent);
                    return $self-&gt;process();
                }
                

                # throws Exception
                sub processGD {
                    my ($self, $gameLayerArray) = @_;
                    $self-&gt;SUPER::processGDStats($gameLayerArray);
                    try {
                        return $self-&gt;process();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                        $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . ($self-&gt;{CONDITION_AS_STRING_22429} // 'null'), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
                        } else { die $jexception; }
            }
                    return 1;
                }
                

                sub processGDGameLayer {
                    my ($self, $gameLayer, $x, $y) = @_;
                    my $gdObject = $gameLayer-&gt;{gdObject};
                    $self-&gt;processGDObject($gdObject, $x, $y);
                }
                

                sub processGDObject {
                    my ($self, $gdObject, $x, $y) = @_;
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
                    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
                    $self-&gt;{CONDITION_AS_STRING_22429} = "Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN72094'-&gt;can('new') ? 'org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN72094'-&gt;new(22429) : bless({}, 'org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes::AnonymousN72094'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>            };
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22429}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "22429");
            }
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22429}] = $NODE_22429;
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
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::canvas::GameGlobalsFactory ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
use org::allbinary::game::input::GDRGameInputProcessor ();
# lazy: use org::allbinary::game::score::HighScore ();
# lazy: use org::allbinary::game::score::HighScores ();
# lazy: use org::allbinary::game::input::GameInputProcessor ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::GDCustomGameLayer ();
# lazy: use org::allbinary::game::layer::GDGameLayerFactory ();
use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDNodes ();
# lazy: use org::allbinary::game::layout::GDNodeUtil ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::game::layer::identification::GroupLayerManagerListener ();
# lazy: use org::allbinary::game::layout::GDObjectStrings ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::screen::DisplayPointScalar ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::input::motion::button::TouchScreenFactory ();
# lazy: use org::allbinary::math::LayerDistanceUtil ();
# lazy: use org::allbinary::math::RectangleCollisionUtil ();
# lazy: use org::allbinary::thread::NullRunnable ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::game::layer::behavior::GDBehaviorUtil ();
# lazy: use org::allbinary::game::physics::velocity::VelocityProperties ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::system::os::GenericOperatingSystem ();
# lazy: use org::allbinary::logic::system::os::OperatingSystemFactory ();
# lazy: use org::allbinary::thread::ABRunnable ();
# lazy: use org::allbinary::game::layout::GDUtil ();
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
