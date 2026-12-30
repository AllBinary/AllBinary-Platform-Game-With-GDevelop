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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify

#Layout name=Phase1
package org::allbinary::game::canvas::GD0SpecialAnimationImageResources;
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
    $self-&gt;{platformAssetManager} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::PlatformAssetManager'} // java::lang::Object::jload('org::allbinary::logic::system::PlatformAssetManager'))-&gt;getInstance();
    $self-&gt;{animationInterfaceFactoryInterfaceFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationResources'))-&gt;getInstance();
    $self-&gt;{EnemyImageArrayList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{Invader1Rectangle} = undef unless exists $self-&gt;{Invader1Rectangle};
    $self-&gt;{Invader1ImageArray} = undef unless exists $self-&gt;{Invader1ImageArray};
    $self-&gt;{Invader1ResourceArray} = undef unless exists $self-&gt;{Invader1ResourceArray};
    $self-&gt;{Invader2Rectangle} = undef unless exists $self-&gt;{Invader2Rectangle};
    $self-&gt;{Invader2ImageArray} = undef unless exists $self-&gt;{Invader2ImageArray};
    $self-&gt;{Invader2ResourceArray} = undef unless exists $self-&gt;{Invader2ResourceArray};
    $self-&gt;{Invader3Rectangle} = undef unless exists $self-&gt;{Invader3Rectangle};
    $self-&gt;{Invader3ImageArray} = undef unless exists $self-&gt;{Invader3ImageArray};
    $self-&gt;{Invader3ResourceArray} = undef unless exists $self-&gt;{Invader3ResourceArray};
    $self-&gt;{ShipRectangle} = undef unless exists $self-&gt;{ShipRectangle};
    $self-&gt;{ShipImageArray} = undef unless exists $self-&gt;{ShipImageArray};
    $self-&gt;{ShipResourceArray} = undef unless exists $self-&gt;{ShipResourceArray};
    $self-&gt;{BackgroundRectangle} = undef unless exists $self-&gt;{BackgroundRectangle};
    $self-&gt;{BackgroundImageArray} = undef unless exists $self-&gt;{BackgroundImageArray};
    $self-&gt;{BackgroundResourceArray} = undef unless exists $self-&gt;{BackgroundResourceArray};
    $self-&gt;{BulletRectangle} = undef unless exists $self-&gt;{BulletRectangle};
    $self-&gt;{BulletImageArray} = undef unless exists $self-&gt;{BulletImageArray};
    $self-&gt;{BulletResourceArray} = undef unless exists $self-&gt;{BulletResourceArray};
    $self-&gt;{LeftRectangle} = undef unless exists $self-&gt;{LeftRectangle};
    $self-&gt;{LeftImageArray} = undef unless exists $self-&gt;{LeftImageArray};
    $self-&gt;{LeftResourceArray} = undef unless exists $self-&gt;{LeftResourceArray};
    $self-&gt;{RightRectangle} = undef unless exists $self-&gt;{RightRectangle};
    $self-&gt;{RightImageArray} = undef unless exists $self-&gt;{RightImageArray};
    $self-&gt;{RightResourceArray} = undef unless exists $self-&gt;{RightResourceArray};
    $self-&gt;{FireRectangle} = undef unless exists $self-&gt;{FireRectangle};
    $self-&gt;{FireImageArray} = undef unless exists $self-&gt;{FireImageArray};
    $self-&gt;{FireResourceArray} = undef unless exists $self-&gt;{FireResourceArray};
    $self-&gt;{ScoreTEXTRectangle} = undef unless exists $self-&gt;{ScoreTEXTRectangle};
    $self-&gt;{ScoreNUMRectangle} = undef unless exists $self-&gt;{ScoreNUMRectangle};
    $self-&gt;{UFORectangle} = undef unless exists $self-&gt;{UFORectangle};
    $self-&gt;{UFOImageArray} = undef unless exists $self-&gt;{UFOImageArray};
    $self-&gt;{UFOResourceArray} = undef unless exists $self-&gt;{UFOResourceArray};
    $self-&gt;{BombRectangle} = undef unless exists $self-&gt;{BombRectangle};
    $self-&gt;{BombImageArray} = undef unless exists $self-&gt;{BombImageArray};
    $self-&gt;{BombResourceArray} = undef unless exists $self-&gt;{BombResourceArray};
    $self-&gt;{CountRectangle} = undef unless exists $self-&gt;{CountRectangle};
    $self-&gt;{BombTextNUMRectangle} = undef unless exists $self-&gt;{BombTextNUMRectangle};
    $self-&gt;{BaseRectangle} = undef unless exists $self-&gt;{BaseRectangle};
    $self-&gt;{BaseImageArray} = undef unless exists $self-&gt;{BaseImageArray};
    $self-&gt;{BaseResourceArray} = undef unless exists $self-&gt;{BaseResourceArray};
}


# throws Exception
sub getInstanceOrCreate {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0SpecialAnimationImageResources::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0SpecialAnimationImageResources::instance = 'org::allbinary::game::canvas::GD0SpecialAnimationImageResources'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0SpecialAnimationImageResources::instance;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GD0SpecialAnimationImageResources::instance;
}


sub getEnemyWidth {
    my ($self, $createIndex) = @_;
    return $self-&gt;SUPER::getEnemyWidth(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getEnemyWidth');
        return int((($self-&gt;{EnemyImageArrayList}-&gt;get($createIndex))-&gt;[0]-&gt;getWidth()));
}


sub getEnemyHeight {
    my ($self, $createIndex) = @_;
    return $self-&gt;SUPER::getEnemyHeight(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getEnemyHeight');
        return int((($self-&gt;{EnemyImageArrayList}-&gt;get($createIndex))-&gt;[0]-&gt;getHeight()));
}


sub Invader1Width {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::Invader1Width(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::Invader1Width');
        return (((($self-&gt;{Invader1ImageArray}-&gt;[$index]-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub Invader1Height {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::Invader1Height(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::Invader1Height');
        return (((($self-&gt;{Invader1ImageArray}-&gt;[$index]-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub Invader2Width {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::Invader2Width(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::Invader2Width');
        return (((($self-&gt;{Invader2ImageArray}-&gt;[$index]-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub Invader2Height {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::Invader2Height(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::Invader2Height');
        return (((($self-&gt;{Invader2ImageArray}-&gt;[$index]-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub Invader3Width {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::Invader3Width(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::Invader3Width');
        return (((($self-&gt;{Invader3ImageArray}-&gt;[$index]-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub Invader3Height {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::Invader3Height(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::Invader3Height');
        return (((($self-&gt;{Invader3ImageArray}-&gt;[$index]-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub ShipWidth {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::ShipWidth(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::ShipWidth');
        return (((($self-&gt;{ShipImageArray}-&gt;[$index]-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub ShipHeight {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::ShipHeight(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::ShipHeight');
        return (((($self-&gt;{ShipImageArray}-&gt;[$index]-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub BackgroundWidth {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::BackgroundWidth(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::BackgroundWidth');
        return (((($self-&gt;{BackgroundImageArray}-&gt;[$index]-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub BackgroundHeight {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::BackgroundHeight(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::BackgroundHeight');
        return (((($self-&gt;{BackgroundImageArray}-&gt;[$index]-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub BulletWidth {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::BulletWidth(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::BulletWidth');
        return (((($self-&gt;{BulletImageArray}-&gt;[$index]-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub BulletHeight {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::BulletHeight(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::BulletHeight');
        return (((($self-&gt;{BulletImageArray}-&gt;[$index]-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub LeftWidth {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::LeftWidth(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::LeftWidth');
        return (((($self-&gt;{LeftImageArray}-&gt;[$index]-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub LeftHeight {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::LeftHeight(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::LeftHeight');
        return (((($self-&gt;{LeftImageArray}-&gt;[$index]-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>}


sub RightWidth {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::RightWidth(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::RightWidth');
        return (((($self-&gt;{RightImageArray}-&gt;[$index]-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub RightHeight {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::RightHeight(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::RightHeight');
        return (((($self-&gt;{RightImageArray}-&gt;[$index]-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub FireWidth {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::FireWidth(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::FireWidth');
        return (((($self-&gt;{FireImageArray}-&gt;[$index]-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub FireHeight {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::FireHeight(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::FireHeight');
        return (((($self-&gt;{FireImageArray}-&gt;[$index]-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub UFOWidth {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::UFOWidth(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::UFOWidth');
        return (((($self-&gt;{UFOImageArray}-&gt;[$index]-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub UFOHeight {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::UFOHeight(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::UFOHeight');
        return (((($self-&gt;{UFOImageArray}-&gt;[$index]-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub BombWidth {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::BombWidth(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::BombWidth');
        return (((($self-&gt;{BombImageArray}-&gt;[$index]-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub BombHeight {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::BombHeight(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::BombHeight');
        return (((($self-&gt;{BombImageArray}-&gt;[$index]-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub BaseWidth {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::BaseWidth(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::BaseWidth');
        return (((($self-&gt;{BaseImageArray}-&gt;[$index]-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub BaseHeight {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::BaseHeight(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::BaseHeight');
        return (((($self-&gt;{BaseImageArray}-&gt;[$index]-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648);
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
        $self-&gt;{Invader1ResourceArray} = [$self-&gt;{gdResources}-&gt;{A18_25_SPACE_SHIPS_05}];
        my $Invader1Image0 = $self-&gt;{imageCache}-&gt;getWithKey($self-&gt;{Invader1ResourceArray}-&gt;[0]);
        $self-&gt;{Invader1ImageArray} = [$Invader1Image0];
        $hashTable-&gt;put($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;{INVADER1_IMAGE_ARRAY_NAME}, $self-&gt;{Invader1ImageArray});
        $self-&gt;{Invader1Rectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, $self-&gt;{Invader1ImageArray}-&gt;[0]-&gt;getWidth(), $self-&gt;{Invader1ImageArray}-&gt;[0]-&gt;getHeight());
        $self-&gt;{Invader2ResourceArray} = [$self-&gt;{gdResources}-&gt;{A18_25_SPACE_SHIPS_29}];
        my $Invader2Image0 = $self-&gt;{imageCache}-&gt;getWithKey($self-&gt;{Invader2ResourceArray}-&gt;[0]);
        $self-&gt;{Invader2ImageArray} = [$Invader2Image0];
        $hashTable-&gt;put($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;{INVADER2_IMAGE_ARRAY_NAME}, $self-&gt;{Invader2ImageArray});
        $self-&gt;{Invader2Rectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, $self-&gt;{Invader2ImageArray}-&gt;[0]-&gt;getWidth(), $self-&gt;{Invader2ImageArray}-&gt;[0]-&gt;getHeight());
        $self-&gt;{Invader3ResourceArray} = [$self-&gt;{gdResources}-&gt;{A18_25_SPACE_SHIPS_44}];
        my $Invader3Image0 = $self-&gt;{imageCache}-&gt;getWithKey($self-&gt;{Invader3ResourceArray}-&gt;[0]);
        $self-&gt;{Invader3ImageArray} = [$Invader3Image0];
        $hashTable-&gt;put($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;{INVADER3_IMAGE_ARRAY_NAME}, $self-&gt;{Invader3ImageArray});
        $self-&gt;{Invader3Rectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, $self-&gt;{Invader3ImageArray}-&gt;[0]-&gt;getWidth(), $self-&gt;{Invader3ImageArray}-&gt;[0]-&gt;getHeight());
        $self-&gt;{ShipResourceArray} = [$self-&gt;{gdResources}-&gt;{PLAYER_18_25_SPACE_SHIPS_46}];
        my $ShipImage0 = $self-&gt;{imageCache}-&gt;getWithKey($self-&gt;{ShipResourceArray}-&gt;[0]);
        $self-&gt;{ShipImageArray} = [$ShipImage0];
        $hashTable-&gt;put($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;{SHIP_IMAGE_ARRAY_NAME}, $self-&gt;{ShipImageArray});
        $self-&gt;{ShipRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, $self-&gt;{ShipImageArray}-&gt;[0]-&gt;getWidth(), $self-&gt;{ShipImageArray}-&gt;[0]-&gt;getHeight());
        $self-&gt;{BackgroundResourceArray} = [$self-&gt;{gdResources}-&gt;{BG_2}];
        my $BackgroundImage0 = $self-&gt;{imageCache}-&gt;getWithKey($self-&gt;{BackgroundResourceArray}-&gt;[0]);
        $self-&gt;{BackgroundImageArray} = [$BackgroundImage0];
        $hashTable-&gt;put($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;{BACKGROUND_IMAGE_ARRAY_NAME}, $self-&gt;{BackgroundImageArray});
        $self-&gt;{BackgroundRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, $self-&gt;{BackgroundImageArray}-&gt;[0]-&gt;getWidth(), $self-&gt;{BackgroundImageArray}-&gt;[0]-&gt;getHeight());
        $self-&gt;{BulletResourceArray} = [$self-&gt;{gdResources}-&gt;{LASER}];
        my $BulletImage0 = $self-&gt;{imageCache}-&gt;getWithKey($self-&gt;{BulletResourceArray}-&gt;[0]);
        $self-&gt;{BulletImageArray} = [$BulletImage0];
        $hashTable-&gt;put($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;{BULLET_IMAGE_ARRAY_NAME}, $self-&gt;{BulletImageArray});
        $self-&gt;{BulletRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, $self-&gt;{BulletImageArray}-&gt;[0]-&gt;getWidth(), $self-&gt;{BulletImageArray}-&gt;[0]-&gt;getHeight());
        $self-&gt;{LeftResourceArray} = [$self-&gt;{gdResources}-&gt;{LEFT}];
        my $LeftImage0 = $self-&gt;{imageCache}-&gt;getWithKey($self-&gt;{LeftResourceArray}-&gt;[0]);
        $self-&gt;{LeftImageArray} = [$LeftImage0];
        $hashTable-&gt;put($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;{LEFT_IMAGE_ARRAY_NAME}, $self-&gt;{LeftImageArray});
        $self-&gt;{LeftRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, $self-&gt;{LeftImageArray}-&gt;[0]-&gt;getWidth(), $self-&gt;{LeftImageArray}-&gt;[0]-&gt;getHeight());
        $self-&gt;{RightResourceArray} = [$self-&gt;{gdResources}-&gt;{RIGHT}];
        my $RightImage0 = $self-&gt;{imageCache}-&gt;getWithKey($self-&gt;{RightResourceArray}-&gt;[0]);
        $self-&gt;{RightImageArray} = [$RightImage0];
        $hashTable-&gt;put($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;{RIGHT_IMAGE_ARRAY_NAME}, $self-&gt;{RightImageArray});
        $self-&gt;{RightRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, $self-&gt;{RightImageArray}-&gt;[0]-&gt;getWidth(), $self-&gt;{RightImageArray}-&gt;[0]-&gt;getHeight());
        $self-&gt;{FireResourceArray} = [$self-&gt;{gdResources}-&gt;{FIRE}];
        my $FireImage0 = $self-&gt;{imageCache}-&gt;getWithKey($self-&gt;{FireResourceArray}-&gt;[0]);
        $self-&gt;{FireImageArray} = [$FireImage0];
        $hashTable-&gt;put($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;{FIRE_IMAGE_ARRAY_NAME}, $self-&gt;{FireImageArray});
        $self-&gt;{FireRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, $self-&gt;{FireImageArray}-&gt;[0]-&gt;getWidth(), $self-&gt;{FireImageArray}-&gt;[0]-&gt;getHeight());
        $self-&gt;{ScoreTEXTRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, 0, 0);
        $self-&gt;{ScoreNUMRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, 0, 0);
        $self-&gt;{UFOResourceArray} = [$self-&gt;{gdResources}-&gt;{SPACESTATION_002}];
        my $UFOImage0 = $self-&gt;{imageCache}-&gt;getWithKey($self-&gt;{UFOResourceArray}-&gt;[0]);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        $self-&gt;{UFOImageArray} = [$UFOImage0];
        $hashTable-&gt;put($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;{UFO_IMAGE_ARRAY_NAME}, $self-&gt;{UFOImageArray});
        $self-&gt;{UFORectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, $self-&gt;{UFOImageArray}-&gt;[0]-&gt;getWidth(), $self-&gt;{UFOImageArray}-&gt;[0]-&gt;getHeight());
        $self-&gt;{BombResourceArray} = [$self-&gt;{gdResources}-&gt;{BOMB}];
        my $BombImage0 = $self-&gt;{imageCache}-&gt;getWithKey($self-&gt;{BombResourceArray}-&gt;[0]);
        $self-&gt;{BombImageArray} = [$BombImage0];
        $hashTable-&gt;put($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;{BOMB_IMAGE_ARRAY_NAME}, $self-&gt;{BombImageArray});
        $self-&gt;{BombRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, $self-&gt;{BombImageArray}-&gt;[0]-&gt;getWidth(), $self-&gt;{BombImageArray}-&gt;[0]-&gt;getHeight());
        $self-&gt;{CountRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, 0, 0);
        $self-&gt;{BombTextNUMRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, 0, 0);
        $self-&gt;{BaseResourceArray} = [$self-&gt;{gdResources}-&gt;{BASE}];
        my $BaseImage0 = $self-&gt;{imageCache}-&gt;getWithKey($self-&gt;{BaseResourceArray}-&gt;[0]);
        $self-&gt;{BaseImageArray} = [$BaseImage0];
        $hashTable-&gt;put($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;{BASE_IMAGE_ARRAY_NAME}, $self-&gt;{BaseImageArray});
        $self-&gt;{BaseRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, $self-&gt;{BaseImageArray}-&gt;[0]-&gt;getWidth(), $self-&gt;{BaseImageArray}-&gt;[0]-&gt;getHeight());
        $self-&gt;{EnemyImageArrayList}-&gt;add($self-&gt;{Invader1ImageArray});
        $self-&gt;{EnemyImageArrayList}-&gt;add($self-&gt;{Invader2ImageArray});
        $self-&gt;{EnemyImageArrayList}-&gt;add($self-&gt;{Invader3ImageArray});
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
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationResources ();
# lazy: use org::allbinary::game::gd::resource::GDResources ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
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

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify

#Layout name=Title
package org::allbinary::game::canvas::GD1SpecialAnimationImageResources;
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
    $self-&gt;{platformAssetManager} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::PlatformAssetManager'} // java::lang::Object::jload('org::allbinary::logic::system::PlatformAssetManager'))-&gt;getInstance();
    $self-&gt;{animationInterfaceFactoryInterfaceFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationResources'))-&gt;getInstance();
    $self-&gt;{BackgroundRectangle} = undef unless exists $self-&gt;{BackgroundRectangle};
    $self-&gt;{BackgroundImageArray} = undef unless exists $self-&gt;{BackgroundImageArray};
    $self-&gt;{BackgroundResourceArray} = undef unless exists $self-&gt;{BackgroundResourceArray};
    $self-&gt;{TitleRectangle} = undef unless exists $self-&gt;{TitleRectangle};
    $self-&gt;{Instruction1Rectangle} = undef unless exists $self-&gt;{Instruction1Rectangle};
    $self-&gt;{Instruction2Rectangle} = undef unless exists $self-&gt;{Instruction2Rectangle};
    $self-&gt;{Instruction1bRectangle} = undef unless exists $self-&gt;{Instruction1bRectangle};
}


# throws Exception
sub getInstanceOrCreate {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1SpecialAnimationImageResources::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1SpecialAnimationImageResources::instance = 'org::allbinary::game::canvas::GD1SpecialAnimationImageResources'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD1SpecialAnimationImageResources::instance;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GD1SpecialAnimationImageResources::instance;
}


sub BackgroundWidth {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::BackgroundWidth(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::BackgroundWidth');
        return (((($self-&gt;{BackgroundImageArray}-&gt;[$index]-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648);
}


sub BackgroundHeight {
    my ($self, $index) = @_;
    return $self-&gt;SUPER::BackgroundHeight(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::BackgroundHeight');
        return (((($self-&gt;{BackgroundImageArray}-&gt;[$index]-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648);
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
        $self-&gt;{BackgroundResourceArray} = [$self-&gt;{gdResources}-&gt;{BG_2}];
        my $BackgroundImage0 = $self-&gt;{imageCache}-&gt;getWithKey($self-&gt;{BackgroundResourceArray}-&gt;[0]);
        $self-&gt;{BackgroundImageArray} = [$BackgroundImage0];
        $hashTable-&gt;put($self-&gt;{animationInterfaceFactoryInterfaceFactory}-&gt;{BACKGROUND_IMAGE_ARRAY_NAME}, $self-&gt;{BackgroundImageArray});
        $self-&gt;{BackgroundRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, $self-&gt;{BackgroundImageArray}-&gt;[0]-&gt;getWidth(), $self-&gt;{BackgroundImageArray}-&gt;[0]-&gt;getHeight());
        $self-&gt;{TitleRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, 0, 0);
        $self-&gt;{Instruction1Rectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, 0, 0);
        $self-&gt;{Instruction2Rectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, 0, 0);
        $self-&gt;{Instruction1bRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new($pointFactory-&gt;{ZERO_ZERO}, 0, 0);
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
# lazy: use org::allbinary::game::canvas::GD1LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationResources ();
# lazy: use org::allbinary::game::gd::resource::GDResources ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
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

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
