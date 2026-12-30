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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify

package org::allbinary::game::layer::special::GDCustomCollidableBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::collision::CollidableBaseBehavior';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{conditionWIthGroupActions} = undef unless exists $self-&gt;{conditionWIthGroupActions};
}


sub new {
    my ($class, $collidableBehavior, $collidable) = @_;
    my $self = $class-&gt;SUPER::new($collidable);
    _init_fields($self);
        # super(...) made $self above
        $self-&gt;{conditionWIthGroupActions} = $collidableBehavior;
    return $self;
}


sub isCollision {
    my ($self, $ownerLayer, $collisionLayer) = @_;
    return $self-&gt;SUPER::isCollision(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::isCollision');
        my $collisionMaskCustomGameLayer = ($collisionLayer);
        return $self-&gt;SUPER::isCollision($ownerLayer, $collisionLayer);
}


sub isCollision2 {
    my ($self, $ownerLayer, $collisionLayer) = @_;
    return $self-&gt;SUPER::isCollision2(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) &amp;&amp; !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::isCollision2');
        if (($collisionLayer-&gt;getCollidableInferface())-&gt;{conditionWIthGroupActions}-&gt;{groupWithActionsList}-&gt;size() &gt; 0) {
            if (!java::lang::Object::jsame(do { my $jc = $ownerLayer-&gt;getGroupInterface()-&gt;[0]; $jc }, $collisionLayer-&gt;getGroupInterface()-&gt;[0])
            ) {
                return $self-&gt;SUPER::isCollision($ownerLayer, $collisionLayer);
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
                    $tempGameLayerUtil-&gt;clear2();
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
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();
use org::allbinary::game::collision::CollidableBaseBehavior ();
# lazy: use org::allbinary::game::collision::CollidableInterfaceCompositeInterface ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::identification::GroupInterface ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::game::layer::GDCustomGameLayer ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
