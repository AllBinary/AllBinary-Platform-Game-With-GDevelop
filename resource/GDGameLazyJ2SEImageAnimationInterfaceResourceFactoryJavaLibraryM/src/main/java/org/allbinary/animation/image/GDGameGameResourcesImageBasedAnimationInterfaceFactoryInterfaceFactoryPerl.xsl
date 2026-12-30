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
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
# Generated Code Do Not Modify

package org::allbinary::animation::image::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{specialAnimationResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationResources'))-&gt;getInstance();
    $self-&gt;{scale} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
    $self-&gt;{halfScale} = ($self-&gt;{scale}) / 2.0;
    $self-&gt;{scaleTouchButtons} = 1.0;
    $self-&gt;{animationScale} = 1;
    $self-&gt;{NaN} = 0;
    $self-&gt;{angleIncrement} = 1;
    $self-&gt;{sequenceArray} = [-1];
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'scale', 'halfScale', 'scaleTouchButtons', 'animationScale', 'NaN', 'angleIncrement'} = (0.0, 0.0, 0.0, 0, 0, 0); my $self = $class-&gt;SUPER::new("Game Image Animations", ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))-&gt;getInstance()-&gt;createHashtable(), ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))-&gt;getInstance()-&gt;createHashtable(), ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))-&gt;getInstance()-&gt;createHashtable());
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
            my $gameTickDisplayInfoSingleton = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))-&gt;getInstance();
            $self-&gt;addInvader1SpriteAnimations($imageCache);
            $self-&gt;addInvader2SpriteAnimations($imageCache);
            $self-&gt;addInvader3SpriteAnimations($imageCache);
            $self-&gt;addShipSpriteAnimations($imageCache);
            $self-&gt;addBackgroundSpriteAnimations($imageCache);
            $self-&gt;addBulletSpriteAnimations($imageCache);
            $self-&gt;addLeftSpriteAnimations($imageCache);
            $self-&gt;addRightSpriteAnimations($imageCache);
            $self-&gt;addFireSpriteAnimations($imageCache);
            $self-&gt;addScoreTEXTTextObjectAnimations($imageCache);
            $self-&gt;addScoreNUMTextObjectAnimations($imageCache);
            $self-&gt;addUFOSpriteAnimations($imageCache);
            $self-&gt;addBombSpriteAnimations($imageCache);
            $self-&gt;addCountTextObjectAnimations($imageCache);
            $self-&gt;addBombTextNUMTextObjectAnimations($imageCache);
            $self-&gt;addBaseSpriteAnimations($imageCache);
            ($java::lang::Object::jloaded{'org::allbinary::animation::image::GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::image::GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'))-&gt;new($self-&gt;getHashtable(), $self-&gt;getRectangleHashtable(), $self-&gt;getRectangleArrayOfArraysHashtable())-&gt;init(-1);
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


# throws Exception
sub addInvader1SpriteAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addInvader1SpriteAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addInvader1SpriteAnimations');
        my $Invader1ImageArray = $imageCache-&gt;getHashtableP()-&gt;get($self-&gt;{specialAnimationResources}-&gt;{INVADER1_IMAGE_ARRAY_NAME});
        if (!defined($Invader1ImageArray)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Invader1ImageArray was null (This happens 1 time during the initial loading)");
        } else {
            $self-&gt;{logUtil}-&gt;putF("Invader1ImageArray found", $self, $self-&gt;{commonStrings}-&gt;{INIT});
        }
        my $Invader1AnimationInterfaceFactoryInterfaceArray = ['org::allbinary::animation::image::LazyImageRotationAnimationFactory'-&gt;new(1, 0, ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'))-&gt;new(do { my $jc = $Invader1ImageArray-&gt;[0]; $jc }, $Invader1ImageArray-&gt;[0]-&gt;getWidth(), $Invader1ImageArray-&gt;[0]-&gt;getHeight(), (0 + $self-&gt;{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehaviorFactory'))-&gt;new(-1, 1000), 1))];
        my $Invader1ProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{INVADER1_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($Invader1AnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{INVADER1_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($Invader1ProceduralAnimationInterfaceFactoryInterfaceArray));
        my $Invader1LayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), $Invader1ImageArray-&gt;[0]-&gt;getHeight(), $Invader1ImageArray-&gt;[0]-&gt;getHeight());
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{INVADER1_RECTANGLE_NAME}, $Invader1LayerInfo);
}


