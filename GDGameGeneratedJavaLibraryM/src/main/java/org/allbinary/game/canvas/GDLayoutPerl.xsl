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
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#layoutName=Phase1
# Generated Code Do Not Modify

#Layout name=Phase1
package org::allbinary::game::canvas::GD0SpecialAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::canvas::GDSpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{rectangleCollisionUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))-&gt;getInstance();
    $self-&gt;{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))-&gt;getInstance();
    $self-&gt;{gdNodeStatsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeStatsFactory'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeStatsFactory'))-&gt;getInstance();
    $self-&gt;{stringBuilder} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
    $self-&gt;{gdNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeUtil'))-&gt;getInstance()-&gt;getOrCreateInstance(0);
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{gdGlobalsSpecialAnimation} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGlobalsSpecialAnimation'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGlobalsSpecialAnimation'))-&gt;getInstance();
    $self-&gt;{globals} = undef unless exists $self-&gt;{globals};
    $self-&gt;{builder} = undef unless exists $self-&gt;{builder};
    $self-&gt;{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))-&gt;getInstance();
    $self-&gt;{clear} = 0;
}


# throws Exception
sub getInstance_j2 {
    my ($class, $abCanvas, $allBinaryGameLayerManager) = @_;
        my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
        $abToGBUtil-&gt;{abCanvas} = $abCanvas;
        $abToGBUtil-&gt;{allBinaryGameLayerManager} = $allBinaryGameLayerManager;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0SpecialAnimation::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0SpecialAnimation::instance = 'org::allbinary::game::canvas::GD0SpecialAnimation'-&gt;new();
        } else {
            my $myInstance = $org::allbinary::game::canvas::GD0SpecialAnimation::instance;
            $myInstance-&gt;reinitInstances();
        }
        return $org::allbinary::game::canvas::GD0SpecialAnimation::instance;
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GD0SpecialAnimation::instance;
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return $invocant-&gt;SUPER::getInstance(@arguments) if __PACKAGE__-&gt;can('SUPER::getInstance');
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'clear'} = (0); my $self = $class-&gt;SUPER::new();
    _init_fields($self);
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
        my $scaleLayout = 1;
        my $scaleTouchButtons = 1.0;
        $self-&gt;{gdNodeStatsFactory}-&gt;reset();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstanceOrCreate();
        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstanceOrCreate();
        $self-&gt;{builder} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationBuilder'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationBuilder'))-&gt;new();
        $self-&gt;{gdNodeStatsFactory}-&gt;log($self-&gt;{stringBuilder}, $self);
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
    return $self;
}


