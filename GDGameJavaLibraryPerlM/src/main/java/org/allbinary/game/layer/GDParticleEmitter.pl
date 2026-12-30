# Generated Code Do Not Modify

# Software particles in scene coordinates. Active particles occupy the start of the array. 
package org::allbinary::game::layer::GDParticleEmitter;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{particles} = undef unless exists $self->{particles};
    $self->{random} = 'java::util::Random'->new();
    $self->{count} = 0 unless exists $self->{count};
    $self->{remaining} = 0 unless exists $self->{remaining};
    $self->{credit} = 0.0 unless exists $self->{credit};
    $self->{flow} = 0.0 unless exists $self->{flow};
    $self->{autoDestroy} = 0 unless exists $self->{autoDestroy};
    $self->{radius} = 0.0 unless exists $self->{radius};
    $self->{angle} = 0.0 unless exists $self->{angle};
    $self->{arc} = 0.0 unless exists $self->{arc};
    $self->{force} = 0.0 unless exists $self->{force};
    $self->{forceRange} = 0.0 unless exists $self->{forceRange};
    $self->{lifetime} = 0.0 unless exists $self->{lifetime};
    $self->{lifeRange} = 0.0 unless exists $self->{lifeRange};
    $self->{gravityX} = 0.0 unless exists $self->{gravityX};
    $self->{gravityY} = 0.0 unless exists $self->{gravityY};
    $self->{start} = undef unless exists $self->{start};
    $self->{end} = undef unless exists $self->{end};
    $self->{additive} = 0 unless exists $self->{additive};
    $self->{line} = 0 unless exists $self->{line};
    $self->{width} = 0.0 unless exists $self->{width};
    $self->{height} = 0.0 unless exists $self->{height};
    $self->{initialSize} = 0.0 unless exists $self->{initialSize};
    $self->{sizeChange} = 0.0 unless exists $self->{sizeChange};
    $self->{texture} = [-1];
    $self->{textureWidth} = 1;
    $self->{textureHeight} = 1;
    $self->{pixels} = [(0) x (0)];
    $self->{disk} = 0 unless exists $self->{disk};
    $self->{minSpin} = 0.0 unless exists $self->{minSpin};
    $self->{spinRange} = 0.0 unless exists $self->{spinRange};
}


sub new {
    my ($class, $capacity, $tank, $flow, $autoDestroy, $radius, $fromAngle, $toAngle, $minForce, $maxForce, $minLife, $maxLife, $gravityX, $gravityY, $start, $end, $additive, $line, $width, $height, $initialSize, $finalSize, $resource) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{particles} = [(undef) x (List::Util::max(1, $capacity))];
        $self->{flow} = $flow;
        $self->{autoDestroy} = $autoDestroy;
        $self->{radius} = $radius;
        $self->{angle} = $fromAngle;
        $self->{arc} = $toAngle - $fromAngle;
        $self->{force} = $minForce;
        $self->{forceRange} = $maxForce - $minForce;
        $self->{lifetime} = $minLife;
        $self->{lifeRange} = $maxLife - $minLife;
        $self->{gravityX} = $gravityX;
        $self->{gravityY} = $gravityY;
        $self->{start} = $start;
        $self->{end} = $end;
        $self->{additive} = $additive;
        $self->{line} = $line;
        $self->{width} = $width;
        $self->{height} = $height;
        $self->{initialSize} = $initialSize * 0.01;
        $self->{sizeChange} = ($finalSize - $initialSize) * 0.01;
        if (!($line) && !((length($resource) == 0))) {
            my $image = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->load($resource);
            $self->{textureWidth} = $image->getWidth();
            $self->{textureHeight} = $image->getHeight();
            $self->{texture} = [(0) x ((((($self->{textureWidth} * $self->{textureHeight}) & 4294967295) ^ 2147483648) - 2147483648))];
            $image->getRGB($self->{texture}, 0, $self->{textureWidth}, 0, 0, $self->{textureWidth}, $self->{textureHeight});
        }
        $self->{remaining} = $tank;
    return $self;
}


sub configureRendering {
    my ($self, $disk, $minSpin, $maxSpin) = @_;
        $self->{disk} = $disk;
        $self->{minSpin} = (($minSpin) * 3.14159265358979 / 180);
        $self->{spinRange} = (($maxSpin - $minSpin) * 3.14159265358979 / 180);
}