# throws Exception
sub addInvader2SpriteAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addInvader2SpriteAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addInvader2SpriteAnimations');
        my $Invader2ImageArray = $imageCache-&gt;getHashtableP()-&gt;get($self-&gt;{specialAnimationResources}-&gt;{INVADER2_IMAGE_ARRAY_NAME});
        if (!defined($Invader2ImageArray)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Invader2ImageArray was null (This happens 1 time during the initial loading)");
        } else {
            $self-&gt;{logUtil}-&gt;putF("Invader2ImageArray found", $self, $self-&gt;{commonStrings}-&gt;{INIT});
        }
        my $Invader2AnimationInterfaceFactoryInterfaceArray = ['org::allbinary::animation::image::LazyImageRotationAnimationFactory'-&gt;new(1, 1, ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'))-&gt;new(do { my $jc = $Invader2ImageArray-&gt;[0]; $jc }, $Invader2ImageArray-&gt;[0]-&gt;getWidth(), $Invader2ImageArray-&gt;[0]-&gt;getHeight(), (0 + $self-&gt;{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehaviorFactory'))-&gt;new(1, 1000), 1))];
        my $Invader2ProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{INVADER2_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($Invader2AnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{INVADER2_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($Invader2ProceduralAnimationInterfaceFactoryInterfaceArray));
        my $Invader2LayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), $Invader2ImageArray-&gt;[0]-&gt;getHeight(), $Invader2ImageArray-&gt;[0]-&gt;getHeight());
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{INVADER2_RECTANGLE_NAME}, $Invader2LayerInfo);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        my $rectangleArrayOfArrays = [map { [(undef) x (360)] } 1 .. (1)];
        my $hackScale = $self-&gt;{scale};
        my $Invader21CollisionMask = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(java::lang::Object::jd2i((0.0 * $hackScale)), java::lang::Object::jd2i((0.0 * $hackScale))), java::lang::Object::jd2i(((((((48 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)), java::lang::Object::jd2i(((((((48 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)));
        for (my $index2 = 0; $index2 &lt; 1; $index2++) {
            for (my $index = 0; $index &lt; 360; $index++) {
                $rectangleArrayOfArrays-&gt;[$index2]-&gt;[$index] = $Invader21CollisionMask;
            }
        }
        $self-&gt;addRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{INVADER2_ANIMATION_NAME}, $rectangleArrayOfArrays);
}


# throws Exception
sub addInvader3SpriteAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addInvader3SpriteAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addInvader3SpriteAnimations');
        my $Invader3ImageArray = $imageCache-&gt;getHashtableP()-&gt;get($self-&gt;{specialAnimationResources}-&gt;{INVADER3_IMAGE_ARRAY_NAME});
        if (!defined($Invader3ImageArray)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Invader3ImageArray was null (This happens 1 time during the initial loading)");
        } else {
            $self-&gt;{logUtil}-&gt;putF("Invader3ImageArray found", $self, $self-&gt;{commonStrings}-&gt;{INIT});
        }
        my $Invader3AnimationInterfaceFactoryInterfaceArray = ['org::allbinary::animation::image::LazyImageRotationAnimationFactory'-&gt;new(1, 2, ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'))-&gt;new(do { my $jc = $Invader3ImageArray-&gt;[0]; $jc }, $Invader3ImageArray-&gt;[0]-&gt;getWidth(), $Invader3ImageArray-&gt;[0]-&gt;getHeight(), (0 + $self-&gt;{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehaviorFactory'))-&gt;new(1, 1000), 1))];
        my $Invader3ProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{INVADER3_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($Invader3AnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{INVADER3_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($Invader3ProceduralAnimationInterfaceFactoryInterfaceArray));
        my $Invader3LayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), $Invader3ImageArray-&gt;[0]-&gt;getHeight(), $Invader3ImageArray-&gt;[0]-&gt;getHeight());
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{INVADER3_RECTANGLE_NAME}, $Invader3LayerInfo);
        my $rectangleArrayOfArrays = [map { [(undef) x (360)] } 1 .. (1)];
        my $hackScale = $self-&gt;{scale};
        my $Invader31CollisionMask = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(java::lang::Object::jd2i((0.0 * $hackScale)), java::lang::Object::jd2i((0.0 * $hackScale))), java::lang::Object::jd2i(((((((48 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)), java::lang::Object::jd2i(((((((48 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)));
        for (my $index2 = 0; $index2 &lt; 1; $index2++) {
            for (my $index = 0; $index &lt; 360; $index++) {
                $rectangleArrayOfArrays-&gt;[$index2]-&gt;[$index] = $Invader31CollisionMask;
            }
        }
        $self-&gt;addRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{INVADER3_ANIMATION_NAME}, $rectangleArrayOfArrays);
}


# throws Exception
sub addShipSpriteAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addShipSpriteAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addShipSpriteAnimations');
        my $ShipImageArray = $imageCache-&gt;getHashtableP()-&gt;get($self-&gt;{specialAnimationResources}-&gt;{SHIP_IMAGE_ARRAY_NAME});
        if (!defined($ShipImageArray)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "ShipImageArray was null (This happens 1 time during the initial loading)");
        } else {
            $self-&gt;{logUtil}-&gt;putF("ShipImageArray found", $self, $self-&gt;{commonStrings}-&gt;{INIT});
        }
        my $ShipAnimationInterfaceFactoryInterfaceArray = ['org::allbinary::animation::image::LazyImageRotationAnimationFactory'-&gt;new(1, 3, ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'))-&gt;new(do { my $jc = $ShipImageArray-&gt;[0]; $jc }, $ShipImageArray-&gt;[0]-&gt;getWidth(), $ShipImageArray-&gt;[0]-&gt;getHeight(), (0 + $self-&gt;{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehaviorFactory'))-&gt;new(1, 1000), 1))];
        my $ShipProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{SHIP_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($ShipAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{SHIP_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($ShipProceduralAnimationInterfaceFactoryInterfaceArray));
        my $ShipLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), $ShipImageArray-&gt;[0]-&gt;getWidth(), $ShipImageArray-&gt;[0]-&gt;getHeight());
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{SHIP_RECTANGLE_NAME}, $ShipLayerInfo);
}


# throws Exception
sub addBackgroundSpriteAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addBackgroundSpriteAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addBackgroundSpriteAnimations');
        my $BackgroundImageArray = $imageCache-&gt;getHashtableP()-&gt;get($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_IMAGE_ARRAY_NAME});
        if (!defined($BackgroundImageArray)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "BackgroundImageArray was null (This happens 1 time during the initial loading)");
        } else {
            $self-&gt;{logUtil}-&gt;putF("BackgroundImageArray found", $self, $self-&gt;{commonStrings}-&gt;{INIT});
        }
        my $BackgroundAnimationInterfaceFactoryInterfaceArray = [do {
            package org::allbinary::animation::image::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::AnonymousN73078 { our @ISA = ('org::allbinary::animation::image::LazyImageRotationAnimationFactory', 'java::lang::Object');
            

            sub setInitialScale {
                my ($self, $scaleProperties) = @_;
                my $scaleProperties1 = ($java::lang::Object::jloaded{'org::allbinary::media::ScaleProperties'} // java::lang::Object::jload('org::allbinary::media::ScaleProperties'))-&gt;new();
                $scaleProperties1-&gt;{shouldScale} = $scaleProperties-&gt;{shouldScale};
                $scaleProperties1-&gt;{scaleX} = $scaleProperties-&gt;{scaleX} * 116.0 / 100.0;
                $scaleProperties1-&gt;{scaleY} = $scaleProperties-&gt;{scaleY} * 116.0 / 100.0;
                $scaleProperties1-&gt;{scaleWidth} = int((((($scaleProperties-&gt;{scaleWidth} * 116) &amp; 4294967295) ^ 2147483648) - 2147483648) / 100);
                $scaleProperties1-&gt;{scaleHeight} = int((((($scaleProperties-&gt;{scaleHeight} * 116) &amp; 4294967295) ^ 2147483648) - 2147483648) / 100);
                $self-&gt;SUPER::setInitialScale($scaleProperties1);
            }
            }
            my $anonymous = 'org::allbinary::animation::image::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::AnonymousN73078'-&gt;can('new') ? 'org::allbinary::animation::image::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::AnonymousN73078'-&gt;new(1, 4, ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'))-&gt;new(do { my $jc = $BackgroundImageArray-&gt;[0]; $jc }, $BackgroundImageArray-&gt;[0]-&gt;getWidth(), $BackgroundImageArray-&gt;[0]-&gt;getHeight(), (0 + $self-&gt;{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehaviorFactory'))-&gt;new(1, 1000), 1)) : bless({}, 'org::allbinary::animation::image::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::AnonymousN73078'); $anonymous
        }];
        my $BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($BackgroundAnimationInterfaceFactoryInterfaceArray));
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($BackgroundProceduralAnimationInterfaceFactoryInterfaceArray));
        my $BackgroundLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), 1000, 600);
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_RECTANGLE_NAME}, $BackgroundLayerInfo);
        my $rectangleArrayOfArrays = [map { [(undef) x (360)] } 1 .. (1)];
        my $autoScale = 1.0;
        my $newX = ($BackgroundLayerInfo-&gt;getWidth() * 1.44 - $BackgroundLayerInfo-&gt;getWidth()) / 2.0;
        my $newY = ($BackgroundLayerInfo-&gt;getHeight() * 1.44 - $BackgroundLayerInfo-&gt;getHeight()) / 2.0;
        my $BackgroundRotationCollisionMask = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(java::lang::Object::jd2i(($newX * 3.0 * $autoScale)), java::lang::Object::jd2i(($newY * 3.0 * $autoScale))), java::lang::Object::jd2i(((((($BackgroundLayerInfo-&gt;getWidth() * 3) &amp; 4294967295) ^ 2147483648) - 2147483648) * $autoScale)), java::lang::Object::jd2i(((((($BackgroundLayerInfo-&gt;getHeight() * 3) &amp; 4294967295) ^ 2147483648) - 2147483648) * $autoScale)));
        for (my $index2 = 0; $index2 &lt; 1; $index2++) {
            for (my $index = 0; $index &lt; 360; $index++) {
                $rectangleArrayOfArrays-&gt;[$index2]-&gt;[$index] = $BackgroundRotationCollisionMask;
            }
        }
        $self-&gt;addRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_ANIMATION_NAME}, $rectangleArrayOfArrays);
}


