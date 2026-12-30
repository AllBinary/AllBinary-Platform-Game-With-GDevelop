# Generated Code Do Not Modify

# Clockwise phase follows the four edge durations, with a movable origin. 
package org::allbinary::game::layer::GDRectanglePath;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDRectanglePath'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{left} = 0.0 unless exists $self->{left};
    $self->{right} = 0.0 unless exists $self->{right};
    $self->{top} = 0.0 unless exists $self->{top};
    $self->{bottom} = 0.0 unless exists $self->{bottom};
    $self->{horizontal} = 0.0 unless exists $self->{horizontal};
    $self->{vertical} = 0.0 unless exists $self->{vertical};
    $self->{progress} = 0.0 unless exists $self->{progress};
    $self->{easing} = "";
    $self->{previousX} = 0 unless exists $self->{previousX};
    $self->{previousY} = 0 unless exists $self->{previousY};
    $self->{clockwise} = 0 unless exists $self->{clockwise};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new8($class, @arguments) if scalar(@arguments) == 8;
    die "No constructor of GDRectanglePath takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub _new8 {
    my ($class, $layer, $width, $height, $horizontal, $vertical, $clockwise, $corner, $easing) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{previousX} = $layer->getXP();
        $self->{previousY} = $layer->getYP();
        $self->{left} = (0 + $self->{previousX}) - (((index($corner, "right") >= 0) ? $width : 0));
        $self->{top} = $self->{previousY} - (((index($corner, "Bottom") == 0) ? $height : 0));
        $self->{right} = $self->{left} + $width;
        $self->{bottom} = $self->{top} + $height;
        $self->{horizontal} = java::lang::Object::jfmax(0.001, $horizontal);
        $self->{vertical} = java::lang::Object::jfmax(0.001, $vertical);
        $self->{clockwise} = $clockwise;
        $self->{easing} = $easing;
        $self->corner($corner);
    return $self;
}


sub duration {
    my ($self) = @_;
        return 2.0 * ($self->{horizontal} + $self->{vertical});
}


sub nearestCorner {
    my ($self, $x, $y) = @_;
        my $rightSide = abs($self->{right} - $x) < abs($self->{left} - $x);
        my $bottomSide = abs($self->{bottom} - $y) < abs($self->{top} - $y);
        if ($bottomSide) {
            $self->corner(($rightSide ? "Bottom-right corner" : "Bottom-left corner"));
        } else {
            $self->corner(($rightSide ? "Top-right corner" : "Top-left corner"));
        }
}


