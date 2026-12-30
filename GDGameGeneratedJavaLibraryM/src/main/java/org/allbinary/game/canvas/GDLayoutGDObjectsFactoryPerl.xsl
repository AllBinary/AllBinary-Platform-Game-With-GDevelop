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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify

#LayoutGDObjects name=Phase1
package org::allbinary::game::canvas::GD0GDObjectsFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{basicColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))-&gt;getInstance();
    $self-&gt;{gdBehaviorUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::behavior::GDBehaviorUtil'} // java::lang::Object::jload('org::allbinary::game::layer::behavior::GDBehaviorUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{Invader1GDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::Invader1GDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{Invader2GDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::Invader2GDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{Invader3GDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::Invader3GDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{ShipGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::ShipGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{BackgroundGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::BackgroundGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{BulletGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::BulletGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{LeftGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::LeftGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{RightGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::RightGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{FireGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::FireGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{ScoreTEXTGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::ScoreTEXTGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{ScoreNUMGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::ScoreNUMGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{UFOGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::UFOGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{BombGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::BombGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{CountGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::CountGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{BombTextNUMGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::BombTextNUMGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{BaseGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::BaseGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{EnemyGDObjectFactoryList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))-&gt;new();
}


sub getInstanceOrCreate {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0GDObjectsFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0GDObjectsFactory::instance = 'org::allbinary::game::canvas::GD0GDObjectsFactory'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0GDObjectsFactory::instance;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GD0GDObjectsFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        $self-&gt;{EnemyGDObjectFactoryList}-&gt;add($self-&gt;{Invader1GDObjectFactory});
        $self-&gt;{EnemyGDObjectFactoryList}-&gt;add($self-&gt;{Invader2GDObjectFactory});
        $self-&gt;{EnemyGDObjectFactoryList}-&gt;add($self-&gt;{Invader3GDObjectFactory});
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
    return $self;
}


sub getEnemyIndex {
    my ($self, $name) = @_;
        if (($name // "\x{110000}") eq ($self-&gt;{globals}-&gt;{INVADER1_OBJECT_NAME} // "\x{110000}")) {
            return 0;
        } elsif (($name // "\x{110000}") eq ($self-&gt;{globals}-&gt;{INVADER2_OBJECT_NAME} // "\x{110000}")) {
            return 1;
        } elsif (($name // "\x{110000}") eq ($self-&gt;{globals}-&gt;{INVADER3_OBJECT_NAME} // "\x{110000}")) {
            return 2;
        }
        die java::lang::Throwable::jnew('java::lang::RuntimeException', "Missing index for Name: " . ($name // 'null'));
}


sub getEnemyName {
    my ($self, $name) = @_;
        if (($name // "\x{110000}") eq ($self-&gt;{globals}-&gt;{INVADER1_OBJECT_NAME} // "\x{110000}")) {
            return $self-&gt;{globals}-&gt;{INVADER1_OBJECT_NAME};
        } elsif (($name // "\x{110000}") eq ($self-&gt;{globals}-&gt;{INVADER2_OBJECT_NAME} // "\x{110000}")) {
            return $self-&gt;{globals}-&gt;{INVADER2_OBJECT_NAME};
        } elsif (($name // "\x{110000}") eq ($self-&gt;{globals}-&gt;{INVADER3_OBJECT_NAME} // "\x{110000}")) {
            return $self-&gt;{globals}-&gt;{INVADER3_OBJECT_NAME};
        } elsif (($name eq ($self-&gt;{globals}-&gt;{INVADER1_OBJECT_NAME} // "\x{110000}"))) {
            return $self-&gt;{globals}-&gt;{INVADER1_OBJECT_NAME};
        } elsif (($name eq ($self-&gt;{globals}-&gt;{INVADER2_OBJECT_NAME} // "\x{110000}"))) {
            return $self-&gt;{globals}-&gt;{INVADER2_OBJECT_NAME};
        } elsif (($name eq ($self-&gt;{globals}-&gt;{INVADER3_OBJECT_NAME} // "\x{110000}"))) {
            return $self-&gt;{globals}-&gt;{INVADER3_OBJECT_NAME};
        }
        die java::lang::Throwable::jnew('java::lang::RuntimeException', "Missing Name: " . ($name // 'null'));
}
{
    #ObjectsGroups - GDObject
    package org::allbinary::game::canvas::Enemy;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
    }
    

    sub new {
        my ($class, $width, $height, $name, $type) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, $type);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Invader1;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::canvas::Enemy';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
        $self-&gt;{ANIMATION_NAMES} = [$self-&gt;{globals}-&gt;{INVADER}];
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance()-&gt;{SPRITE});
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub getAnimationFromIndex {
        my ($self, $index) = @_;
        return $self-&gt;SUPER::getAnimationFromIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimationFromIndex');
            return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
    }
    

    sub getAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::getAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            for (my $index = 0; $index &lt; $size; $index++) {
                if ($self-&gt;{tsUtil}-&gt;compareTo($self-&gt;{ANIMATION_NAMES}-&gt;[$index], $animationName) == 0) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $animationName);
    }
    

    sub setAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    if ($self-&gt;{animation} != $index) {
                        $self-&gt;{animation} = $index;
                        return 1;
                    } elsif (scalar(@{$self-&gt;{ANIMATION_NAMES}}) == 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
            }
            return 0;
    }
    }

{
    package org::allbinary::game::canvas::Invader1GDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Invader1'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Invader2;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::canvas::Enemy';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
        $self-&gt;{ANIMATION_NAMES} = [];
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance()-&gt;{SPRITE});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub getAnimationFromIndex {
        my ($self, $index) = @_;
        return $self-&gt;SUPER::getAnimationFromIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimationFromIndex');
            return $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    }
    

    sub getAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::getAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            for (my $index = 0; $index &lt; $size; $index++) {
                if ($self-&gt;{tsUtil}-&gt;compareTo($self-&gt;{ANIMATION_NAMES}-&gt;[$index], $animationName) == 0) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $animationName);
    }
    

    sub setAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    if ($self-&gt;{animation} != $index) {
                        $self-&gt;{animation} = $index;
                        return 1;
                    } elsif (scalar(@{$self-&gt;{ANIMATION_NAMES}}) == 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
            }
            return 0;
    }
    }

{
    package org::allbinary::game::canvas::Invader2GDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Invader2'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Invader3;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::canvas::Enemy';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
        $self-&gt;{ANIMATION_NAMES} = [];
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance()-&gt;{SPRITE});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub getAnimationFromIndex {
        my ($self, $index) = @_;
        return $self-&gt;SUPER::getAnimationFromIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimationFromIndex');
            return $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    }
    

    sub getAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::getAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            for (my $index = 0; $index &lt; $size; $index++) {
                if ($self-&gt;{tsUtil}-&gt;compareTo($self-&gt;{ANIMATION_NAMES}-&gt;[$index], $animationName) == 0) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $animationName);
    }
    

    sub setAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    if ($self-&gt;{animation} != $index) {
                        $self-&gt;{animation} = $index;
                        return 1;
                    } elsif (scalar(@{$self-&gt;{ANIMATION_NAMES}}) == 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
            }
            return 0;
    }
    }

{
    package org::allbinary::game::canvas::Invader3GDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Invader3'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Ship;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
        $self-&gt;{ANIMATION_NAMES} = [$self-&gt;{globals}-&gt;{SHIP}];
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance()-&gt;{SPRITE});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub getAnimationFromIndex {
        my ($self, $index) = @_;
        return $self-&gt;SUPER::getAnimationFromIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimationFromIndex');
            return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
    }
    

    sub getAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::getAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            for (my $index = 0; $index &lt; $size; $index++) {
                if ($self-&gt;{tsUtil}-&gt;compareTo($self-&gt;{ANIMATION_NAMES}-&gt;[$index], $animationName) == 0) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $animationName);
    }
    

    sub setAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    if ($self-&gt;{animation} != $index) {
                        $self-&gt;{animation} = $index;
                        return 1;
                    } elsif (scalar(@{$self-&gt;{ANIMATION_NAMES}}) == 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
            }
            return 0;
    }
    }

{
    package org::allbinary::game::canvas::ShipGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Ship'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Background;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
        $self-&gt;{ANIMATION_NAMES} = [];
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance()-&gt;{SPRITE});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub getAnimationFromIndex {
        my ($self, $index) = @_;
        return $self-&gt;SUPER::getAnimationFromIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimationFromIndex');
            return $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    }
    

    sub getAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::getAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            for (my $index = 0; $index &lt; $size; $index++) {
                if ($self-&gt;{tsUtil}-&gt;compareTo($self-&gt;{ANIMATION_NAMES}-&gt;[$index], $animationName) == 0) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $animationName);
    }
    

    sub setAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    if ($self-&gt;{animation} != $index) {
                        $self-&gt;{animation} = $index;
                        return 1;
                    } elsif (scalar(@{$self-&gt;{ANIMATION_NAMES}}) == 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
            }
            return 0;
    }
    }

{
    package org::allbinary::game::canvas::BackgroundGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Background'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Bullet;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
        $self-&gt;{ANIMATION_NAMES} = [];
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance()-&gt;{SPRITE});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub getAnimationFromIndex {
        my ($self, $index) = @_;
        return $self-&gt;SUPER::getAnimationFromIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimationFromIndex');
            return $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    }
    

    sub getAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::getAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            for (my $index = 0; $index &lt; $size; $index++) {
                if ($self-&gt;{tsUtil}-&gt;compareTo($self-&gt;{ANIMATION_NAMES}-&gt;[$index], $animationName) == 0) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $animationName);
    }
    

    sub setAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    if ($self-&gt;{animation} != $index) {
                        $self-&gt;{animation} = $index;
                        return 1;
                    } elsif (scalar(@{$self-&gt;{ANIMATION_NAMES}}) == 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
            }
            return 0;
    }
    }

{
    package org::allbinary::game::canvas::BulletGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Bullet'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Left;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
        $self-&gt;{ANIMATION_NAMES} = [];
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance()-&gt;{SPRITE});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub getAnimationFromIndex {
        my ($self, $index) = @_;
        return $self-&gt;SUPER::getAnimationFromIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimationFromIndex');
            return $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    }
    

    sub getAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::getAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            for (my $index = 0; $index &lt; $size; $index++) {
                if ($self-&gt;{tsUtil}-&gt;compareTo($self-&gt;{ANIMATION_NAMES}-&gt;[$index], $animationName) == 0) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $animationName);
    }
    

    sub setAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    if ($self-&gt;{animation} != $index) {
                        $self-&gt;{animation} = $index;
                        return 1;
                    } elsif (scalar(@{$self-&gt;{ANIMATION_NAMES}}) == 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
            }
            return 0;
    }
    }

{
    package org::allbinary::game::canvas::LeftGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Left'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Right;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
        $self-&gt;{ANIMATION_NAMES} = [];
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance()-&gt;{SPRITE});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub getAnimationFromIndex {
        my ($self, $index) = @_;
        return $self-&gt;SUPER::getAnimationFromIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimationFromIndex');
            return $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    }
    

    sub getAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::getAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            for (my $index = 0; $index &lt; $size; $index++) {
                if ($self-&gt;{tsUtil}-&gt;compareTo($self-&gt;{ANIMATION_NAMES}-&gt;[$index], $animationName) == 0) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $animationName);
    }
    

    sub setAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    if ($self-&gt;{animation} != $index) {
                        $self-&gt;{animation} = $index;
                        return 1;
                    } elsif (scalar(@{$self-&gt;{ANIMATION_NAMES}}) == 1) {
                        return 1;
                    } else {
                        return 0;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                    }
                }
            }
            return 0;
    }
    }

{
    package org::allbinary::game::canvas::RightGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Right'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Fire;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
        $self-&gt;{ANIMATION_NAMES} = [];
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance()-&gt;{SPRITE});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub getAnimationFromIndex {
        my ($self, $index) = @_;
        return $self-&gt;SUPER::getAnimationFromIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimationFromIndex');
            return $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    }
    

    sub getAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::getAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            for (my $index = 0; $index &lt; $size; $index++) {
                if ($self-&gt;{tsUtil}-&gt;compareTo($self-&gt;{ANIMATION_NAMES}-&gt;[$index], $animationName) == 0) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $animationName);
    }
    

    sub setAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    if ($self-&gt;{animation} != $index) {
                        $self-&gt;{animation} = $index;
                        return 1;
                    } elsif (scalar(@{$self-&gt;{ANIMATION_NAMES}}) == 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
            }
            return 0;
    }
    }

{
    package org::allbinary::game::canvas::FireGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Fire'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::ScoreTEXT;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::ScoreTEXTGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::ScoreTEXT'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::ScoreNUM;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::ScoreNUMGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::ScoreNUM'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::UFO;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
        $self-&gt;{ANIMATION_NAMES} = [];
    }
    

    sub reset {
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance()-&gt;{SPRITE});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub getAnimationFromIndex {
        my ($self, $index) = @_;
        return $self-&gt;SUPER::getAnimationFromIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimationFromIndex');
            return $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    }
    

    sub getAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::getAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            for (my $index = 0; $index &lt; $size; $index++) {
                if ($self-&gt;{tsUtil}-&gt;compareTo($self-&gt;{ANIMATION_NAMES}-&gt;[$index], $animationName) == 0) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $animationName);
    }
    

    sub setAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    if ($self-&gt;{animation} != $index) {
                        $self-&gt;{animation} = $index;
                        return 1;
                    } elsif (scalar(@{$self-&gt;{ANIMATION_NAMES}}) == 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
            }
            return 0;
    }
    }