# throws Exception
sub addBulletSpriteAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addBulletSpriteAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addBulletSpriteAnimations');
        my $BulletImageArray = $imageCache-&gt;getHashtableP()-&gt;get($self-&gt;{specialAnimationResources}-&gt;{BULLET_IMAGE_ARRAY_NAME});
        if (!defined($BulletImageArray)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "BulletImageArray was null (This happens 1 time during the initial loading)");
        } else {
            $self-&gt;{logUtil}-&gt;putF("BulletImageArray found", $self, $self-&gt;{commonStrings}-&gt;{INIT});
        }
        my $BulletAnimationInterfaceFactoryInterfaceArray = ['org::allbinary::animation::image::LazyImageRotationAnimationFactory'-&gt;new(1, 5, ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'))-&gt;new(do { my $jc = $BulletImageArray-&gt;[0]; $jc }, $BulletImageArray-&gt;[0]-&gt;getWidth(), $BulletImageArray-&gt;[0]-&gt;getHeight(), (0 + $self-&gt;{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehaviorFactory'))-&gt;new(1, 1000), 1))];
        my $BulletProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{BULLET_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($BulletAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{BULLET_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($BulletProceduralAnimationInterfaceFactoryInterfaceArray));
        my $BulletLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), $BulletImageArray-&gt;[0]-&gt;getHeight(), $BulletImageArray-&gt;[0]-&gt;getHeight());
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{BULLET_RECTANGLE_NAME}, $BulletLayerInfo);
        my $rectangleArrayOfArrays = [map { [(undef) x (360)] } 1 .. (1)];
        my $hackScale = $self-&gt;{scale};
        my $Bullet1CollisionMask = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(java::lang::Object::jd2i((0.0 * $hackScale)), java::lang::Object::jd2i((0.0 * $hackScale))), java::lang::Object::jd2i(((((((8 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)), java::lang::Object::jd2i(((((((8 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)));
        for (my $index2 = 0; $index2 &lt; 1; $index2++) {
            for (my $index = 0; $index &lt; 360; $index++) {
                $rectangleArrayOfArrays-&gt;[$index2]-&gt;[$index] = $Bullet1CollisionMask;
            }
        }
        $self-&gt;addRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{BULLET_ANIMATION_NAME}, $rectangleArrayOfArrays);
}


# throws Exception
sub addLeftSpriteAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addLeftSpriteAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addLeftSpriteAnimations');
        my $LeftImageArray = $imageCache-&gt;getHashtableP()-&gt;get($self-&gt;{specialAnimationResources}-&gt;{LEFT_IMAGE_ARRAY_NAME});
        if (!defined($LeftImageArray)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "LeftImageArray was null (This happens 1 time during the initial loading)");
        } else {
            $self-&gt;{logUtil}-&gt;putF("LeftImageArray found", $self, $self-&gt;{commonStrings}-&gt;{INIT});
        }
        my $LeftAnimationInterfaceFactoryInterfaceArray = ['org::allbinary::animation::image::LazyImageRotationAnimationFactory'-&gt;new(1, 6, ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'))-&gt;new(do { my $jc = $LeftImageArray-&gt;[0]; $jc }, $LeftImageArray-&gt;[0]-&gt;getWidth(), $LeftImageArray-&gt;[0]-&gt;getHeight(), (0 + $self-&gt;{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehaviorFactory'))-&gt;new(1, 1000), 1))];
        my $LeftProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{LEFT_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($LeftAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{LEFT_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($LeftProceduralAnimationInterfaceFactoryInterfaceArray));
        my $LeftLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), 128, 128);
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{LEFT_RECTANGLE_NAME}, $LeftLayerInfo);
        my $rectangleArrayOfArrays = [map { [(undef) x (360)] } 1 .. (1)];
        my $autoScale = 1.0;
        my $newX = ($LeftLayerInfo-&gt;getWidth() * 1.44 - $LeftLayerInfo-&gt;getWidth()) / 2.0;
        my $newY = ($LeftLayerInfo-&gt;getHeight() * 1.44 - $LeftLayerInfo-&gt;getHeight()) / 2.0;
        my $LeftRotationCollisionMask = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(java::lang::Object::jd2i(($newX * 3.0 * $autoScale)), java::lang::Object::jd2i(($newY * 3.0 * $autoScale))), java::lang::Object::jd2i(((((($LeftLayerInfo-&gt;getWidth() * 3) &amp; 4294967295) ^ 2147483648) - 2147483648) * $autoScale)), java::lang::Object::jd2i(((((($LeftLayerInfo-&gt;getHeight() * 3) &amp; 4294967295) ^ 2147483648) - 2147483648) * $autoScale)));
        for (my $index2 = 0; $index2 &lt; 1; $index2++) {
            for (my $index = 0; $index &lt; 360; $index++) {
                $rectangleArrayOfArrays-&gt;[$index2]-&gt;[$index] = $LeftRotationCollisionMask;
            }
        }
        $self-&gt;addRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{LEFT_ANIMATION_NAME}, $rectangleArrayOfArrays);
}


