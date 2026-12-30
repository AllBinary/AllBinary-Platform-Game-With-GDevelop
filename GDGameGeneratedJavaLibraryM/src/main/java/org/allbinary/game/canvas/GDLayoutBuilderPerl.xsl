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
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify

#LayoutBuilder name=Phase1
package org::allbinary::game::canvas::GD0SpecialAnimationBuilder;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{basicColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))-&gt;getInstance();
    $self-&gt;{smallBasicColorCacheFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::SmallBasicColorCacheFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::SmallBasicColorCacheFactory'))-&gt;getInstance();
    $self-&gt;{gameTickDisplayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))-&gt;getInstance();
    $self-&gt;{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))-&gt;getInstance();
    $self-&gt;{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))-&gt;getInstance();
    $self-&gt;{objectStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDObjectStrings'} // java::lang::Object::jload('org::allbinary::game::layout::GDObjectStrings'))-&gt;getInstance();
    $self-&gt;{gdNodeStatsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeStatsFactory'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeStatsFactory'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdGlobalsObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGlobalsGDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGlobalsGDObjectsFactory'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
}


sub createSpecialAnimationImageResources {
    my ($self) = @_;
    return $self-&gt;SUPER::createSpecialAnimationImageResources(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createSpecialAnimationImageResources');
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationImageResources'))-&gt;getInstanceOrCreate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . "GD0SpecialAnimationImageResources", $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return undef;
}


sub createSpecialAnimationTouchImageResources {
    my ($self) = @_;
    return $self-&gt;SUPER::createSpecialAnimationTouchImageResources(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createSpecialAnimationTouchImageResources');
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationTouchImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationTouchImageResources'))-&gt;getInstanceOrCreate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . "GD0SpecialAnimationTouchImageResources", $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return undef;
}


sub createSpecialAnimationGDResources {
    my ($self) = @_;
    return $self-&gt;SUPER::createSpecialAnimationGDResources(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createSpecialAnimationGDResources');
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGDResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGDResources'))-&gt;getInstanceOrCreate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return undef;
}


sub createGlobalSpecialAnimationImageResources {
    my ($self) = @_;
    return $self-&gt;SUPER::createGlobalSpecialAnimationImageResources(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createGlobalSpecialAnimationImageResources');
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGlobalSpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGlobalSpecialAnimationImageResources'))-&gt;getInstanceOrCreate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . "GDGlobalSpecialAnimationImageResources", $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return undef;
}


sub createGlobalsSpecialAnimationGDResources {
    my ($self) = @_;
    return $self-&gt;SUPER::createGlobalsSpecialAnimationGDResources(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createGlobalsSpecialAnimationGDResources');
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGlobalsGDResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGlobalsGDResources'))-&gt;getInstanceOrCreate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return undef;
}


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))-&gt;getInstance());
    _init_fields($self);
        # super(...) made $self above
        my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
        my $scaleLayout = 1;
        my $scaleTouchButtons = 1.0;
        $self-&gt;{logUtil}-&gt;putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new()-&gt;append($self-&gt;{commonStrings}-&gt;{START})-&gt;append(":GD0SpecialAnimationBuilder scale: ")-&gt;appendfloat($scale)), $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        {
        package org::allbinary::game::canvas::MouseBaseMotionGestureEventListener;
        use strict;
        use warnings;
        use feature 'try';
        no warnings 'experimental::try';
        use parent -norequire,'org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener';
        

        sub _init_fields {
            my ($self) = @_;
            $self-&gt;{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))-&gt;getInstance();
            $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        }

        sub new {
            my ($class) = @_;
            my $self = $class-&gt;SUPER::new();
            $self-&gt;{jcaptures} = $java::lang::Object::jcaptures;
            _init_fields($self);
            return $self;
        }
        

        sub onMotionGestureEvent {
            my ($self, $motionGestureEvent) = @_;
            return $self-&gt;SUPER::onMotionGestureEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::onMotionGestureEvent');
                try {
                    if (!($self-&gt;{initialized})) {
                        return;
                    }
                    do { my $jo = $self-&gt;{gameGlobalsFactory}; $jo-&gt;{point} = $motionGestureEvent-&gt;getCurrentPoint() };
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                    $self-&gt;{globals}-&gt;{motionEventListOfList}-&gt;[$self-&gt;{globals}-&gt;{inUseMotionEventListIndex}]-&gt;add($motionGestureEvent);
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                    my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
                    my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
                    $logUtil-&gt;put($commonStrings-&gt;{EXCEPTION}, $self, $commonStrings-&gt;{PROCESS}, $e);
                    } else { die $jexception; }
        }
        }
        

        sub onScrolledMotionGestureEvent {
            my ($self, $motionGestureEvent) = @_;
            return $self-&gt;SUPER::onScrolledMotionGestureEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::onScrolledMotionGestureEvent');
                $self-&gt;{globals}-&gt;{scrollingMotionEventListOfList}-&gt;[$self-&gt;{globals}-&gt;{inUseScrollingMotionEventListIndex}]-&gt;add($motionGestureEvent);
        }
        }

        do { my $jo = $self-&gt;{globals}; $jo-&gt;{eventListenerInterfaceLastPoint} = do { local $java::lang::Object::jcaptures = {}; local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::MouseBaseMotionGestureEventListener'-&gt;new() } };
        do { my $jo = $self-&gt;{globals}; $jo-&gt;{lastPointGDNode} = do {
            package org::allbinary::game::canvas::GD0SpecialAnimationBuilder::AnonymousN69867 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
            

            # throws Exception
            sub processMotion {
                my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                return 1;
            }
            sub _init_anonymous_fields {
                my ($self) = @_;
                $self-&gt;{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))-&gt;getInstance();
                $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationBuilder::AnonymousN69867'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationBuilder::AnonymousN69867'-&gt;new(-14489) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationBuilder::AnonymousN69867'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
        } };
        do { my $jo = $self-&gt;{globals}; $jo-&gt;{mouseButtonGDNode_19564} = do {
            package org::allbinary::game::canvas::GD0SpecialAnimationBuilder::AnonymousN70168 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
            

            # throws Exception
            sub processMotion {
                my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                return $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19564}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            

            # throws Exception
            sub processReleased {
                my ($self) = @_;
                return $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19564}]-&gt;processReleased();
            }
            sub _init_anonymous_fields {
                my ($self) = @_;
                $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationBuilder::AnonymousN70168'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationBuilder::AnonymousN70168'-&gt;new(-19564) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationBuilder::AnonymousN70168'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
        } };
        my $externalEventNodes = undef;
        my $externalLayoutNodes = undef;
        my $externalActionNodes = undef;
        my $externalConditionNodes = undef;
        my $externalOtherEventNodes = undef;
        my $externalObjectEventNodes = undef;
        my $actionNodes = undef;
        my $conditionNodes = undef;
        my $otherEventNodes = undef;
        my $objectEventNodes = undef;
        my $nodeArray = $self-&gt;{gameGlobals}-&gt;{nodeArray};
        my $size = scalar(@{$nodeArray});
        my $globalImageResources = $self-&gt;createGlobalSpecialAnimationImageResources();
        my $imageResources = $self-&gt;createSpecialAnimationImageResources();
        my $touchImageResources = $self-&gt;createSpecialAnimationTouchImageResources();
        my $globalResources = $self-&gt;createGlobalsSpecialAnimationGDResources();
        my $resources = $self-&gt;createSpecialAnimationGDResources();
        $externalEventNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationExternalEventGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationExternalEventGDNodes'))-&gt;getInstance();
        $externalLayoutNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationExternalLayoutGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationExternalLayoutGDNodes'))-&gt;getInstance();
        $externalActionNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationExternalActionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationExternalActionGDNodes'))-&gt;getInstance();
        $externalConditionNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationExternalConditionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationExternalConditionGDNodes'))-&gt;getInstance();
        $externalOtherEventNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationExternalOtherEventGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationExternalOtherEventGDNodes'))-&gt;getInstance();
        $externalObjectEventNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationExternalObjectEventGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationExternalObjectEventGDNodes'))-&gt;getInstance();
        $actionNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationActionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationActionGDNodes'))-&gt;getInstance();
        $conditionNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes'))-&gt;getInstance();
        $otherEventNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationOtherEventGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationOtherEventGDNodes'))-&gt;getInstance();
        $objectEventNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationObjectEventGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationObjectEventGDNodes'))-&gt;getInstance();
        try {
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0Game0CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0Game0CreateInstance'))-&gt;getInstance()-&gt;init($imageResources, $resources);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0Game1CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0Game1CreateInstance'))-&gt;getInstance()-&gt;init($imageResources, $resources);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0Game2CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0Game2CreateInstance'))-&gt;getInstance()-&gt;init($imageResources, $resources);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0Game3CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0Game3CreateInstance'))-&gt;getInstance()-&gt;init($imageResources, $resources);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0Game4CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0Game4CreateInstance'))-&gt;getInstance()-&gt;init($imageResources, $resources);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0Game5CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0Game5CreateInstance'))-&gt;getInstance()-&gt;init($imageResources, $resources);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0Game6CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0Game6CreateInstance'))-&gt;getInstance()-&gt;init($imageResources, $resources);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0Game7CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0Game7CreateInstance'))-&gt;getInstance()-&gt;init($imageResources, $resources);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0Game8CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0Game8CreateInstance'))-&gt;getInstance()-&gt;init($imageResources, $resources);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            } else { die $jexception; }}
        $self-&gt;build();
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
    return $self;
}


