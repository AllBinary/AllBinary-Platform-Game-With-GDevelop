# Generated Code Do Not Modify

# Projects live layer positions into a fixed map or a player-relative radar. 
package org::allbinary::game::layer::GDMinimap;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $NONE, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDMinimap'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{dots} = 'java::util::ArrayList'->new();
    $self->{pixels} = [(0) x (0)];
    $self->{used} = 0 unless exists $self->{used};
    $self->{count} = 0 unless exists $self->{count};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{shiftX} = 0 unless exists $self->{shiftX};
    $self->{shiftY} = 0 unless exists $self->{shiftY};
    $self->{follow} = 0 unless exists $self->{follow};
    $self->{round} = 0 unless exists $self->{round};
    $self->{rotate} = 0 unless exists $self->{rotate};
    $self->{sweep} = 0.0 unless exists $self->{sweep};
    $self->{speed} = 0.0 unless exists $self->{speed};
    $self->{focusX} = 0.0 unless exists $self->{focusX};
    $self->{focusY} = 0.0 unless exists $self->{focusY};
    $self->{angle} = 0.0 unless exists $self->{angle};
    $self->{radiusX} = 0.0 unless exists $self->{radiusX};
    $self->{radiusY} = 0.0 unless exists $self->{radiusY};
    $self->{scaleX} = 0.0 unless exists $self->{scaleX};
    $self->{scaleY} = 0.0 unless exists $self->{scaleY};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub begin {
    my ($self, $map, $follow, $round, $rotate, $padding, $range, $speed, $left, $top, $areaWidth, $areaHeight, $shiftX, $shiftY, $elapsed) = @_;
        $self->{used} = 0;
        $self->{width} = $map->{gdObject}->{width};
        $self->{height} = $map->{gdObject}->{height};
        $self->{shiftX} = $shiftX;
        $self->{shiftY} = $shiftY;
        $self->{follow} = $follow;
        $self->{round} = $round;
        $self->{rotate} = $rotate;
        $self->{speed} = $speed;
        $self->{sweep} = java::lang::Object::jdrem(($self->{sweep} + $elapsed * $speed * 0.001), 360.0);
        $self->{focusX} = $left + $areaWidth / 2.0;
        $self->{focusY} = $top + $areaHeight / 2.0;
        $self->{angle} = 0.0;
        $self->{radiusX} = java::lang::Object::jfmax(1, $self->{width} / 2.0 - $padding);
        $self->{radiusY} = java::lang::Object::jfmax(1, $self->{height} / 2.0 - $padding);
        $self->{scaleX} = do { my $jl = $self->{radiusX}; my $jr = java::lang::Object::jfmax(1, ($follow ? $range : $areaWidth / 2.0)); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        $self->{scaleY} = do { my $jl = $self->{radiusY}; my $jr = java::lang::Object::jfmax(1, ($follow ? $range : $areaHeight / 2.0)); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
}


sub focus {
    my ($self, $candidates) = @_;
        if (!($self->{follow}) || $candidates->size() == 0) {
            return;
        }
        my $target = $candidates->get(0);
        $self->{focusX} = (((($target->{gdObject}->CenterX() + $self->{shiftX} - $target->{viewOriginX}) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{focusY} = (((($target->{gdObject}->CenterY() + $self->{shiftY} - $target->{viewOriginY}) & 4294967295) ^ 2147483648) - 2147483648);
        if ($self->{rotate}) {
            $self->{angle} = -$target->{gdObject}->Angle();
        }
}


# throws Exception
sub mark {
    my ($self, $layers, $color, $shape, $size, $edge, $rotateMarker) = @_;
        my $rgb = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($color);
        my $cos = cos((($self->{angle}) * 3.14159265358979 / 180));
        my $sin = sin((($self->{angle}) * 3.14159265358979 / 180));
        for (my $i = 0; $i < $layers->size(); $i++) {
            my $layer = $layers->get($i);
            if ($layer->isDestroyed()) {
                next;
            }
            my $dx = (((($layer->{gdObject}->CenterX() + $self->{shiftX} - $layer->{viewOriginX}) & 4294967295) ^ 2147483648) - 2147483648) - $self->{focusX};
            my $dy = (((($layer->{gdObject}->CenterY() + $self->{shiftY} - $layer->{viewOriginY}) & 4294967295) ^ 2147483648) - 2147483648) - $self->{focusY};
            my $x = ($dx * $cos - $dy * $sin) * $self->{scaleX};
            my $y = ($dy * $cos + $dx * $sin) * $self->{scaleY};
            my $distance = ($self->{round} ? 'Math'->hypot(do { my $jl = $x; my $jr = $self->{radiusX}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, do { my $jl = $y; my $jr = $self->{radiusY}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) : java::lang::Object::jfmax(abs(do { my $jl = $x; my $jr = $self->{radiusX}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }), abs(do { my $jl = $y; my $jr = $self->{radiusY}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
            if ($distance > 1.0) {
                if (!($edge)) {
                    next;
                }
                $x /= $distance;
                $y /= $distance;
            }
            if ((0 + $self->{used}) == $self->{dots}->size()) {
                $self->{dots}->add([(0) x (6)]);
            }
            my $dot = $self->{dots}->get(($self->{used}++ + 0 * ($self->{used} > 2147483647 && ($self->{used} = -2147483648))));
            $dot->[0] = int(java::lang::Object::jround_long($x));
            $dot->[1] = int(java::lang::Object::jround_long($y));
            $dot->[2] = $rgb;
            $dot->[3] = List::Util::max(1, int(java::lang::Object::jround_long($size / 2.0)));
            $dot->[4] = (("Square" eq ($shape // "\x{110000}")) ? 4 : (("Triangle" eq ($shape // "\x{110000}")) ? 3 : (("Star" eq ($shape // "\x{110000}")) ? 10 : (("Diamond" eq ($shape // "\x{110000}")) ? 8 : 0))));
            $dot->[5] = ((((java::lang::Object::jd2i($self->{angle}) + (($rotateMarker ? $layer->{gdObject}->Angle() : 0))) & 4294967295) ^ 2147483648) - 2147483648);
        }
}


sub finish {
    my ($self) = @_;
        $self->{count} = $self->{used};
}


sub line {
    my ($self, $x1, $y1, $x2, $y2, $rgb) = @_;
        my $length = List::Util::max(1, List::Util::max(((((abs((((($x2 - $x1) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648), ((((abs((((($y2 - $y1) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)));
        for (my $i = 0; $i <= $length; $i++) {
            my $x = $x1 + java::lang::Object::jround_int(do { my $jl = ((((($x2 - $x1) & 4294967295) ^ 2147483648) - 2147483648)) * $i; my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            my $y = $y1 + java::lang::Object::jround_int(do { my $jl = ((((($y2 - $y1) & 4294967295) ^ 2147483648) - 2147483648)) * $i; my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            if ($x >= 0 && $x < $self->{width} && $y >= 0 && $y < $self->{height}) {
                $self->{pixels}->[(((($y * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + $x] = ((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $rgb) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
}


sub paint {
    my ($self, $graphics, $left, $top) = @_;
        if ($self->{width} <= 0 || $self->{height} <= 0) {
            return;
        }
        if (scalar(@{$self->{pixels}}) != (((($self->{width} * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->{pixels} = [(0) x ((((($self->{width} * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648))];
        } else {
            'java::util::Arrays'->fill($self->{pixels}, 0);
        }
        my $cx = int($self->{width} / 2);
        my $cy = int($self->{height} / 2);
        if ($self->{speed} != 0.0) {
            $self->line($cx, $cy, (((($cx + java::lang::Object::jd2i(($self->{radiusX} * cos((($self->{sweep}) * 3.14159265358979 / 180))))) & 4294967295) ^ 2147483648) - 2147483648), (((($cy + java::lang::Object::jd2i(($self->{radiusY} * sin((($self->{sweep}) * 3.14159265358979 / 180))))) & 4294967295) ^ 2147483648) - 2147483648), 0x55bb99);
        }
        for (my $i = 0; $i < $self->{count}; $i++) {
            my $dot = $self->{dots}->get($i);
            my $x = (((($cx + $dot->[0]) & 4294967295) ^ 2147483648) - 2147483648);
            my $y = (((($cy + $dot->[1]) & 4294967295) ^ 2147483648) - 2147483648);
            my $r = $dot->[3];
            if ($dot->[4] == 0 || $dot->[4] == 4) {
                for (my $row = ((((-($r)) & 4294967295) ^ 2147483648) - 2147483648); $row <= $r; $row++) {
                    my $extent = ($dot->[4] == 4 ? $r : java::lang::Object::jd2i(sqrt((((((((($r * $r) & 4294967295) ^ 2147483648) - 2147483648) - (((($row * $row) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648))));
                    $self->line((((($x - $extent) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $row) & 4294967295) ^ 2147483648) - 2147483648), (((($x + $extent) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $row) & 4294967295) ^ 2147483648) - 2147483648), $dot->[2]);
                }
            } else {
                my $sides = ($dot->[4] == 8 ? 4 : $dot->[4]);
                my $previousX = $x;
                my $previousY = $y;
                for (my $point = 0; $point <= $sides; $point++) {
                    my $angle = (($dot->[5] + do { my $jl = $point * 360.0; my $jr = $sides; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) * 3.14159265358979 / 180);
                    my $radius = ($sides == 10 && do { use integer; $point % 2 } == 1 ? int($r / 2) : $r);
                    my $nextX = (((($x + int(java::lang::Object::jround_long($radius * cos($angle)))) & 4294967295) ^ 2147483648) - 2147483648);
                    my $nextY = (((($y + int(java::lang::Object::jround_long($radius * sin($angle)))) & 4294967295) ^ 2147483648) - 2147483648);
                    if ($point > 0) {
                        $self->line($previousX, $previousY, $nextX, $nextY, $dot->[2]);
                    }
                    $previousX = $nextX;
                    $previousY = $nextY;
                }
            }
        }
        $graphics->drawRGB($self->{pixels}, 0, $self->{width}, $left, $top, $self->{width}, $self->{height}, 1);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::ArrayList ();
# use java::util::Arrays ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::game::layer::GDRichText ();

1;