# throws Exception
sub addRightSpriteAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addRightSpriteAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addRightSpriteAnimations');
        my $RightImageArray = $imageCache-&gt;getHashtableP()-&gt;get($self-&gt;{specialAnimationResources}-&gt;{RIGHT_IMAGE_ARRAY_NAME});
        if (!defined($RightImageArray)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "RightImageArray was null (This happens 1 time during the initial loading)");
        } else {
            $self-&gt;{logUtil}-&gt;putF("RightImageArray found", $self, $self-&gt;{commonStrings}-&gt;{INIT});
        }
        my $RightAnimationInterfaceFactoryInterfaceArray = ['org::allbinary::animation::image::LazyImageRotationAnimationFactory'-&gt;new(1, 7, ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'))-&gt;new(do { my $jc = $RightImageArray-&gt;[0]; $jc }, $RightImageArray-&gt;[0]-&gt;getWidth(), $RightImageArray-&gt;[0]-&gt;getHeight(), (0 + $self-&gt;{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehaviorFactory'))-&gt;new(1, 1000), 1))];
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        my $RightProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{RIGHT_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($RightAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{RIGHT_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($RightProceduralAnimationInterfaceFactoryInterfaceArray));
        my $RightLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), 128, 128);
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{RIGHT_RECTANGLE_NAME}, $RightLayerInfo);
        my $rectangleArrayOfArrays = [map { [(undef) x (360)] } 1 .. (1)];
        my $hackScale = $self-&gt;{scale};
        my $Right1CollisionMask = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(java::lang::Object::jd2i((0.0 * $hackScale)), java::lang::Object::jd2i((0.0 * $hackScale))), java::lang::Object::jd2i(((((((512 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)), java::lang::Object::jd2i(((((((512 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)));
        for (my $index2 = 0; $index2 &lt; 1; $index2++) {
            for (my $index = 0; $index &lt; 360; $index++) {
                $rectangleArrayOfArrays-&gt;[$index2]-&gt;[$index] = $Right1CollisionMask;
            }
        }
        $self-&gt;addRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{RIGHT_ANIMATION_NAME}, $rectangleArrayOfArrays);
}


# throws Exception
sub addFireSpriteAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addFireSpriteAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addFireSpriteAnimations');
        my $FireImageArray = $imageCache-&gt;getHashtableP()-&gt;get($self-&gt;{specialAnimationResources}-&gt;{FIRE_IMAGE_ARRAY_NAME});
        if (!defined($FireImageArray)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "FireImageArray was null (This happens 1 time during the initial loading)");
        } else {
            $self-&gt;{logUtil}-&gt;putF("FireImageArray found", $self, $self-&gt;{commonStrings}-&gt;{INIT});
        }
        my $FireAnimationInterfaceFactoryInterfaceArray = ['org::allbinary::animation::image::LazyImageRotationAnimationFactory'-&gt;new(1, 8, ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'))-&gt;new(do { my $jc = $FireImageArray-&gt;[0]; $jc }, $FireImageArray-&gt;[0]-&gt;getWidth(), $FireImageArray-&gt;[0]-&gt;getHeight(), (0 + $self-&gt;{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehaviorFactory'))-&gt;new(1, 1000), 1))];
        my $FireProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{FIRE_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($FireAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{FIRE_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($FireProceduralAnimationInterfaceFactoryInterfaceArray));
        my $FireLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), 128, 128);
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{FIRE_RECTANGLE_NAME}, $FireLayerInfo);
        my $rectangleArrayOfArrays = [map { [(undef) x (360)] } 1 .. (1)];
        my $autoScale = 1.0;
        my $newX = ($FireLayerInfo-&gt;getWidth() * 1.44 - $FireLayerInfo-&gt;getWidth()) / 2.0;
        my $newY = ($FireLayerInfo-&gt;getHeight() * 1.44 - $FireLayerInfo-&gt;getHeight()) / 2.0;
        my $FireRotationCollisionMask = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(java::lang::Object::jd2i(($newX * 3.0 * $autoScale)), java::lang::Object::jd2i(($newY * 3.0 * $autoScale))), java::lang::Object::jd2i(((((($FireLayerInfo-&gt;getWidth() * 3) &amp; 4294967295) ^ 2147483648) - 2147483648) * $autoScale)), java::lang::Object::jd2i(((((($FireLayerInfo-&gt;getHeight() * 3) &amp; 4294967295) ^ 2147483648) - 2147483648) * $autoScale)));
        for (my $index2 = 0; $index2 &lt; 1; $index2++) {
            for (my $index = 0; $index &lt; 360; $index++) {
                $rectangleArrayOfArrays-&gt;[$index2]-&gt;[$index] = $FireRotationCollisionMask;
            }
        }
        $self-&gt;addRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{FIRE_ANIMATION_NAME}, $rectangleArrayOfArrays);
}