sub size {
    my ($self) = @_;
        return $self->{count};
}


sub emit {
    my ($self) = @_;
        if (!defined($self->{particles}->[$self->{count}])) {
            do { my $ja = $self->{particles}; my $ji = $self->{count}; $ja->[$ji] = 'org::allbinary::game::layer::Particle'->new() };
        }
        my $particle = $self->{particles}->[$self->{count}++];
        my $direction = (((0 + $self->{angle}) + (0 + $self->{arc}) * $self->{random}->nextDouble()) * 3.14159265358979 / 180);
        my $speed = (0 + $self->{force}) + (0 + $self->{forceRange}) * $self->{random}->nextDouble();
        my $distance = (0 + $self->{radius}) * sqrt($self->{random}->nextDouble());
        my $bearing = $self->{random}->nextDouble() * 2 * 3.141592653589793;
        $particle->{x} = $distance * cos($bearing);
        $particle->{y} = $distance * sin($bearing);
        $particle->{vx} = $speed * cos($direction);
        $particle->{vy} = $speed * sin($direction);
        $particle->{age} = 0.0;
        $particle->{spin} = (0 + $self->{minSpin}) + (0 + $self->{spinRange}) * $self->{random}->nextDouble();
        $particle->{bearing} = $direction;
        $particle->{life} = List::Util::max(0.001, (0 + $self->{lifetime}) + (0 + $self->{lifeRange}) * $self->{random}->nextDouble());
        if ($self->{remaining} > 0) {
            (--$self->{remaining} < -2147483648 && ($self->{remaining} = 2147483647));
        }
}


sub step {
    my ($self, $elapsed) = @_;
        my $seconds = $elapsed * 0.001;
        for (my $i = (((($self->{count} - 1) & 4294967295) ^ 2147483648) - 2147483648); $i >= 0; $i--) {
            my $particle = $self->{particles}->[$i];
            $particle->{age} += $seconds;
            if ($particle->{age} >= $particle->{life}) {
                do { my $ja = $self->{particles}; my $ji = $i; $ja->[$ji] = $self->{particles}->[--$self->{count}] };
                $self->{particles}->[$self->{count}] = $particle;
                next;
            }
            $particle->{x} += ($particle->{vx} + $self->{gravityX} * $seconds * 0.5) * $seconds;
            $particle->{y} += ($particle->{vy} + $self->{gravityY} * $seconds * 0.5) * $seconds;
            $particle->{vx} += $self->{gravityX} * $seconds;
            $particle->{vy} += $self->{gravityY} * $seconds;
        }
        $self->{credit} += ($self->{flow} < 0.0 ? scalar(@{$self->{particles}}) : $self->{flow} * $seconds);
        my $requested = java::lang::Object::jd2i($self->{credit});
        $self->{credit} -= $requested;
        for (my $i = 0; $i < $requested && $self->{remaining} != 0 && $self->{count} < scalar(@{$self->{particles}}); (++$i > 2147483647 && ($i = -2147483648))) {
            $self->emit();
        }
        return $self->{autoDestroy} && $self->{remaining} == 0 && $self->{count} == 0;
}


sub channel {
    my ($self, $index, $t) = @_;
        return List::Util::max(0, List::Util::min(255, java::lang::Object::jd2i(($self->{start}->[$index] + ((((($self->{end}->[$index] - $self->{start}->[$index]) & 4294967295) ^ 2147483648) - 2147483648)) * $t))));
}


