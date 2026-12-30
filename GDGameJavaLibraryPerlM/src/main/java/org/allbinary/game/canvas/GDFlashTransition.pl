# Generated Code Do Not Modify

# The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
package org::allbinary::game::canvas::GDFlashTransition;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

our $NONE = [(undef) x (0)];

sub _init_fields {
    my ($self) = @_;
    $self->{clock} = undef unless exists $self->{clock};
    $self->{start} = 0 unless exists $self->{start};
    $self->{duration} = 0 unless exists $self->{duration};
    $self->{color} = 0 unless exists $self->{color};
    $self->{opacity} = 0 unless exists $self->{opacity};
    $self->{type} = undef unless exists $self->{type};
    $self->{direction} = undef unless exists $self->{direction};
    $self->{row} = [(0) x (0)];
}


sub new {
    my ($class, $clock, $color, $seconds, $type, $direction, $opacity) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{clock} = $clock;
        $self->{start} = $clock->sceneTime();
        $self->{duration} = List::Util::max(0, java::lang::Object::jround_long($seconds * 1000.0));
        $self->{color} = (((($color & 0xffffff) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{opacity} = ($opacity <= 0 ? 255 : List::Util::min(255, $opacity));
        $self->{type} = ((length($type) == 0) ? "Flash" : $type);
        $self->{direction} = $direction;
    return $self;
}


sub ended {
    my ($self) = @_;
        return do { use integer; $self->{clock}->sceneTime() - $self->{start} } >= $self->{duration};
}


sub progress {
    my ($self) = @_;
        my $elapsed = List::Util::max(0, do { use integer; $self->{clock}->sceneTime() - $self->{start} });
        my $t = ($self->{duration} == 0 ? 1 : java::lang::Object::jfmin(1.0, do { my $jl = $elapsed; my $jr = $self->{duration}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
        if (($self->{direction} eq "Backward")) {
            return 1.0 - $t;
        }
        if (($self->{direction} eq "Both")) {
            return java::lang::Object::jfmin(2.0 * $t, 2.0 * (1.0 - $t));
        }
        return $t;
}


sub paint {
    my ($self, $graphics) = @_;
        my $progress = $self->progress();
        if ($progress <= 0.0) {
            return;
        }
        my $left = $graphics->getClipX();
        my $top = $graphics->getClipY();
        my $width = $graphics->getClipWidth();
        my $height = $graphics->getClipHeight();
        if ($width <= 0 || $height <= 0) {
            return;
        }
        my $alpha = (($self->{type} eq "Flash") ? int(java::lang::Object::jround_long($progress * $self->{opacity})) : $self->{opacity});
        if ($alpha == 0) {
            return;
        }
        my $w = (($self->{type} eq "Horizontal") ? int(java::lang::Object::jround_long($progress * $width)) : $width);
        my $h = (($self->{type} eq "Vertical") ? int(java::lang::Object::jround_long($progress * $height)) : $height);
        if ($w == 0 || $h == 0) {
            return;
        }
        my $circle = ($self->{type} eq "Circular") && $progress < 1.0;
        my $radius = java::lang::Object::jd2i(POSIX::ceil(('Math'->hypot($width, $height) * 0.5 + 1.0) * $progress));
        if ($alpha == 255) {
            my $original = $graphics->getColor();
            try {
                $graphics->setColor(((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $self->{color}) & 4294967295) ^ 2147483648) - 2147483648));
                if ($circle) {
                    $graphics->fillArc((((($left + int($width / 2) - $radius) & 4294967295) ^ 2147483648) - 2147483648), (((($top + int($height / 2) - $radius) & 4294967295) ^ 2147483648) - 2147483648), (((($radius * 2) & 4294967295) ^ 2147483648) - 2147483648), (((($radius * 2) & 4294967295) ^ 2147483648) - 2147483648), 0, 360);
                } else {
                    $graphics->fillRect($left, $top, $w, $h);
                }
            } catch ($exception) { die $exception; } finally {
                $graphics->setColor($original);
            }
            return;
        }
        if (scalar(@{$self->{row}}) < $w) {
            $self->{row} = [(0) x ($w)];
        }
        'java::util::Arrays'->fill($self->{row}, ((((((((($alpha << 24) & 4294967295) ^ 2147483648) - 2147483648)) | $self->{color}) & 4294967295) ^ 2147483648) - 2147483648));
        for (my $y = 0; $y < $h; $y++) {
            my $inset = 0;
            if ($circle) {
                my $dy = (((($y - int($height / 2)) & 4294967295) ^ 2147483648) - 2147483648);
                if (((((abs($dy)) & 4294967295) ^ 2147483648) - 2147483648) >= $radius) {
                    next;
                }
                my $half = java::lang::Object::jd2i(sqrt($radius * $radius - $dy * $dy));
                $inset = List::Util::max(0, ((((int($width / 2) - $half) & 4294967295) ^ 2147483648) - 2147483648));
            }
            $graphics->drawRGB($self->{row}, 0, $w, (((($left + $inset) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $y) & 4294967295) ^ 2147483648) - 2147483648), (((($w - ((((2 * $inset) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), 1, 1);
        }
}

use java::lang::Object ();
# use java::util::Arrays ();
# lazy: use javax::microedition::lcdui::Graphics ();

1;