# throws Exception
sub addScoreTEXTTextObjectAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addScoreTEXTTextObjectAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addScoreTEXTTextObjectAnimations');
        my $ScoreTEXTTextAnimationSize = (int(((((20 * 3) &amp; 4294967295) ^ 2147483648) - 2147483648) / 2));
        my $ScoreTEXTAnimationInterfaceFactoryInterfaceArray = [($java::lang::Object::jloaded{'org::allbinary::animation::text::CustomTextAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::text::CustomTextAnimationFactory'))-&gt;new("SCORE:", $ScoreTEXTTextAnimationSize, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))-&gt;getInstance())];
        my $ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{SCORETEXT_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($ScoreTEXTAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{SCORETEXT_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray));
        my $ScoreTEXTLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), (((($ScoreTEXTTextAnimationSize * (((((12 - 1) &amp; 4294967295) ^ 2147483648) - 2147483648))) &amp; 4294967295) ^ 2147483648) - 2147483648), $ScoreTEXTTextAnimationSize);
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{SCORETEXT_RECTANGLE_NAME}, $ScoreTEXTLayerInfo);
}


# throws Exception
sub addScoreNUMTextObjectAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addScoreNUMTextObjectAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addScoreNUMTextObjectAnimations');
        my $ScoreNUMTextAnimationSize = (int(((((20 * 3) &amp; 4294967295) ^ 2147483648) - 2147483648) / 2));
        my $ScoreNUMAnimationInterfaceFactoryInterfaceArray = [($java::lang::Object::jloaded{'org::allbinary::animation::text::CustomTextAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::text::CustomTextAnimationFactory'))-&gt;new("00000", $ScoreNUMTextAnimationSize, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))-&gt;getInstance())];
        my $ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{SCORENUM_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($ScoreNUMAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{SCORENUM_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray));
        my $ScoreNUMLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), (((($ScoreNUMTextAnimationSize * (((((12 - 1) &amp; 4294967295) ^ 2147483648) - 2147483648))) &amp; 4294967295) ^ 2147483648) - 2147483648), $ScoreNUMTextAnimationSize);
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{SCORENUM_RECTANGLE_NAME}, $ScoreNUMLayerInfo);
}


# throws Exception
sub addUFOSpriteAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addUFOSpriteAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addUFOSpriteAnimations');
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        my $UFOImageArray = $imageCache-&gt;getHashtableP()-&gt;get($self-&gt;{specialAnimationResources}-&gt;{UFO_IMAGE_ARRAY_NAME});
        if (!defined($UFOImageArray)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "UFOImageArray was null (This happens 1 time during the initial loading)");
        } else {
            $self-&gt;{logUtil}-&gt;putF("UFOImageArray found", $self, $self-&gt;{commonStrings}-&gt;{INIT});
        }
        my $UFOAnimationInterfaceFactoryInterfaceArray = ['org::allbinary::animation::image::LazyImageRotationAnimationFactory'-&gt;new(1, 11, ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'))-&gt;new(do { my $jc = $UFOImageArray-&gt;[0]; $jc }, $UFOImageArray-&gt;[0]-&gt;getWidth(), $UFOImageArray-&gt;[0]-&gt;getHeight(), (0 + $self-&gt;{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehaviorFactory'))-&gt;new(1, 1000), 1))];
        my $UFOProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{UFO_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($UFOAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{UFO_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($UFOProceduralAnimationInterfaceFactoryInterfaceArray));
        my $UFOLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), $UFOImageArray-&gt;[0]-&gt;getHeight(), $UFOImageArray-&gt;[0]-&gt;getHeight());
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{UFO_RECTANGLE_NAME}, $UFOLayerInfo);
        my $rectangleArrayOfArrays = [map { [(undef) x (360)] } 1 .. (1)];
        my $hackScale = $self-&gt;{scale};
        my $UFO1CollisionMask = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(java::lang::Object::jd2i((0.0 * $hackScale)), java::lang::Object::jd2i((0.0 * $hackScale))), java::lang::Object::jd2i(((((((64 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)), java::lang::Object::jd2i(((((((64 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)));
        for (my $index2 = 0; $index2 &lt; 1; $index2++) {
            for (my $index = 0; $index &lt; 360; $index++) {
                $rectangleArrayOfArrays-&gt;[$index2]-&gt;[$index] = $UFO1CollisionMask;
            }
        }
        $self-&gt;addRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{UFO_ANIMATION_NAME}, $rectangleArrayOfArrays);
}


# throws Exception
sub addBombSpriteAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addBombSpriteAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addBombSpriteAnimations');
        my $BombImageArray = $imageCache-&gt;getHashtableP()-&gt;get($self-&gt;{specialAnimationResources}-&gt;{BOMB_IMAGE_ARRAY_NAME});
        if (!defined($BombImageArray)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "BombImageArray was null (This happens 1 time during the initial loading)");
        } else {
            $self-&gt;{logUtil}-&gt;putF("BombImageArray found", $self, $self-&gt;{commonStrings}-&gt;{INIT});
        }
        my $BombAnimationInterfaceFactoryInterfaceArray = ['org::allbinary::animation::image::LazyImageRotationAnimationFactory'-&gt;new(1, 12, ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'))-&gt;new(do { my $jc = $BombImageArray-&gt;[0]; $jc }, $BombImageArray-&gt;[0]-&gt;getWidth(), $BombImageArray-&gt;[0]-&gt;getHeight(), (0 + $self-&gt;{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehaviorFactory'))-&gt;new(1, 1000), 1))];
        my $BombProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{BOMB_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($BombAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{BOMB_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($BombProceduralAnimationInterfaceFactoryInterfaceArray));
        my $BombLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), $BombImageArray-&gt;[0]-&gt;getHeight(), $BombImageArray-&gt;[0]-&gt;getHeight());
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{BOMB_RECTANGLE_NAME}, $BombLayerInfo);
        my $rectangleArrayOfArrays = [map { [(undef) x (360)] } 1 .. (1)];
        my $hackScale = $self-&gt;{scale};
        my $Bomb1CollisionMask = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(java::lang::Object::jd2i((0.0 * $hackScale)), java::lang::Object::jd2i((0.0 * $hackScale))), java::lang::Object::jd2i(((((((16 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)), java::lang::Object::jd2i(((((((16 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)));
        for (my $index2 = 0; $index2 &lt; 1; $index2++) {
            for (my $index = 0; $index &lt; 360; $index++) {
                $rectangleArrayOfArrays-&gt;[$index2]-&gt;[$index] = $Bomb1CollisionMask;
            }
        }
        $self-&gt;addRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{BOMB_ANIMATION_NAME}, $rectangleArrayOfArrays);
}


# throws Exception
sub addCountTextObjectAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addCountTextObjectAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addCountTextObjectAnimations');
        my $CountTextAnimationSize = (int(((((20 * 3) &amp; 4294967295) ^ 2147483648) - 2147483648) / 2));
        my $CountAnimationInterfaceFactoryInterfaceArray = [($java::lang::Object::jloaded{'org::allbinary::animation::text::CustomTextAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::text::CustomTextAnimationFactory'))-&gt;new("24", $CountTextAnimationSize, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))-&gt;getInstance())];
        my $CountProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{COUNT_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($CountAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{COUNT_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($CountProceduralAnimationInterfaceFactoryInterfaceArray));
        my $CountLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), (((($CountTextAnimationSize * (((((12 - 1) &amp; 4294967295) ^ 2147483648) - 2147483648))) &amp; 4294967295) ^ 2147483648) - 2147483648), $CountTextAnimationSize);
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{COUNT_RECTANGLE_NAME}, $CountLayerInfo);
}


# throws Exception
sub addBombTextNUMTextObjectAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addBombTextNUMTextObjectAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addBombTextNUMTextObjectAnimations');
        my $BombTextNUMTextAnimationSize = (int(((((20 * 3) &amp; 4294967295) ^ 2147483648) - 2147483648) / 2));
        my $BombTextNUMAnimationInterfaceFactoryInterfaceArray = [($java::lang::Object::jloaded{'org::allbinary::animation::text::CustomTextAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::text::CustomTextAnimationFactory'))-&gt;new("Text", $BombTextNUMTextAnimationSize, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))-&gt;getInstance())];
        my $BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{BOMBTEXTNUM_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($BombTextNUMAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray));
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        my $BombTextNUMLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), (((($BombTextNUMTextAnimationSize * (((((12 - 1) &amp; 4294967295) ^ 2147483648) - 2147483648))) &amp; 4294967295) ^ 2147483648) - 2147483648), $BombTextNUMTextAnimationSize);
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{BOMBTEXTNUM_RECTANGLE_NAME}, $BombTextNUMLayerInfo);
}


