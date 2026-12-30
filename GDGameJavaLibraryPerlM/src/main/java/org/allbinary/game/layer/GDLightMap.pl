# Generated Code Do Not Modify

# Additive colored lights with a polar depth buffer for polygon shadows. 
package org::allbinary::game::layer::GDLightMap;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use POSIX ();
use parent -norequire,'java::lang::Object';

tie our $NONE, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDLightMap'->new() };
our $RAYS = 1024;
tie our $ANGLE, 'java::lang::LazyStatic', sub { 2 * 3.141592653589793 / $org::allbinary::game::layer::GDLightMap::RAYS };

sub _init_fields {
    my ($self) = @_;
    $self->{lights} = 'java::util::ArrayList'->new();
    $self->{obstacles} = 'java::util::ArrayList'->new();
    $self->{pixels} = [(0) x (0)];
    $self->{colors} = [(0) x (0)];
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{ambient} = 0 unless exists $self->{ambient};
    $self->{ready} = 0 unless exists $self->{ready};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub reset {
    my ($self) = @_;
        $self->{ready} = 0;
        $self->{lights}->clear();
        $self->{obstacles}->clear();
        $self->{width} = 0;
}


sub initialized {
    my ($self) = @_;
        return $self->{width} > 0;
}


sub begin {
    my ($self, $width, $height, $red, $green, $blue) = @_;
        $self->{width} = $width;
        $self->{height} = $height;
        $self->{ambient} = ((((((((((((($red << 16) & 4294967295) ^ 2147483648) - 2147483648)) | ((((($green << 8) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) | $blue) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{pixels} = [(0) x ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))];
        $self->{colors} = [(0) x ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))];
}


# throws Exception
sub addLight {
    my ($self, $layers, $radius, $red, $green, $blue, $texture) = @_;
        for (my $i = 0; $i < $layers->size(); $i++) {
            my $layer = $layers->get($i);
            if ($self->{lights}->isEmpty()) {
                $layer->{lightMap} = $self;
            }
            $self->{lights}->add('org::allbinary::game::layer::Light'->new($layer, $radius, $red, $green, $blue, $texture));
        }
}


sub addObstacle {
    my ($self, $layers, $width, $height, $points) = @_;
        for (my $i = 0; $i < $layers->size(); $i++) {
            $self->{obstacles}->add('org::allbinary::game::layer::Obstacle'->new($layers->get($i), $width, $height, $points));
        }
}


sub finish {
    my ($self) = @_;
        $self->{ready} = 1;
}


sub paint {
    my ($self, $graphics) = @_;
        if (!($self->{ready}) || $self->{width} == 0 || !(($java::lang::Object::jloaded{'org::allbinary::game::layer::GDCameraProjection'} // java::lang::Object::jload('org::allbinary::game::layer::GDCameraProjection'))->getInstance()->readFrame($graphics, $self->{pixels}, $self->{width}, $self->{height}))) {
            return;
        }
        'java::util::Arrays'->fill($self->{colors}, $self->{ambient});
        for my $obstacle (@{java::lang::Object::jforeach($self->{obstacles})}) {
            $obstacle->update();
        }
        for my $light (@{java::lang::Object::jforeach($self->{lights})}) {
            if (!($light->{layer}->isVisible()) || !($light->{layer}->{sceneLayerVisible})) {
                next;
            }
            my $radius = $light->{radius};
            'java::util::Arrays'->fill($light->{reach}, (((($radius * $radius) & 4294967295) ^ 2147483648) - 2147483648));
            for my $obstacle (@{java::lang::Object::jforeach($self->{obstacles})}) {
                if ($obstacle->{layer}->isVisible() && $obstacle->{layer}->{sceneLayerVisible}) {
                    $light->shadow($obstacle->{world});
                }
            }
            my $cx = $light->{layer}->getXP();
            my $cy = $light->{layer}->getYP();
            my $angle = ($light->{textured} ? $light->{layer}->{gdObject}->Angle() : 0);
            my $cos = cos((($angle) * 3.14159265358979 / 180));
            my $sin = sin((($angle) * 3.14159265358979 / 180));
            my $right = List::Util::min((((($cx + $radius) & 4294967295) ^ 2147483648) - 2147483648), $self->{width});
            my $bottom = List::Util::min((((($cy + $radius) & 4294967295) ^ 2147483648) - 2147483648), $self->{height});
            my $left = List::Util::max(0, (((($cx - $radius) & 4294967295) ^ 2147483648) - 2147483648));
            for (my $y = List::Util::max(0, (((($cy - $radius) & 4294967295) ^ 2147483648) - 2147483648)); $y < $bottom; $y++) {
                my $dy = (((($y - $cy) & 4294967295) ^ 2147483648) - 2147483648);
                my $index = $y * $self->{width} + $left;
                my $sample = ((((((((((((((((($dy + $radius) & 4294967295) ^ 2147483648) - 2147483648)) * $radius) & 4294967295) ^ 2147483648) - 2147483648) * 2) & 4294967295) ^ 2147483648) - 2147483648) + $left - $cx + $radius) & 4294967295) ^ 2147483648) - 2147483648);
                for (my $x = $left; $x < $right; $x++, $index++, $sample++) {
                    my $dx = (((($x - $cx) & 4294967295) ^ 2147483648) - 2147483648);
                    my $rgb = 0;
                    if ($angle == 0) {
                        $rgb = $light->{tint}->[$sample];
                    } else {
                        my $u = (((($radius + int(java::lang::Object::jround_long($dx * $cos + $dy * $sin))) & 4294967295) ^ 2147483648) - 2147483648);
                        my $v = (((($radius + int(java::lang::Object::jround_long($dy * $cos - $dx * $sin))) & 4294967295) ^ 2147483648) - 2147483648);
                        if ($u < 0 || $v < 0 || $u >= (((($radius * 2) & 4294967295) ^ 2147483648) - 2147483648) || $v >= (((($radius * 2) & 4294967295) ^ 2147483648) - 2147483648)) {
                            next;
                        }
                        $rgb = $light->{tint}->[(((((((($v * $radius) & 4294967295) ^ 2147483648) - 2147483648) * 2) & 4294967295) ^ 2147483648) - 2147483648) + $u];
                    }
                    if ($rgb == 0 || (((((((($dx * $dx) & 4294967295) ^ 2147483648) - 2147483648) + (((($dy * $dy) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648) > $light->{reach}->[$light->{ray}->[$sample]]) {
                        next;
                    }
                    my $old = $self->{colors}->[$index];
                    do { my $ja = $self->{colors}; my $ji = $index; $ja->[$ji] = (((((((((((((List::Util::min(255, (((((do { use integer; $old >> 16 }) + (do { use integer; $rgb >> 16 })) & 4294967295) ^ 2147483648) - 2147483648)) << 16) & 4294967295) ^ 2147483648) - 2147483648)) | (((((List::Util::min(255, ((((((do { use integer; $old >> 8 }) & 255) + ((do { use integer; $rgb >> 8 }) & 255)) & 4294967295) ^ 2147483648) - 2147483648)) << 8) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) | List::Util::min(255, ((((($old & 255) + ($rgb & 255)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) };
                }
            }
        }
        for (my $index = 0; $index < scalar(@{$self->{pixels}}); $index++) {
            my $pixel = $self->{pixels}->[$index];
            my $color = $self->{colors}->[$index];
            $self->{pixels}->[$index] = ((((((((((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | ((((((int((((((do { use integer; $pixel >> 16 } & 255) * (do { use integer; $color >> 16 })) & 4294967295) ^ 2147483648) - 2147483648) / 255)) << 16) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) | ((((((int((((((do { use integer; $pixel >> 8 } & 255) * (do { use integer; $color >> 8 } & 255)) & 4294967295) ^ 2147483648) - 2147483648) / 255)) << 8) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) | int(((((($pixel & 255) * ($color & 255)) & 4294967295) ^ 2147483648) - 2147483648) / 255)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        $graphics->drawRGB($self->{pixels}, 0, $self->{width}, 0, 0, $self->{width}, $self->{height}, 0);
}
{
    package org::allbinary::game::layer::Light;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use POSIX ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{layer} = undef unless exists $self->{layer};
        $self->{textured} = 0 unless exists $self->{textured};
        $self->{radius} = 0 unless exists $self->{radius};
        $self->{tint} = undef unless exists $self->{tint};
        $self->{ray} = undef unless exists $self->{ray};
        $self->{reach} = [(0.0) x (($org::allbinary::game::layer::GDLightMap::RAYS // java::lang::Object::jstatic('org::allbinary::game::layer::GDLightMap', 'RAYS')))];
        $self->{dx} = [(0.0) x (($org::allbinary::game::layer::GDLightMap::RAYS // java::lang::Object::jstatic('org::allbinary::game::layer::GDLightMap', 'RAYS')))];
        $self->{dy} = [(0.0) x (($org::allbinary::game::layer::GDLightMap::RAYS // java::lang::Object::jstatic('org::allbinary::game::layer::GDLightMap', 'RAYS')))];
    }
    

    sub new {
        my ($class, $layer, $radius, $red, $green, $blue, $texture) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{layer} = $layer;
            $self->{textured} = !((length($texture) == 0));
            $self->{radius} = $radius;
            my $side = (((($radius * 2) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{tint} = [(0) x ((((($side * $side) & 4294967295) ^ 2147483648) - 2147483648))];
            $self->{ray} = [(0) x ((((($side * $side) & 4294967295) ^ 2147483648) - 2147483648))];
            my $width = 1;
            my $height = 1;
            my $source = [-1];
            if (!((length($texture) == 0))) {
                my $image = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->load($texture);
                $width = $image->getWidth();
                $height = $image->getHeight();
                $source = [(0) x ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))];
                $image->getRGB($source, 0, $width, 0, 0, $width, $height);
            }
            for (my $i = 0; $i < ($org::allbinary::game::layer::GDLightMap::RAYS // java::lang::Object::jstatic('org::allbinary::game::layer::GDLightMap', 'RAYS')); $i++) {
                do { my $ja = $self->{dx}; my $ji = $i; $ja->[$ji] = cos($i * ($org::allbinary::game::layer::GDLightMap::ANGLE // java::lang::Object::jstatic('org::allbinary::game::layer::GDLightMap', 'ANGLE'))) };
                do { my $ja = $self->{dy}; my $ji = $i; $ja->[$ji] = sin($i * ($org::allbinary::game::layer::GDLightMap::ANGLE // java::lang::Object::jstatic('org::allbinary::game::layer::GDLightMap', 'ANGLE'))) };
            }
            for (my $y = 0; $y < $side; $y++) {
                for (my $x = 0; $x < $side; $x++) {
                    my $index = (((((((($y * $side) & 4294967295) ^ 2147483648) - 2147483648) + $x) & 4294967295) ^ 2147483648) - 2147483648);
                    my $distance = 'Math'->hypot((((($x - $radius) & 4294967295) ^ 2147483648) - 2147483648), (((($y - $radius) & 4294967295) ^ 2147483648) - 2147483648));
                    if ($distance >= $radius) {
                        next;
                    }
                    my $angle = atan2((((($y - $radius) & 4294967295) ^ 2147483648) - 2147483648), (((($x - $radius) & 4294967295) ^ 2147483648) - 2147483648));
                    do { my $ja = $self->{ray}; my $ji = $index; $ja->[$ji] = ((int((int(java::lang::Object::jround_long($angle / ($org::allbinary::game::layer::GDLightMap::ANGLE // java::lang::Object::jstatic('org::allbinary::game::layer::GDLightMap', 'ANGLE')))) & (($org::allbinary::game::layer::GDLightMap::RAYS // java::lang::Object::jstatic('org::allbinary::game::layer::GDLightMap', 'RAYS')) - 1))) + 32768) % 65536 - 32768) };
                    my $pixel = $source->[(((((((((int((((($y * $height) & 4294967295) ^ 2147483648) - 2147483648) / $side)) & 4294967295) ^ 2147483648) - 2147483648)) * $width) & 4294967295) ^ 2147483648) - 2147483648) + ((((int((((($x * $width) & 4294967295) ^ 2147483648) - 2147483648) / $side)) & 4294967295) ^ 2147483648) - 2147483648)];
                    my $strength = (1.0 - do { my $jl = $distance; my $jr = $radius; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) * (((($pixel) & 4294967295) >> 24)) * ($pixel & 255) / 65025.0;
                    $self->{tint}->[$index] = (((((((((((((java::lang::Object::jd2i(($red * $strength)) << 16) & 4294967295) ^ 2147483648) - 2147483648)) | (((((java::lang::Object::jd2i(($green * $strength)) << 8) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) | java::lang::Object::jd2i(($blue * $strength))) & 4294967295) ^ 2147483648) - 2147483648);
                }
            }
        return $self;
    }
    

    sub shadow {
        my ($self, $points) = @_;
            my $x = $self->{layer}->getXP();
            my $y = $self->{layer}->getYP();
            for (my $i = 0; $i < scalar(@{$points}); $i = (((($i + (2)) & 4294967295) ^ 2147483648) - 2147483648)) {
                my $j = do { use integer; ((((($i + 2) & 4294967295) ^ 2147483648) - 2147483648)) % scalar(@{$points}) };
                my $ax = $points->[$i] - $x;
                my $ay = $points->[$i + 1] - $y;
                my $ex = $points->[$j] - $points->[$i];
                my $ey = $points->[$j + 1] - $points->[$i + 1];
                my $cross = $ax * $ey - $ay * $ex;
                for (my $rayIndex = 0; $rayIndex < ($org::allbinary::game::layer::GDLightMap::RAYS // java::lang::Object::jstatic('org::allbinary::game::layer::GDLightMap', 'RAYS')); $rayIndex++) {
                    my $determinant = $self->{dx}->[$rayIndex] * $ey - $self->{dy}->[$rayIndex] * $ex;
                    if (abs($determinant) < 0.000001) {
                        next;
                    }
                    my $distance = do { my $jl = $cross; my $jr = $determinant; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                    if ($distance < 0.0 || $distance * $distance >= $self->{reach}->[$rayIndex]) {
                        next;
                    }
                    my $position = do { my $jl = ($ax * $self->{dy}->[$rayIndex] - $ay * $self->{dx}->[$rayIndex]); my $jr = $determinant; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                    if ($position >= 0.0 && $position <= 1.0) {
                        $self->{reach}->[$rayIndex] = $distance * $distance;
                    }
                }
            }
    }
    }

{
    package org::allbinary::game::layer::Obstacle;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use POSIX ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{layer} = undef unless exists $self->{layer};
        $self->{vertices} = undef unless exists $self->{vertices};
        $self->{world} = undef unless exists $self->{world};
        $self->{width} = 0.0 unless exists $self->{width};
        $self->{height} = 0.0 unless exists $self->{height};
    }
    

    sub new {
        my ($class, $layer, $width, $height, $vertices) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{layer} = $layer;
            $self->{width} = $width;
            $self->{height} = $height;
            $self->{vertices} = $vertices;
            $self->{world} = [(0.0) x (scalar(@{$vertices}))];
        return $self;
    }
    

    sub update {
        my ($self) = @_;
            my $angle = (($self->{layer}->{gdObject}->Angle()) * 3.14159265358979 / 180);
            my $cos = cos($angle);
            my $sin = sin($angle);
            my $w = $self->{layer}->{gdObject}->{width};
            my $h = $self->{layer}->{gdObject}->{height};
            for (my $i = 0; $i < scalar(@{$self->{vertices}}); $i = (((($i + (2)) & 4294967295) ^ 2147483648) - 2147483648)) {
                my $x = ($self->{vertices}->[$i] / $self->{width} - 0.5) * $w;
                my $y = ($self->{vertices}->[$i + 1] / $self->{height} - 0.5) * $h;
                do { my $ja = $self->{world}; my $ji = $i; $ja->[$ji] = $self->{layer}->getXP() + $w * 0.5 + $cos * $x - $sin * $y };
                do { my $ja = $self->{world}; my $ji = $i + 1; $ja->[$ji] = $self->{layer}->getYP() + $h * 0.5 + $sin * $x + $cos * $y };
            }
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::ArrayList ();
# use java::util::Arrays ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::game::layer::GDCameraProjection ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();

1;

