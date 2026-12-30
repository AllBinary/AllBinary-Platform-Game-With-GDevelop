# Generated Code Do Not Modify

# Per-instance aiming and post-event movement from the Turret behavior. 
package org::allbinary::game::layout::GDTurret;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{minimum} = 0.0 unless exists $self->{minimum};
    $self->{maximum} = 0.0 unless exists $self->{maximum};
    $self->{speedMax} = 0.0 unless exists $self->{speedMax};
    $self->{acceleration} = 0.0 unless exists $self->{acceleration};
    $self->{deceleration} = 0.0 unless exists $self->{deceleration};
    $self->{rotate} = 0 unless exists $self->{rotate};
    $self->{origin} = 0.0 unless exists $self->{origin};
    $self->{angle} = 0.0 unless exists $self->{angle};
    $self->{speed} = 0.0 unless exists $self->{speed};
    $self->{clockwise} = 0 unless exists $self->{clockwise};
    $self->{counterClockwise} = 0 unless exists $self->{counterClockwise};
    $self->{moved} = 0 unless exists $self->{moved};
}


sub new {
    my ($class, $name, $minimum, $maximum, $speedMax, $acceleration, $deceleration, $rotate) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{name} = $name;
        $self->{minimum} = $minimum;
        $self->{maximum} = $maximum;
        $self->{speedMax} = $speedMax;
        $self->{acceleration} = $acceleration;
        $self->{deceleration} = $deceleration;
        $self->{rotate} = $rotate;
        $self->{angle} = $self->limit(($minimum + $maximum) / 2.0);
        $self->{origin} = ($minimum + $maximum) / 2.0 - 180.0;
    return $self;
}


sub degrees {
    my ($class, $value) = @_;
        return $value - 360.0 * POSIX::floor($value / 360.0);
}


sub limit {
    my ($self, $value) = @_;
        if ($self->{minimum} == $self->{maximum}) {
            return 'org::allbinary::game::layout::GDTurret'->degrees($value);
        }
        if ($self->{minimum} < $self->{maximum}) {
            return java::lang::Object::jfmax($self->{minimum}, java::lang::Object::jfmin($self->{maximum}, $value));
        }
        return $value;
}


sub target {
    my ($self, $anyType, $x, $y) = @_;
        my $direction = ((atan2($y - $anyType->Y(), $x - $anyType->X())) * 180 / 3.14159265358979);
        return (0 + $self->{origin}) + 'org::allbinary::game::layout::GDTurret'->degrees($direction - $self->{origin});
}


sub angle {
    my ($self) = @_;
        return $self->{angle};
}


sub moving {
    my ($self) = @_;
        return $self->{moved};
}


sub moveClockwise {
    my ($self) = @_;
        $self->{clockwise} = 1;
}


sub moveCounterClockwise {
    my ($self) = @_;
        $self->{counterClockwise} = 1;
}


sub moveToward {
    my ($self, $anyType, $x, $y, $margin) = @_;
        my $target = $self->target($anyType, $x, $y);
        if ($self->{minimum} < $self->{maximum}) {
            if ($self->{angle} > $target + $margin) {
                $self->moveCounterClockwise();
            }
            if ($self->{angle} < $target - $margin) {
                $self->moveClockwise();
            }
        } elsif ($self->{minimum} == $self->{maximum}) {
            if ('org::allbinary::game::layout::GDTurret'->degrees(180.0 + $target - $self->{angle}) < 180.0 - $margin) {
                $self->moveCounterClockwise();
            }
            if ('org::allbinary::game::layout::GDTurret'->degrees(180.0 + $self->{angle} - $target) < 180.0 - $margin) {
                $self->moveClockwise();
            }
        }
}


sub aimToward {
    my ($self, $layer, $x, $y) = @_;
        $self->aim($layer, $self->target($layer->{gdObject}, $x, $y));
}


sub aim {
    my ($self, $layer, $value) = @_;
        $self->{angle} = $self->limit($value);
        if ($self->{rotate}) {
            $layer->{gdObject}->setAngle(((int(java::lang::Object::jd2i($self->{angle})) + 32768) % 65536 - 32768), $layer);
        }
}


sub step {
    my ($self, $layer, $elapsedMillis) = @_;
        my $seconds = $elapsedMillis / 1000.0;
        if ($self->{clockwise} == $self->{counterClockwise}) {
            if ($self->{speed} > 0.0) {
                $self->{speed} = java::lang::Object::jfmax(0, $self->{speed} - $self->{deceleration} * $seconds);
            } elsif ($self->{speed} < 0.0) {
                $self->{speed} = java::lang::Object::jfmin(0, $self->{speed} + $self->{deceleration} * $seconds);
            }
        } else {
            $self->{speed} += (($self->{clockwise} ? $self->{acceleration} : -$self->{acceleration})) * $seconds;
            $self->{speed} = java::lang::Object::jfmax(-$self->{speedMax}, java::lang::Object::jfmin($self->{speedMax}, $self->{speed}));
        }
        $self->aim($layer, $self->{angle} + $self->{speed} * $seconds);
        $self->{moved} = $self->{speed} != 0.0;
        $self->{clockwise} = 0;
        $self->{counterClockwise} = 0;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();

1;