{
    package org::allbinary::game::canvas::UFOGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::UFO'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Bomb;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
        $self-&gt;{ANIMATION_NAMES} = [];
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance()-&gt;{SPRITE});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub getAnimationFromIndex {
        my ($self, $index) = @_;
        return $self-&gt;SUPER::getAnimationFromIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimationFromIndex');
            return $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    }
    

    sub getAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::getAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            for (my $index = 0; $index &lt; $size; $index++) {
                if ($self-&gt;{tsUtil}-&gt;compareTo($self-&gt;{ANIMATION_NAMES}-&gt;[$index], $animationName) == 0) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $animationName);
    }
    

    sub setAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    if ($self-&gt;{animation} != $index) {
                        $self-&gt;{animation} = $index;
                        return 1;
                    } elsif (scalar(@{$self-&gt;{ANIMATION_NAMES}}) == 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
            }
            return 0;
    }
    }

{
    package org::allbinary::game::canvas::BombGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Bomb'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Count;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::CountGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Count'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::BombTextNUM;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::BombTextNUMGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::BombTextNUM'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Base;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
        $self-&gt;{ANIMATION_NAMES} = [];
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance()-&gt;{SPRITE});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub getAnimationFromIndex {
        my ($self, $index) = @_;
        return $self-&gt;SUPER::getAnimationFromIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimationFromIndex');
            return $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    }
    

    sub getAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::getAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            for (my $index = 0; $index &lt; $size; $index++) {
                if ($self-&gt;{tsUtil}-&gt;compareTo($self-&gt;{ANIMATION_NAMES}-&gt;[$index], $animationName) == 0) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $animationName);
    }
    

    sub setAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    if ($self-&gt;{animation} != $index) {
                        $self-&gt;{animation} = $index;
                        return 1;
                    } elsif (scalar(@{$self-&gt;{ANIMATION_NAMES}}) == 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
            }
            return 0;
    }
    }

