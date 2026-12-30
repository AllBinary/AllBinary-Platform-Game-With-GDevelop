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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomMaskCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify

package org::allbinary::game::layer::special::GDCustomMaskCollidableBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::collision::CollidableBaseBehavior';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{rectangleCollisionUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))-&gt;getInstance();
    $self-&gt;{conditionWIthGroupActions} = undef unless exists $self-&gt;{conditionWIthGroupActions};
    $self-&gt;{COLLISION_MASK_COLOR} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))-&gt;getInstance()-&gt;{YELLOW};
    $self-&gt;{basicColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorSetUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorSetUtil'))-&gt;getInstance();
}


sub new {
    my ($class, $collidableBehavior, $collidable) = @_;
    my $self = $class-&gt;SUPER::new($collidable);
    _init_fields($self);
        # super(...) made $self above
        $self-&gt;{conditionWIthGroupActions} = $collidableBehavior;
    return $self;
}


sub update {
    my ($self) = @_;
    return $self-&gt;SUPER::update(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::update');
        die java::lang::Throwable::jnew('java::lang::RuntimeException', $self-&gt;{commonStrings}-&gt;{NOT_IMPLEMENTED});
}


sub isCollision {
    my ($self, $ownerLayer, $collisionLayer) = @_;
    return $self-&gt;SUPER::isCollision(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::isCollision');
        if (java::lang::Object::jsame($ownerLayer, $collisionLayer)
            ) {
            return 0;
        }
        my $gameGlobals = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
        my $customGameLayer = ($collisionLayer);
        my $collisionMaskCustomGameLayer2 = $ownerLayer;
        my $frame = $collisionMaskCustomGameLayer2-&gt;getIndexedAnimationInterface()-&gt;getFrame();
        my $ownerMaskRectangle = $collisionMaskCustomGameLayer2-&gt;{rectangleArrayOfArrays}-&gt;[$collisionMaskCustomGameLayer2-&gt;{gdObject}-&gt;{animation}]-&gt;[$frame];
        my $ownerMaskPoint = $ownerMaskRectangle-&gt;getPoint();
        my $ownerViewPosition = $ownerLayer-&gt;getViewPosition();
        my $ownerViewX = $ownerViewPosition-&gt;getX();
        my $ownerViewY = $ownerViewPosition-&gt;getY();
        my $viewPosition = $customGameLayer-&gt;getViewPosition();
        my $viewX = $viewPosition-&gt;getX();
        my $viewY = $viewPosition-&gt;getY();
        if ($customGameLayer-&gt;hasCollisionMask()) {
            my $frame2 = $customGameLayer-&gt;getIndexedAnimationInterface()-&gt;getFrame();
            my $maskRectangle = $customGameLayer-&gt;{rectangleArrayOfArrays}-&gt;[$customGameLayer-&gt;{gdObject}-&gt;{animation}]-&gt;[$frame2];
            my $maskPoint = $maskRectangle-&gt;getPoint();
            return $self-&gt;{rectangleCollisionUtil}-&gt;isCollision((((($ownerViewX + $ownerMaskPoint-&gt;getX()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($ownerViewY + $ownerMaskPoint-&gt;getY()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($ownerViewX + $ownerMaskPoint-&gt;getX() + $ownerMaskRectangle-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($ownerViewY + $ownerMaskPoint-&gt;getY() + $ownerMaskRectangle-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($viewX + $maskPoint-&gt;getX()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($viewY + $maskPoint-&gt;getY()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($viewX + $maskPoint-&gt;getX() + $maskRectangle-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($viewY + $maskPoint-&gt;getY() + $maskRectangle-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648));
        } else {
            return $self-&gt;{rectangleCollisionUtil}-&gt;isCollision((((($ownerViewX + $ownerMaskPoint-&gt;getX()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($ownerViewY + $ownerMaskPoint-&gt;getY()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($ownerViewX + $ownerMaskPoint-&gt;getX() + $ownerMaskRectangle-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($ownerViewY + $ownerMaskPoint-&gt;getY() + $ownerMaskRectangle-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648), $viewX, $viewY, (((($viewX + $customGameLayer-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($viewY + $customGameLayer-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub isCollision2 {
    my ($self, $ownerLayer, $collisionLayer) = @_;
    return $self-&gt;SUPER::isCollision2(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::isCollision2');
        if (java::lang::Object::jsame($ownerLayer, $collisionLayer)
            ) {
            return 0;
        }
        my $customGameLayer = ($collisionLayer);
        if (($customGameLayer-&gt;getCollidableInferface())-&gt;{conditionWIthGroupActions}-&gt;{groupWithActionsList}-&gt;size() &gt; 0) {
            if (!java::lang::Object::jsame(do { my $jc = $ownerLayer-&gt;getGroupInterface()-&gt;[0]; $jc }, $collisionLayer-&gt;getGroupInterface()-&gt;[0])
            ) {
                my $collisionMackCustomGameLayer = $ownerLayer;
                my $frame = $collisionMackCustomGameLayer-&gt;getIndexedAnimationInterface()-&gt;getFrame();
                my $ownerMaskRectangle = $collisionMackCustomGameLayer-&gt;{rectangleArrayOfArrays}-&gt;[$collisionMackCustomGameLayer-&gt;{gdObject}-&gt;{animation}]-&gt;[$frame];
                my $ownerMaskPoint = $ownerMaskRectangle-&gt;getPoint();
                my $ownerViewPosition = $ownerLayer-&gt;getViewPosition();
                my $ownerViewX = $ownerViewPosition-&gt;getX();
                my $ownerViewY = $ownerViewPosition-&gt;getY();
                my $viewPosition = $customGameLayer-&gt;getViewPosition();
                my $viewX = $viewPosition-&gt;getX();
                my $viewY = $viewPosition-&gt;getY();
                if ($customGameLayer-&gt;hasCollisionMask()) {
                    my $frame2 = $customGameLayer-&gt;getIndexedAnimationInterface()-&gt;getFrame();
                    my $maskRectangle = $customGameLayer-&gt;{rectangleArrayOfArrays}-&gt;[$customGameLayer-&gt;{gdObject}-&gt;{animation}]-&gt;[$frame2];
                    my $maskPoint = $maskRectangle-&gt;getPoint();
                    return $self-&gt;{rectangleCollisionUtil}-&gt;isCollision((((($ownerViewX + $ownerMaskPoint-&gt;getX()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($ownerViewY + $ownerMaskPoint-&gt;getY()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($ownerViewX + $ownerMaskPoint-&gt;getX() + $ownerMaskRectangle-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($ownerViewY + $ownerMaskPoint-&gt;getY() + $ownerMaskRectangle-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($viewX + $maskPoint-&gt;getX()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($viewY + $maskPoint-&gt;getY()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($viewX + $maskPoint-&gt;getX() + $maskRectangle-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($viewY + $maskPoint-&gt;getY() + $maskRectangle-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648));
                } else {
                    return $self-&gt;{rectangleCollisionUtil}-&gt;isCollision((((($ownerViewX + $ownerMaskPoint-&gt;getX()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($ownerViewY + $ownerMaskPoint-&gt;getY()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($ownerViewX + $ownerMaskPoint-&gt;getX() + $ownerMaskRectangle-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($ownerViewY + $ownerMaskPoint-&gt;getY() + $ownerMaskRectangle-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648), $viewX, $viewY, (((($viewX + $customGameLayer-&gt;getWidth()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($viewY + $customGameLayer-&gt;getHeight()) &amp; 4294967295) ^ 2147483648) - 2147483648));
                }
            }
        } else {
        }
        return 0;
}


# throws Exception
sub collide {
    my ($self, $ownerLayer, $collisionLayer) = @_;
    return $self-&gt;SUPER::collide(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::collide');
        if (($collisionLayer)-&gt;isDestroyed()) {
            return;
        }
        if (($ownerLayer)-&gt;isDestroyed()) {
            return;
        }
        if ($self-&gt;{conditionWIthGroupActions}-&gt;{groupWithActionsList}-&gt;size() &gt; 0) {
            my $groupInterfaceArray = $collisionLayer-&gt;getGroupInterface();
            my $size = scalar(@{$groupInterfaceArray});
            my $indexOfGroup = 0;
            my $node = undef;
            for (my $index = 0; $index &lt; $size; $index++) {
                $indexOfGroup = $self-&gt;{conditionWIthGroupActions}-&gt;{groupWithActionsList}-&gt;indexOf($groupInterfaceArray-&gt;[$index]);
                if ($indexOfGroup &gt;= 0) {
                    $node = ($self-&gt;{conditionWIthGroupActions}-&gt;{actionForGroupsList}-&gt;get($indexOfGroup));
                    if (1) {
                        die java::lang::Throwable::jnew('java::lang::RuntimeException');
                    }
                    my $tempGameLayerUtil = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::TempGameLayerUtil'} // java::lang::Object::jload('org::allbinary::game::layer::special::TempGameLayerUtil'))-&gt;getInstance();
                    $tempGameLayerUtil-&gt;clear();
                    $tempGameLayerUtil-&gt;{gameLayerArray}-&gt;[0] = $ownerLayer;
                    $tempGameLayerUtil-&gt;{gameLayerArray}-&gt;[1] = $collisionLayer;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                    $tempGameLayerUtil-&gt;clear2();
                }
            }
        } else {
        }
}


sub isCollisionInterface {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self-&gt;SUPER::isCollisionInterface(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::game::collision::CollidableInterfaceCompositeInterface'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::isCollisionInterface');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))-&gt;log("No Longer Used", $self);
        return 0;
}


# throws Exception
sub collideInterface {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self-&gt;SUPER::collideInterface(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::game::collision::CollidableInterfaceCompositeInterface'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::collideInterface');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))-&gt;log("No Longer Used", $self);
}


sub paint {
    my ($self, $ownerLayer, $graphics) = @_;
    return $self-&gt;SUPER::paint(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::paint');
        try {
            my $customGameLayer = $ownerLayer;
            my $frame = $customGameLayer-&gt;getIndexedAnimationInterface()-&gt;getFrame();
            my $ownerMaskRectangle = $customGameLayer-&gt;{rectangleArrayOfArrays}-&gt;[$customGameLayer-&gt;{gdObject}-&gt;{animation}]-&gt;[$frame];
            my $ownerMaskPoint = $ownerMaskRectangle-&gt;getPoint();
            my $viewPosition = $ownerLayer-&gt;getViewPosition();
            my $viewX = $viewPosition-&gt;getX();
            my $viewY = $viewPosition-&gt;getY();
            $self-&gt;{basicColorUtil}-&gt;setBasicColorP($graphics, $self-&gt;{COLLISION_MASK_COLOR});
            $graphics-&gt;drawRect((((($viewX + $ownerMaskPoint-&gt;getX()) &amp; 4294967295) ^ 2147483648) - 2147483648), (((($viewY + $ownerMaskPoint-&gt;getY()) &amp; 4294967295) ^ 2147483648) - 2147483648), $ownerMaskRectangle-&gt;getWidth(), $ownerMaskRectangle-&gt;getHeight());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION} // 'null') . ($ownerLayer-&gt;getName() // 'null'), $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}


sub toString {
    my ($self, $ownerLayer, $collisionLayer, $stringBuilder) = @_;
    return $self-&gt;SUPER::toString(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[3]) &amp;&amp; !UNIVERSAL::isa($_[3], 'org::allbinary::logic::string::StringMaker'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::toString');
        my $size = scalar(@{$ownerLayer-&gt;getGroupInterface()});
        for (my $index = 0; $index &lt; $size; $index++) {
            $stringBuilder-&gt;append($self-&gt;{stringUtil}-&gt;toString($ownerLayer-&gt;getGroupInterface()-&gt;[$index]));
        }
        $stringBuilder-&gt;append(" != ");
        $size = scalar(@{$collisionLayer-&gt;getGroupInterface()});
        for (my $index = 0; $index &lt; $size; $index++) {
            $stringBuilder-&gt;append($self-&gt;{stringUtil}-&gt;toString($collisionLayer-&gt;getGroupInterface()-&gt;[$index]));
        }
        return java::lang::Object::jstring($stringBuilder);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
use org::allbinary::game::collision::CollidableBaseBehavior ();
# lazy: use org::allbinary::game::collision::CollidableInterfaceCompositeInterface ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::identification::GroupInterface ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::game::layer::GDCustomGameLayer ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorSetUtil ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::math::RectangleCollisionUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::view::ViewPositionBase ();
# lazy: use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
