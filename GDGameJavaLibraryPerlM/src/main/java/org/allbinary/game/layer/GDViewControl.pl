# Generated Code Do Not Modify

# Screen controls and outline for a primitive drawing object. 
package org::allbinary::game::layer::GDViewControl;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDViewControl'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{width} = 0 unless exists $self->{width};
    $self->{size} = 0 unless exists $self->{size};
    $self->{color} = 0 unless exists $self->{color};
    $self->{trackHeight} = 0 unless exists $self->{trackHeight};
    $self->{low} = 0.0 unless exists $self->{low};
    $self->{high} = 0.0 unless exists $self->{high};
    $self->{spacing} = 0.0 unless exists $self->{spacing};
    $self->{value} = 0.0 unless exists $self->{value};
    $self->{checkbox} = 0 unless exists $self->{checkbox};
    $self->{checked} = 0 unless exists $self->{checked};
    $self->{readOnly} = 0 unless exists $self->{readOnly};
    $self->{topAligned} = 0 unless exists $self->{topAligned};
    $self->{border} = 0 unless exists $self->{border};
    $self->{left} = 0 unless exists $self->{left};
    $self->{top} = 0 unless exists $self->{top};
    $self->{right} = 0 unless exists $self->{right};
    $self->{bottom} = 0 unless exists $self->{bottom};
    $self->{outline} = 0 unless exists $self->{outline};
    $self->{thickness} = 1;
    $self->{drawBorder} = 0 unless exists $self->{drawBorder};
    $self->{pixels} = [(0) x (0)];
    $self->{lineColor} = 0 unless exists $self->{lineColor};
    $self->{filledWidth} = -1;
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub meter {
    my ($self, $width, $height, $maximum, $value) = @_;
        if ($width < 1 || $height < 1 || $width > 4096 || $height > 4096 || (((($width * $height) & 4294967295) ^ 2147483648) - 2147483648) > 4194304) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Invalid continuous bar dimensions");
        }
        $self->slider($width, $height, 1, 0x1877d3, 0, $maximum, 0, $value);
        $self->{readOnly} = 1;
        $self->{topAligned} = 1;
}


sub maximum {
    my ($self) = @_;
        return $self->{high};
}


sub isMeter {
    my ($self) = @_;
        return $self->{topAligned};
}


sub parseColor {
    my ($self, $tint) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb(join("", split(quotemeta(" "), $tint, -1)));
}


sub slider {
    my ($self, $length, $height, $thumb, $tint, $minimum, $maximum, $interval, $initial) = @_;
        $self->{width} = List::Util::max(1, $length);
        $self->{trackHeight} = List::Util::max(1, $height);
        $self->{size} = List::Util::max(1, $thumb);
        $self->{color} = $tint;
        $self->{low} = $minimum;
        $self->{high} = $maximum;
        $self->{spacing} = $interval;
        $self->setValue($initial);
}


sub checkbox {
    my ($self, $side, $tint, $initial) = @_;
        $self->{checkbox} = 1;
        $self->{color} = $tint;
        $self->{size} = $side;
        $self->{checked} = $initial;
}


sub setChecked {
    my ($self, $value) = @_;
        $self->{checked} = $value;
}


sub setReadOnly {
    my ($self, $readOnly) = @_;
        $self->{readOnly} = $readOnly;
}


sub checked {
    my ($self) = @_;
        return $self->{checked};
}


sub setValue {
    my ($self, $next) = @_;
        $self->{value} = java::lang::Object::jfmin($self->{high}, java::lang::Object::jfmax($self->{low}, $next));
}


sub setMaximum {
    my ($self, $maximum) = @_;
        $self->{high} = java::lang::Object::jfmax($self->{low}, $maximum);
        $self->setValue($self->{value});
}


sub value {
    my ($self) = @_;
        return $self->{value};
}


sub contains {
    my ($self, $x, $y) = @_;
        if ($self->{readOnly}) {
            return 0;
        }
        if ($self->{checkbox}) {
            return $x >= 0 && $y >= 0 && $x < $self->{size} && $y < $self->{size};
        }
        return !($self->{border}) && $x >= int(((((-($self->{size})) & 4294967295) ^ 2147483648) - 2147483648) / 2) && $x <= (((($self->{width} + int($self->{size} / 2)) & 4294967295) ^ 2147483648) - 2147483648) && ((((abs($y)) & 4294967295) ^ 2147483648) - 2147483648) <= $self->{size};
}


