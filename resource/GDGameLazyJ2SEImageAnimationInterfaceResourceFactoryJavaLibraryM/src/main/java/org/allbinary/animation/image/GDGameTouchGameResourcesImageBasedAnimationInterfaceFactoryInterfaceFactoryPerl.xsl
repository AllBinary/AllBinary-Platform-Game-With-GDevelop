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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
# Generated Code Do Not Modify

package org::allbinary::animation::image::GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{specialAnimationResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationResources'))-&gt;getInstance();
    $self-&gt;{scale} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
    $self-&gt;{halfScale} = ($self-&gt;{scale}) / 2.0;
    $self-&gt;{scaleTouchButtons} = 1.0;
    $self-&gt;{animationScale} = 1;
}


sub new {
    my ($class, $hashtable, $rectangleHashtable, $rectangleArrayHashtable) = @_;
    @{$java::lang::Object::jpre{$class}}{'scale', 'halfScale', 'scaleTouchButtons', 'animationScale'} = (0.0, 0.0, 0.0, 0); my $self = $class-&gt;SUPER::new("Game Image Animations", $hashtable, $rectangleHashtable, $rectangleArrayHashtable);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub init_j1 {
    my ($self, $level) = @_;
        $self-&gt;init(($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))-&gt;getInstance(), $level);
}


# throws Exception
sub init_j2 {
    my ($self, $imageCache, $level) = @_;
        if ($self-&gt;isInitialized()) {
            return;
        }
        try {
            my $NaN = 0;
            my $angleIncrement = 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        $self-&gt;SUPER::init($level);
}

sub init {
    my ($invocant, @arguments) = @_;
    return init_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return init_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant-&gt;SUPER::init(@arguments) if __PACKAGE__-&gt;can('SUPER::init');
    die "No method init takes " . scalar(@arguments) . " arguments";
}


sub isLoadingLevel {
    my ($self, $level) = @_;
    return $self-&gt;SUPER::isLoadingLevel(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::isLoadingLevel');
        if ($level == 1) {
            return 1;
        }
        return 0;
}


sub isFeature {
    my ($self) = @_;
    return $self-&gt;SUPER::isFeature(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::isFeature');
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))-&gt;getInstance();
        my $graphicsFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))-&gt;getInstance();
        my $openGLFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))-&gt;getInstance();
        if ($features-&gt;isFeature($graphicsFeatureFactory-&gt;{IMAGE_GRAPHICS}) &amp;&amp; $features-&gt;isFeature($graphicsFeatureFactory-&gt;{IMAGE_TO_ARRAY_GRAPHICS}) &amp;&amp; $features-&gt;isDefault($openGLFeatureFactory-&gt;{OPENGL}) &amp;&amp; ($features-&gt;isFeature($openGLFeatureFactory-&gt;{OPENGL_2D_AND_3D}) || $features-&gt;isFeature($openGLFeatureFactory-&gt;{OPENGL_3D}))) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub addRectangles {
    my ($self) = @_;
    return $self-&gt;SUPER::addRectangles(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addRectangles');
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite ();
# lazy: use org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite ();
# lazy: use org::allbinary::animation::IndexedAnimationBehaviorFactory ();
# lazy: use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::BasicAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::image::LazyImageRotationAnimationFactory ();
# lazy: use org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory ();
# lazy: use org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimationInterfaceFactory ();
use org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationResources ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GraphicsFeatureFactory ();
# lazy: use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::image::opengles::OpenGLImageCacheFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::LogFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
# Generated Code Do Not Modify

package org::allbinary::animation::image::GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{specialAnimationResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationResources'))-&gt;getInstance();
    $self-&gt;{scale} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale};
    $self-&gt;{halfScale} = ($self-&gt;{scale}) / 2.0;
    $self-&gt;{scaleTouchButtons} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
    $self-&gt;{animationScale} = 1;
}


sub new {
    my ($class, $hashtable, $rectangleHashtable, $rectangleArrayHashtable) = @_;
    @{$java::lang::Object::jpre{$class}}{'scale', 'halfScale', 'scaleTouchButtons', 'animationScale'} = (0.0, 0.0, 0.0, 0); my $self = $class-&gt;SUPER::new("Game Image Animations", $hashtable, $rectangleHashtable, $rectangleArrayHashtable);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub init_j1 {
    my ($self, $level) = @_;
        $self-&gt;init(($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))-&gt;getInstance(), $level);
}


# throws Exception
sub init_j2 {
    my ($self, $imageCache, $level) = @_;
        if ($self-&gt;isInitialized()) {
            return;
        }
        try {
            my $NaN = 0;
            my $angleIncrement = 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        $self-&gt;SUPER::init($level);
}

sub init {
    my ($invocant, @arguments) = @_;
    return init_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return init_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant-&gt;SUPER::init(@arguments) if __PACKAGE__-&gt;can('SUPER::init');
    die "No method init takes " . scalar(@arguments) . " arguments";
}


sub isLoadingLevel {
    my ($self, $level) = @_;
    return $self-&gt;SUPER::isLoadingLevel(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::isLoadingLevel');
        if ($level == 1) {
            return 1;
        }
        return 0;
}


sub isFeature {
    my ($self) = @_;
    return $self-&gt;SUPER::isFeature(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::isFeature');
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))-&gt;getInstance();
        my $graphicsFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))-&gt;getInstance();
        my $openGLFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))-&gt;getInstance();
        if ($features-&gt;isFeature($graphicsFeatureFactory-&gt;{IMAGE_GRAPHICS}) &amp;&amp; $features-&gt;isFeature($graphicsFeatureFactory-&gt;{IMAGE_TO_ARRAY_GRAPHICS}) &amp;&amp; $features-&gt;isDefault($openGLFeatureFactory-&gt;{OPENGL}) &amp;&amp; ($features-&gt;isFeature($openGLFeatureFactory-&gt;{OPENGL_2D_AND_3D}) || $features-&gt;isFeature($openGLFeatureFactory-&gt;{OPENGL_3D}))) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub addRectangles {
    my ($self) = @_;
    return $self-&gt;SUPER::addRectangles(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addRectangles');
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite ();
# lazy: use org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite ();
# lazy: use org::allbinary::animation::IndexedAnimationBehaviorFactory ();
# lazy: use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::BasicAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::image::LazyImageRotationAnimationFactory ();
# lazy: use org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory ();
# lazy: use org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimationInterfaceFactory ();
use org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationResources ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GraphicsFeatureFactory ();
# lazy: use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::image::opengles::OpenGLImageCacheFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::LogFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