# throws Exception
sub addBaseSpriteAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addBaseSpriteAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addBaseSpriteAnimations');
        my $BaseImageArray = $imageCache-&gt;getHashtableP()-&gt;get($self-&gt;{specialAnimationResources}-&gt;{BASE_IMAGE_ARRAY_NAME});
        if (!defined($BaseImageArray)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "BaseImageArray was null (This happens 1 time during the initial loading)");
        } else {
            $self-&gt;{logUtil}-&gt;putF("BaseImageArray found", $self, $self-&gt;{commonStrings}-&gt;{INIT});
        }
        my $BaseAnimationInterfaceFactoryInterfaceArray = ['org::allbinary::animation::image::LazyImageRotationAnimationFactory'-&gt;new(1, 15, ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'))-&gt;new(do { my $jc = $BaseImageArray-&gt;[0]; $jc }, $BaseImageArray-&gt;[0]-&gt;getWidth(), $BaseImageArray-&gt;[0]-&gt;getHeight(), (0 + $self-&gt;{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehaviorFactory'))-&gt;new(1, 1000), 1))];
        my $BaseProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{BASE_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($BaseAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{BASE_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($BaseProceduralAnimationInterfaceFactoryInterfaceArray));
        my $BaseLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), $BaseImageArray-&gt;[0]-&gt;getHeight(), $BaseImageArray-&gt;[0]-&gt;getHeight());
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{BASE_RECTANGLE_NAME}, $BaseLayerInfo);
        my $rectangleArrayOfArrays = [map { [(undef) x (360)] } 1 .. (1)];
        my $hackScale = $self-&gt;{scale};
        my $Base1CollisionMask = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(java::lang::Object::jd2i((0.0 * $hackScale)), java::lang::Object::jd2i((0.0 * $hackScale))), java::lang::Object::jd2i(((((((5 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)), java::lang::Object::jd2i(((((((8 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)));
        for (my $index2 = 0; $index2 &lt; 1; $index2++) {
            for (my $index = 0; $index &lt; 360; $index++) {
                $rectangleArrayOfArrays-&gt;[$index2]-&gt;[$index] = $Base1CollisionMask;
            }
        }
        $self-&gt;addRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{BASE_ANIMATION_NAME}, $rectangleArrayOfArrays);
}


sub isLoadingLevel {
    my ($self, $level) = @_;
    return $self-&gt;SUPER::isLoadingLevel(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::isLoadingLevel');
        if ($level == ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevelFactory'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevelFactory'))-&gt;getInstance()-&gt;{LOAD_GAME}-&gt;getLevel()) {
            return 1;
        } else {
            return $self-&gt;SUPER::isLoadingLevel($level);
        }
}


sub isFeature {
    my ($self) = @_;
    return $self-&gt;SUPER::isFeature(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::isFeature');
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))-&gt;getInstance();
        if ($features-&gt;isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))-&gt;getInstance()-&gt;{IMAGE_GRAPHICS}) &amp;&amp; $features-&gt;isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))-&gt;getInstance()-&gt;{IMAGE_TO_ARRAY_GRAPHICS}) &amp;&amp; !($features-&gt;isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))-&gt;getInstance()-&gt;{OPENGL}))) {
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
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite ();
# lazy: use org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite ();
# lazy: use org::allbinary::animation::IndexedAnimationBehaviorFactory ();
# lazy: use org::allbinary::animation::NullRotationAnimationFactory ();
# lazy: use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::BasicAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::compound::SliderAnimationInterfaceFactory ();
# lazy: use org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimationInterfaceFactory ();
use org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory ();
use org::allbinary::animation::image::LazyImageRotationAnimationFactory ();
# lazy: use org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory ();
# lazy: use org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory ();
# lazy: use org::allbinary::animation::text::CustomTextAnimationFactory ();
# lazy: use org::allbinary::animation::text::CustomTextBoxIndexedAnimationFactory ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationResources ();
# lazy: use org::allbinary::game::resource::ResourceLoadingLevelFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GraphicsFeatureFactory ();
# lazy: use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::LogFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::animation::image::GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
# Generated Code Do Not Modify

package org::allbinary::animation::image::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{specialAnimationResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationResources'))-&gt;getInstance();
    $self-&gt;{scale} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale};
    $self-&gt;{halfScale} = ($self-&gt;{scale}) / 2.0;
    $self-&gt;{scaleTouchButtons} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
    $self-&gt;{animationScale} = 1;
    $self-&gt;{NaN} = 0;
    $self-&gt;{angleIncrement} = 1;
    $self-&gt;{sequenceArray} = [-1];
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'scale', 'halfScale', 'scaleTouchButtons', 'animationScale', 'NaN', 'angleIncrement'} = (0.0, 0.0, 0.0, 0, 0, 0); my $self = $class-&gt;SUPER::new("Game Image Animations", ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))-&gt;getInstance()-&gt;createHashtable(), ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))-&gt;getInstance()-&gt;createHashtable(), ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))-&gt;getInstance()-&gt;createHashtable());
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
            my $gameTickDisplayInfoSingleton = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))-&gt;getInstance();
            $self-&gt;addBackgroundSpriteAnimations($imageCache);
            $self-&gt;addTitleTextObjectAnimations($imageCache);
            $self-&gt;addInstruction1TextObjectAnimations($imageCache);
            $self-&gt;addInstruction2TextObjectAnimations($imageCache);
            $self-&gt;addInstruction1bTextObjectAnimations($imageCache);
            ($java::lang::Object::jloaded{'org::allbinary::animation::image::GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::image::GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'))-&gt;new($self-&gt;getHashtable(), $self-&gt;getRectangleHashtable(), $self-&gt;getRectangleArrayOfArraysHashtable())-&gt;init(-1);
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


