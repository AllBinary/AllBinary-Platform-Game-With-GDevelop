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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify

package org::allbinary::game::canvas::GDGlobalsGDResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{basicColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))-&gt;getInstance();
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{smallBasicColorCacheFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::SmallBasicColorCacheFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::SmallBasicColorCacheFactory'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{specialAnimationResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGlobalSpecialAnimationResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGlobalSpecialAnimationResources'))-&gt;getInstance();
    $self-&gt;{animationInterfaceFactoryInterfaceFactory} = ($java::lang::Object::jloaded{'org::allbinary::animation::image::GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::image::GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'))-&gt;new();
}


# throws Exception
sub getInstanceOrCreate {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GDGlobalsGDResources::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GDGlobalsGDResources::instance = 'org::allbinary::game::canvas::GDGlobalsGDResources'-&gt;new();
        }
        return $org::allbinary::game::canvas::GDGlobalsGDResources::instance;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GDGlobalsGDResources::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))-&gt;getInstance());
    _init_fields($self);
        # super(...) made $self above
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))-&gt;getInstance();
        my $openGLFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))-&gt;getInstance();
        my $isThreed = 0;
        if ($features-&gt;isFeature($openGLFeatureFactory-&gt;{OPENGL_2D_AND_3D}) || $features-&gt;isFeature($openGLFeatureFactory-&gt;{OPENGL_3D})) {
            $isThreed = 1;
        }
        $self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;init(-1);
        my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
        my $colorAsInt = 0;
        my $basicColor = undef;
        my $size = 0;
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite ();
# lazy: use org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite ();
# lazy: use org::allbinary::animation::BasicAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::RotationAnimationFactory ();
# lazy: use org::allbinary::animation::image::GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::animation::text::CustomTextAnimationFactory ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::layer::GDGameLayerFactory ();
# lazy: use org::allbinary::game::layer::GDCustomGameLayerFactory ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDIndividualAnimationBehaviorFactory ();
# lazy: use org::allbinary::game::layer::GDAnimationBehaviorBase ();
# lazy: use org::allbinary::game::layer::GDAnimationBehaviorBaseFactory ();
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
# lazy: use org::allbinary::game::layer::GDRotationBehaviorFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GDGlobalSpecialAnimationResources ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