{
    package org::allbinary::game::canvas::BaseGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Base'-&gt;new($width, $height, $name) };
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::layer::SoftJoystickInterface ();
# lazy: use org::allbinary::game::layer::SWTUtil ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
use org::allbinary::game::layout::GDObject ();
use org::allbinary::game::layout::GDObjectFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::layer::behavior::GDBehaviorUtil ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify

#LayoutGDObjects name=Title
package org::allbinary::game::canvas::GD1GDObjectsFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))-&gt;getInstance();
    $self-&gt;{basicColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))-&gt;getInstance();
    $self-&gt;{gdBehaviorUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::behavior::GDBehaviorUtil'} // java::lang::Object::jload('org::allbinary::game::layer::behavior::GDBehaviorUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{gdExtensionGDNodes} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDExtensionGDNodes'} // java::lang::Object::jload('org::allbinary::game::canvas::GDExtensionGDNodes'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{BackgroundGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::BackgroundGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{TitleGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::TitleGDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{Instruction1GDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::Instruction1GDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{Instruction2GDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::Instruction2GDObjectClassGDObjectFactory'-&gt;new() };
    $self-&gt;{Instruction1bGDObjectFactory} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::canvas::Instruction1bGDObjectClassGDObjectFactory'-&gt;new() };
}


