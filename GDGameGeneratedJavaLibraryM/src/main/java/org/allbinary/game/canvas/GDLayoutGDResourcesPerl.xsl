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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify

#LayoutGDResources name=Phase1
package org::allbinary::game::canvas::GD0SpecialAnimationGDResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{basicColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))-&gt;getInstance();
    $self-&gt;{smallBasicColorCacheFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::SmallBasicColorCacheFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::SmallBasicColorCacheFactory'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{specialAnimationResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationResources'))-&gt;getInstance();
    $self-&gt;{animationInterfaceFactoryInterfaceFactory} = ($java::lang::Object::jloaded{'org::allbinary::animation::image::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::image::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'))-&gt;new();
    $self-&gt;{EnemyGDGameLayerFactoryList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Invader1AnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{Invader1AnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{Invader1ProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{Invader1ProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{Invader1LayerInfo} = undef unless exists $self-&gt;{Invader1LayerInfo};
    $self-&gt;{Invader1RectangleArrayOfArrays} = undef unless exists $self-&gt;{Invader1RectangleArrayOfArrays};
    $self-&gt;{Invader2AnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{Invader2AnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{Invader2ProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{Invader2ProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{Invader2LayerInfo} = undef unless exists $self-&gt;{Invader2LayerInfo};
    $self-&gt;{Invader2RectangleArrayOfArrays} = undef unless exists $self-&gt;{Invader2RectangleArrayOfArrays};
    $self-&gt;{Invader3AnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{Invader3AnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{Invader3ProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{Invader3ProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{Invader3LayerInfo} = undef unless exists $self-&gt;{Invader3LayerInfo};
    $self-&gt;{Invader3RectangleArrayOfArrays} = undef unless exists $self-&gt;{Invader3RectangleArrayOfArrays};
    $self-&gt;{ShipAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{ShipAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{ShipProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{ShipProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{ShipLayerInfo} = undef unless exists $self-&gt;{ShipLayerInfo};
    $self-&gt;{ShipRectangleArrayOfArrays} = undef unless exists $self-&gt;{ShipRectangleArrayOfArrays};
    $self-&gt;{BackgroundAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{BackgroundAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{BackgroundProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{BackgroundProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{BackgroundLayerInfo} = undef unless exists $self-&gt;{BackgroundLayerInfo};
    $self-&gt;{BackgroundRectangleArrayOfArrays} = undef unless exists $self-&gt;{BackgroundRectangleArrayOfArrays};
    $self-&gt;{BulletAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{BulletAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{BulletProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{BulletProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{BulletLayerInfo} = undef unless exists $self-&gt;{BulletLayerInfo};
    $self-&gt;{BulletRectangleArrayOfArrays} = undef unless exists $self-&gt;{BulletRectangleArrayOfArrays};
    $self-&gt;{LeftAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{LeftAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{LeftProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{LeftProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{LeftLayerInfo} = undef unless exists $self-&gt;{LeftLayerInfo};
    $self-&gt;{LeftRectangleArrayOfArrays} = undef unless exists $self-&gt;{LeftRectangleArrayOfArrays};
    $self-&gt;{RightAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{RightAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{RightProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{RightProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{RightLayerInfo} = undef unless exists $self-&gt;{RightLayerInfo};
    $self-&gt;{RightRectangleArrayOfArrays} = undef unless exists $self-&gt;{RightRectangleArrayOfArrays};
    $self-&gt;{FireAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{FireAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{FireProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{FireProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{FireLayerInfo} = undef unless exists $self-&gt;{FireLayerInfo};
    $self-&gt;{FireRectangleArrayOfArrays} = undef unless exists $self-&gt;{FireRectangleArrayOfArrays};
    $self-&gt;{ScoreTEXTAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{ScoreTEXTAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{ScoreTEXTLayerInfo} = undef unless exists $self-&gt;{ScoreTEXTLayerInfo};
    $self-&gt;{ScoreTEXTRectangleArrayOfArrays} = undef unless exists $self-&gt;{ScoreTEXTRectangleArrayOfArrays};
    $self-&gt;{ScoreNUMAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{ScoreNUMAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{ScoreNUMLayerInfo} = undef unless exists $self-&gt;{ScoreNUMLayerInfo};
    $self-&gt;{ScoreNUMRectangleArrayOfArrays} = undef unless exists $self-&gt;{ScoreNUMRectangleArrayOfArrays};
    $self-&gt;{UFOAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{UFOAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{UFOProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{UFOProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{UFOLayerInfo} = undef unless exists $self-&gt;{UFOLayerInfo};
    $self-&gt;{UFORectangleArrayOfArrays} = undef unless exists $self-&gt;{UFORectangleArrayOfArrays};
    $self-&gt;{BombAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{BombAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{BombProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{BombProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{BombLayerInfo} = undef unless exists $self-&gt;{BombLayerInfo};
    $self-&gt;{BombRectangleArrayOfArrays} = undef unless exists $self-&gt;{BombRectangleArrayOfArrays};
    $self-&gt;{CountAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{CountAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{CountProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{CountProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{CountLayerInfo} = undef unless exists $self-&gt;{CountLayerInfo};
    $self-&gt;{CountRectangleArrayOfArrays} = undef unless exists $self-&gt;{CountRectangleArrayOfArrays};
    $self-&gt;{BombTextNUMAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{BombTextNUMAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{BombTextNUMLayerInfo} = undef unless exists $self-&gt;{BombTextNUMLayerInfo};
    $self-&gt;{BombTextNUMRectangleArrayOfArrays} = undef unless exists $self-&gt;{BombTextNUMRectangleArrayOfArrays};
    $self-&gt;{BaseAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{BaseAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{BaseProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{BaseProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{BaseLayerInfo} = undef unless exists $self-&gt;{BaseLayerInfo};
    $self-&gt;{BaseRectangleArrayOfArrays} = undef unless exists $self-&gt;{BaseRectangleArrayOfArrays};
    $self-&gt;{Invader1GDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{Invader2GDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{Invader3GDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    $self-&gt;{ShipGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{BackgroundGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{BulletGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{LeftGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{RightGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{FireGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{ScoreTEXTGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{ScoreNUMGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{UFOGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{BombGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{CountGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{BombTextNUMGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{BaseGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
}


# throws Exception
sub getInstanceOrCreate {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0SpecialAnimationGDResources::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0SpecialAnimationGDResources::instance = 'org::allbinary::game::canvas::GD0SpecialAnimationGDResources'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0SpecialAnimationGDResources::instance;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GD0SpecialAnimationGDResources::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))-&gt;getInstance());
    _init_fields($self);
        # super(...) made $self above
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getScaleThreed(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale});
        $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;init(0);
        my $colorAsInt = 0;
        my $basicColor = undef;
        my $size = 0;
        my $animationInterfaceFactoryInterfaceComposite1 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{INVADER1_ANIMATION_NAME});
        $self-&gt;{Invader1AnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite1-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite1 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{INVADER1_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{Invader1ProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite1-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{Invader1LayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{INVADER1_RECTANGLE_NAME});
        $self-&gt;{Invader1RectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{INVADER1_ANIMATION_NAME});
        my $Invader1BehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $self-&gt;{Invader1GDGameLayerFactory} = 'org::allbinary::game::layer::GDCustomGameLayerFactory'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{Invader1GDGameLayerList}, $self-&gt;{globals}-&gt;{Invader1GDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{EnemyGroupInterface}, $self-&gt;{globals}-&gt;{Invader1GroupInterface}], $Invader1BehaviorList, $self-&gt;{Invader1AnimationInterfaceFactoryInterfaceArray}, $self-&gt;{Invader1ProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{Invader1LayerInfo}, $self-&gt;{Invader1RectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRotationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDRotationBehaviorFactory'))-&gt;getInstance());
        my $animationInterfaceFactoryInterfaceComposite2 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{INVADER2_ANIMATION_NAME});
        $self-&gt;{Invader2AnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite2-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite2 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{INVADER2_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{Invader2ProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite2-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{Invader2LayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{INVADER2_RECTANGLE_NAME});
        $self-&gt;{Invader2RectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{INVADER2_ANIMATION_NAME});
        my $Invader2BehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $self-&gt;{Invader2GDGameLayerFactory} = 'org::allbinary::game::layer::GDCustomGameLayerFactory'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{Invader2GDGameLayerList}, $self-&gt;{globals}-&gt;{Invader2GDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{EnemyGroupInterface}, $self-&gt;{globals}-&gt;{Invader2GroupInterface}], $Invader2BehaviorList, $self-&gt;{Invader2AnimationInterfaceFactoryInterfaceArray}, $self-&gt;{Invader2ProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{Invader2LayerInfo}, $self-&gt;{Invader2RectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRotationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDRotationBehaviorFactory'))-&gt;getInstance());
        my $animationInterfaceFactoryInterfaceComposite3 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{INVADER3_ANIMATION_NAME});
        $self-&gt;{Invader3AnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite3-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite3 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{INVADER3_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{Invader3ProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite3-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{Invader3LayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{INVADER3_RECTANGLE_NAME});
        $self-&gt;{Invader3RectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{INVADER3_ANIMATION_NAME});
        my $Invader3BehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $self-&gt;{Invader3GDGameLayerFactory} = 'org::allbinary::game::layer::GDCustomGameLayerFactory'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{Invader3GDGameLayerList}, $self-&gt;{globals}-&gt;{Invader3GDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{EnemyGroupInterface}, $self-&gt;{globals}-&gt;{Invader3GroupInterface}], $Invader3BehaviorList, $self-&gt;{Invader3AnimationInterfaceFactoryInterfaceArray}, $self-&gt;{Invader3ProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{Invader3LayerInfo}, $self-&gt;{Invader3RectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRotationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDRotationBehaviorFactory'))-&gt;getInstance());
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        my $animationInterfaceFactoryInterfaceComposite4 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{SHIP_ANIMATION_NAME});
        $self-&gt;{ShipAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite4-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite4 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{SHIP_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{ShipProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite4-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{ShipLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{SHIP_RECTANGLE_NAME});
        $self-&gt;{ShipRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{SHIP_ANIMATION_NAME});
        my $ShipBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $self-&gt;{ShipGDGameLayerFactory} = 'org::allbinary::game::layer::GDCustomGameLayerFactory'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{ShipGDGameLayerList}, $self-&gt;{globals}-&gt;{ShipGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{ShipGroupInterface}], $ShipBehaviorList, $self-&gt;{ShipAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{ShipProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{ShipLayerInfo}, $self-&gt;{ShipRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRotationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDRotationBehaviorFactory'))-&gt;getInstance());
        my $animationInterfaceFactoryInterfaceComposite5 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_ANIMATION_NAME});
        $self-&gt;{BackgroundAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite5-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite5 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{BackgroundProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite5-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{BackgroundLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_RECTANGLE_NAME});
        $self-&gt;{BackgroundRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_ANIMATION_NAME});
        my $BackgroundBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $self-&gt;{BackgroundGDGameLayerFactory} = 'org::allbinary::game::layer::GDCustomGameLayerFactory'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}, $self-&gt;{globals}-&gt;{BackgroundGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{BackgroundGroupInterface}], $BackgroundBehaviorList, $self-&gt;{BackgroundAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{BackgroundProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{BackgroundLayerInfo}, $self-&gt;{BackgroundRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRotationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDRotationBehaviorFactory'))-&gt;getInstance());
        my $animationInterfaceFactoryInterfaceComposite6 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{BULLET_ANIMATION_NAME});
        $self-&gt;{BulletAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite6-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite6 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{BULLET_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{BulletProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite6-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{BulletLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{BULLET_RECTANGLE_NAME});
        $self-&gt;{BulletRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{BULLET_ANIMATION_NAME});
        my $BulletBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $self-&gt;{BulletGDGameLayerFactory} = 'org::allbinary::game::layer::GDCustomGameLayerFactory'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{BulletGDGameLayerList}, $self-&gt;{globals}-&gt;{BulletGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{BulletGroupInterface}], $BulletBehaviorList, $self-&gt;{BulletAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{BulletProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{BulletLayerInfo}, $self-&gt;{BulletRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRotationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDRotationBehaviorFactory'))-&gt;getInstance());
        my $animationInterfaceFactoryInterfaceComposite7 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{LEFT_ANIMATION_NAME});
        $self-&gt;{LeftAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite7-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite7 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{LEFT_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{LeftProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite7-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{LeftLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{LEFT_RECTANGLE_NAME});
        $self-&gt;{LeftRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{LEFT_ANIMATION_NAME});
        my $LeftBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $self-&gt;{LeftGDGameLayerFactory} = 'org::allbinary::game::layer::GDCustomGameLayerFactory'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{LeftGDGameLayerList}, $self-&gt;{globals}-&gt;{LeftGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{LeftGroupInterface}], $LeftBehaviorList, $self-&gt;{LeftAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{LeftProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{LeftLayerInfo}, $self-&gt;{LeftRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRotationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDRotationBehaviorFactory'))-&gt;getInstance());
        my $animationInterfaceFactoryInterfaceComposite8 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{RIGHT_ANIMATION_NAME});
        $self-&gt;{RightAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite8-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite8 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{RIGHT_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{RightProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite8-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{RightLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{RIGHT_RECTANGLE_NAME});
        $self-&gt;{RightRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{RIGHT_ANIMATION_NAME});
        my $RightBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $self-&gt;{RightGDGameLayerFactory} = 'org::allbinary::game::layer::GDCustomGameLayerFactory'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{RightGDGameLayerList}, $self-&gt;{globals}-&gt;{RightGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{RightGroupInterface}], $RightBehaviorList, $self-&gt;{RightAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{RightProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{RightLayerInfo}, $self-&gt;{RightRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRotationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDRotationBehaviorFactory'))-&gt;getInstance());
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        my $animationInterfaceFactoryInterfaceComposite9 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{FIRE_ANIMATION_NAME});
        $self-&gt;{FireAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite9-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite9 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{FIRE_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{FireProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite9-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{FireLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{FIRE_RECTANGLE_NAME});
        $self-&gt;{FireRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{FIRE_ANIMATION_NAME});
        my $FireBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $self-&gt;{FireGDGameLayerFactory} = 'org::allbinary::game::layer::GDCustomGameLayerFactory'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{FireGDGameLayerList}, $self-&gt;{globals}-&gt;{FireGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{FireGroupInterface}], $FireBehaviorList, $self-&gt;{FireAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{FireProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{FireLayerInfo}, $self-&gt;{FireRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRotationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDRotationBehaviorFactory'))-&gt;getInstance());
        my $animationInterfaceFactoryInterfaceComposite10 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{SCORETEXT_ANIMATION_NAME});
        $self-&gt;{ScoreTEXTAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite10-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite10 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{SCORETEXT_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite10-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{ScoreTEXTLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{SCORETEXT_RECTANGLE_NAME});
        $self-&gt;{ScoreTEXTRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{SCORETEXT_ANIMATION_NAME});
        my $ScoreTEXTBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $colorAsInt = $self-&gt;{basicColorUtil}-&gt;getARGB(255, 255, 255, 255);
        $basicColor = $self-&gt;{smallBasicColorCacheFactory}-&gt;getAndOrCreate($colorAsInt);
        my $ScoreTEXTCustomTextAnimationFactory = $self-&gt;{ScoreTEXTAnimationInterfaceFactoryInterfaceArray}-&gt;[0];
        $ScoreTEXTCustomTextAnimationFactory-&gt;{basicColor} = $basicColor;
        $self-&gt;{ScoreTEXTLayerInfo}-&gt;setWidth(java::lang::Object::jd2i((do { my $jl = $ScoreTEXTCustomTextAnimationFactory-&gt;getWidth(); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        $self-&gt;{ScoreTEXTLayerInfo}-&gt;setHeight(($ScoreTEXTCustomTextAnimationFactory-&gt;getHeight()));
        $self-&gt;{ScoreTEXTGDGameLayerFactory} = do {
            package org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN78175 { our @ISA = ('org::allbinary::game::layer::GDCustomGameLayerFactory', 'java::lang::Object');
            

            sub init {
                my ($self, $gdObject, $scaleX, $scaleY) = @_;
                my $customTextAnimationFactory = $self-&gt;{animationInterfaceFactoryInterfaceArray}-&gt;[0];
                $gdObject-&gt;{width} = java::lang::Object::jd2i((do { my $jl = $self-&gt;{jcaptures}-&gt;{ScoreTEXTCustomTextAnimationFactory}-&gt;getWidth(); my $jr = $self-&gt;{jcaptures}-&gt;{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                $gdObject-&gt;{height} = ($customTextAnimationFactory-&gt;getHeight());
                my $rectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;{ZERO_ZERO}, int(($self-&gt;{layerInfo}-&gt;getWidth())), int(($self-&gt;{layerInfo}-&gt;getHeight())));
                return $rectangle;
            }
            sub _init_anonymous_fields {
                my ($self) = @_;
                $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN78175'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN78175'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{ScoreTEXTGDGameLayerList}, $self-&gt;{globals}-&gt;{ScoreTEXTGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{ScoreTEXTGroupInterface}], $ScoreTEXTBehaviorList, $self-&gt;{ScoreTEXTAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{ScoreTEXTLayerInfo}, $self-&gt;{ScoreTEXTRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'))-&gt;getInstance()) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN78175'); $anonymous-&gt;{jcaptures}-&gt;{scale} = $scale; $anonymous-&gt;{jcaptures}-&gt;{ScoreTEXTCustomTextAnimationFactory} = $ScoreTEXTCustomTextAnimationFactory; $anonymous-&gt;_init_anonymous_fields(); $anonymous
        };
        my $animationInterfaceFactoryInterfaceComposite11 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{SCORENUM_ANIMATION_NAME});
        $self-&gt;{ScoreNUMAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite11-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite11 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{SCORENUM_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite11-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{ScoreNUMLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{SCORENUM_RECTANGLE_NAME});
        $self-&gt;{ScoreNUMRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{SCORENUM_ANIMATION_NAME});
        my $ScoreNUMBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $colorAsInt = $self-&gt;{basicColorUtil}-&gt;getARGB(255, 255, 255, 255);
        $basicColor = $self-&gt;{smallBasicColorCacheFactory}-&gt;getAndOrCreate($colorAsInt);
        my $ScoreNUMCustomTextAnimationFactory = $self-&gt;{ScoreNUMAnimationInterfaceFactoryInterfaceArray}-&gt;[0];
        $ScoreNUMCustomTextAnimationFactory-&gt;{basicColor} = $basicColor;
        $self-&gt;{ScoreNUMLayerInfo}-&gt;setWidth(java::lang::Object::jd2i((do { my $jl = $ScoreNUMCustomTextAnimationFactory-&gt;getWidth(); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        $self-&gt;{ScoreNUMLayerInfo}-&gt;setHeight(($ScoreNUMCustomTextAnimationFactory-&gt;getHeight()));
        $self-&gt;{ScoreNUMGDGameLayerFactory} = do {
            package org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN79648 { our @ISA = ('org::allbinary::game::layer::GDCustomGameLayerFactory', 'java::lang::Object');
            

            sub init {
                my ($self, $gdObject, $scaleX, $scaleY) = @_;
                my $customTextAnimationFactory = $self-&gt;{animationInterfaceFactoryInterfaceArray}-&gt;[0];
                $gdObject-&gt;{width} = java::lang::Object::jd2i((do { my $jl = $self-&gt;{jcaptures}-&gt;{ScoreNUMCustomTextAnimationFactory}-&gt;getWidth(); my $jr = $self-&gt;{jcaptures}-&gt;{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                $gdObject-&gt;{height} = ($customTextAnimationFactory-&gt;getHeight());
                my $rectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;{ZERO_ZERO}, int(($self-&gt;{layerInfo}-&gt;getWidth())), int(($self-&gt;{layerInfo}-&gt;getHeight())));
                return $rectangle;
            }
            sub _init_anonymous_fields {
                my ($self) = @_;
                $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN79648'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN79648'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{ScoreNUMGDGameLayerList}, $self-&gt;{globals}-&gt;{ScoreNUMGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{ScoreNUMGroupInterface}], $ScoreNUMBehaviorList, $self-&gt;{ScoreNUMAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{ScoreNUMLayerInfo}, $self-&gt;{ScoreNUMRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'))-&gt;getInstance()) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN79648'); $anonymous-&gt;{jcaptures}-&gt;{scale} = $scale; $anonymous-&gt;{jcaptures}-&gt;{ScoreNUMCustomTextAnimationFactory} = $ScoreNUMCustomTextAnimationFactory; $anonymous-&gt;_init_anonymous_fields(); $anonymous
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        };
        my $animationInterfaceFactoryInterfaceComposite12 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{UFO_ANIMATION_NAME});
        $self-&gt;{UFOAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite12-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite12 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{UFO_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{UFOProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite12-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{UFOLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{UFO_RECTANGLE_NAME});
        $self-&gt;{UFORectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{UFO_ANIMATION_NAME});
        my $UFOBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $self-&gt;{UFOGDGameLayerFactory} = 'org::allbinary::game::layer::GDCustomGameLayerFactory'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{UFOGDGameLayerList}, $self-&gt;{globals}-&gt;{UFOGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{UFOGroupInterface}], $UFOBehaviorList, $self-&gt;{UFOAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{UFOProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{UFOLayerInfo}, $self-&gt;{UFORectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRotationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDRotationBehaviorFactory'))-&gt;getInstance());
        my $animationInterfaceFactoryInterfaceComposite13 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{BOMB_ANIMATION_NAME});
        $self-&gt;{BombAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite13-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite13 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{BOMB_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{BombProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite13-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{BombLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{BOMB_RECTANGLE_NAME});
        $self-&gt;{BombRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{BOMB_ANIMATION_NAME});
        my $BombBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $self-&gt;{BombGDGameLayerFactory} = 'org::allbinary::game::layer::GDCustomGameLayerFactory'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{BombGDGameLayerList}, $self-&gt;{globals}-&gt;{BombGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{BombGroupInterface}], $BombBehaviorList, $self-&gt;{BombAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{BombProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{BombLayerInfo}, $self-&gt;{BombRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRotationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDRotationBehaviorFactory'))-&gt;getInstance());
        my $animationInterfaceFactoryInterfaceComposite14 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{COUNT_ANIMATION_NAME});
        $self-&gt;{CountAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite14-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite14 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{COUNT_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{CountProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite14-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{CountLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{COUNT_RECTANGLE_NAME});
        $self-&gt;{CountRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{COUNT_ANIMATION_NAME});
        my $CountBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $colorAsInt = $self-&gt;{basicColorUtil}-&gt;getARGB(255, 255, 255, 255);
        $basicColor = $self-&gt;{smallBasicColorCacheFactory}-&gt;getAndOrCreate($colorAsInt);
        my $CountCustomTextAnimationFactory = $self-&gt;{CountAnimationInterfaceFactoryInterfaceArray}-&gt;[0];
        $CountCustomTextAnimationFactory-&gt;{basicColor} = $basicColor;
        $self-&gt;{CountLayerInfo}-&gt;setWidth(java::lang::Object::jd2i((do { my $jl = $CountCustomTextAnimationFactory-&gt;getWidth(); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        $self-&gt;{CountLayerInfo}-&gt;setHeight(($CountCustomTextAnimationFactory-&gt;getHeight()));
        $self-&gt;{CountGDGameLayerFactory} = do {
            package org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN82439 { our @ISA = ('org::allbinary::game::layer::GDCustomGameLayerFactory', 'java::lang::Object');
            

            sub init {
                my ($self, $gdObject, $scaleX, $scaleY) = @_;
                my $customTextAnimationFactory = $self-&gt;{animationInterfaceFactoryInterfaceArray}-&gt;[0];
                $gdObject-&gt;{width} = java::lang::Object::jd2i((do { my $jl = $self-&gt;{jcaptures}-&gt;{CountCustomTextAnimationFactory}-&gt;getWidth(); my $jr = $self-&gt;{jcaptures}-&gt;{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                $gdObject-&gt;{height} = ($customTextAnimationFactory-&gt;getHeight());
                my $rectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;{ZERO_ZERO}, int(($self-&gt;{layerInfo}-&gt;getWidth())), int(($self-&gt;{layerInfo}-&gt;getHeight())));
                return $rectangle;
            }
            sub _init_anonymous_fields {
                my ($self) = @_;
                $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN82439'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN82439'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{CountGDGameLayerList}, $self-&gt;{globals}-&gt;{CountGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{CountGroupInterface}], $CountBehaviorList, $self-&gt;{CountAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{CountProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{CountLayerInfo}, $self-&gt;{CountRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'))-&gt;getInstance()) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN82439'); $anonymous-&gt;{jcaptures}-&gt;{scale} = $scale; $anonymous-&gt;{jcaptures}-&gt;{CountCustomTextAnimationFactory} = $CountCustomTextAnimationFactory; $anonymous-&gt;_init_anonymous_fields(); $anonymous
        };
        my $animationInterfaceFactoryInterfaceComposite15 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{BOMBTEXTNUM_ANIMATION_NAME});
        $self-&gt;{BombTextNUMAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite15-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite15 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite15-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{BombTextNUMLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{BOMBTEXTNUM_RECTANGLE_NAME});
        $self-&gt;{BombTextNUMRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{BOMBTEXTNUM_ANIMATION_NAME});
        my $BombTextNUMBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $colorAsInt = $self-&gt;{basicColorUtil}-&gt;getARGB(255, 255, 255, 255);
        $basicColor = $self-&gt;{smallBasicColorCacheFactory}-&gt;getAndOrCreate($colorAsInt);
        my $BombTextNUMCustomTextAnimationFactory = $self-&gt;{BombTextNUMAnimationInterfaceFactoryInterfaceArray}-&gt;[0];
        $BombTextNUMCustomTextAnimationFactory-&gt;{basicColor} = $basicColor;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        $self-&gt;{BombTextNUMLayerInfo}-&gt;setWidth(java::lang::Object::jd2i((do { my $jl = $BombTextNUMCustomTextAnimationFactory-&gt;getWidth(); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        $self-&gt;{BombTextNUMLayerInfo}-&gt;setHeight(($BombTextNUMCustomTextAnimationFactory-&gt;getHeight()));
        $self-&gt;{BombTextNUMGDGameLayerFactory} = do {
            package org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN83912 { our @ISA = ('org::allbinary::game::layer::GDCustomGameLayerFactory', 'java::lang::Object');
            

            sub init {
                my ($self, $gdObject, $scaleX, $scaleY) = @_;
                my $customTextAnimationFactory = $self-&gt;{animationInterfaceFactoryInterfaceArray}-&gt;[0];
                $gdObject-&gt;{width} = java::lang::Object::jd2i((do { my $jl = $self-&gt;{jcaptures}-&gt;{BombTextNUMCustomTextAnimationFactory}-&gt;getWidth(); my $jr = $self-&gt;{jcaptures}-&gt;{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                $gdObject-&gt;{height} = ($customTextAnimationFactory-&gt;getHeight());
                my $rectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;{ZERO_ZERO}, int(($self-&gt;{layerInfo}-&gt;getWidth())), int(($self-&gt;{layerInfo}-&gt;getHeight())));
                return $rectangle;
            }
            sub _init_anonymous_fields {
                my ($self) = @_;
                $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN83912'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN83912'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{BombTextNUMGDGameLayerList}, $self-&gt;{globals}-&gt;{BombTextNUMGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{BombTextNUMGroupInterface}], $BombTextNUMBehaviorList, $self-&gt;{BombTextNUMAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{BombTextNUMLayerInfo}, $self-&gt;{BombTextNUMRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'))-&gt;getInstance()) : bless({}, 'org::allbinary::game::canvas::GD0SpecialAnimationGDResources::AnonymousN83912'); $anonymous-&gt;{jcaptures}-&gt;{scale} = $scale; $anonymous-&gt;{jcaptures}-&gt;{BombTextNUMCustomTextAnimationFactory} = $BombTextNUMCustomTextAnimationFactory; $anonymous-&gt;_init_anonymous_fields(); $anonymous
        };
        my $animationInterfaceFactoryInterfaceComposite16 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{BASE_ANIMATION_NAME});
        $self-&gt;{BaseAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite16-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite16 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{BASE_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{BaseProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite16-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{BaseLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{BASE_RECTANGLE_NAME});
        $self-&gt;{BaseRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{BASE_ANIMATION_NAME});
        my $BaseBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $self-&gt;{BaseGDGameLayerFactory} = 'org::allbinary::game::layer::GDCustomGameLayerFactory'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{BaseGDGameLayerList}, $self-&gt;{globals}-&gt;{BaseGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{BaseGroupInterface}], $BaseBehaviorList, $self-&gt;{BaseAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{BaseProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{BaseLayerInfo}, $self-&gt;{BaseRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRotationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDRotationBehaviorFactory'))-&gt;getInstance());
        $self-&gt;{EnemyGDGameLayerFactoryList}-&gt;add($self-&gt;{Invader1GDGameLayerFactory});
        $self-&gt;{EnemyGDGameLayerFactoryList}-&gt;add($self-&gt;{Invader2GDGameLayerFactory});
        $self-&gt;{EnemyGDGameLayerFactoryList}-&gt;add($self-&gt;{Invader3GDGameLayerFactory});
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite ();
# lazy: use org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite ();
# lazy: use org::allbinary::animation::BasicAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::RotationAnimationFactory ();
# lazy: use org::allbinary::animation::image::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::animation::compound::SliderAnimationInterfaceFactory ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::animation::NullRotationAnimationFactory ();
# lazy: use org::allbinary::animation::text::CustomTextAnimationFactory ();
# lazy: use org::allbinary::game::layer::GDGameLayerFactory ();
use org::allbinary::game::layer::GDCustomGameLayerFactory ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDSingleAnimationBehaviorFactory ();
# lazy: use org::allbinary::game::layer::GDIndividualAnimationBehaviorFactory ();
# lazy: use org::allbinary::game::layer::GDAnimationBehaviorBase ();
# lazy: use org::allbinary::game::layer::GDAnimationBehaviorBaseFactory ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawing ();
# lazy: use org::allbinary::game::layer::GDRectOnlyPrimitiveDrawing ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawingLinesOnlyAnimationFactory ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawingAnimationFactory ();
# lazy: use org::allbinary::game::layer::GDRectOnlyPrimitiveDrawingAnimationFactory ();
# lazy: use org::allbinary::game::layer::GDSoftJoystickAnimationBehaviorBaseFactory ();
# lazy: use org::allbinary::game::layer::form::GDSliderAnimationBehaviorFactory ();
# lazy: use org::allbinary::game::layer::form::GDTextInputAnimationBehaviorFactory ();
# lazy: use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::graphics::color::SmallBasicColorCacheFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::game::layer::GDRotationBehaviorFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
use org::allbinary::game::layer::NullGDGameLayerFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationResources ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify

#LayoutGDResources name=Title
package org::allbinary::game::canvas::GD1SpecialAnimationGDResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{basicColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))-&gt;getInstance();
    $self-&gt;{smallBasicColorCacheFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::SmallBasicColorCacheFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::SmallBasicColorCacheFactory'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{specialAnimationResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationResources'))-&gt;getInstance();
    $self-&gt;{animationInterfaceFactoryInterfaceFactory} = ($java::lang::Object::jloaded{'org::allbinary::animation::image::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::image::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'))-&gt;new();
    $self-&gt;{BackgroundAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{BackgroundAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{BackgroundProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{BackgroundProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{BackgroundLayerInfo} = undef unless exists $self-&gt;{BackgroundLayerInfo};
    $self-&gt;{BackgroundRectangleArrayOfArrays} = undef unless exists $self-&gt;{BackgroundRectangleArrayOfArrays};
    $self-&gt;{TitleAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{TitleAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{TitleProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{TitleProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{TitleLayerInfo} = undef unless exists $self-&gt;{TitleLayerInfo};
    $self-&gt;{TitleRectangleArrayOfArrays} = undef unless exists $self-&gt;{TitleRectangleArrayOfArrays};
    $self-&gt;{Instruction1AnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{Instruction1AnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{Instruction1LayerInfo} = undef unless exists $self-&gt;{Instruction1LayerInfo};
    $self-&gt;{Instruction1RectangleArrayOfArrays} = undef unless exists $self-&gt;{Instruction1RectangleArrayOfArrays};
    $self-&gt;{Instruction2AnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{Instruction2AnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{Instruction2LayerInfo} = undef unless exists $self-&gt;{Instruction2LayerInfo};
    $self-&gt;{Instruction2RectangleArrayOfArrays} = undef unless exists $self-&gt;{Instruction2RectangleArrayOfArrays};
    $self-&gt;{Instruction1bAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{Instruction1bAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self-&gt;{Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray};
    $self-&gt;{Instruction1bLayerInfo} = undef unless exists $self-&gt;{Instruction1bLayerInfo};
    $self-&gt;{Instruction1bRectangleArrayOfArrays} = undef unless exists $self-&gt;{Instruction1bRectangleArrayOfArrays};
    $self-&gt;{BackgroundGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{TitleGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{Instruction1GDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{Instruction2GDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
    $self-&gt;{Instruction1bGDGameLayerFactory} = ($org::allbinary::game::layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'));
}


# throws Exception
sub getInstanceOrCreate {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1SpecialAnimationGDResources::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1SpecialAnimationGDResources::instance = 'org::allbinary::game::canvas::GD1SpecialAnimationGDResources'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD1SpecialAnimationGDResources::instance;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GD1SpecialAnimationGDResources::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))-&gt;getInstance());
    _init_fields($self);
        # super(...) made $self above
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getScaleThreed(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale});
        $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;init(1);
        my $colorAsInt = 0;
        my $basicColor = undef;
        my $size = 0;
        my $animationInterfaceFactoryInterfaceComposite1 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_ANIMATION_NAME});
        $self-&gt;{BackgroundAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite1-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite1 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{BackgroundProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite1-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{BackgroundLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_RECTANGLE_NAME});
        $self-&gt;{BackgroundRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_ANIMATION_NAME});
        my $BackgroundBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $self-&gt;{BackgroundGDGameLayerFactory} = 'org::allbinary::game::layer::GDCustomGameLayerFactory'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{BackgroundGDGameLayerList}, $self-&gt;{globals}-&gt;{BackgroundGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{BackgroundGroupInterface}], $BackgroundBehaviorList, $self-&gt;{BackgroundAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{BackgroundProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{BackgroundLayerInfo}, $self-&gt;{BackgroundRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRotationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDRotationBehaviorFactory'))-&gt;getInstance());
        my $animationInterfaceFactoryInterfaceComposite2 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{TITLE_ANIMATION_NAME});
        $self-&gt;{TitleAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite2-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite2 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{TITLE_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{TitleProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite2-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{TitleLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{TITLE_RECTANGLE_NAME});
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        $self-&gt;{TitleRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{TITLE_ANIMATION_NAME});
        my $TitleBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $colorAsInt = $self-&gt;{basicColorUtil}-&gt;getARGB(255, 178, 0, 0);
        $basicColor = $self-&gt;{smallBasicColorCacheFactory}-&gt;getAndOrCreate($colorAsInt);
        my $TitleCustomTextAnimationFactory = $self-&gt;{TitleAnimationInterfaceFactoryInterfaceArray}-&gt;[0];
        $TitleCustomTextAnimationFactory-&gt;{basicColor} = $basicColor;
        $self-&gt;{TitleLayerInfo}-&gt;setWidth(java::lang::Object::jd2i((do { my $jl = $TitleCustomTextAnimationFactory-&gt;getWidth(); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        $self-&gt;{TitleLayerInfo}-&gt;setHeight(($TitleCustomTextAnimationFactory-&gt;getHeight()));
        $self-&gt;{TitleGDGameLayerFactory} = do {
            package org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN70498 { our @ISA = ('org::allbinary::game::layer::GDCustomGameLayerFactory', 'java::lang::Object');
            

            sub init {
                my ($self, $gdObject, $scaleX, $scaleY) = @_;
                my $customTextAnimationFactory = $self-&gt;{animationInterfaceFactoryInterfaceArray}-&gt;[0];
                $gdObject-&gt;{width} = java::lang::Object::jd2i((do { my $jl = $self-&gt;{jcaptures}-&gt;{TitleCustomTextAnimationFactory}-&gt;getWidth(); my $jr = $self-&gt;{jcaptures}-&gt;{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                $gdObject-&gt;{height} = ($customTextAnimationFactory-&gt;getHeight());
                my $rectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;{ZERO_ZERO}, int(($self-&gt;{layerInfo}-&gt;getWidth())), int(($self-&gt;{layerInfo}-&gt;getHeight())));
                return $rectangle;
            }
            sub _init_anonymous_fields {
                my ($self) = @_;
                $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN70498'-&gt;can('new') ? 'org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN70498'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{TitleGDGameLayerList}, $self-&gt;{globals}-&gt;{TitleGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{TitleGroupInterface}], $TitleBehaviorList, $self-&gt;{TitleAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{TitleProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{TitleLayerInfo}, $self-&gt;{TitleRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'))-&gt;getInstance()) : bless({}, 'org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN70498'); $anonymous-&gt;{jcaptures}-&gt;{scale} = $scale; $anonymous-&gt;{jcaptures}-&gt;{TitleCustomTextAnimationFactory} = $TitleCustomTextAnimationFactory; $anonymous-&gt;_init_anonymous_fields(); $anonymous
        };
        my $animationInterfaceFactoryInterfaceComposite3 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION1_ANIMATION_NAME});
        $self-&gt;{Instruction1AnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite3-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite3 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION1_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite3-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{Instruction1LayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION1_RECTANGLE_NAME});
        $self-&gt;{Instruction1RectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION1_ANIMATION_NAME});
        my $Instruction1BehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $colorAsInt = $self-&gt;{basicColorUtil}-&gt;getARGB(255, 250, 251, 133);
        $basicColor = $self-&gt;{smallBasicColorCacheFactory}-&gt;getAndOrCreate($colorAsInt);
        my $Instruction1CustomTextAnimationFactory = $self-&gt;{Instruction1AnimationInterfaceFactoryInterfaceArray}-&gt;[0];
        $Instruction1CustomTextAnimationFactory-&gt;{basicColor} = $basicColor;
        $self-&gt;{Instruction1LayerInfo}-&gt;setWidth(java::lang::Object::jd2i((do { my $jl = $Instruction1CustomTextAnimationFactory-&gt;getWidth(); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        $self-&gt;{Instruction1LayerInfo}-&gt;setHeight(($Instruction1CustomTextAnimationFactory-&gt;getHeight()));
        $self-&gt;{Instruction1GDGameLayerFactory} = do {
            package org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN71971 { our @ISA = ('org::allbinary::game::layer::GDCustomGameLayerFactory', 'java::lang::Object');
            

            sub init {
                my ($self, $gdObject, $scaleX, $scaleY) = @_;
                my $customTextAnimationFactory = $self-&gt;{animationInterfaceFactoryInterfaceArray}-&gt;[0];
                $gdObject-&gt;{width} = java::lang::Object::jd2i((do { my $jl = $self-&gt;{jcaptures}-&gt;{Instruction1CustomTextAnimationFactory}-&gt;getWidth(); my $jr = $self-&gt;{jcaptures}-&gt;{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                $gdObject-&gt;{height} = ($customTextAnimationFactory-&gt;getHeight());
                my $rectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;{ZERO_ZERO}, int(($self-&gt;{layerInfo}-&gt;getWidth())), int(($self-&gt;{layerInfo}-&gt;getHeight())));
                return $rectangle;
            }
            sub _init_anonymous_fields {
                my ($self) = @_;
                $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN71971'-&gt;can('new') ? 'org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN71971'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{Instruction1GDGameLayerList}, $self-&gt;{globals}-&gt;{Instruction1GDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{Instruction1GroupInterface}], $Instruction1BehaviorList, $self-&gt;{Instruction1AnimationInterfaceFactoryInterfaceArray}, $self-&gt;{Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{Instruction1LayerInfo}, $self-&gt;{Instruction1RectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'))-&gt;getInstance()) : bless({}, 'org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN71971'); $anonymous-&gt;{jcaptures}-&gt;{scale} = $scale; $anonymous-&gt;{jcaptures}-&gt;{Instruction1CustomTextAnimationFactory} = $Instruction1CustomTextAnimationFactory; $anonymous-&gt;_init_anonymous_fields(); $anonymous
        };
        my $animationInterfaceFactoryInterfaceComposite4 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION2_ANIMATION_NAME});
        $self-&gt;{Instruction2AnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite4-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite4 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION2_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite4-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{Instruction2LayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION2_RECTANGLE_NAME});
        $self-&gt;{Instruction2RectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION2_ANIMATION_NAME});
        my $Instruction2BehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $colorAsInt = $self-&gt;{basicColorUtil}-&gt;getARGB(255, 145, 218, 76);
        $basicColor = $self-&gt;{smallBasicColorCacheFactory}-&gt;getAndOrCreate($colorAsInt);
        my $Instruction2CustomTextAnimationFactory = $self-&gt;{Instruction2AnimationInterfaceFactoryInterfaceArray}-&gt;[0];
        $Instruction2CustomTextAnimationFactory-&gt;{basicColor} = $basicColor;
        $self-&gt;{Instruction2LayerInfo}-&gt;setWidth(java::lang::Object::jd2i((do { my $jl = $Instruction2CustomTextAnimationFactory-&gt;getWidth(); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        $self-&gt;{Instruction2LayerInfo}-&gt;setHeight(($Instruction2CustomTextAnimationFactory-&gt;getHeight()));
        $self-&gt;{Instruction2GDGameLayerFactory} = do {
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            package org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN73444 { our @ISA = ('org::allbinary::game::layer::GDCustomGameLayerFactory', 'java::lang::Object');
            

            sub init {
                my ($self, $gdObject, $scaleX, $scaleY) = @_;
                my $customTextAnimationFactory = $self-&gt;{animationInterfaceFactoryInterfaceArray}-&gt;[0];
                $gdObject-&gt;{width} = java::lang::Object::jd2i((do { my $jl = $self-&gt;{jcaptures}-&gt;{Instruction2CustomTextAnimationFactory}-&gt;getWidth(); my $jr = $self-&gt;{jcaptures}-&gt;{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                $gdObject-&gt;{height} = ($customTextAnimationFactory-&gt;getHeight());
                my $rectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;{ZERO_ZERO}, int(($self-&gt;{layerInfo}-&gt;getWidth())), int(($self-&gt;{layerInfo}-&gt;getHeight())));
                return $rectangle;
            }
            sub _init_anonymous_fields {
                my ($self) = @_;
                $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN73444'-&gt;can('new') ? 'org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN73444'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{Instruction2GDGameLayerList}, $self-&gt;{globals}-&gt;{Instruction2GDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{Instruction2GroupInterface}], $Instruction2BehaviorList, $self-&gt;{Instruction2AnimationInterfaceFactoryInterfaceArray}, $self-&gt;{Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{Instruction2LayerInfo}, $self-&gt;{Instruction2RectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'))-&gt;getInstance()) : bless({}, 'org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN73444'); $anonymous-&gt;{jcaptures}-&gt;{scale} = $scale; $anonymous-&gt;{jcaptures}-&gt;{Instruction2CustomTextAnimationFactory} = $Instruction2CustomTextAnimationFactory; $anonymous-&gt;_init_anonymous_fields(); $anonymous
        };
        my $animationInterfaceFactoryInterfaceComposite5 = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION1B_ANIMATION_NAME});
        $self-&gt;{Instruction1bAnimationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceComposite5-&gt;getAnimationInterfaceFactoryInterfaceArray();
        my $baseAnimationInterfaceFactoryInterfaceComposite5 = ($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getBasicAnimationInterfaceFactoryInstance($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME}));
        $self-&gt;{Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray} = $baseAnimationInterfaceFactoryInterfaceComposite5-&gt;getBasicAnimationInterfaceFactoryInterfaceArray();
        $self-&gt;{Instruction1bLayerInfo} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangle($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION1B_RECTANGLE_NAME});
        $self-&gt;{Instruction1bRectangleArrayOfArrays} = $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;getRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION1B_ANIMATION_NAME});
        my $Instruction1bBehaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
        $colorAsInt = $self-&gt;{basicColorUtil}-&gt;getARGB(255, 250, 251, 133);
        $basicColor = $self-&gt;{smallBasicColorCacheFactory}-&gt;getAndOrCreate($colorAsInt);
        my $Instruction1bCustomTextAnimationFactory = $self-&gt;{Instruction1bAnimationInterfaceFactoryInterfaceArray}-&gt;[0];
        $Instruction1bCustomTextAnimationFactory-&gt;{basicColor} = $basicColor;
        $self-&gt;{Instruction1bLayerInfo}-&gt;setWidth(java::lang::Object::jd2i((do { my $jl = $Instruction1bCustomTextAnimationFactory-&gt;getWidth(); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        $self-&gt;{Instruction1bLayerInfo}-&gt;setHeight(($Instruction1bCustomTextAnimationFactory-&gt;getHeight()));
        $self-&gt;{Instruction1bGDGameLayerFactory} = do {
            package org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN74917 { our @ISA = ('org::allbinary::game::layer::GDCustomGameLayerFactory', 'java::lang::Object');
            

            sub init {
                my ($self, $gdObject, $scaleX, $scaleY) = @_;
                my $customTextAnimationFactory = $self-&gt;{animationInterfaceFactoryInterfaceArray}-&gt;[0];
                $gdObject-&gt;{width} = java::lang::Object::jd2i((do { my $jl = $self-&gt;{jcaptures}-&gt;{Instruction1bCustomTextAnimationFactory}-&gt;getWidth(); my $jr = $self-&gt;{jcaptures}-&gt;{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                $gdObject-&gt;{height} = ($customTextAnimationFactory-&gt;getHeight());
                my $rectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;{ZERO_ZERO}, int(($self-&gt;{layerInfo}-&gt;getWidth())), int(($self-&gt;{layerInfo}-&gt;getHeight())));
                return $rectangle;
            }
            sub _init_anonymous_fields {
                my ($self) = @_;
                $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN74917'-&gt;can('new') ? 'org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN74917'-&gt;new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))-&gt;getFactoryInstance(), $self-&gt;{globals}-&gt;{Instruction1bGDGameLayerList}, $self-&gt;{globals}-&gt;{Instruction1bGDGameLayerDestroyedList}, [$self-&gt;{globals}-&gt;{Instruction1bGroupInterface}], $Instruction1bBehaviorList, $self-&gt;{Instruction1bAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray}, $self-&gt;{Instruction1bLayerInfo}, $self-&gt;{Instruction1bRectangleArrayOfArrays}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDAnimationBehaviorBaseFactory'))-&gt;getInstance()) : bless({}, 'org::allbinary::game::canvas::GD1SpecialAnimationGDResources::AnonymousN74917'); $anonymous-&gt;{jcaptures}-&gt;{scale} = $scale; $anonymous-&gt;{jcaptures}-&gt;{Instruction1bCustomTextAnimationFactory} = $Instruction1bCustomTextAnimationFactory; $anonymous-&gt;_init_anonymous_fields(); $anonymous
        };
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite ();
# lazy: use org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite ();
# lazy: use org::allbinary::animation::BasicAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::RotationAnimationFactory ();
# lazy: use org::allbinary::animation::image::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::animation::compound::SliderAnimationInterfaceFactory ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::animation::NullRotationAnimationFactory ();
# lazy: use org::allbinary::animation::text::CustomTextAnimationFactory ();
# lazy: use org::allbinary::game::layer::GDGameLayerFactory ();
use org::allbinary::game::layer::GDCustomGameLayerFactory ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDSingleAnimationBehaviorFactory ();
# lazy: use org::allbinary::game::layer::GDIndividualAnimationBehaviorFactory ();
# lazy: use org::allbinary::game::layer::GDAnimationBehaviorBase ();
# lazy: use org::allbinary::game::layer::GDAnimationBehaviorBaseFactory ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawing ();
# lazy: use org::allbinary::game::layer::GDRectOnlyPrimitiveDrawing ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawingLinesOnlyAnimationFactory ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawingAnimationFactory ();
# lazy: use org::allbinary::game::layer::GDRectOnlyPrimitiveDrawingAnimationFactory ();
# lazy: use org::allbinary::game::layer::GDSoftJoystickAnimationBehaviorBaseFactory ();
# lazy: use org::allbinary::game::layer::form::GDSliderAnimationBehaviorFactory ();
# lazy: use org::allbinary::game::layer::form::GDTextInputAnimationBehaviorFactory ();
# lazy: use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::graphics::color::SmallBasicColorCacheFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text># lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::game::layer::GDRotationBehaviorFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
use org::allbinary::game::layer::NullGDGameLayerFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationResources ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