sub corner {
    my ($self, $corner) = @_;
        for my $switch_value ($corner) {
            my $switch_start = 3;
                $switch_start = 0 if $switch_value eq "Top-right corner";
                $switch_start = 1 if $switch_value eq "Bottom-right corner";
                $switch_start = 2 if $switch_value eq "Bottom-left corner";
            if ($switch_start <= 0) {
                $self->{progress} = do { my $jl = (0 + $self->{horizontal}); my $jr = $self->duration(); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                last;
            }
            if ($switch_start <= 1) {
                $self->{progress} = 0.5;
                last;
            }
            if ($switch_start <= 2) {
                $self->{progress} = 0.5 + do { my $jl = (0 + $self->{horizontal}); my $jr = $self->duration(); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                last;
            }
            if ($switch_start <= 3) {
                $self->{progress} = 0.0;
                # Java falls through to the next case
            }
        }
}


sub edge {
    my ($self) = @_;
        my $t = (0 + $self->{progress}) * $self->duration();
        if ($t < $self->{horizontal}) {
            return 0;
        }
        if ($t < $self->{horizontal} + $self->{vertical}) {
            return 1;
        }
        if ($t < 2.0 * $self->{horizontal} + $self->{vertical}) {
            return 2;
        }
        return 3;
}


sub matches {
    my ($self, $condition) = @_;
        my $edge = $self->edge();
        my $moving = do { use integer; ((((($edge + (($self->{clockwise} ? 0 : 2))) & 4294967295) ^ 2147483648) - 2147483648)) % 4 };
        for my $switch_value ($condition) {
            my $switch_start = 9;
                $switch_start = 0 if $switch_value eq "IsMovingClockwise";
                $switch_start = 1 if $switch_value eq "IsMovingRight";
                $switch_start = 2 if $switch_value eq "IsMovingDown";
                $switch_start = 3 if $switch_value eq "IsMovingLeft";
                $switch_start = 4 if $switch_value eq "IsMovingUp";
                $switch_start = 5 if $switch_value eq "IsOnTop";
                $switch_start = 6 if $switch_value eq "IsOnRight";
                $switch_start = 7 if $switch_value eq "IsOnBottom";
                $switch_start = 8 if $switch_value eq "IsOnLeft";
            if ($switch_start <= 0) {
                return $self->{clockwise};
            }
            if ($switch_start <= 1) {
                return $moving == 0;
            }
            if ($switch_start <= 2) {
                return $moving == 1;
            }
            if ($switch_start <= 3) {
                return $moving == 2;
            }
            if ($switch_start <= 4) {
                return $moving == 3;
            }
            if ($switch_start <= 5) {
                return $edge == 0;
            }
            if ($switch_start <= 6) {
                return $edge == 1;
            }
            if ($switch_start <= 7) {
                return $edge == 2;
            }
            if ($switch_start <= 8) {
                return $edge == 3;
            }
            if ($switch_start <= 9) {
                die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', $condition);
            }
        }
}


sub value {
    my ($self, $property) = @_;
        for my $switch_value ($property) {
            my $switch_start = 10;
                $switch_start = 0 if $switch_value eq "HorizontalEdgeDuration";
                $switch_start = 1 if $switch_value eq "VerticalEdgeDuration";
                $switch_start = 2 if $switch_value eq "Left";
                $switch_start = 3 if $switch_value eq "Right";
                $switch_start = 4 if $switch_value eq "Top";
                $switch_start = 5 if $switch_value eq "Bottom";
                $switch_start = 6 if $switch_value eq "Width";
                $switch_start = 7 if $switch_value eq "Height";
                $switch_start = 8 if $switch_value eq "LoopDuration";
                $switch_start = 9 if $switch_value eq "CurrentTime";
            if ($switch_start <= 0) {
                return $self->{horizontal};
            }
            if ($switch_start <= 1) {
                return $self->{vertical};
            }
            if ($switch_start <= 2) {
                return $self->{left};
            }
            if ($switch_start <= 3) {
                return $self->{right};
            }
            if ($switch_start <= 4) {
                return $self->{top};
            }
            if ($switch_start <= 5) {
                return $self->{bottom};
            }
            if ($switch_start <= 6) {
                return $self->{right} - $self->{left};
            }
            if ($switch_start <= 7) {
                return $self->{bottom} - $self->{top};
            }
            if ($switch_start <= 8) {
                return $self->duration();
            }
            if ($switch_start <= 9) {
                return (0 + $self->{progress}) * $self->duration();
            }
            if ($switch_start <= 10) {
                die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', $property);
            }
        }
}


sub toggle {
    my ($self) = @_;
        $self->{clockwise} = !($self->{clockwise});
}


sub set {
    my ($self, $property, $value) = @_;
        for my $switch_value ($property) {
            my $switch_start = 6;
                $switch_start = 0 if $switch_value eq "SetLeft";
                $switch_start = 1 if $switch_value eq "SetRight";
                $switch_start = 2 if $switch_value eq "SetTop";
                $switch_start = 3 if $switch_value eq "SetBottom";
                $switch_start = 4 if $switch_value eq "SetHorizontalEdgeDuration";
                $switch_start = 5 if $switch_value eq "SetVerticalEdgeDuration";
            if ($switch_start <= 0) {
                $self->{left} = $value;
                last;
            }
            if ($switch_start <= 1) {
                $self->{right} = $value;
                last;
            }
            if ($switch_start <= 2) {
                $self->{top} = $value;
                last;
            }
            if ($switch_start <= 3) {
                $self->{bottom} = $value;
                last;
            }
            if ($switch_start <= 4) {
                $self->{horizontal} = java::lang::Object::jfmax(0.001, $value);
                last;
            }
            if ($switch_start <= 5) {
                $self->{vertical} = java::lang::Object::jfmax(0.001, $value);
                last;
            }
            if ($switch_start <= 6) {
                die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', $property);
            }
        }
}


sub ease {
    my ($self, $t) = @_;
        if (("easeInOutSine" eq ($self->{easing} // "\x{110000}"))) {
            return (1.0 - cos(3.141592653589793 * $t)) * 0.5;
        }
        if (("easeInOutBack" eq ($self->{easing} // "\x{110000}"))) {
            my $s = 1.70158 * 1.525;
            my $x = ($t < 0.5 ? 2.0 * $t : 2.0 * $t - 2.0);
            return ($t < 0.5 ? $x * $x * (($s + 1.0) * $x - $s) / 2.0 : ($x * $x * (($s + 1.0) * $x + $s) + 2.0) / 2.0);
        }
        if (("easeInOutQuad" eq ($self->{easing} // "\x{110000}"))) {
            return ($t < 0.5 ? 2.0 * $t * $t : 1.0 - 2.0 * (1.0 - $t) * (1.0 - $t));
        }
        return $t;
}


# throws Exception
sub step {
    my ($self, $layer, $millis) = @_;
        if (java::lang::Object::jsame($self, $org::allbinary::game::layer::GDRectanglePath::EMPTY)
            ) {
            return;
        }
        my $dx = (((($layer->getXP() - $self->{previousX}) & 4294967295) ^ 2147483648) - 2147483648);
        my $dy = (((($layer->getYP() - $self->{previousY}) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{left} += $dx;
        $self->{right} += $dx;
        $self->{top} += $dy;
        $self->{bottom} += $dy;
        my $time = $self->duration() * $self->{progress};
        my $edge = $self->edge();
        my $x = $self->{left};
        my $y = $self->{top};
        my $width = $self->{right} - $self->{left};
        my $height = $self->{bottom} - $self->{top};
        for my $switch_value ($edge) {
            my $switch_start = 4;
                $switch_start = 0 if $switch_value == 0;
                $switch_start = 1 if $switch_value == 1;
                $switch_start = 2 if $switch_value == 2;
                $switch_start = 3 if $switch_value == 3;
            if ($switch_start <= 0) {
                $x += $width * $self->ease(do { my $jl = $time; my $jr = $self->{horizontal}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                last;
            }
            if ($switch_start <= 1) {
                $x = $self->{right};
                $y += $height * $self->ease(do { my $jl = ($time - $self->{horizontal}); my $jr = $self->{vertical}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                last;
            }
            if ($switch_start <= 2) {
                $y = $self->{bottom};
                $x = (0 + $self->{right}) - $width * $self->ease(do { my $jl = ($time - $self->{horizontal} - $self->{vertical}); my $jr = $self->{horizontal}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                last;
            }
            if ($switch_start <= 3) {
                $y = (0 + $self->{bottom}) - $height * $self->ease(do { my $jl = ($time - 2.0 * $self->{horizontal} - $self->{vertical}); my $jr = $self->{vertical}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                last;
            }
            if ($switch_start <= 4) {
                die java::lang::Throwable::jnew('java::lang::IllegalStateException');
            }
        }
        $self->{previousX} = int(java::lang::Object::jround_long($x));
        $self->{previousY} = int(java::lang::Object::jround_long($y));
        $layer->{gdObject}->setX($self->{previousX});
        $layer->{gdObject}->setY($self->{previousY});
        $layer->updatePosition();
        $self->{progress} += do { my $jl = do { use integer; (($self->{clockwise} ? 1 : -1)) * $millis }; my $jr = (1000.0 * $self->duration()); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        $self->{progress} -= POSIX::floor($self->{progress});
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