sub getInstanceOrCreate {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD1GDObjectsFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD1GDObjectsFactory::instance = 'org::allbinary::game::canvas::GD1GDObjectsFactory'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD1GDObjectsFactory::instance;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GD1GDObjectsFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
    return $self;
}
{
    #ObjectsGroups - GDObject
    package org::allbinary::game::canvas::Enemy;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
    }
    

    sub new {
        my ($class, $width, $height, $name, $type) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, $type);
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Background;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
        $self-&gt;{ANIMATION_NAMES} = [];
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance()-&gt;{SPRITE});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    

    sub getAnimationFromIndex {
        my ($self, $index) = @_;
        return $self-&gt;SUPER::getAnimationFromIndex(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimationFromIndex');
            return $self-&gt;{stringUtil}-&gt;{EMPTY_STRING};
    }
    

    sub getAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::getAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::getAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            for (my $index = 0; $index &lt; $size; $index++) {
                if ($self-&gt;{tsUtil}-&gt;compareTo($self-&gt;{ANIMATION_NAMES}-&gt;[$index], $animationName) == 0) {
                    return $self-&gt;{ANIMATION_NAMES}-&gt;[$index];
                }
            }
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $animationName);
    }
    

    sub setAnimation {
        my ($self, $animationName) = @_;
        return $self-&gt;SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) &amp;&amp; __PACKAGE__-&gt;can('SUPER::setAnimation');
            my $size = scalar(@{$self-&gt;{ANIMATION_NAMES}});
            for (my $index = 0; $index &lt; $size; $index++) {
                if (($self-&gt;{ANIMATION_NAMES}-&gt;[$index] // "\x{110000}") eq ($animationName // "\x{110000}")) {
                    if ($self-&gt;{animation} != $index) {
                        $self-&gt;{animation} = $index;
                        return 1;
                    } elsif (scalar(@{$self-&gt;{ANIMATION_NAMES}}) == 1) {
                        return 1;
                    } else {
                        return 0;
                    }
                }
            }
            return 0;
    }
    }