sub blend {
    my ($self, $index, $alpha, $red, $green, $blue) = @_;
        if ($alpha == 0) {
            return;
        }
        my $previous = $self->{pixels}->[$index];
        my $weight = ($self->{additive} ? 255 : ((((255 - $alpha) & 4294967295) ^ 2147483648) - 2147483648));
        my $a = List::Util::min(255, (((($alpha + int((((((((($previous) & 4294967295) >> 24)) * $weight) & 4294967295) ^ 2147483648) - 2147483648) / 255)) & 4294967295) ^ 2147483648) - 2147483648));
        my $r = List::Util::min(255, int(((((((((($red * $alpha) & 4294967295) ^ 2147483648) - 2147483648) + ((((((((($previous) & 4294967295) >> 16)) & 255) * $weight) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) / 255));
        my $g = List::Util::min(255, int(((((((((($green * $alpha) & 4294967295) ^ 2147483648) - 2147483648) + ((((((((($previous) & 4294967295) >> 8)) & 255) * $weight) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) / 255));
        my $b = List::Util::min(255, int(((((((((($blue * $alpha) & 4294967295) ^ 2147483648) - 2147483648) + ((((($previous & 255) * $weight) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) / 255));
        $self->{pixels}->[$index] = ((((((((((((((((($a << 24) & 4294967295) ^ 2147483648) - 2147483648)) | ((((($r << 16) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) | ((((($g << 8) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) | $b) & 4294967295) ^ 2147483648) - 2147483648);
}


sub paint {
    my ($self, $graphics, $x, $y) = @_;
        if ($self->{count} == 0) {
            return;
        }
        my $left = 2147483647;
        my $top = 2147483647;
        my $right = (-2147483648);
        my $bottom = (-2147483648);
        my $pad = ((((2 + java::lang::Object::jd2i(POSIX::ceil(($self->{width} + $self->{height}) * java::lang::Object::jfmax($self->{initialSize}, $self->{initialSize} + $self->{sizeChange})))) & 4294967295) ^ 2147483648) - 2147483648);
        for (my $i = 0; $i < $self->{count}; $i++) {
            my $p = $self->{particles}->[$i];
            $left = List::Util::min($left, ((((java::lang::Object::jd2i($p->{x}) - $pad) & 4294967295) ^ 2147483648) - 2147483648));
            $right = List::Util::max($right, ((((java::lang::Object::jd2i($p->{x}) + $pad) & 4294967295) ^ 2147483648) - 2147483648));
            $top = List::Util::min($top, ((((java::lang::Object::jd2i($p->{y}) - $pad) & 4294967295) ^ 2147483648) - 2147483648));
            $bottom = List::Util::max($bottom, ((((java::lang::Object::jd2i($p->{y}) + $pad) & 4294967295) ^ 2147483648) - 2147483648));
        }
        $left = List::Util::max($left, (((($graphics->getClipX() - $x) & 4294967295) ^ 2147483648) - 2147483648));
        $top = List::Util::max($top, (((($graphics->getClipY() - $y) & 4294967295) ^ 2147483648) - 2147483648));
        $right = List::Util::min($right, (((($graphics->getClipX() + $graphics->getClipWidth() - $x) & 4294967295) ^ 2147483648) - 2147483648));
        $bottom = List::Util::min($bottom, (((($graphics->getClipY() + $graphics->getClipHeight() - $y) & 4294967295) ^ 2147483648) - 2147483648));
        my $stride = (((($right - $left) & 4294967295) ^ 2147483648) - 2147483648);
        my $rows = (((($bottom - $top) & 4294967295) ^ 2147483648) - 2147483648);
        if ($stride <= 0 || $rows <= 0) {
            return;
        }
        my $length = (((($stride * $rows) & 4294967295) ^ 2147483648) - 2147483648);
        if (scalar(@{$self->{pixels}}) < $length) {
            $self->{pixels} = [(0) x ((((($length + int($length / 4)) & 4294967295) ^ 2147483648) - 2147483648))];
        }
        'java::util::Arrays'->fill($self->{pixels}, 0, $length, 0);
        for (my $i = 0; $i < $self->{count}; $i++) {
            my $p = $self->{particles}->[$i];
            my $t = do { my $jl = $p->{age}; my $jr = $p->{life}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            my $alpha = $self->channel(3, $t);
            my $red = $self->channel(0, $t);
            my $green = $self->channel(1, $t);
            my $blue = $self->channel(2, $t);
            my $scale = $self->{initialSize} + $t * $self->{sizeChange};
            my $w = List::Util::max(1, int(java::lang::Object::jround_long($self->{width} * $scale)));
            my $h = List::Util::max(1, int(java::lang::Object::jround_long($self->{height} * $scale)));
            my $cx = ((((int(java::lang::Object::jround_long($p->{x})) - $left) & 4294967295) ^ 2147483648) - 2147483648);
            my $cy = ((((int(java::lang::Object::jround_long($p->{y})) - $top) & 4294967295) ^ 2147483648) - 2147483648);
            if ($self->{disk}) {
                for (my $dy = List::Util::max(((((-($w)) & 4294967295) ^ 2147483648) - 2147483648), ((((-($cy)) & 4294967295) ^ 2147483648) - 2147483648)); $dy <= List::Util::min($w, (((($rows - 1 - $cy) & 4294967295) ^ 2147483648) - 2147483648)); $dy++) {
                    my $extent = java::lang::Object::jd2i(sqrt($w * $w - $dy * $dy));
                    for (my $dx = List::Util::max(((((-($extent)) & 4294967295) ^ 2147483648) - 2147483648), ((((-($cx)) & 4294967295) ^ 2147483648) - 2147483648)); $dx <= List::Util::min($extent, (((($stride - 1 - $cx) & 4294967295) ^ 2147483648) - 2147483648)); $dx++) {
                        $self->blend(($cy + $dy) * $stride + $cx + $dx, $alpha, $red, $green, $blue);
                    }
                }
            } elsif ($self->{line}) {
                my $direction = ($p->{spin} == 0.0 && ($p->{vx} != 0.0 || $p->{vy} != 0.0) ? atan2($p->{vy}, $p->{vx}) : $p->{bearing} + $p->{age} * $p->{spin});
                my $cos = cos($direction);
                my $sin = sin($direction);
                for (my $j = int(((((-($w)) & 4294967295) ^ 2147483648) - 2147483648) / 2); $j < (((($w - int($w / 2)) & 4294967295) ^ 2147483648) - 2147483648); $j++) {
                    for (my $k = int(((((-($h)) & 4294967295) ^ 2147483648) - 2147483648) / 2); $k < (((($h - int($h / 2)) & 4294967295) ^ 2147483648) - 2147483648); $k++) {
                        my $px = (((($cx + int(java::lang::Object::jround_long($cos * $j - $sin * $k))) & 4294967295) ^ 2147483648) - 2147483648);
                        my $py = (((($cy + int(java::lang::Object::jround_long($sin * $j + $cos * $k))) & 4294967295) ^ 2147483648) - 2147483648);
                        if ($px >= 0 && $py >= 0 && $px < $stride && $py < $rows) {
                            $self->blend((((((((($py * $stride) & 4294967295) ^ 2147483648) - 2147483648) + $px) & 4294967295) ^ 2147483648) - 2147483648), $alpha, $red, $green, $blue);
                        }
                    }
                }
            } elsif ($p->{spin} != 0.0) {
                my $cos = cos($p->{age} * $p->{spin});
                my $sin = sin($p->{age} * $p->{spin});
                my $radius = java::lang::Object::jd2i(POSIX::ceil('Math'->hypot($w, $h) / 2.0));
                for (my $py = List::Util::max(0, (((($cy - $radius) & 4294967295) ^ 2147483648) - 2147483648)); $py < List::Util::min($rows, (((($cy + $radius) & 4294967295) ^ 2147483648) - 2147483648)); $py++) {
                    for (my $px = List::Util::max(0, (((($cx - $radius) & 4294967295) ^ 2147483648) - 2147483648)); $px < List::Util::min($stride, (((($cx + $radius) & 4294967295) ^ 2147483648) - 2147483648)); $px++) {
                        my $dx = (((($px - $cx) & 4294967295) ^ 2147483648) - 2147483648) + 0.5;
                        my $dy = (((($py - $cy) & 4294967295) ^ 2147483648) - 2147483648) + 0.5;
                        my $sx = java::lang::Object::jd2i(POSIX::floor((0.5 + do { my $jl = ($dx * $cos + $dy * $sin); my $jr = $w; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) * $self->{textureWidth}));
                        my $sy = java::lang::Object::jd2i(POSIX::floor((0.5 + do { my $jl = ($dy * $cos - $dx * $sin); my $jr = $h; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) * $self->{textureHeight}));
                        if ($sx < 0 || $sy < 0 || $sx >= $self->{textureWidth} || $sy >= $self->{textureHeight}) {
                            next;
                        }
                        my $sample = $self->{texture}->[(((($sy * $self->{textureWidth}) & 4294967295) ^ 2147483648) - 2147483648) + $sx];
                        $self->blend((((((((($py * $stride) & 4294967295) ^ 2147483648) - 2147483648) + $px) & 4294967295) ^ 2147483648) - 2147483648), int((((($alpha * (((($sample) & 4294967295) >> 24))) & 4294967295) ^ 2147483648) - 2147483648) / 255), int((((($red * ((((($sample) & 4294967295) >> 16)) & 255)) & 4294967295) ^ 2147483648) - 2147483648) / 255), int((((($green * ((((($sample) & 4294967295) >> 8)) & 255)) & 4294967295) ^ 2147483648) - 2147483648) / 255), int((((($blue * ($sample & 255)) & 4294967295) ^ 2147483648) - 2147483648) / 255));
                    }
                }
            } else {
                my $ox = (((($cx - int($w / 2)) & 4294967295) ^ 2147483648) - 2147483648);
                my $oy = (((($cy - int($h / 2)) & 4294967295) ^ 2147483648) - 2147483648);
                for (my $py = List::Util::max(0, $oy); $py < List::Util::min($rows, (((($oy + $h) & 4294967295) ^ 2147483648) - 2147483648)); $py++) {
                    my $sy = ((((int(((((((((($py - $oy) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{textureHeight}) & 4294967295) ^ 2147483648) - 2147483648) / $h)) & 4294967295) ^ 2147483648) - 2147483648);
                    for (my $px = List::Util::max(0, $ox); $px < List::Util::min($stride, (((($ox + $w) & 4294967295) ^ 2147483648) - 2147483648)); $px++) {
                        my $sample = $self->{texture}->[(((($sy * $self->{textureWidth}) & 4294967295) ^ 2147483648) - 2147483648) + ((((int(((((((((($px - $ox) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{textureWidth}) & 4294967295) ^ 2147483648) - 2147483648) / $w)) & 4294967295) ^ 2147483648) - 2147483648)];
                        $self->blend((((((((($py * $stride) & 4294967295) ^ 2147483648) - 2147483648) + $px) & 4294967295) ^ 2147483648) - 2147483648), int((((($alpha * (((($sample) & 4294967295) >> 24))) & 4294967295) ^ 2147483648) - 2147483648) / 255), int((((($red * ((((($sample) & 4294967295) >> 16)) & 255)) & 4294967295) ^ 2147483648) - 2147483648) / 255), int((((($green * ((((($sample) & 4294967295) >> 8)) & 255)) & 4294967295) ^ 2147483648) - 2147483648) / 255), int((((($blue * ($sample & 255)) & 4294967295) ^ 2147483648) - 2147483648) / 255));
                    }
                }
            }
        }
        for (my $i = 0; $i < $length; $i++) {
            my $pixel = $self->{pixels}->[$i];
            my $alpha = ((($pixel) & 4294967295) >> 24);
            if ($alpha > 0 && $alpha < 255) {
                $self->{pixels}->[$i] = ((((((((((((((((($alpha << 24) & 4294967295) ^ 2147483648) - 2147483648)) | ((((((((((int(((((((((($pixel) & 4294967295) >> 16)) & 255) * 255) & 4294967295) ^ 2147483648) - 2147483648) / $alpha)) & 4294967295) ^ 2147483648) - 2147483648)) << 16) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) | ((((((((((int(((((((((($pixel) & 4294967295) >> 8)) & 255) * 255) & 4294967295) ^ 2147483648) - 2147483648) / $alpha)) & 4294967295) ^ 2147483648) - 2147483648)) << 8) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) | (((((int(((((($pixel & 255) * 255) & 4294967295) ^ 2147483648) - 2147483648) / $alpha)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
        $graphics->drawRGB($self->{pixels}, 0, $stride, (((($x + $left) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $top) & 4294967295) ^ 2147483648) - 2147483648), $stride, $rows, 1);
}
{
    package org::allbinary::game::layer::Particle;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{x} = 0.0 unless exists $self->{x};
        $self->{y} = 0.0 unless exists $self->{y};
        $self->{vx} = 0.0 unless exists $self->{vx};
        $self->{vy} = 0.0 unless exists $self->{vy};
        $self->{age} = 0.0 unless exists $self->{age};
        $self->{life} = 0.0 unless exists $self->{life};
        $self->{spin} = 0.0 unless exists $self->{spin};
        $self->{bearing} = 0.0 unless exists $self->{bearing};
    }

    sub new {
        my ($class) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
        return $self;
    }
    }


use java::lang::Object ();
# use java::util::Arrays ();
use java::util::Random ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();

1;