sub build {
    my ($self) = @_;
    return $self-&gt;SUPER::build(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::build');
        try {
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = 1.0;
            my $tempGameLayerUtil = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::TempGameLayerUtil'} // java::lang::Object::jload('org::allbinary::game::layer::special::TempGameLayerUtil'))-&gt;getInstance();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>}]-&gt;process();
            my $nodeList19171 = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
            my $nodeList20149 = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
            my $nodeList20263 = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
            my $nodeList20359 = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
            my $nodeList20608 = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
            my $nodeList20882 = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19911}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19973}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20035}]-&gt;process();
            if (!defined($self-&gt;{globals}-&gt;{anyKeyProcessorArray}-&gt;[0])) {
                do { my $ja = $self-&gt;{globals}-&gt;{anyKeyProcessorArray}; my $ji = 0; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::input::GameInputProcessor'))-&gt;getInstance() };
            }
            ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputProcessorUtil'} // java::lang::Object::jload('org::allbinary::game::input::GameInputProcessorUtil'))-&gt;init($self-&gt;{globals}-&gt;{inputProcessorArray});
            ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputProcessorUtil'} // java::lang::Object::jload('org::allbinary::game::input::GameInputProcessorUtil'))-&gt;init($self-&gt;{globals}-&gt;{unmappedInputProcessorArray});
            $self-&gt;{logUtil}-&gt;putF("DepartScene - completed newCanvas is now false", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
            $self-&gt;{gameGlobalsFactory}-&gt;{newCanvas} = 0;
            $self-&gt;{globals}-&gt;{eventListenerInterfaceLastPoint}-&gt;{initialized} = 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
            } else { die $jexception; }}
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::canvas::GameGlobalsFactory ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::input::GameInputProcessorUtil ();
# lazy: use org::allbinary::game::input::GameInputProcessor ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEvent ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEventHandler ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEventListener ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDInitialVariables ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDObjectStrings ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::SmallBasicColorCacheFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener ();
use org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::thread::NullRunnable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GDGlobalsGDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationTouchImageResources ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGDResources ();
# lazy: use org::allbinary::game::canvas::GDGlobalSpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GDGlobalsGDResources ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationExternalEventGDNodes ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationExternalLayoutGDNodes ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationExternalActionGDNodes ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationExternalConditionGDNodes ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationExternalOtherEventGDNodes ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationExternalObjectEventGDNodes ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationActionGDNodes ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationConditionGDNodes ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationOtherEventGDNodes ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationObjectEventGDNodes ();
# lazy: use org::allbinary::game::canvas::GD0Game0CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0Game1CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0Game2CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0Game3CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0Game4CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0Game5CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0Game6CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0Game7CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0Game8CreateInstance ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify

#LayoutBuilder name=Title
package org::allbinary::game::canvas::GD1SpecialAnimationBuilder;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{basicColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))-&gt;getInstance();
    $self-&gt;{smallBasicColorCacheFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::SmallBasicColorCacheFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::SmallBasicColorCacheFactory'))-&gt;getInstance();
    $self-&gt;{gameTickDisplayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))-&gt;getInstance();
    $self-&gt;{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))-&gt;getInstance();
    $self-&gt;{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))-&gt;getInstance();
    $self-&gt;{objectStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDObjectStrings'} // java::lang::Object::jload('org::allbinary::game::layout::GDObjectStrings'))-&gt;getInstance();
    $self-&gt;{gdNodeStatsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeStatsFactory'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeStatsFactory'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdGlobalsObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGlobalsGDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGlobalsGDObjectsFactory'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1GDObjectsFactory'))-&gt;getInstance();
}


sub createSpecialAnimationImageResources {
    my ($self) = @_;
    return $self-&gt;SUPER::createSpecialAnimationImageResources(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createSpecialAnimationImageResources');
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationImageResources'))-&gt;getInstanceOrCreate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . "GD1SpecialAnimationImageResources", $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return undef;
}


sub createSpecialAnimationTouchImageResources {
    my ($self) = @_;
    return $self-&gt;SUPER::createSpecialAnimationTouchImageResources(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createSpecialAnimationTouchImageResources');
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationTouchImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationTouchImageResources'))-&gt;getInstanceOrCreate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . "GD1SpecialAnimationTouchImageResources", $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return undef;
}


sub createSpecialAnimationGDResources {
    my ($self) = @_;
    return $self-&gt;SUPER::createSpecialAnimationGDResources(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createSpecialAnimationGDResources');
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGDResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGDResources'))-&gt;getInstanceOrCreate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return undef;
}


sub createGlobalSpecialAnimationImageResources {
    my ($self) = @_;
    return $self-&gt;SUPER::createGlobalSpecialAnimationImageResources(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createGlobalSpecialAnimationImageResources');
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGlobalSpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGlobalSpecialAnimationImageResources'))-&gt;getInstanceOrCreate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . "GDGlobalSpecialAnimationImageResources", $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return undef;
}


sub createGlobalsSpecialAnimationGDResources {
    my ($self) = @_;
    return $self-&gt;SUPER::createGlobalsSpecialAnimationGDResources(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createGlobalsSpecialAnimationGDResources');
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGlobalsGDResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGlobalsGDResources'))-&gt;getInstanceOrCreate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return undef;
}


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))-&gt;getInstance());
    _init_fields($self);
        # super(...) made $self above
        my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale};
        my $scaleLayout = 1;
        my $scaleTouchButtons = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
        $self-&gt;{logUtil}-&gt;putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new()-&gt;append($self-&gt;{commonStrings}-&gt;{START})-&gt;append(":GD1SpecialAnimationBuilder scale: ")-&gt;appendfloat($scale)), $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        {
        package org::allbinary::game::canvas::MouseBaseMotionGestureEventListener;
        use strict;
        use warnings;
        use feature 'try';
        no warnings 'experimental::try';
        use parent -norequire,'org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener';
        

        sub _init_fields {
            my ($self) = @_;
            $self-&gt;{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))-&gt;getInstance();
            $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
        }

        sub new {
            my ($class) = @_;
            my $self = $class-&gt;SUPER::new();
            $self-&gt;{jcaptures} = $java::lang::Object::jcaptures;
            _init_fields($self);
            return $self;
        }
        

        sub onMotionGestureEvent {
            my ($self, $motionGestureEvent) = @_;
            return $self-&gt;SUPER::onMotionGestureEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::onMotionGestureEvent');
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                try {
                    if (!($self-&gt;{initialized})) {
                        return;
                    }
                    do { my $jo = $self-&gt;{gameGlobalsFactory}; $jo-&gt;{point} = $motionGestureEvent-&gt;getCurrentPoint() };
                    $self-&gt;{globals}-&gt;{motionEventListOfList}-&gt;[$self-&gt;{globals}-&gt;{inUseMotionEventListIndex}]-&gt;add($motionGestureEvent);
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
                    my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
                    my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
                    $logUtil-&gt;put($commonStrings-&gt;{EXCEPTION}, $self, $commonStrings-&gt;{PROCESS}, $e);
                    } else { die $jexception; }
        }
        }
        

        sub onScrolledMotionGestureEvent {
            my ($self, $motionGestureEvent) = @_;
            return $self-&gt;SUPER::onScrolledMotionGestureEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::onScrolledMotionGestureEvent');
                $self-&gt;{globals}-&gt;{scrollingMotionEventListOfList}-&gt;[$self-&gt;{globals}-&gt;{inUseScrollingMotionEventListIndex}]-&gt;add($motionGestureEvent);
        }
        }

        do { my $jo = $self-&gt;{globals}; $jo-&gt;{eventListenerInterfaceLastPoint} = do { local $java::lang::Object::jcaptures = {}; local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::MouseBaseMotionGestureEventListener'-&gt;new() } };
        do { my $jo = $self-&gt;{globals}; $jo-&gt;{lastPointGDNode} = do {
            package org::allbinary::game::canvas::GD1SpecialAnimationBuilder::AnonymousN69902 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
            

            # throws Exception
            sub processMotion {
                my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                return 1;
            }
            sub _init_anonymous_fields {
                my ($self) = @_;
                $self-&gt;{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))-&gt;getInstance();
                $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GD1SpecialAnimationBuilder::AnonymousN69902'-&gt;can('new') ? 'org::allbinary::game::canvas::GD1SpecialAnimationBuilder::AnonymousN69902'-&gt;new(-21310) : bless({}, 'org::allbinary::game::canvas::GD1SpecialAnimationBuilder::AnonymousN69902'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
        } };
        do { my $jo = $self-&gt;{globals}; $jo-&gt;{mouseButtonGDNode_22392} = do {
            package org::allbinary::game::canvas::GD1SpecialAnimationBuilder::AnonymousN70203 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
            

            # throws Exception
            sub processMotion {
                my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
                return $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22392}]-&gt;processMotion($motionGestureEvent, $lastMotionGestureInput);
            }
            

            # throws Exception
            sub processReleased {
                my ($self) = @_;
                return $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22392}]-&gt;processReleased();
            }
            sub _init_anonymous_fields {
                my ($self) = @_;
                $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
                $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GD1SpecialAnimationBuilder::AnonymousN70203'-&gt;can('new') ? 'org::allbinary::game::canvas::GD1SpecialAnimationBuilder::AnonymousN70203'-&gt;new(-22392) : bless({}, 'org::allbinary::game::canvas::GD1SpecialAnimationBuilder::AnonymousN70203'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
        } };
        my $externalEventNodes = undef;
        my $externalLayoutNodes = undef;
        my $externalActionNodes = undef;
        my $externalConditionNodes = undef;
        my $externalOtherEventNodes = undef;
        my $externalObjectEventNodes = undef;
        my $actionNodes = undef;
        my $conditionNodes = undef;
        my $otherEventNodes = undef;
        my $objectEventNodes = undef;
        my $nodeArray = $self-&gt;{gameGlobals}-&gt;{nodeArray};
        my $size = scalar(@{$nodeArray});
        my $globalImageResources = $self-&gt;createGlobalSpecialAnimationImageResources();
        my $imageResources = $self-&gt;createSpecialAnimationImageResources();
        my $touchImageResources = $self-&gt;createSpecialAnimationTouchImageResources();
        my $globalResources = $self-&gt;createGlobalsSpecialAnimationGDResources();
        my $resources = $self-&gt;createSpecialAnimationGDResources();
        $externalEventNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationExternalEventGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationExternalEventGDNodes'))-&gt;getInstance();
        $externalLayoutNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationExternalLayoutGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationExternalLayoutGDNodes'))-&gt;getInstance();
        $externalActionNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationExternalActionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationExternalActionGDNodes'))-&gt;getInstance();
        $externalConditionNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationExternalConditionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationExternalConditionGDNodes'))-&gt;getInstance();
        $externalOtherEventNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationExternalOtherEventGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationExternalOtherEventGDNodes'))-&gt;getInstance();
        $externalObjectEventNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationExternalObjectEventGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationExternalObjectEventGDNodes'))-&gt;getInstance();
        $actionNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationActionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationActionGDNodes'))-&gt;getInstance();
        $conditionNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes'))-&gt;getInstance();
        $otherEventNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationOtherEventGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationOtherEventGDNodes'))-&gt;getInstance();
        $objectEventNodes = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationObjectEventGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationObjectEventGDNodes'))-&gt;getInstance();
        try {
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1Game0CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1Game0CreateInstance'))-&gt;getInstance()-&gt;init($imageResources, $resources);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1Game1CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1Game1CreateInstance'))-&gt;getInstance()-&gt;init($imageResources, $resources);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1Game2CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1Game2CreateInstance'))-&gt;getInstance()-&gt;init($imageResources, $resources);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1Game3CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1Game3CreateInstance'))-&gt;getInstance()-&gt;init($imageResources, $resources);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1Game4CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1Game4CreateInstance'))-&gt;getInstance()-&gt;init($imageResources, $resources);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        $self-&gt;build();
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
    return $self;
}


