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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify

package org::allbinary::game::layer::GDCustomGameLayerFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::GDGameLayerFactory';


sub _init_fields {
    my ($self) = @_;
    $self-&gt;{primitiveDrawingAnimationFactory} = undef unless exists $self-&gt;{primitiveDrawingAnimationFactory};
    $self-&gt;{width} = 0 unless exists $self-&gt;{width};
    $self-&gt;{height} = 0 unless exists $self-&gt;{height};
}


sub new {
    my ($class, $primitiveDrawingAnimationFactory, $gameLayerList, $gameLayerDestroyedList, $groupInterface, $behaviorList, $animationInterfaceFactoryInterfaceArray, $proceduralAnimationInterfaceFactoryInterfaceArray, $layerInfo, $rectangleArrayOfArrays, $animationBehaviorFactory) = @_;
    @{$java::lang::Object::jpre{$class}}{'width', 'height'} = (0, 0); my $self = $class-&gt;SUPER::new($gameLayerList, $gameLayerDestroyedList, $groupInterface, $behaviorList, $animationInterfaceFactoryInterfaceArray, $proceduralAnimationInterfaceFactoryInterfaceArray, $layerInfo, $rectangleArrayOfArrays, $animationBehaviorFactory, 1);
    _init_fields($self);
        # super(...) made $self above
        $self-&gt;{primitiveDrawingAnimationFactory} = $primitiveDrawingAnimationFactory;
        $self-&gt;{width} = $layerInfo-&gt;getWidth();
        $self-&gt;{height} = $layerInfo-&gt;getHeight();
    return $self;
}


# throws Exception
sub create {
    my ($self, $layoutIndex, $name, $gdObject, $scaleX, $scaleY, $collidableBehavior) = @_;
    return $self-&gt;SUPER::create(@_[1..$#_]) if (@_ != 7 || (defined($_[3]) &amp;&amp; !UNIVERSAL::isa($_[3], 'org::allbinary::game::layout::GDObject')) || (defined($_[6]) &amp;&amp; !UNIVERSAL::isa($_[6], 'org::allbinary::game::layer::special::GDConditionWithGroupActions'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::create');
        if (!((index($name, $gdObject-&gt;{name}) == 0))) {
            my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
            $self-&gt;{logUtil}-&gt;put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))-&gt;new()-&gt;append($name)-&gt;append(" 0GDObject name: ")-&gt;append($gdObject-&gt;{name})-&gt;append(" animationInterfaceFactoryInterfaceArray size: ")-&gt;appendint(scalar(@{$self-&gt;{animationInterfaceFactoryInterfaceArray}}))-&gt;append(" animationInterfaceFactoryInterfaceArray[0]: ")-&gt;append($stringUtil-&gt;toString($self-&gt;{animationInterfaceFactoryInterfaceArray}-&gt;[0]))), $self, "create", java::lang::Throwable::jnew('java::lang::Exception'));
        }
        my $gdObjectWidth = $gdObject-&gt;Width(undef);
        my $gdObjectHeight = $gdObject-&gt;Height(undef);
        if ($gdObjectWidth != 0 &amp;&amp; $gdObjectHeight != 0 &amp;&amp; ($self-&gt;{width} != $gdObjectWidth || $self-&gt;{height} != $gdObjectHeight)) {
            $self-&gt;{layerInfo}-&gt;setWidth($gdObjectWidth);
            $self-&gt;{layerInfo}-&gt;setHeight($gdObjectHeight);
        } else {
            $self-&gt;{layerInfo}-&gt;setWidth($self-&gt;{width});
            $self-&gt;{layerInfo}-&gt;setHeight($self-&gt;{height});
        }
        my $rectangle = $self-&gt;init($gdObject, $scaleX, $scaleY);
        my $gameLayer = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDCustomGameLayer'} // java::lang::Object::jload('org::allbinary::game::layer::GDCustomGameLayer'))-&gt;new($layoutIndex, $self-&gt;{primitiveDrawingAnimationFactory}-&gt;getInstance(0), do { my $jc = $self-&gt;{gameLayerList}; $jc }, do { my $jc = $self-&gt;{gameLayerDestroyedList}; $jc }, do { my $jc = $self-&gt;{behaviorList}; $jc }, ($org::allbinary::game::multiplayer::layer::RemoteInfo::REMOTE_INFO // java::lang::Object::jstatic('org::allbinary::game::multiplayer::layer::RemoteInfo', 'REMOTE_INFO')), do { my $jc = $self-&gt;{groupInterface}; $jc }, $name, do { my $jc = $self-&gt;{animationInterfaceFactoryInterfaceArray}; $jc }, do { my $jc = $self-&gt;{proceduralAnimationInterfaceFactoryInterfaceArray}; $jc }, $rectangle, do { my $jc = $self-&gt;{rectangleArrayOfArrays}; $jc }, $gdObject, $self-&gt;{animationBehaviorFactory}-&gt;create(), $self-&gt;{resetAnimationBehavior});
        if ($gameLayer-&gt;hasCollisionMask()) {
            $gameLayer-&gt;setCollidableInferface(($java::lang::Object::jloaded{'org::allbinary::game::layer::special::GDCustomMaskCollidableBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::special::GDCustomMaskCollidableBehavior'))-&gt;new($collidableBehavior, 1));
        } else {
            $gameLayer-&gt;setCollidableInferface(($java::lang::Object::jloaded{'org::allbinary::game::layer::special::GDCustomCollidableBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::special::GDCustomCollidableBehavior'))-&gt;new($collidableBehavior, 1));
        }
        return $gameLayer;
}


sub init {
    my ($self, $gdObject, $scaleX, $scaleY) = @_;
    return $self-&gt;SUPER::init(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) &amp;&amp; !UNIVERSAL::isa($_[1], 'org::allbinary::game::layout::GDObject'))) &amp;&amp; __PACKAGE__-&gt;can('SUPER::init');
        $gdObject-&gt;updateScale($scaleX, $scaleY);
        my $rectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))-&gt;new(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance()-&gt;{ZERO_ZERO}, java::lang::Object::jd2i(($self-&gt;{layerInfo}-&gt;getWidth() * $scaleX)), java::lang::Object::jd2i(($self-&gt;{layerInfo}-&gt;getHeight() * $scaleY)));
        return $rectangle;
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::BasicAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::layer::special::GDCustomCollidableBehavior ();
# lazy: use org::allbinary::game::layer::special::GDCustomMaskCollidableBehavior ();
# lazy: use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layout::GDObject ();
use org::allbinary::game::multiplayer::layer::RemoteInfo ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
use org::allbinary::game::layer::GDGameLayerFactory ();
# lazy: use org::allbinary::game::layer::GDCustomGameLayer ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