# throws Exception
sub processMotionEvents {
    my ($self) = @_;
    return $self-&gt;SUPER::processMotionEvents(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotionEvents');
        my $motionEventList = $self-&gt;{globals}-&gt;{motionEventListOfList}-&gt;[$self-&gt;{globals}-&gt;{processingMotionEventListIndex}];
        my $motionEventSize = $motionEventList-&gt;size();
        my $motionGestureEvent = undef;
        my $motionGestureInput = undef;
        my $pressedAlready = 0;
        for (my $index = 0; $index &lt; $motionEventSize; $index++) {
            $motionGestureEvent = $motionEventList-&gt;get($index);
            $motionGestureInput = $motionGestureEvent-&gt;getMotionGesture();
            if (java::lang::Object::jsame($motionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{PRESSED})
            ) {
                $self-&gt;{globals}-&gt;{lastMotionGestureInput} = $motionGestureInput;
                $pressedAlready = 1;
            } elsif (java::lang::Object::jsame($motionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{RELEASED})
            ) {
                if ($pressedAlready) {
                    $motionEventSize = $index;
                    last;
                }
                $self-&gt;{globals}-&gt;{lastMotionGestureInput} = $motionGestureInput;
            }
            $self-&gt;{globals}-&gt;{lastPointGDNode}-&gt;processMotion($motionGestureEvent, $self-&gt;{globals}-&gt;{lastMotionGestureInput});
            $self-&gt;{globals}-&gt;{mouseButtonGDNode_19564}-&gt;processMotion($motionGestureEvent, $self-&gt;{globals}-&gt;{lastMotionGestureInput});
            if (java::lang::Object::jsame($motionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{RELEASED})
            ) {
                $self-&gt;{globals}-&gt;{mouseButtonGDNode_19564}-&gt;processReleased();
            }
        }
        for (my $index = 0; $index &lt; $motionEventSize; $index++) {
            $motionEventList-&gt;removeAt(0);
        }
        my $scrollingMotionEventList = $self-&gt;{globals}-&gt;{scrollingMotionEventListOfList}-&gt;[$self-&gt;{globals}-&gt;{processingMotionEventListIndex}];
        $motionEventSize = $scrollingMotionEventList-&gt;size();
        $pressedAlready = 0;
        for (my $index = 0; $index &lt; $motionEventSize; $index++) {
            $motionGestureEvent = $scrollingMotionEventList-&gt;get($index);
            $motionGestureInput = $motionGestureEvent-&gt;getMotionGesture();
            if (java::lang::Object::jsame($motionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{PRESSED})
            ) {
                $self-&gt;{globals}-&gt;{lastMotionGestureInput} = $motionGestureInput;
                $pressedAlready = 1;
            } elsif (java::lang::Object::jsame($motionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{RELEASED})
            ) {
                if ($pressedAlready) {
                    $motionEventSize = $index;
                    last;
                }
                $self-&gt;{globals}-&gt;{lastScrollingMotionGestureInput} = $motionGestureInput;
            }
        }
        for (my $index = 0; $index &lt; $motionEventSize; $index++) {
            $scrollingMotionEventList-&gt;removeAt(0);
        }
}


sub process {
    my ($self) = @_;
    return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
        try {
            $self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;loop();
            if ($self-&gt;{globals}-&gt;{processingMotionEventListIndex} == 0) {
                $self-&gt;{globals}-&gt;{processingMotionEventListIndex} = 1;
                $self-&gt;{globals}-&gt;{inUseMotionEventListIndex} = 0;
            } else {
                $self-&gt;{globals}-&gt;{processingMotionEventListIndex} = 0;
                $self-&gt;{globals}-&gt;{inUseMotionEventListIndex} = 1;
            }
            if ($self-&gt;{globals}-&gt;{processingScrollingMotionEventListIndex} == 0) {
                $self-&gt;{globals}-&gt;{processingScrollingMotionEventListIndex} = 1;
                $self-&gt;{globals}-&gt;{inUseScrollingMotionEventListIndex} = 0;
            } else {
                $self-&gt;{globals}-&gt;{processingScrollingMotionEventListIndex} = 0;
                $self-&gt;{globals}-&gt;{inUseScrollingMotionEventListIndex} = 1;
            }
            $self-&gt;processMotionEvents();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            $self-&gt;{gdNodes}-&gt;process();
            $self-&gt;{gdGlobalsSpecialAnimation}-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18188}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18241}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18301}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_18375}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19236}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19296}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19356}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19416}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19476}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19559}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19883}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19906}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_19968}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20030}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20121}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20144}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20258}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20354}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20432}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20497}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20520}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20603}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20699}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20722}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20805}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20877}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_20991}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21014}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21072}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21095}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21172}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21241}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_21267}]-&gt;process();
            my $size = 0;
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{Invader1GDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{Invader1GDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{Invader1GDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{Invader2GDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{Invader2GDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{Invader2GDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{Invader3GDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{Invader3GDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{Invader3GDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{BulletGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                my $removeList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
                $size = $self-&gt;{globals}-&gt;{BulletGDGameLayerList}-&gt;size();
                for (my $index = 0; $index &lt; $size; $index++) {
                    if ($self-&gt;{globals}-&gt;{destroyOutsideBehavior}-&gt;process($self-&gt;{globals}-&gt;{BulletGDGameLayerList}, $index, $self-&gt;{globals}-&gt;{graphics})) {
                        $removeList-&gt;add($self-&gt;{globals}-&gt;{BulletGDGameLayerList}-&gt;get($index));
                    }
                }
                my $gdGameLayer = undef;
                for (my $index = 0; $index &lt; $removeList-&gt;size(); $index++) {
                    $gdGameLayer = $removeList-&gt;get($index);
                    $gdGameLayer-&gt;setDestroyed(1);
                }
                $size = $self-&gt;{globals}-&gt;{BulletGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{BulletGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{LeftGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{LeftGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{LeftGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{RightGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{RightGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    $gameLayer = ($self-&gt;{globals}-&gt;{RightGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{FireGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{FireGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{FireGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{ScoreTEXTGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{ScoreTEXTGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{ScoreTEXTGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{ScoreNUMGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{ScoreNUMGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{ScoreNUMGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{UFOGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                my $removeList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
                $size = $self-&gt;{globals}-&gt;{UFOGDGameLayerList}-&gt;size();
                for (my $index = 0; $index &lt; $size; $index++) {
                    if ($self-&gt;{globals}-&gt;{destroyOutsideBehavior}-&gt;process($self-&gt;{globals}-&gt;{UFOGDGameLayerList}, $index, $self-&gt;{globals}-&gt;{graphics})) {
                        $removeList-&gt;add($self-&gt;{globals}-&gt;{UFOGDGameLayerList}-&gt;get($index));
                    }
                }
                my $gdGameLayer = undef;
                for (my $index = 0; $index &lt; $removeList-&gt;size(); $index++) {
                    $gdGameLayer = $removeList-&gt;get($index);
                    $gdGameLayer-&gt;setDestroyed(1);
                }
                $size = $self-&gt;{globals}-&gt;{UFOGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{UFOGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{BombGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{BombGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{BombGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{CountGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{CountGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{CountGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{BombTextNUMGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{BombTextNUMGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{BombTextNUMGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{BaseGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{BaseGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{BaseGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            $self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{lastStartTime} = $self-&gt;{gameTickTimeDelayHelper}-&gt;{startTime};
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
            } else { die $jexception; }}
}


sub paint {
    my ($self, $graphics, $x, $y) = @_;
    return $self-&gt;SUPER::paint(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::paint');
        my $basicColorUtil = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorSetUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorSetUtil'))-&gt;getInstance();
        $basicColorUtil-&gt;setBasicColorP3($graphics, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))-&gt;getInstance()-&gt;{RED}, int(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))-&gt;getInstance()-&gt;{RED} // java::lang::Object::jnpe()));
        $self-&gt;textObjectText5($x, $y);
        $self-&gt;textObjectText6($x, $y);
        $self-&gt;textObjectText7($x, $y);
        $self-&gt;textObjectText8($x, $y);
}


sub textObjectText5 {
    my ($self, $x, $y) = @_;
    return $self-&gt;SUPER::textObjectText5(@_[1..$#_]) if (@_ != 3) &amp;&amp; __PACKAGE__-&gt;can('SUPER::textObjectText5');
        my $CountSize = $self-&gt;{globals}-&gt;{CountRectangleList}-&gt;size();
        if ($CountSize != 0) {
            my $CountGDGameLayer = $self-&gt;{globals}-&gt;{CountGDGameLayerList}-&gt;get(0);
            my $CountGDobject = $CountGDGameLayer-&gt;{gdObject};
            my $CountX = $x + $CountGDobject-&gt;{xP};
            my $CountY = $y + $CountGDobject-&gt;{yP};
            my $CountRectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY($CountX, $CountY), $CountGDobject-&gt;Width($self-&gt;{globals}-&gt;{graphics}), $CountGDobject-&gt;Height($self-&gt;{globals}-&gt;{graphics}));
            $self-&gt;{globals}-&gt;{CountRectangleList}-&gt;add($CountRectangle);
        }
}


sub textObjectText6 {
    my ($self, $x, $y) = @_;
    return $self-&gt;SUPER::textObjectText6(@_[1..$#_]) if (@_ != 3) &amp;&amp; __PACKAGE__-&gt;can('SUPER::textObjectText6');
        my $ScoreNUMSize = $self-&gt;{globals}-&gt;{ScoreNUMRectangleList}-&gt;size();
        if ($ScoreNUMSize != 0) {
            my $ScoreNUMGDGameLayer = $self-&gt;{globals}-&gt;{ScoreNUMGDGameLayerList}-&gt;get(0);
            my $ScoreNUMGDobject = $ScoreNUMGDGameLayer-&gt;{gdObject};
            my $ScoreNUMX = $x + $ScoreNUMGDobject-&gt;{xP};
            my $ScoreNUMY = $y + $ScoreNUMGDobject-&gt;{yP};
            my $ScoreNUMRectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY($ScoreNUMX, $ScoreNUMY), $ScoreNUMGDobject-&gt;Width($self-&gt;{globals}-&gt;{graphics}), $ScoreNUMGDobject-&gt;Height($self-&gt;{globals}-&gt;{graphics}));
            $self-&gt;{globals}-&gt;{ScoreNUMRectangleList}-&gt;add($ScoreNUMRectangle);
        }
}


sub textObjectText7 {
    my ($self, $x, $y) = @_;
    return $self-&gt;SUPER::textObjectText7(@_[1..$#_]) if (@_ != 3) &amp;&amp; __PACKAGE__-&gt;can('SUPER::textObjectText7');
        my $ScoreTEXTSize = $self-&gt;{globals}-&gt;{ScoreTEXTRectangleList}-&gt;size();
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        if ($ScoreTEXTSize != 0) {
            my $ScoreTEXTGDGameLayer = $self-&gt;{globals}-&gt;{ScoreTEXTGDGameLayerList}-&gt;get(0);
            my $ScoreTEXTGDobject = $ScoreTEXTGDGameLayer-&gt;{gdObject};
            my $ScoreTEXTX = $x + $ScoreTEXTGDobject-&gt;{xP};
            my $ScoreTEXTY = $y + $ScoreTEXTGDobject-&gt;{yP};
            my $ScoreTEXTRectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY($ScoreTEXTX, $ScoreTEXTY), $ScoreTEXTGDobject-&gt;Width($self-&gt;{globals}-&gt;{graphics}), $ScoreTEXTGDobject-&gt;Height($self-&gt;{globals}-&gt;{graphics}));
            $self-&gt;{globals}-&gt;{ScoreTEXTRectangleList}-&gt;add($ScoreTEXTRectangle);
        }
}


sub textObjectText8 {
    my ($self, $x, $y) = @_;
    return $self-&gt;SUPER::textObjectText8(@_[1..$#_]) if (@_ != 3) &amp;&amp; __PACKAGE__-&gt;can('SUPER::textObjectText8');
        my $BombTextNUMSize = $self-&gt;{globals}-&gt;{BombTextNUMRectangleList}-&gt;size();
        if ($BombTextNUMSize != 0) {
            my $BombTextNUMGDGameLayer = $self-&gt;{globals}-&gt;{BombTextNUMGDGameLayerList}-&gt;get(0);
            my $BombTextNUMGDobject = $BombTextNUMGDGameLayer-&gt;{gdObject};
            my $BombTextNUMX = $x + $BombTextNUMGDobject-&gt;{xP};
            my $BombTextNUMY = $y + $BombTextNUMGDobject-&gt;{yP};
            my $BombTextNUMRectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY($BombTextNUMX, $BombTextNUMY), $BombTextNUMGDobject-&gt;Width($self-&gt;{globals}-&gt;{graphics}), $BombTextNUMGDobject-&gt;Height($self-&gt;{globals}-&gt;{graphics}));
            $self-&gt;{globals}-&gt;{BombTextNUMRectangleList}-&gt;add($BombTextNUMRectangle);
        }
}


sub open {
    my ($self) = @_;
    return $self-&gt;SUPER::open(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::open');
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'))-&gt;getInstance()-&gt;addListenerInterface($self-&gt;{globals}-&gt;{eventListenerInterfaceLastPoint});
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler'))-&gt;getInstance()-&gt;addListenerInterface($self-&gt;{globals}-&gt;{eventListenerInterfaceLastPoint});
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler'))-&gt;getInstance()-&gt;addListenerInterface($self-&gt;{globals}-&gt;{eventListenerInterfaceLastPoint});
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::form::GDFormInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::form::GDFormInputProcessor'))-&gt;getInstance()-&gt;open();
}


sub close {
    my ($self) = @_;
    return $self-&gt;SUPER::close(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::close');
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::form::GDFormInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::form::GDFormInputProcessor'))-&gt;getInstance()-&gt;close();
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler'))-&gt;getInstance()-&gt;removeListener($self-&gt;{globals}-&gt;{eventListenerInterfaceLastPoint});
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'))-&gt;getInstance()-&gt;removeListener($self-&gt;{globals}-&gt;{eventListenerInterfaceLastPoint});
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler'))-&gt;getInstance()-&gt;removeListener($self-&gt;{globals}-&gt;{eventListenerInterfaceLastPoint});
        my $motionEventListOfList = $self-&gt;{globals}-&gt;{motionEventListOfList};
        my $size = scalar(@{$motionEventListOfList});
        for (my $index = 0; $index &lt; $size; $index++) {
            my $motionEventList = $motionEventListOfList-&gt;[$index];
            $motionEventList-&gt;clear();
        }
        $self-&gt;{globals}-&gt;{lastMotionGestureInput} = $self-&gt;{touchMotionGestureFactory}-&gt;{NO_MOTION};
}


# throws Exception
sub reinitInstances {
    my ($self) = @_;
    return $self-&gt;SUPER::reinitInstances(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reinitInstances');
        if (!($self-&gt;{clear})) {
            return;
        }
        $self-&gt;{globals}-&gt;reset();
        my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
        my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
        my $size = 0;
        my $gameLayer = undef;
        $size = $self-&gt;{globals}-&gt;{ShipGDInstanceGDGameLayerList}-&gt;size();
        for (my $index = 0; $index &lt; $size; $index++) {
            $gameLayer = $self-&gt;{globals}-&gt;{ShipGDInstanceGDGameLayerList}-&gt;get($index);
            $gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add($gameLayer);
            $gameLayer-&gt;{gdObject}-&gt;reset();
            $gameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
            $allBinaryGameLayerManager-&gt;insert($gameLayer);
        }
        $self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;addAllList($self-&gt;{globals}-&gt;{ShipGDInstanceGDGameLayerList});
        $size = $self-&gt;{globals}-&gt;{BackgroundGDInstanceGDGameLayerList}-&gt;size();
        for (my $index = 0; $index &lt; $size; $index++) {
            $gameLayer = $self-&gt;{globals}-&gt;{BackgroundGDInstanceGDGameLayerList}-&gt;get($index);
            $gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add($gameLayer);
            $gameLayer-&gt;{gdObject}-&gt;reset();
            $gameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
            $allBinaryGameLayerManager-&gt;insert($gameLayer);
        }
        $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;addAllList($self-&gt;{globals}-&gt;{BackgroundGDInstanceGDGameLayerList});
        $size = $self-&gt;{globals}-&gt;{LeftGDInstanceGDGameLayerList}-&gt;size();
        for (my $index = 0; $index &lt; $size; $index++) {
            $gameLayer = $self-&gt;{globals}-&gt;{LeftGDInstanceGDGameLayerList}-&gt;get($index);
            $gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add($gameLayer);
            $gameLayer-&gt;{gdObject}-&gt;reset();
            $gameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
            $allBinaryGameLayerManager-&gt;insert($gameLayer);
        }
        $self-&gt;{globals}-&gt;{LeftGDGameLayerList}-&gt;addAllList($self-&gt;{globals}-&gt;{LeftGDInstanceGDGameLayerList});
        $size = $self-&gt;{globals}-&gt;{RightGDInstanceGDGameLayerList}-&gt;size();
        for (my $index = 0; $index &lt; $size; $index++) {
            $gameLayer = $self-&gt;{globals}-&gt;{RightGDInstanceGDGameLayerList}-&gt;get($index);
            $gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add($gameLayer);
            $gameLayer-&gt;{gdObject}-&gt;reset();
            $gameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
            $allBinaryGameLayerManager-&gt;insert($gameLayer);
        }
        $self-&gt;{globals}-&gt;{RightGDGameLayerList}-&gt;addAllList($self-&gt;{globals}-&gt;{RightGDInstanceGDGameLayerList});
        $size = $self-&gt;{globals}-&gt;{FireGDInstanceGDGameLayerList}-&gt;size();
        for (my $index = 0; $index &lt; $size; $index++) {
            $gameLayer = $self-&gt;{globals}-&gt;{FireGDInstanceGDGameLayerList}-&gt;get($index);
            $gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add($gameLayer);
            $gameLayer-&gt;{gdObject}-&gt;reset();
            $gameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
            $allBinaryGameLayerManager-&gt;insert($gameLayer);
        }
        $self-&gt;{globals}-&gt;{FireGDGameLayerList}-&gt;addAllList($self-&gt;{globals}-&gt;{FireGDInstanceGDGameLayerList});
        $size = $self-&gt;{globals}-&gt;{ScoreTEXTGDInstanceGDGameLayerList}-&gt;size();
        for (my $index = 0; $index &lt; $size; $index++) {
            $gameLayer = $self-&gt;{globals}-&gt;{ScoreTEXTGDInstanceGDGameLayerList}-&gt;get($index);
            $gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add($gameLayer);
            $gameLayer-&gt;{gdObject}-&gt;reset();
            $gameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
            $allBinaryGameLayerManager-&gt;insert($gameLayer);
        }
        $self-&gt;{globals}-&gt;{ScoreTEXTGDGameLayerList}-&gt;addAllList($self-&gt;{globals}-&gt;{ScoreTEXTGDInstanceGDGameLayerList});
        $size = $self-&gt;{globals}-&gt;{ScoreNUMGDInstanceGDGameLayerList}-&gt;size();
        for (my $index = 0; $index &lt; $size; $index++) {
            $gameLayer = $self-&gt;{globals}-&gt;{ScoreNUMGDInstanceGDGameLayerList}-&gt;get($index);
            $gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add($gameLayer);
            $gameLayer-&gt;{gdObject}-&gt;reset();
            $gameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
            $allBinaryGameLayerManager-&gt;insert($gameLayer);
        }
        $self-&gt;{globals}-&gt;{ScoreNUMGDGameLayerList}-&gt;addAllList($self-&gt;{globals}-&gt;{ScoreNUMGDInstanceGDGameLayerList});
        $size = $self-&gt;{globals}-&gt;{CountGDInstanceGDGameLayerList}-&gt;size();
        for (my $index = 0; $index &lt; $size; $index++) {
            $gameLayer = $self-&gt;{globals}-&gt;{CountGDInstanceGDGameLayerList}-&gt;get($index);
            $gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add($gameLayer);
            $gameLayer-&gt;{gdObject}-&gt;reset();
            $gameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
            $allBinaryGameLayerManager-&gt;insert($gameLayer);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        }
        $self-&gt;{globals}-&gt;{CountGDGameLayerList}-&gt;addAllList($self-&gt;{globals}-&gt;{CountGDInstanceGDGameLayerList});
        $size = $self-&gt;{globals}-&gt;{BombTextNUMGDInstanceGDGameLayerList}-&gt;size();
        for (my $index = 0; $index &lt; $size; $index++) {
            $gameLayer = $self-&gt;{globals}-&gt;{BombTextNUMGDInstanceGDGameLayerList}-&gt;get($index);
            $gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add($gameLayer);
            $gameLayer-&gt;{gdObject}-&gt;reset();
            $gameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
            $allBinaryGameLayerManager-&gt;insert($gameLayer);
        }
        $self-&gt;{globals}-&gt;{BombTextNUMGDGameLayerList}-&gt;addAllList($self-&gt;{globals}-&gt;{BombTextNUMGDInstanceGDGameLayerList});
        $self-&gt;{builder}-&gt;build();
        $self-&gt;{logUtil}-&gt;putF("This layout should not be the highscore layout", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
        $self-&gt;{globals}-&gt;{highscoreSubmissionComplete} = 0;
        $self-&gt;{clear} = 0;
}


sub reset {
    my ($self) = @_;
    return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
        $self-&gt;{clear} = 1;
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::form::GDFormInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::form::GDFormInputProcessor'))-&gt;getInstance()-&gt;reset();
        $self-&gt;{globals}-&gt;{Invader1GDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{Invader1CacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{Invader2GDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{Invader2CacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{Invader3GDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{Invader3CacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{ShipGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{ShipCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{BackgroundCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{BulletGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{BulletCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{LeftGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{LeftCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{RightGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{RightCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{FireGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{FireCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{ScoreTEXTGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{ScoreTEXTRectangleList}-&gt;clear();
        $self-&gt;{globals}-&gt;{ScoreTEXTCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{ScoreNUMGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{ScoreNUMRectangleList}-&gt;clear();
        $self-&gt;{globals}-&gt;{ScoreNUMCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{UFOGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{UFOCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{BombGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{BombCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{CountGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{CountRectangleList}-&gt;clear();
        $self-&gt;{globals}-&gt;{CountCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{BombTextNUMGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{BombTextNUMRectangleList}-&gt;clear();
        $self-&gt;{globals}-&gt;{BombTextNUMCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{BaseGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{BaseCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{gdNodes}-&gt;clear();
}


sub getGlobals {
    my ($self) = @_;
    return $self-&gt;SUPER::getGlobals(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getGlobals');
        return $self-&gt;{globals};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::input::event::RawKeyEventHandler ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::form::GDFormInputProcessor ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDNodes ();
# lazy: use org::allbinary::game::layout::GDNodeUtil ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorSetUtil ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler ();
# lazy: use org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::math::RectangleCollisionUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::logic::io::file::FileSystem ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
use org::allbinary::game::canvas::GDSpecialAnimation ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GDGlobalsSpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationBuilder ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>#layoutName=Title
# Generated Code Do Not Modify

#Layout name=Title
package org::allbinary::game::canvas::GD1SpecialAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::canvas::GDSpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{rectangleCollisionUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))-&gt;getInstance();
    $self-&gt;{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))-&gt;getInstance();
    $self-&gt;{gdNodeStatsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeStatsFactory'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeStatsFactory'))-&gt;getInstance();
    $self-&gt;{stringBuilder} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new();
    $self-&gt;{gdNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeUtil'))-&gt;getInstance()-&gt;getOrCreateInstance(1);
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{gdGlobalsSpecialAnimation} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGlobalsSpecialAnimation'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGlobalsSpecialAnimation'))-&gt;getInstance();
    $self-&gt;{globals} = undef unless exists $self-&gt;{globals};
    $self-&gt;{builder} = undef unless exists $self-&gt;{builder};
    $self-&gt;{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))-&gt;getInstance();
    $self-&gt;{clear} = 0;
}


# throws Exception
sub getInstance_j2 {
    my ($class, $abCanvas, $allBinaryGameLayerManager) = @_;
        my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
        $abToGBUtil-&gt;{abCanvas} = $abCanvas;
        $abToGBUtil-&gt;{allBinaryGameLayerManager} = $allBinaryGameLayerManager;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1SpecialAnimation::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1SpecialAnimation::instance = 'org::allbinary::game::canvas::GD1SpecialAnimation'-&gt;new();
        } else {
            my $myInstance = $org::allbinary::game::canvas::GD1SpecialAnimation::instance;
            $myInstance-&gt;reinitInstances();
        }
        return $org::allbinary::game::canvas::GD1SpecialAnimation::instance;
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GD1SpecialAnimation::instance;
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return $invocant-&gt;SUPER::getInstance(@arguments) if __PACKAGE__-&gt;can('SUPER::getInstance');
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'clear'} = (0); my $self = $class-&gt;SUPER::new();
    _init_fields($self);
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale};
        my $scaleLayout = 1;
        my $scaleTouchButtons = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
        $self-&gt;{gdNodeStatsFactory}-&gt;reset();
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstanceOrCreate();
        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1GDObjectsFactory'))-&gt;getInstanceOrCreate();
        $self-&gt;{builder} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationBuilder'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationBuilder'))-&gt;new();
        $self-&gt;{gdNodeStatsFactory}-&gt;log($self-&gt;{stringBuilder}, $self);
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
    return $self;
}


# throws Exception
sub processMotionEvents {
    my ($self) = @_;
    return $self-&gt;SUPER::processMotionEvents(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::processMotionEvents');
        my $motionEventList = $self-&gt;{globals}-&gt;{motionEventListOfList}-&gt;[$self-&gt;{globals}-&gt;{processingMotionEventListIndex}];
        my $motionEventSize = $motionEventList-&gt;size();
        my $motionGestureEvent = undef;
        my $motionGestureInput = undef;
        my $pressedAlready = 0;
        for (my $index = 0; $index &lt; $motionEventSize; $index++) {
            $motionGestureEvent = $motionEventList-&gt;get($index);
            $motionGestureInput = $motionGestureEvent-&gt;getMotionGesture();
            if (java::lang::Object::jsame($motionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{PRESSED})
            ) {
                $self-&gt;{globals}-&gt;{lastMotionGestureInput} = $motionGestureInput;
                $pressedAlready = 1;
            } elsif (java::lang::Object::jsame($motionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{RELEASED})
            ) {
                if ($pressedAlready) {
                    $motionEventSize = $index;
                    last;
                }
                $self-&gt;{globals}-&gt;{lastMotionGestureInput} = $motionGestureInput;
            }
            $self-&gt;{globals}-&gt;{lastPointGDNode}-&gt;processMotion($motionGestureEvent, $self-&gt;{globals}-&gt;{lastMotionGestureInput});
            $self-&gt;{globals}-&gt;{mouseButtonGDNode_22392}-&gt;processMotion($motionGestureEvent, $self-&gt;{globals}-&gt;{lastMotionGestureInput});
            if (java::lang::Object::jsame($motionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{RELEASED})
            ) {
                $self-&gt;{globals}-&gt;{mouseButtonGDNode_22392}-&gt;processReleased();
            }
        }
        for (my $index = 0; $index &lt; $motionEventSize; $index++) {
            $motionEventList-&gt;removeAt(0);
        }
        my $scrollingMotionEventList = $self-&gt;{globals}-&gt;{scrollingMotionEventListOfList}-&gt;[$self-&gt;{globals}-&gt;{processingMotionEventListIndex}];
        $motionEventSize = $scrollingMotionEventList-&gt;size();
        $pressedAlready = 0;
        for (my $index = 0; $index &lt; $motionEventSize; $index++) {
            $motionGestureEvent = $scrollingMotionEventList-&gt;get($index);
            $motionGestureInput = $motionGestureEvent-&gt;getMotionGesture();
            if (java::lang::Object::jsame($motionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{PRESSED})
            ) {
                $self-&gt;{globals}-&gt;{lastMotionGestureInput} = $motionGestureInput;
                $pressedAlready = 1;
            } elsif (java::lang::Object::jsame($motionGestureInput, $self-&gt;{touchMotionGestureFactory}-&gt;{RELEASED})
            ) {
                if ($pressedAlready) {
                    $motionEventSize = $index;
                    last;
                }
                $self-&gt;{globals}-&gt;{lastScrollingMotionGestureInput} = $motionGestureInput;
            }
        }
        for (my $index = 0; $index &lt; $motionEventSize; $index++) {
            $scrollingMotionEventList-&gt;removeAt(0);
        }
}


sub process {
    my ($self) = @_;
    return $self-&gt;SUPER::process(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::process');
        try {
            $self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;loop();
            if ($self-&gt;{globals}-&gt;{processingMotionEventListIndex} == 0) {
                $self-&gt;{globals}-&gt;{processingMotionEventListIndex} = 1;
                $self-&gt;{globals}-&gt;{inUseMotionEventListIndex} = 0;
            } else {
                $self-&gt;{globals}-&gt;{processingMotionEventListIndex} = 0;
                $self-&gt;{globals}-&gt;{inUseMotionEventListIndex} = 1;
            }
            if ($self-&gt;{globals}-&gt;{processingScrollingMotionEventListIndex} == 0) {
                $self-&gt;{globals}-&gt;{processingScrollingMotionEventListIndex} = 1;
                $self-&gt;{globals}-&gt;{inUseScrollingMotionEventListIndex} = 0;
            } else {
                $self-&gt;{globals}-&gt;{processingScrollingMotionEventListIndex} = 0;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                $self-&gt;{globals}-&gt;{inUseScrollingMotionEventListIndex} = 1;
            }
            $self-&gt;processMotionEvents();
            $self-&gt;{gdNodes}-&gt;process();
            $self-&gt;{gdGlobalsSpecialAnimation}-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22250}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22387}]-&gt;process();
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_22424}]-&gt;process();
            my $size = 0;
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{TitleGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{TitleGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{TitleGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{Instruction1GDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{Instruction1GDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{Instruction1GDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{Instruction2GDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{Instruction2GDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{Instruction2GDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            if (!java::lang::Object::jsame($self-&gt;{globals}-&gt;{Instruction1bGDGameLayerList}-&gt;{objectArray}, $self-&gt;{nullUtil}-&gt;{NULL_OBJECT_ARRAY})
            ) {
                $size = $self-&gt;{globals}-&gt;{Instruction1bGDGameLayerList}-&gt;size();
                my $gameLayer = undef;
                for (my $index = 0; $index &lt; $size; $index++) {
                    $gameLayer = ($self-&gt;{globals}-&gt;{Instruction1bGDGameLayerList}-&gt;get($index));
                    $gameLayer-&gt;process($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                    $gameLayer-&gt;animate($self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{timeDelta});
                }
            }
            $self-&gt;{gdUtil}-&gt;{globalsGameTickTimeDelayHelper}-&gt;{lastStartTime} = $self-&gt;{gameTickTimeDelayHelper}-&gt;{startTime};
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, $e);
            } else { die $jexception; }}
}


sub paint {
    my ($self, $graphics, $x, $y) = @_;
    return $self-&gt;SUPER::paint(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::paint');
        my $basicColorUtil = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorSetUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorSetUtil'))-&gt;getInstance();
        $basicColorUtil-&gt;setBasicColorP3($graphics, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))-&gt;getInstance()-&gt;{RED}, int(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))-&gt;getInstance()-&gt;{RED} // java::lang::Object::jnpe()));
        $self-&gt;textObjectText1($x, $y);
        $self-&gt;textObjectText2($x, $y);
        $self-&gt;textObjectText4($x, $y);
        $self-&gt;textObjectText5($x, $y);
}


sub textObjectText1 {
    my ($self, $x, $y) = @_;
    return $self-&gt;SUPER::textObjectText1(@_[1..$#_]) if (@_ != 3) &amp;&amp; __PACKAGE__-&gt;can('SUPER::textObjectText1');
        my $TitleSize = $self-&gt;{globals}-&gt;{TitleRectangleList}-&gt;size();
        if ($TitleSize != 0) {
            my $TitleGDGameLayer = $self-&gt;{globals}-&gt;{TitleGDGameLayerList}-&gt;get(0);
            my $TitleGDobject = $TitleGDGameLayer-&gt;{gdObject};
            my $TitleX = $x + $TitleGDobject-&gt;{xP};
            my $TitleY = $y + $TitleGDobject-&gt;{yP};
            my $TitleRectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY($TitleX, $TitleY), $TitleGDobject-&gt;Width($self-&gt;{globals}-&gt;{graphics}), $TitleGDobject-&gt;Height($self-&gt;{globals}-&gt;{graphics}));
            $self-&gt;{globals}-&gt;{TitleRectangleList}-&gt;add($TitleRectangle);
        }
}


sub textObjectText2 {
    my ($self, $x, $y) = @_;
    return $self-&gt;SUPER::textObjectText2(@_[1..$#_]) if (@_ != 3) &amp;&amp; __PACKAGE__-&gt;can('SUPER::textObjectText2');
        my $Instruction2Size = $self-&gt;{globals}-&gt;{Instruction2RectangleList}-&gt;size();
        if ($Instruction2Size != 0) {
            my $Instruction2GDGameLayer = $self-&gt;{globals}-&gt;{Instruction2GDGameLayerList}-&gt;get(0);
            my $Instruction2GDobject = $Instruction2GDGameLayer-&gt;{gdObject};
            my $Instruction2X = $x + $Instruction2GDobject-&gt;{xP};
            my $Instruction2Y = $y + $Instruction2GDobject-&gt;{yP};
            my $Instruction2Rectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY($Instruction2X, $Instruction2Y), $Instruction2GDobject-&gt;Width($self-&gt;{globals}-&gt;{graphics}), $Instruction2GDobject-&gt;Height($self-&gt;{globals}-&gt;{graphics}));
            $self-&gt;{globals}-&gt;{Instruction2RectangleList}-&gt;add($Instruction2Rectangle);
        }
}


sub textObjectText4 {
    my ($self, $x, $y) = @_;
    return $self-&gt;SUPER::textObjectText4(@_[1..$#_]) if (@_ != 3) &amp;&amp; __PACKAGE__-&gt;can('SUPER::textObjectText4');
        my $Instruction1Size = $self-&gt;{globals}-&gt;{Instruction1RectangleList}-&gt;size();
        if ($Instruction1Size != 0) {
            my $Instruction1GDGameLayer = $self-&gt;{globals}-&gt;{Instruction1GDGameLayerList}-&gt;get(0);
            my $Instruction1GDobject = $Instruction1GDGameLayer-&gt;{gdObject};
            my $Instruction1X = $x + $Instruction1GDobject-&gt;{xP};
            my $Instruction1Y = $y + $Instruction1GDobject-&gt;{yP};
            my $Instruction1Rectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY($Instruction1X, $Instruction1Y), $Instruction1GDobject-&gt;Width($self-&gt;{globals}-&gt;{graphics}), $Instruction1GDobject-&gt;Height($self-&gt;{globals}-&gt;{graphics}));
            $self-&gt;{globals}-&gt;{Instruction1RectangleList}-&gt;add($Instruction1Rectangle);
        }
}


sub textObjectText5 {
    my ($self, $x, $y) = @_;
    return $self-&gt;SUPER::textObjectText5(@_[1..$#_]) if (@_ != 3) &amp;&amp; __PACKAGE__-&gt;can('SUPER::textObjectText5');
        my $Instruction1bSize = $self-&gt;{globals}-&gt;{Instruction1bRectangleList}-&gt;size();
        if ($Instruction1bSize != 0) {
            my $Instruction1bGDGameLayer = $self-&gt;{globals}-&gt;{Instruction1bGDGameLayerList}-&gt;get(0);
            my $Instruction1bGDobject = $Instruction1bGDGameLayer-&gt;{gdObject};
            my $Instruction1bX = $x + $Instruction1bGDobject-&gt;{xP};
            my $Instruction1bY = $y + $Instruction1bGDobject-&gt;{yP};
            my $Instruction1bRectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY($Instruction1bX, $Instruction1bY), $Instruction1bGDobject-&gt;Width($self-&gt;{globals}-&gt;{graphics}), $Instruction1bGDobject-&gt;Height($self-&gt;{globals}-&gt;{graphics}));
            $self-&gt;{globals}-&gt;{Instruction1bRectangleList}-&gt;add($Instruction1bRectangle);
        }
}


sub open {
    my ($self) = @_;
    return $self-&gt;SUPER::open(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::open');
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'))-&gt;getInstance()-&gt;addListenerInterface($self-&gt;{globals}-&gt;{eventListenerInterfaceLastPoint});
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler'))-&gt;getInstance()-&gt;addListenerInterface($self-&gt;{globals}-&gt;{eventListenerInterfaceLastPoint});
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler'))-&gt;getInstance()-&gt;addListenerInterface($self-&gt;{globals}-&gt;{eventListenerInterfaceLastPoint});
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::form::GDFormInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::form::GDFormInputProcessor'))-&gt;getInstance()-&gt;open();
}


sub close {
    my ($self) = @_;
    return $self-&gt;SUPER::close(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::close');
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::form::GDFormInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::form::GDFormInputProcessor'))-&gt;getInstance()-&gt;close();
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler'))-&gt;getInstance()-&gt;removeListener($self-&gt;{globals}-&gt;{eventListenerInterfaceLastPoint});
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'))-&gt;getInstance()-&gt;removeListener($self-&gt;{globals}-&gt;{eventListenerInterfaceLastPoint});
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler'))-&gt;getInstance()-&gt;removeListener($self-&gt;{globals}-&gt;{eventListenerInterfaceLastPoint});
        my $motionEventListOfList = $self-&gt;{globals}-&gt;{motionEventListOfList};
        my $size = scalar(@{$motionEventListOfList});
        for (my $index = 0; $index &lt; $size; $index++) {
            my $motionEventList = $motionEventListOfList-&gt;[$index];
            $motionEventList-&gt;clear();
        }
        $self-&gt;{globals}-&gt;{lastMotionGestureInput} = $self-&gt;{touchMotionGestureFactory}-&gt;{NO_MOTION};
}


# throws Exception
sub reinitInstances {
    my ($self) = @_;
    return $self-&gt;SUPER::reinitInstances(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reinitInstances');
        if (!($self-&gt;{clear})) {
            return;
        }
        $self-&gt;{globals}-&gt;reset();
        my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))-&gt;getInstance();
        my $allBinaryGameLayerManager = $abToGBUtil-&gt;{allBinaryGameLayerManager};
        my $size = 0;
        my $gameLayer = undef;
        $size = $self-&gt;{globals}-&gt;{BackgroundGDInstanceGDGameLayerList}-&gt;size();
        for (my $index = 0; $index &lt; $size; $index++) {
            $gameLayer = $self-&gt;{globals}-&gt;{BackgroundGDInstanceGDGameLayerList}-&gt;get($index);
            $gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add($gameLayer);
            $gameLayer-&gt;{gdObject}-&gt;reset();
            $gameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
            $allBinaryGameLayerManager-&gt;insert($gameLayer);
        }
        $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;addAllList($self-&gt;{globals}-&gt;{BackgroundGDInstanceGDGameLayerList});
        $size = $self-&gt;{globals}-&gt;{TitleGDInstanceGDGameLayerList}-&gt;size();
        for (my $index = 0; $index &lt; $size; $index++) {
            $gameLayer = $self-&gt;{globals}-&gt;{TitleGDInstanceGDGameLayerList}-&gt;get($index);
            $gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add($gameLayer);
            $gameLayer-&gt;{gdObject}-&gt;reset();
            $gameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
            $allBinaryGameLayerManager-&gt;insert($gameLayer);
        }
        $self-&gt;{globals}-&gt;{TitleGDGameLayerList}-&gt;addAllList($self-&gt;{globals}-&gt;{TitleGDInstanceGDGameLayerList});
        $size = $self-&gt;{globals}-&gt;{Instruction1GDInstanceGDGameLayerList}-&gt;size();
        for (my $index = 0; $index &lt; $size; $index++) {
            $gameLayer = $self-&gt;{globals}-&gt;{Instruction1GDInstanceGDGameLayerList}-&gt;get($index);
            $gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add($gameLayer);
            $gameLayer-&gt;{gdObject}-&gt;reset();
            $gameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
            $allBinaryGameLayerManager-&gt;insert($gameLayer);
        }
        $self-&gt;{globals}-&gt;{Instruction1GDGameLayerList}-&gt;addAllList($self-&gt;{globals}-&gt;{Instruction1GDInstanceGDGameLayerList});
        $size = $self-&gt;{globals}-&gt;{Instruction2GDInstanceGDGameLayerList}-&gt;size();
        for (my $index = 0; $index &lt; $size; $index++) {
            $gameLayer = $self-&gt;{globals}-&gt;{Instruction2GDInstanceGDGameLayerList}-&gt;get($index);
            $gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add($gameLayer);
            $gameLayer-&gt;{gdObject}-&gt;reset();
            $gameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
            $allBinaryGameLayerManager-&gt;insert($gameLayer);
        }
        $self-&gt;{globals}-&gt;{Instruction2GDGameLayerList}-&gt;addAllList($self-&gt;{globals}-&gt;{Instruction2GDInstanceGDGameLayerList});
        $size = $self-&gt;{globals}-&gt;{Instruction1bGDInstanceGDGameLayerList}-&gt;size();
        for (my $index = 0; $index &lt; $size; $index++) {
            $gameLayer = $self-&gt;{globals}-&gt;{Instruction1bGDInstanceGDGameLayerList}-&gt;get($index);
            $gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add($gameLayer);
            $gameLayer-&gt;{gdObject}-&gt;reset();
            $gameLayer-&gt;setAllBinaryGameLayerManager($allBinaryGameLayerManager);
            $allBinaryGameLayerManager-&gt;insert($gameLayer);
        }
        $self-&gt;{globals}-&gt;{Instruction1bGDGameLayerList}-&gt;addAllList($self-&gt;{globals}-&gt;{Instruction1bGDInstanceGDGameLayerList});
        $self-&gt;{builder}-&gt;build();
        $self-&gt;{logUtil}-&gt;putF("This layout should not be the highscore layout", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
        $self-&gt;{globals}-&gt;{highscoreSubmissionComplete} = 0;
        $self-&gt;{clear} = 0;
}


sub reset {
    my ($self) = @_;
    return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
        $self-&gt;{clear} = 1;
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::form::GDFormInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::form::GDFormInputProcessor'))-&gt;getInstance()-&gt;reset();
        $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{BackgroundCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{TitleGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{TitleRectangleList}-&gt;clear();
        $self-&gt;{globals}-&gt;{TitleCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{Instruction1GDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{Instruction1RectangleList}-&gt;clear();
        $self-&gt;{globals}-&gt;{Instruction1CacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{Instruction2GDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{Instruction2RectangleList}-&gt;clear();
        $self-&gt;{globals}-&gt;{Instruction2CacheGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{Instruction1bGDGameLayerList}-&gt;clear();
        $self-&gt;{globals}-&gt;{Instruction1bRectangleList}-&gt;clear();
        $self-&gt;{globals}-&gt;{Instruction1bCacheGDGameLayerList}-&gt;clear();
        $self-&gt;{gdNodes}-&gt;clear();
}


sub getGlobals {
    my ($self) = @_;
    return $self-&gt;SUPER::getGlobals(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getGlobals');
        return $self-&gt;{globals};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::input::event::RawKeyEventHandler ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::form::GDFormInputProcessor ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDNodes ();
# lazy: use org::allbinary::game::layout::GDNodeUtil ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorSetUtil ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler ();
# lazy: use org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::math::RectangleCollisionUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::logic::io::file::FileSystem ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text># lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
use org::allbinary::game::canvas::GDSpecialAnimation ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GDGlobalsSpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD1GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationBuilder ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