sub build {
    my ($self) = @_;
    return $self-&gt;SUPER::build(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::build');
        try {
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale};
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            my $scaleLayout = 1;
            my $scaleTouchButtons = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
            my $tempGameLayerUtil = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::TempGameLayerUtil'} // java::lang::Object::jload('org::allbinary::game::layer::special::TempGameLayerUtil'))-&gt;getInstance();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22250}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22429}]-&gt;process();
            if (!defined($self-&gt;{globals}-&gt;{anyKeyProcessorArray}-&gt;[0])) {
                do { my $ja = $self-&gt;{globals}-&gt;{anyKeyProcessorArray}; my $ji = 0; $ja-&gt;[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::input::GameInputProcessor'))-&gt;getInstance() };
            }
            ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputProcessorUtil'} // java::lang::Object::jload('org::allbinary::game::input::GameInputProcessorUtil'))-&gt;init($self-&gt;{globals}-&gt;{inputProcessorArray});
            ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputProcessorUtil'} // java::lang::Object::jload('org::allbinary::game::input::GameInputProcessorUtil'))-&gt;init($self-&gt;{globals}-&gt;{unmappedInputProcessorArray});
            $self-&gt;{logUtil}-&gt;putF("DepartScene - completed newCanvas is now false", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
            $self-&gt;{gameGlobalsFactory}-&gt;{newCanvas} = 0;
            $self-&gt;{globals}-&gt;{eventListenerInterfaceLastPoint}-&gt;{initialized} = 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
            } else { die $jexception; }}
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::canvas::GameGlobalsFactory ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::input::GameInputProcessorUtil ();
# lazy: use org::allbinary::game::input::GameInputProcessor ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEvent ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEventHandler ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEventListener ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDInitialVariables ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDObjectStrings ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::SmallBasicColorCacheFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener ();
use org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::thread::NullRunnable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GDGlobalsGDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD1GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationTouchImageResources ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGDResources ();
# lazy: use org::allbinary::game::canvas::GDGlobalSpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GDGlobalsGDResources ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationExternalEventGDNodes ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationExternalLayoutGDNodes ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationExternalActionGDNodes ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationExternalConditionGDNodes ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationExternalOtherEventGDNodes ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationExternalObjectEventGDNodes ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationActionGDNodes ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationConditionGDNodes ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationOtherEventGDNodes ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationObjectEventGDNodes ();
# lazy: use org::allbinary::game::canvas::GD1Game0CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD1Game1CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD1Game2CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD1Game3CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD1Game4CreateInstance ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