{
    package org::allbinary::game::canvas::BackgroundGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Background'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Title;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::TitleGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Title'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Instruction1;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::Instruction1GDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Instruction1'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Instruction2;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::Instruction2GDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Instruction2'-&gt;new($width, $height, $name) };
    }
    }

{
    #Generic GDObject
    package org::allbinary::game::canvas::Instruction1b;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObject';
    

    sub _init_fields {
        my ($self) = @_;
        $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD1SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD1SpecialAnimationGlobals'))-&gt;getInstance();
        $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
        $self-&gt;{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))-&gt;getInstance();
    }
    

    sub reset {
        my ($self) = @_;
        return $self-&gt;SUPER::reset(@_[1..$#_]) if (@_ != 1) &amp;&amp; __PACKAGE__-&gt;can('SUPER::reset');
            $self-&gt;{initialVariables}-&gt;reset();
    }
    

    sub new {
        my ($class, $width, $height, $name) = @_;
        my $self = $class-&gt;SUPER::new($width, $height, $name, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance()-&gt;{EMPTY_STRING});
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            # super(...) made $self above
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::Instruction1bGDObjectClassGDObjectFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layout::GDObjectFactory';
    

    sub new {
        my ($class) = @_;
        my $self = $class-&gt;SUPER::new();
        $self-&gt;{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub get {
        my ($self, $width, $height, $name) = @_;
        return $self-&gt;SUPER::get(@_[1..$#_]) if (@_ != 4) &amp;&amp; __PACKAGE__-&gt;can('SUPER::get');
            return do { local $java::lang::Object::jouter = $self-&gt;{jouter}; 'org::allbinary::game::canvas::Instruction1b'-&gt;new($width, $height, $name) };
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::layer::SoftJoystickInterface ();
# lazy: use org::allbinary::game::layer::SWTUtil ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
use org::allbinary::game::layout::GDObject ();
use org::allbinary::game::layout::GDObjectFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::layer::behavior::GDBehaviorUtil ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD1SpecialAnimationGlobals ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