# throws Exception
sub addBackgroundSpriteAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addBackgroundSpriteAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addBackgroundSpriteAnimations');
        my $BackgroundImageArray = $imageCache-&gt;getHashtableP()-&gt;get($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_IMAGE_ARRAY_NAME});
        if (!defined($BackgroundImageArray)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "BackgroundImageArray was null (This happens 1 time during the initial loading)");
        } else {
            $self-&gt;{logUtil}-&gt;putF("BackgroundImageArray found", $self, $self-&gt;{commonStrings}-&gt;{INIT});
        }
        my $BackgroundAnimationInterfaceFactoryInterfaceArray = [do {
            package org::allbinary::animation::image::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::AnonymousN68244 { our @ISA = ('org::allbinary::animation::image::LazyImageRotationAnimationFactory', 'java::lang::Object');
            

            sub setInitialScale {
                my ($self, $scaleProperties) = @_;
                my $scaleProperties1 = ($java::lang::Object::jloaded{'org::allbinary::media::ScaleProperties'} // java::lang::Object::jload('org::allbinary::media::ScaleProperties'))-&gt;new();
                $scaleProperties1-&gt;{shouldScale} = $scaleProperties-&gt;{shouldScale};
                $scaleProperties1-&gt;{scaleX} = $scaleProperties-&gt;{scaleX} * 116.0 / 100.0;
                $scaleProperties1-&gt;{scaleY} = $scaleProperties-&gt;{scaleY} * 116.0 / 100.0;
                $scaleProperties1-&gt;{scaleWidth} = int((((($scaleProperties-&gt;{scaleWidth} * 116) &amp; 4294967295) ^ 2147483648) - 2147483648) / 100);
                $scaleProperties1-&gt;{scaleHeight} = int((((($scaleProperties-&gt;{scaleHeight} * 116) &amp; 4294967295) ^ 2147483648) - 2147483648) / 100);
                $self-&gt;SUPER::setInitialScale($scaleProperties1);
            }
            }
            my $anonymous = 'org::allbinary::animation::image::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::AnonymousN68244'-&gt;can('new') ? 'org::allbinary::animation::image::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::AnonymousN68244'-&gt;new(2, 0, ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'))-&gt;new(do { my $jc = $BackgroundImageArray-&gt;[0]; $jc }, $BackgroundImageArray-&gt;[0]-&gt;getWidth(), $BackgroundImageArray-&gt;[0]-&gt;getHeight(), (0 + $self-&gt;{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehaviorFactory'))-&gt;new(1, 1000), 1)) : bless({}, 'org::allbinary::animation::image::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::AnonymousN68244'); $anonymous
        }];
        my $BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($BackgroundAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($BackgroundProceduralAnimationInterfaceFactoryInterfaceArray));
        my $BackgroundLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), 1077, 557);
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_RECTANGLE_NAME}, $BackgroundLayerInfo);
        my $rectangleArrayOfArrays = [map { [(undef) x (360)] } 1 .. (1)];
        my $hackScale = $self-&gt;{scale};
        my $Background1CollisionMask = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(java::lang::Object::jd2i((0.0 * $hackScale)), java::lang::Object::jd2i((0.0 * $hackScale))), java::lang::Object::jd2i(((((((2250 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)), java::lang::Object::jd2i(((((((1500 - 0) &amp; 4294967295) ^ 2147483648) - 2147483648)) * $hackScale)));
        for (my $index2 = 0; $index2 &lt; 1; $index2++) {
            for (my $index = 0; $index &lt; 360; $index++) {
                $rectangleArrayOfArrays-&gt;[$index2]-&gt;[$index] = $Background1CollisionMask;
            }
        }
        $self-&gt;addRectangleArrayOfArrays($self-&gt;{specialAnimationResources}-&gt;{BACKGROUND_ANIMATION_NAME}, $rectangleArrayOfArrays);
}


# throws Exception
sub addTitleTextObjectAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addTitleTextObjectAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addTitleTextObjectAnimations');
        my $TitleTextAnimationSize = (int(((((34 * 3) &amp; 4294967295) ^ 2147483648) - 2147483648) / 2));
        my $TitleAnimationInterfaceFactoryInterfaceArray = [($java::lang::Object::jloaded{'org::allbinary::animation::text::CustomTextAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::text::CustomTextAnimationFactory'))-&gt;new("Mini Space Invaders", $TitleTextAnimationSize, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))-&gt;getInstance())];
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        my $TitleProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{TITLE_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($TitleAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{TITLE_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($TitleProceduralAnimationInterfaceFactoryInterfaceArray));
        my $TitleLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), (((($TitleTextAnimationSize * (((((12 - 1) &amp; 4294967295) ^ 2147483648) - 2147483648))) &amp; 4294967295) ^ 2147483648) - 2147483648), $TitleTextAnimationSize);
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{TITLE_RECTANGLE_NAME}, $TitleLayerInfo);
}


