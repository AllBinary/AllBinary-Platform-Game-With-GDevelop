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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalLayoutGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify

#LayoutExternalEvent name=Phase1
package org::allbinary::game::canvas::GD0SpecialAnimationExternalLayoutGDNodes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{layoutNameList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{layoutGDNodeList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0SpecialAnimationExternalLayoutGDNodes::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0SpecialAnimationExternalLayoutGDNodes::instance = 'org::allbinary::game::canvas::GD0SpecialAnimationExternalLayoutGDNodes'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0SpecialAnimationExternalLayoutGDNodes::instance;
}


sub createSpecialAnimationImageResources {
    my ($self) = @_;
    return $self-&gt;SUPER::createSpecialAnimationImageResources(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createSpecialAnimationImageResources');
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationImageResources'))-&gt;getInstanceOrCreate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . "GD0SpecialAnimationImageResources", $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return undef;
}


sub createSpecialAnimationGDResources {
    my ($self) = @_;
    return $self-&gt;SUPER::createSpecialAnimationGDResources(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createSpecialAnimationGDResources');
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGDResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGDResources'))-&gt;getInstanceOrCreate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return undef;
}


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))-&gt;getInstance());
    _init_fields($self);
        # super(...) made $self above
        try {
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
            my $imageResources = $self-&gt;createSpecialAnimationImageResources();
            my $resources = $self-&gt;createSpecialAnimationGDResources();
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0Game0ExternalLinkLayoutGDNode'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0Game0ExternalLinkLayoutGDNode'))-&gt;getInstance()-&gt;init($imageResources, $resources);
            $self-&gt;{layoutNameList}-&gt;add("LandscapeBases");
            $self-&gt;{layoutGDNodeList}-&gt;add($self-&gt;{globals}-&gt;{LandscapeBasesGDNode});
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0Game1ExternalLinkLayoutGDNode'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0Game1ExternalLinkLayoutGDNode'))-&gt;getInstance()-&gt;init($imageResources, $resources);
            $self-&gt;{layoutNameList}-&gt;add("PortraitBases");
            $self-&gt;{layoutGDNodeList}-&gt;add($self-&gt;{globals}-&gt;{PortraitBasesGDNode});
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGDResources ();
# lazy: use org::allbinary::game::canvas::GD0Game0ExternalLinkLayoutGDNode ();
# lazy: use org::allbinary::game::canvas::GD0Game1ExternalLinkLayoutGDNode ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text># Generated Code Do Not Modify

#LayoutExternalEvent name=Title
package org::allbinary::game::canvas::GD1SpecialAnimationExternalLayoutGDNodes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{layoutNameList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
    $self-&gt;{layoutGDNodeList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1SpecialAnimationExternalLayoutGDNodes::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1SpecialAnimationExternalLayoutGDNodes::instance = 'org::allbinary::game::canvas::GD1SpecialAnimationExternalLayoutGDNodes'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD1SpecialAnimationExternalLayoutGDNodes::instance;
}


sub createSpecialAnimationImageResources {
    my ($self) = @_;
    return $self-&gt;SUPER::createSpecialAnimationImageResources(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createSpecialAnimationImageResources');
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationImageResources'))-&gt;getInstanceOrCreate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put(($self-&gt;{commonStrings}-&gt;{EXCEPTION_LABEL} // 'null') . "GD1SpecialAnimationImageResources", $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return undef;
}


sub createSpecialAnimationGDResources {
    my ($self) = @_;
    return $self-&gt;SUPER::createSpecialAnimationGDResources(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::createSpecialAnimationGDResources');
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGDResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGDResources'))-&gt;getInstanceOrCreate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return undef;
}


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))-&gt;getInstance());
    _init_fields($self);
        # super(...) made $self above
        try {
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
            my $imageResources = $self-&gt;createSpecialAnimationImageResources();
            my $resources = $self-&gt;createSpecialAnimationGDResources();
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGDResources ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
