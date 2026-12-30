# Generated Code Do Not Modify

# A single optional animation binding per live layer. 
package org::allbinary::game::layer::GDSkeletalSprite;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDSkeletalSprite'->new() };
tie our $FACTORIES, 'java::lang::LazyStatic', sub { 'java::util::HashMap'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{fractionalMillis} = 0.0 unless exists $self->{fractionalMillis};
    $self->{horizontalAnchor} = 0.0 unless exists $self->{horizontalAnchor};
    $self->{verticalAnchor} = 0.0 unless exists $self->{verticalAnchor};
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub offsetX {
    my ($self, $width) = @_;
        return ((((java::lang::Object::jround_int($width * $self->{horizontalAnchor})) & 4294967295) ^ 2147483648) - 2147483648);
}


sub offsetY {
    my ($self, $height) = @_;
        return ((((java::lang::Object::jround_int($height * $self->{verticalAnchor})) & 4294967295) ^ 2147483648) - 2147483648);
}


sub scaledMillis {
    my ($self, $elapsed, $speed) = @_;
        if ($elapsed <= 0 || $speed == 0.0) {
            return 0;
        }
        my $scaled = $self->{fractionalMillis} + $elapsed * abs($speed);
        my $whole = java::lang::Object::jd2l($scaled);
        $self->{fractionalMillis} = $scaled - $whole;
        return $whole;
}


sub register {
    my ($class, $key, $factory) = @_;
        $org::allbinary::game::layer::GDSkeletalSprite::FACTORIES->put($key, $factory);
}


# throws Exception
sub update {
    my ($class, $layer, $key, $millis) = @_;
        if (java::lang::Object::jsame($layer->{skeleton}, $org::allbinary::game::layer::GDSkeletalSprite::EMPTY)
            ) {
            my $factory = $org::allbinary::game::layer::GDSkeletalSprite::FACTORIES->get($key);
            if (!defined($factory)) {
                die java::lang::Throwable::jnew('java::lang::IllegalStateException', "Missing skeletal sprite factory " . ($key // 'null'));
            }
            my $width = $layer->{gdObject}->{width};
            my $height = $layer->{gdObject}->{height};
            if ($width <= 0 || $height <= 0) {
                return;
            }
            $layer->{skeleton} = $factory->create($width, $height);
        }
        my $clip = $layer->{gdObject}->getAnimationFromIndex($layer->{gdObject}->{animation});
        $layer->{skeleton}->setMixDuration($layer->{gdObject}->{animationMixingDuration});
        my $pixels = $layer->{skeleton}->advance($clip, ($layer->{animationPaused} ? 0 : $layer->{skeleton}->scaledMillis($millis, $layer->{gdObject}->{timeScale})));
        if (scalar(@{$pixels}) != 0) {
            if (scalar(@{$layer->{worldImage}}) == 0) {
                my $first = ($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createRGBImage($pixels, $layer->{gdObject}->{width}, $layer->{gdObject}->{height}, 1);
                $layer->{worldImage} = [($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->_new1_2($first)];
            }
            $layer->{worldImage}->[0]->setFrame($pixels);
        }
}


sub setMixDuration {
    my ($self, $seconds) = @_;
}


# throws Exception
sub advance {
    my ($self, $clip, $millis) = @_;
        return [(0) x (0)];
}
{
    package org::allbinary::game::layer::Factory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub new {
        my ($class) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        return $self;
    }
    

    # throws Exception
    sub create {
        my ($self, $width, $height) = @_;
            return ($org::allbinary::game::layer::GDSkeletalSprite::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDSkeletalSprite', 'EMPTY'));
    }
    }

{
    package org::allbinary::game::layer::Texture;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{width} = 0 unless exists $self->{width};
        $self->{height} = 0 unless exists $self->{height};
        $self->{pixels} = undef unless exists $self->{pixels};
    }
    

    sub new {
        my ($class, $asset) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            my $source = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->load($asset);
            $self->{width} = $source->getWidth();
            $self->{height} = $source->getHeight();
            $self->{pixels} = [(0) x ((((($self->{width} * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648))];
            $source->getRGB($self->{pixels}, 0, $self->{width}, 0, 0, $self->{width}, $self->{height});
        return $self;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();

1;