sub input {
    my ($self, $x, $press) = @_;
        if ($self->{readOnly}) {
            return;
        }
        if ($self->{checkbox}) {
            if ($press) {
                $self->{checked} = !($self->{checked});
            }
            return;
        }
        my $offset = do { my $jl = $x * ($self->{high} - $self->{low}); my $jr = $self->{width}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        if ($self->{spacing} > 0.0) {
            my $ticks = java::lang::Object::jround_long(do { my $jl = $offset; my $jr = $self->{spacing}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            my $inverse = do { my $jl = 1.0; my $jr = $self->{spacing}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            $self->setValue($self->{low} + (($inverse == 'Math'->rint($inverse) ? do { my $jl = $ticks; my $jr = $inverse; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } : $ticks * $self->{spacing})));
        } else {
            $self->setValue($self->{low} + $offset);
        }
}


sub rectangle {
    my ($self, $x1, $y1, $x2, $y2, $tint) = @_;
        $self->{border} = 1;
        $self->{drawBorder} = 1;
        $self->{left} = $x1;
        $self->{top} = $y1;
        $self->{right} = $x2;
        $self->{bottom} = $y2;
        $self->{color} = $tint;
}


sub beginFrame {
    my ($self) = @_;
        $self->{drawBorder} = 0;
}


sub paintMeter {
    my ($self, $graphics, $x, $y) = @_;
        my $filled = ($self->{high} > $self->{low} ? int(java::lang::Object::jround_long(do { my $jl = $self->{width} * ($self->{value} - $self->{low}); my $jr = ($self->{high} - $self->{low}); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })) : 0);
        my $length = (((($self->{width} * $self->{trackHeight}) & 4294967295) ^ 2147483648) - 2147483648);
        if ($length != scalar(@{$self->{pixels}}) || $filled != $self->{filledWidth} || $self->{lineColor} != $self->{color}) {
            if (scalar(@{$self->{pixels}}) != $length) {
                $self->{pixels} = [(0) x ($length)];
            }
            $self->{lineColor} = $self->{color};
            $self->{filledWidth} = $filled;
            my $paint = ((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $self->{color}) & 4294967295) ^ 2147483648) - 2147483648);
            for (my $column = 0; $column < $self->{width}; $column++) {
                $self->{pixels}->[$column] = ($column < $filled ? $paint : 0x609ba9b8);
            }
            for (my $offset = $self->{width}; $offset < $length; $offset = (((($offset + ($self->{width})) & 4294967295) ^ 2147483648) - 2147483648)) {
                java::lang::System::arraycopy($self->{pixels}, 0, $self->{pixels}, $offset, $self->{width});
            }
        }
        $graphics->drawRGB($self->{pixels}, 0, $self->{width}, $x, ($self->{topAligned} ? $y : (((($y - int($self->{trackHeight} / 2)) & 4294967295) ^ 2147483648) - 2147483648)), $self->{width}, $self->{trackHeight}, 1);
}


sub edge {
    my ($self, $graphics, $x, $y, $width, $height) = @_;
        my $left = List::Util::max($x, $graphics->getClipX());
        my $top = List::Util::max($y, $graphics->getClipY());
        my $right = List::Util::min((((($x + $width) & 4294967295) ^ 2147483648) - 2147483648), (((($graphics->getClipX() + $graphics->getClipWidth()) & 4294967295) ^ 2147483648) - 2147483648));
        my $bottom = List::Util::min((((($y + $height) & 4294967295) ^ 2147483648) - 2147483648), (((($graphics->getClipY() + $graphics->getClipHeight()) & 4294967295) ^ 2147483648) - 2147483648));
        if ($left >= $right || $top >= $bottom) {
            return;
        }
        my $length = ((((((((($right - $left) & 4294967295) ^ 2147483648) - 2147483648)) * ((((($bottom - $top) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        if ($length > scalar(@{$self->{pixels}}) || $self->{lineColor} != $self->{color}) {
            $self->{pixels} = [(0) x ($length)];
            $self->{lineColor} = $self->{color};
            'java::util::Arrays'->fill($self->{pixels}, ((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $self->{color}) & 4294967295) ^ 2147483648) - 2147483648));
        }
        $graphics->drawRGB($self->{pixels}, 0, (((($right - $left) & 4294967295) ^ 2147483648) - 2147483648), $left, $top, (((($right - $left) & 4294967295) ^ 2147483648) - 2147483648), (((($bottom - $top) & 4294967295) ^ 2147483648) - 2147483648), 1);
}


sub paint {
    my ($self, $graphics, $x, $y) = @_;
        if ($self->{border}) {
            if ($self->{drawBorder}) {
                my $width = (((($self->{right} - $self->{left}) & 4294967295) ^ 2147483648) - 2147483648);
                my $height = (((($self->{bottom} - $self->{top}) & 4294967295) ^ 2147483648) - 2147483648);
                $self->edge($graphics, (((($x + $self->{left}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{top}) & 4294967295) ^ 2147483648) - 2147483648), $width, $self->{thickness});
                $self->edge($graphics, (((($x + $self->{left}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{bottom} - $self->{thickness}) & 4294967295) ^ 2147483648) - 2147483648), $width, $self->{thickness});
                $self->edge($graphics, (((($x + $self->{left}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{top}) & 4294967295) ^ 2147483648) - 2147483648), $self->{thickness}, $height);
                $self->edge($graphics, (((($x + $self->{right} - $self->{thickness}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{top}) & 4294967295) ^ 2147483648) - 2147483648), $self->{thickness}, $height);
            }
            return;
        }
        if ($self->{readOnly} && !($self->{checkbox}) && ($self->{topAligned} || $self->{trackHeight} >= $self->{size})) {
            $self->paintMeter($graphics, $x, $y);
            return;
        }
        my $radius = int($self->{size} / 2);
        my $width = ($self->{checkbox} ? $self->{size} : (((($self->{width} + $self->{size}) & 4294967295) ^ 2147483648) - 2147483648));
        if ($width <= 0 || $self->{size} <= 0) {
            return;
        }
        if (scalar(@{$self->{pixels}}) != (((($width * $self->{size}) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->{pixels} = [(0) x ((((($width * $self->{size}) & 4294967295) ^ 2147483648) - 2147483648))];
        }
        my $thumb = (((($radius + (($self->{high} > $self->{low} ? int(java::lang::Object::jround_long(do { my $jl = $self->{width} * ($self->{value} - $self->{low}); my $jr = ($self->{high} - $self->{low}); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })) : 0))) & 4294967295) ^ 2147483648) - 2147483648);
        my $ink = ((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $self->{color}) & 4294967295) ^ 2147483648) - 2147483648);
        for (my $row = 0; $row < $self->{size}; $row++) {
            for (my $column = 0; $column < $width; $column++) {
                my $pixel = 0;
                if ($self->{checkbox}) {
                    my $edge = $row < 2 || $column < 2 || $row >= (((($self->{size} - 2) & 4294967295) ^ 2147483648) - 2147483648) || $column >= (((($self->{size} - 2) & 4294967295) ^ 2147483648) - 2147483648);
                    my $tick = ((((abs((((($row + ((((abs((((($column - int($self->{size} / 3)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) - int((((($self->{size} * 2) & 4294967295) ^ 2147483648) - 2147483648) / 3)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) <= 1 && $column >= int($self->{size} / 6) && $column < int((((($self->{size} * 5) & 4294967295) ^ 2147483648) - 2147483648) / 6);
                    $pixel = ($edge || ($self->{checked} && !($tick)) ? $ink : ((((0xffffffff) & 4294967295) ^ 2147483648) - 2147483648));
                } else {
                    my $dx = (((($column - $thumb) & 4294967295) ^ 2147483648) - 2147483648);
                    my $dy = (((($row - $radius) & 4294967295) ^ 2147483648) - 2147483648);
                    if ((((((((($dx * $dx) & 4294967295) ^ 2147483648) - 2147483648) + (((($dy * $dy) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648) <= (((($radius * $radius) & 4294967295) ^ 2147483648) - 2147483648)) {
                        $pixel = $ink;
                    } elsif ($column >= $radius && $column < (((($width - $radius) & 4294967295) ^ 2147483648) - 2147483648) && $row >= (((($radius - int($self->{trackHeight} / 2)) & 4294967295) ^ 2147483648) - 2147483648) && $row < (((($radius - int($self->{trackHeight} / 2) + $self->{trackHeight}) & 4294967295) ^ 2147483648) - 2147483648)) {
                        $pixel = ($column < $thumb ? $ink : ((((0xff9ba9b8) & 4294967295) ^ 2147483648) - 2147483648));
                    }
                }
                $self->{pixels}->[(((($row * $width) & 4294967295) ^ 2147483648) - 2147483648) + $column] = $pixel;
            }
        }
        $graphics->drawRGB($self->{pixels}, 0, $width, ($self->{checkbox} ? $x : (((($x - $radius) & 4294967295) ^ 2147483648) - 2147483648)), ($self->{checkbox} ? $y : (((($y - $radius) & 4294967295) ^ 2147483648) - 2147483648)), $width, $self->{size}, 1);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::util::Arrays ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::GDRichText ();
use java::lang::System ();

1;

