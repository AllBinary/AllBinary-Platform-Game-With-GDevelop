# Generated Code Do Not Modify

# Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
package org::allbinary::game::layer::GDStrokeSurface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDStrokeSurface'->new(0, 0) };

sub _init_fields {
    my ($self) = @_;
    $self->{stride} = 0 unless exists $self->{stride};
    $self->{rows} = 0 unless exists $self->{rows};
    $self->{pixels} = undef unless exists $self->{pixels};
    $self->{left} = 0 unless exists $self->{left};
    $self->{top} = 0 unless exists $self->{top};
    $self->{right} = 0 unless exists $self->{right};
    $self->{bottom} = 0 unless exists $self->{bottom};
    $self->{color} = ((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648);
}


sub new {
    my ($class, $width, $height) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{stride} = $width;
        $self->{rows} = $height;
        $self->{pixels} = [(0) x ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))];
        $self->{left} = $width;
        $self->{top} = $height;
    return $self;
}


sub width {
    my ($self) = @_;
        return List::Util::max(0, (((($self->{right} - $self->{left}) & 4294967295) ^ 2147483648) - 2147483648));
}


sub height {
    my ($self) = @_;
        return List::Util::max(0, (((($self->{bottom} - $self->{top}) & 4294967295) ^ 2147483648) - 2147483648));
}


sub left {
    my ($self) = @_;
        return $self->{left};
}


sub top {
    my ($self) = @_;
        return $self->{top};
}


sub setColor {
    my ($self, $rgb) = @_;
        if (!java::lang::Object::jsame($self, $org::allbinary::game::layer::GDStrokeSurface::EMPTY)
            ) {
            $self->{color} = ((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $rgb) & 4294967295) ^ 2147483648) - 2147483648);
        }
}


sub clear {
    my ($self) = @_;
        if ($self->width() == 0) {
            return;
        }
        for (my $y = $self->{top}; $y < $self->{bottom}; $y++) {
            'java::util::Arrays'->fill($self->{pixels}, (((((((($y * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648) + $self->{left}) & 4294967295) ^ 2147483648) - 2147483648), (((((((($y * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648) + $self->{right}) & 4294967295) ^ 2147483648) - 2147483648), 0);
        }
        $self->{left} = $self->{stride};
        $self->{right} = 0;
        $self->{top} = $self->{rows};
        $self->{bottom} = 0;
}


sub stroke {
    my ($self, $x1, $y1, $x2, $y2, $diameter) = @_;
        if ($diameter <= 0.0 || java::lang::Object::jsame($self, $org::allbinary::game::layer::GDStrokeSurface::EMPTY)
            ) {
            return;
        }
        my $radius = java::lang::Object::jfmax(0.5, $diameter / 2.0);
        my $minX = List::Util::max(0, java::lang::Object::jd2i(POSIX::floor(java::lang::Object::jfmin($x1, $x2) - $radius)));
        my $minY = List::Util::max(0, java::lang::Object::jd2i(POSIX::floor(java::lang::Object::jfmin($y1, $y2) - $radius)));
        my $maxX = List::Util::min((((($self->{stride} - 1) & 4294967295) ^ 2147483648) - 2147483648), java::lang::Object::jd2i(POSIX::ceil(java::lang::Object::jfmax($x1, $x2) + $radius)));
        my $maxY = List::Util::min((((($self->{rows} - 1) & 4294967295) ^ 2147483648) - 2147483648), java::lang::Object::jd2i(POSIX::ceil(java::lang::Object::jfmax($y1, $y2) + $radius)));
        my $dx = $x2 - $x1;
        my $dy = $y2 - $y1;
        my $squared = $dx * $dx + $dy * $dy;
        for (my $y = $minY; $y <= $maxY; $y++) {
            for (my $x = $minX; $x <= $maxX; $x++) {
                my $t = ($squared == 0.0 ? 0 : java::lang::Object::jfmax(0, java::lang::Object::jfmin(1, do { my $jl = (($x - $x1) * $dx + ($y - $y1) * $dy); my $jr = $squared; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
                my $rx = $x - $x1 - $t * $dx;
                my $ry = $y - $y1 - $t * $dy;
                if ($rx * $rx + $ry * $ry <= $radius * $radius) {
                    $self->{pixels}->[(((($y * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648) + $x] = $self->{color};
                    $self->{left} = List::Util::min($self->{left}, $x);
                    $self->{top} = List::Util::min($self->{top}, $y);
                    $self->{right} = List::Util::max($self->{right}, (((($x + 1) & 4294967295) ^ 2147483648) - 2147483648));
                    $self->{bottom} = List::Util::max($self->{bottom}, (((($y + 1) & 4294967295) ^ 2147483648) - 2147483648));
                }
            }
        }
}


sub pixel {
    my ($self, $x, $y) = @_;
        if ($x < $self->{left} || $x >= $self->{right} || $y < $self->{top} || $y >= $self->{bottom}) {
            return 0;
        }
        return $self->{pixels}->[(((($y * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648) + $x];
}


sub snapshot {
    my ($self) = @_;
        if ($self->width() == 0) {
            return $org::allbinary::game::layer::GDStrokeSurface::EMPTY;
        }
        my $image = 'org::allbinary::game::layer::GDStrokeSurface'->new($self->width(), $self->height());
        $image->{left} = 0;
        $image->{top} = 0;
        $image->{right} = $image->{stride};
        $image->{bottom} = $image->{rows};
        for (my $row = 0; $row < $image->{rows}; $row++) {
            java::lang::System::arraycopy($self->{pixels}, ((((((((((((($row + $self->{top}) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648) + $self->{left}) & 4294967295) ^ 2147483648) - 2147483648), $image->{pixels}, (((($row * $image->{stride}) & 4294967295) ^ 2147483648) - 2147483648), $image->{stride});
        }
        return $image;
}


sub paint {
    my ($self, $graphics, $x, $y) = @_;
        if ($self->width() > 0 && $self->height() > 0) {
            $graphics->drawRGB(do { my $jc = $self->{pixels}; $jc }, (((((((($self->{top} * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648) + $self->{left}) & 4294967295) ^ 2147483648) - 2147483648), (0 + $self->{stride}), (((($x + $self->{left}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{top}) & 4294967295) ^ 2147483648) - 2147483648), $self->width(), $self->height(), 1);
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::util::Arrays ();
# lazy: use javax::microedition::lcdui::Graphics ();
use java::lang::System ();

1;

