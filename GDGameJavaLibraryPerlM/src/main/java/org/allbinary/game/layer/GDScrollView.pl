# Generated Code Do Not Modify

# A vertical ScrollableText surface with a fixed track and a draggable thumb. 
package org::allbinary::game::layer::GDScrollView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDScrollView'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{track} = 0 unless exists $self->{track};
    $self->{thumb} = 0 unless exists $self->{thumb};
    $self->{stride} = 0 unless exists $self->{stride};
    $self->{limit} = 0 unless exists $self->{limit};
    $self->{pixels} = [(0) x (0)];
    $self->{view} = [(0) x (0)];
    $self->{pointer} = -1;
    $self->{start} = 0 unless exists $self->{start};
    $self->{initial} = 0 unless exists $self->{initial};
    $self->{thumbDrag} = 0 unless exists $self->{thumbDrag};
    $self->{page} = 0 unless exists $self->{page};
    $self->{offset} = 0 unless exists $self->{offset};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new5($class, @arguments) if scalar(@arguments) == 5;
    die "No constructor of GDScrollView takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub _new5 {
    my ($class, $asset, $width, $height, $track, $thumb) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        my $atlas = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->load($asset);
        $self->{width} = $width;
        $self->{height} = $height;
        $self->{track} = $track;
        $self->{thumb} = $thumb;
        $self->{stride} = $atlas->getWidth();
        $self->{limit} = (((($atlas->getHeight() - $height) & 4294967295) ^ 2147483648) - 2147483648);
        if ($self->{limit} < 0 || $self->{stride} < (((($width + $track) & 4294967295) ^ 2147483648) - 2147483648) || $thumb > $height) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', $asset);
        }
        $self->{pixels} = [(0) x ((((((0 + $self->{stride}) * $atlas->getHeight()) & 4294967295) ^ 2147483648) - 2147483648))];
        $self->{view} = [(0) x ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))];
        $atlas->getRGB($self->{pixels}, 0, $self->{stride}, 0, 0, $self->{stride}, $atlas->getHeight());
    return $self;
}


sub position {
    my ($self) = @_;
        return $self->{offset};
}


sub range {
    my ($self) = @_;
        return $self->{limit};
}


sub thumbY {
    my ($self, $position) = @_;
        return ((((($self->{limit} == 0 ? 0 : java::lang::Object::jround_int(do { my $jl = $position * ((((($self->{height} - $self->{thumb}) & 4294967295) ^ 2147483648) - 2147483648)); my $jr = $self->{limit}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }))) & 4294967295) ^ 2147483648) - 2147483648);
}


sub drag {
    my ($self, $id, $x, $y, $currentY, $released) = @_;
        if ($self->{limit} == 0 || $x < 0 || $y < 0 || $x >= $self->{width} || $y >= $self->{height}) {
            return;
        }
        if ($self->{pointer} == -1) {
            $self->{pointer} = $id;
            $self->{initial} = $self->{offset};
            $self->{start} = $y;
            $self->{thumbDrag} = $self->{track} > 0 && $x >= (((($self->{width} - $self->{track}) & 4294967295) ^ 2147483648) - 2147483648);
            my $top = $self->thumbY($self->{offset});
            $self->{page} = $self->{thumbDrag} && ($y < $top || $y >= (((($top + $self->{thumb}) & 4294967295) ^ 2147483648) - 2147483648));
        }
        if ($self->{pointer} != $id) {
            return;
        }
        if ($self->{page}) {
            if ($released) {
                $self->{offset} = ($currentY < $self->thumbY($self->{initial}) ? 0 : $self->{limit});
            }
        } else {
            my $delta = (((($currentY - $self->{start}) & 4294967295) ^ 2147483648) - 2147483648);
            my $change = ($self->{thumbDrag} ? java::lang::Object::jround_int(do { my $jl = $delta * $self->{limit}; my $jr = List::Util::max(1, (((($self->{height} - $self->{thumb}) & 4294967295) ^ 2147483648) - 2147483648)); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) : ((((-($delta)) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{offset} = List::Util::max(0, List::Util::min($self->{limit}, (((($self->{initial} + $change) & 4294967295) ^ 2147483648) - 2147483648)));
        }
        if ($released) {
            $self->{pointer} = -1;
        }
}


sub end {
    my ($self) = @_;
        $self->{pointer} = -1;
}


sub paint {
    my ($self, $graphics, $x, $y) = @_;
        my $position = $self->{offset};
        my $top = $self->thumbY($position);
        my $textWidth = (((($self->{width} - $self->{track}) & 4294967295) ^ 2147483648) - 2147483648);
        for (my $row = 0; $row < $self->{height}; $row++) {
            my $dest = (((($row * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648);
            java::lang::System::arraycopy($self->{pixels}, ((((((((($position + $row) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648), $self->{view}, $dest, $textWidth);
            if ($self->{track} == 0) {
                next;
            }
            java::lang::System::arraycopy($self->{pixels}, (((((((($row * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648) + $textWidth) & 4294967295) ^ 2147483648) - 2147483648), $self->{view}, (((($dest + $textWidth) & 4294967295) ^ 2147483648) - 2147483648), $self->{track});
            if ($row >= $top && $row < (((($top + $self->{thumb}) & 4294967295) ^ 2147483648) - 2147483648)) {
                my $start = ((((((((((((($row - $top) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648) + $self->{width}) & 4294967295) ^ 2147483648) - 2147483648);
                for (my $col = 0; $col < $self->{track}; $col++) {
                    my $color = $self->{pixels}->[$start + $col];
                    if ((((($color) & 4294967295) >> 24)) > 127) {
                        $self->{view}->[$dest + $textWidth + $col] = $color;
                    }
                }
            }
        }
        $graphics->drawRGB($self->{view}, 0, $self->{width}, $x, $y, $self->{width}, $self->{height}, 1);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();
use java::lang::System ();

1;