# throws Exception
sub addInstruction1TextObjectAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addInstruction1TextObjectAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addInstruction1TextObjectAnimations');
        my $Instruction1TextAnimationSize = (int(((((20 * 3) &amp; 4294967295) ^ 2147483648) - 2147483648) / 2));
        my $Instruction1AnimationInterfaceFactoryInterfaceArray = [($java::lang::Object::jloaded{'org::allbinary::animation::text::CustomTextAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::text::CustomTextAnimationFactory'))-&gt;new("Desktop - Left, Right to move base, Ctrl or Space to Fire. ", $Instruction1TextAnimationSize, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))-&gt;getInstance())];
        my $Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION1_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($Instruction1AnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION1_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray));
        my $Instruction1LayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), (((($Instruction1TextAnimationSize * (((((12 - 1) &amp; 4294967295) ^ 2147483648) - 2147483648))) &amp; 4294967295) ^ 2147483648) - 2147483648), $Instruction1TextAnimationSize);
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION1_RECTANGLE_NAME}, $Instruction1LayerInfo);
}


# throws Exception
sub addInstruction2TextObjectAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addInstruction2TextObjectAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addInstruction2TextObjectAnimations');
        my $Instruction2TextAnimationSize = (int(((((28 * 3) &amp; 4294967295) ^ 2147483648) - 2147483648) / 2));
        my $Instruction2AnimationInterfaceFactoryInterfaceArray = [($java::lang::Object::jloaded{'org::allbinary::animation::text::CustomTextAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::text::CustomTextAnimationFactory'))-&gt;new("Touch or press any key to start.", $Instruction2TextAnimationSize, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))-&gt;getInstance())];
        my $Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION2_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($Instruction2AnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION2_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray));
        my $Instruction2LayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), (((($Instruction2TextAnimationSize * (((((12 - 1) &amp; 4294967295) ^ 2147483648) - 2147483648))) &amp; 4294967295) ^ 2147483648) - 2147483648), $Instruction2TextAnimationSize);
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION2_RECTANGLE_NAME}, $Instruction2LayerInfo);
}


# throws Exception
sub addInstruction1bTextObjectAnimations {
    my ($self, $imageCache) = @_;
    return $self-&gt;SUPER::addInstruction1bTextObjectAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::addInstruction1bTextObjectAnimations');
        my $Instruction1bTextAnimationSize = (int(((((20 * 3) &amp; 4294967295) ^ 2147483648) - 2147483648) / 2));
        my $Instruction1bAnimationInterfaceFactoryInterfaceArray = [($java::lang::Object::jloaded{'org::allbinary::animation::text::CustomTextAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::text::CustomTextAnimationFactory'))-&gt;new("Mobile - Use touch controls", $Instruction1bTextAnimationSize, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))-&gt;getInstance())];
        my $Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray = [(undef) x (0)];
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION1B_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite'))-&gt;new($Instruction1bAnimationInterfaceFactoryInterfaceArray));
        $self-&gt;add($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME}, ($java::lang::Object::jloaded{'org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'} // java::lang::Object::jload('org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite'))-&gt;new($Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray));
        my $Instruction1bLayerInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($self-&gt;{pointFactory}-&gt;createXY(0, 0), (((($Instruction1bTextAnimationSize * (((((12 - 1) &amp; 4294967295) ^ 2147483648) - 2147483648))) &amp; 4294967295) ^ 2147483648) - 2147483648), $Instruction1bTextAnimationSize);
        $self-&gt;addRectangle($self-&gt;{specialAnimationResources}-&gt;{INSTRUCTION1B_RECTANGLE_NAME}, $Instruction1bLayerInfo);
}


sub isLoadingLevel {
    my ($self, $level) = @_;
    return $self-&gt;SUPER::isLoadingLevel(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::isLoadingLevel');
        if ($level == ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevelFactory'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevelFactory'))-&gt;getInstance()-&gt;{LOAD_GAME}-&gt;getLevel()) {
            return 1;
        } else {
            return $self-&gt;SUPER::isLoadingLevel($level);
        }
}


sub isFeature {
    my ($self) = @_;
    return $self-&gt;SUPER::isFeature(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::isFeature');
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))-&gt;getInstance();
        if ($features-&gt;isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))-&gt;getInstance()-&gt;{IMAGE_GRAPHICS}) &amp;&amp; $features-&gt;isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))-&gt;getInstance()-&gt;{IMAGE_TO_ARRAY_GRAPHICS}) &amp;&amp; !($features-&gt;isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))-&gt;getInstance()-&gt;{OPENGL}))) {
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
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterfaceComposite ();
# lazy: use org::allbinary::animation::BaseAnimationInterfaceFactoryInterfaceComposite ();
# lazy: use org::allbinary::animation::IndexedAnimationBehaviorFactory ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text># lazy: use org::allbinary::animation::NullRotationAnimationFactory ();
# lazy: use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::BasicAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::compound::SliderAnimationInterfaceFactory ();
# lazy: use org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimationInterfaceFactory ();
use org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory ();
use org::allbinary::animation::image::LazyImageRotationAnimationFactory ();
# lazy: use org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory ();
# lazy: use org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory ();
# lazy: use org::allbinary::animation::text::CustomTextAnimationFactory ();
# lazy: use org::allbinary::animation::text::CustomTextBoxIndexedAnimationFactory ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationResources ();
# lazy: use org::allbinary::game::resource::ResourceLoadingLevelFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GraphicsFeatureFactory ();
# lazy: use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::LogFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::animation::image::GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
