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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutTouchImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
# Generated Code Do Not Modify

#Layout name=Phase1
package org::allbinary::game::canvas::GD0SpecialAnimationTouchImageResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{imageCopyUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCopyUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCopyUtil'))-&gt;getInstance();
    $self-&gt;{imageScaleUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageScaleUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageScaleUtil'))-&gt;getInstance();
    $self-&gt;{imageCache} = ($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))-&gt;getInstance();
    $self-&gt;{gdResources} = ($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDResources'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDResources'))-&gt;getInstance();
    $self-&gt;{animationInterfaceFactoryInterfaceFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationResources'))-&gt;getInstance();
}


# throws Exception
sub getInstanceOrCreate {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0SpecialAnimationTouchImageResources::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0SpecialAnimationTouchImageResources::instance = 'org::allbinary::game::canvas::GD0SpecialAnimationTouchImageResources'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0SpecialAnimationTouchImageResources::instance;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GD0SpecialAnimationTouchImageResources::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))-&gt;getInstance());
    _init_fields($self);
        # super(...) made $self above
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        my $pointFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
        my $hashTable = $self-&gt;{imageCache}-&gt;getHashtableP();
        my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
        my $scaleLayout = 1;
        my $scaleTouchButtons = 1.0;
        my $size = 0;
    return $self;
}


sub validateSprites {
    my ($self, $name, $resourceArray, $imageArray) = @_;
    return $self-&gt;SUPER::validateSprites(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::validateSprites');
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance();
        my $size = scalar(@{$imageArray});
        my $image = undef;
        for (my $index = 0; $index &lt; $size; $index++) {
            $image = $imageArray-&gt;[$index];
            if ($image-&gt;getWidth() &gt; $image-&gt;getHeight() &amp;&amp; do { use integer; $image-&gt;getWidth() % $image-&gt;getHeight() } != 0) {
                $self-&gt;{logUtil}-&gt;put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new()-&gt;appendint($index)-&gt;append($name)-&gt;appendint($image-&gt;getWidth())-&gt;append($commonSeps-&gt;{COLON})-&gt;appendint($image-&gt;getHeight())), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, java::lang::Throwable::jnew('java::lang::Exception'));
            }
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::gd::resource::GDResources ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::image::opengles::OpenGLImageCacheFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::PlatformAssetManager ();
# lazy: use org::allbinary::media::image::ImageCopyUtil ();
# lazy: use org::allbinary::media::image::ImageScaleUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationResources ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
# Generated Code Do Not Modify

#Layout name=Title
package org::allbinary::game::canvas::GD1SpecialAnimationTouchImageResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{imageCopyUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCopyUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCopyUtil'))-&gt;getInstance();
    $self-&gt;{imageScaleUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageScaleUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageScaleUtil'))-&gt;getInstance();
    $self-&gt;{imageCache} = ($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))-&gt;getInstance();
    $self-&gt;{gdResources} = ($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDResources'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDResources'))-&gt;getInstance();
    $self-&gt;{animationInterfaceFactoryInterfaceFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationResources'))-&gt;getInstance();
}


# throws Exception
sub getInstanceOrCreate {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1SpecialAnimationTouchImageResources::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1SpecialAnimationTouchImageResources::instance = 'org::allbinary::game::canvas::GD1SpecialAnimationTouchImageResources'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD1SpecialAnimationTouchImageResources::instance;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GD1SpecialAnimationTouchImageResources::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))-&gt;getInstance());
    _init_fields($self);
        # super(...) made $self above
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        my $pointFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
        my $hashTable = $self-&gt;{imageCache}-&gt;getHashtableP();
        my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1LayoutUtil'))-&gt;getInstance()-&gt;{scale};
        my $scaleLayout = 1;
        my $scaleTouchButtons = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))-&gt;getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);
        my $size = 0;
    return $self;
}


sub validateSprites {
    my ($self, $name, $resourceArray, $imageArray) = @_;
    return $self-&gt;SUPER::validateSprites(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::validateSprites');
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))-&gt;getInstance();
        my $size = scalar(@{$imageArray});
        my $image = undef;
        for (my $index = 0; $index &lt; $size; $index++) {
            $image = $imageArray-&gt;[$index];
            if ($image-&gt;getWidth() &gt; $image-&gt;getHeight() &amp;&amp; do { use integer; $image-&gt;getWidth() % $image-&gt;getHeight() } != 0) {
                $self-&gt;{logUtil}-&gt;put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new()-&gt;appendint($index)-&gt;append($name)-&gt;appendint($image-&gt;getWidth())-&gt;append($commonSeps-&gt;{COLON})-&gt;appendint($image-&gt;getHeight())), $self, $self-&gt;{commonStrings}-&gt;{PROCESS}, java::lang::Throwable::jnew('java::lang::Exception'));
            }
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::gd::resource::GDResources ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::image::opengles::OpenGLImageCacheFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::PlatformAssetManager ();
# lazy: use org::allbinary::media::image::ImageCopyUtil ();
# lazy: use org::allbinary::media::image::ImageScaleUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationResources ();
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
