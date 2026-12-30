# Generated Code Do Not Modify

# Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
package org::allbinary::game::canvas::GDEventForces;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{motions} = 'java::util::WeakHashMap'->new();
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub setVelocity {
    my ($self, $layer, $x, $y) = @_;
        my $motion = 'org::allbinary::game::canvas::GDEventForces::Motion'->new();
        $motion->{vx} = $x;
        $motion->{vy} = $y;
        $self->{motions}->put($layer->{gdObject}, $motion);
}


sub add {
    my ($self, $layer, $degrees, $speed) = @_;
        if (!($self->{motions}->containsKey($layer->{gdObject}))) {
            $self->{motions}->put(do { my $jc = $layer->{gdObject}; $jc }, 'org::allbinary::game::canvas::GDEventForces::Motion'->new());
        }
        my $motion = $self->{motions}->get($layer->{gdObject});
        $motion->{vx} += cos((($degrees) * 3.14159265358979 / 180)) * $speed;
        $motion->{vy} += sin((($degrees) * 3.14159265358979 / 180)) * $speed;
}


sub speed {
    my ($self, $layer) = @_;
        if (!($self->{motions}->containsKey($layer->{gdObject}))) {
            return 0.0;
        }
        my $motion = $self->{motions}->get($layer->{gdObject});
        return 'Math'->hypot($motion->{vx}, $motion->{vy});
}


sub angle {
    my ($self, $layer) = @_;
        if (!($self->{motions}->containsKey($layer->{gdObject}))) {
            return $layer->{gdObject}->ForceAngle();
        }
        my $motion = $self->{motions}->get($layer->{gdObject});
        return java::lang::Object::jdrem((360.0 + ((atan2($motion->{vy}, $motion->{vx})) * 180 / 3.14159265358979)), 360.0);
}


sub reflectNormal {
    my ($self, $layer, $nx, $ny) = @_;
        if (!($self->{motions}->containsKey($layer->{gdObject}))) {
            return;
        }
        my $motion = $self->{motions}->get($layer->{gdObject});
        my $dot = $motion->{vx} * $nx + $motion->{vy} * $ny;
        if ($dot >= 0.0) {
            return;
        }
        $motion->{vx} -= 2.0 * $dot * $nx;
        $motion->{vy} -= 2.0 * $dot * $ny;
        $motion->{xFraction} = 0.0;
        $motion->{yFraction} = 0.0;
}


sub reflect {
    my ($self, $layer, $horizontal, $sign) = @_;
        if (!($self->{motions}->containsKey($layer->{gdObject}))) {
            return;
        }
        my $motion = $self->{motions}->get($layer->{gdObject});
        if ($horizontal) {
            $motion->{vx} = $sign * abs($motion->{vx});
            $motion->{xFraction} = 0.0;
        } else {
            $motion->{vy} = $sign * abs($motion->{vy});
            $motion->{yFraction} = 0.0;
        }
}


sub stop {
    my ($self, $layer) = @_;
        $self->{motions}->remove($layer->{gdObject});
        $layer->StopForce();
}


# throws Exception
sub impulse {
    my ($self, $layer, $degrees, $speed, $elapsed) = @_;
        if ($elapsed <= 0 || $layer->isDestroyed()) {
            return;
        }
        if (!($self->{motions}->containsKey($layer->{gdObject}))) {
            $self->{motions}->put(do { my $jc = $layer->{gdObject}; $jc }, 'org::allbinary::game::canvas::GDEventForces::Motion'->new());
        }
        my $motion = $self->{motions}->get($layer->{gdObject});
        my $distance = $speed * $elapsed / 1000.0;
        $self->advance($layer, $motion, cos((($degrees) * 3.14159265358979 / 180)) * $distance, sin((($degrees) * 3.14159265358979 / 180)) * $distance, $elapsed);
}


sub component {
    my ($self, $layer, $horizontal, $frame) = @_;
        my $motion = $self->{motions}->get($layer->{gdObject});
        if (!defined($motion)) {
            return 0.0;
        }
        my $base = ($horizontal ? $motion->{vx} : $motion->{vy});
        if ($motion->{impulseFrame} != $frame) {
            return $base;
        }
        return $base + (($horizontal ? $motion->{frameX} : $motion->{frameY}));
}


sub impulseXY_j4 {
    my ($self, $layer, $vx, $vy, $elapsed) = @_;
        $self->moveBy($layer, $vx * $elapsed / 1000.0, $vy * $elapsed / 1000.0, $elapsed);
}


sub impulseXY_j5 {
    my ($self, $layer, $vx, $vy, $elapsed, $frame) = @_;
        $self->impulseXY($layer, $vx, $vy, $elapsed);
        my $motion = $self->{motions}->get($layer->{gdObject});
        if ($motion->{impulseFrame} != $frame) {
            $motion->{frameX} = 0.0;
            $motion->{frameY} = 0.0;
            $motion->{impulseFrame} = $frame;
        }
        $motion->{frameX} += $vx;
        $motion->{frameY} += $vy;
}

sub impulseXY {
    my ($invocant, @arguments) = @_;
    return impulseXY_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return impulseXY_j5($invocant, @arguments) if scalar(@arguments) == 5;
    die "No method impulseXY takes " . scalar(@arguments) . " arguments";
}


sub moveBy {
    my ($self, $layer, $dx, $dy, $elapsed) = @_;
        if (!($self->{motions}->containsKey($layer->{gdObject}))) {
            $self->{motions}->put(do { my $jc = $layer->{gdObject}; $jc }, 'org::allbinary::game::canvas::GDEventForces::Motion'->new());
        }
        $self->advance($layer, $self->{motions}->get($layer->{gdObject}), $dx, $dy, $elapsed);
}


# throws Exception
sub rotate {
    my ($self, $layer, $degrees) = @_;
        if (!($self->{motions}->containsKey($layer->{gdObject}))) {
            $self->{motions}->put(do { my $jc = $layer->{gdObject}; $jc }, 'org::allbinary::game::canvas::GDEventForces::Motion'->new());
        }
        my $motion = $self->{motions}->get($layer->{gdObject});
        $motion->{angleFraction} += $degrees;
        my $turn = int(java::lang::Object::jround_long($motion->{angleFraction}));
        $motion->{angleFraction} -= $turn;
        if ($turn != 0) {
            $layer->{gdObject}->setAngle(((int(((((($layer->{gdObject}->Angle() + $turn) & 4294967295) ^ 2147483648) - 2147483648))) + 32768) % 65536 - 32768), $layer);
        }
}


sub advance {
    my ($self, $layer, $motion, $x, $y, $elapsed) = @_;
        $motion->{xFraction} += $x;
        $motion->{yFraction} += $y;
        my $dx = int(java::lang::Object::jround_long($motion->{xFraction}));
        my $dy = int(java::lang::Object::jround_long($motion->{yFraction}));
        $motion->{xFraction} -= $dx;
        $motion->{yFraction} -= $dy;
        $layer->setPosition((((($layer->getXP() + $dx) & 4294967295) ^ 2147483648) - 2147483648), (((($layer->getYP() + $dy) & 4294967295) ^ 2147483648) - 2147483648), $layer->getZP());
        $layer->updateGDObject($elapsed);
}


# throws Exception
sub step {
    my ($self, $layers, $elapsed) = @_;
        if ($elapsed <= 0) {
            return;
        }
        for (my $i = 0; $i < $layers->size(); $i++) {
            my $layer = $layers->get($i);
            if (!($self->{motions}->containsKey($layer->{gdObject})) || $layer->isDestroyed()) {
                next;
            }
            my $motion = $self->{motions}->get($layer->{gdObject});
            $self->advance($layer, $motion, $motion->{vx} * $elapsed / 1000.0, $motion->{vy} * $elapsed / 1000.0, $elapsed);
        }
}


sub reset {
    my ($self) = @_;
        $self->{motions}->clear();
}
{
    package org::allbinary::game::canvas::GDEventForces::Motion;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{vx} = 0.0 unless exists $self->{vx};
        $self->{vy} = 0.0 unless exists $self->{vy};
        $self->{xFraction} = 0.0 unless exists $self->{xFraction};
        $self->{yFraction} = 0.0 unless exists $self->{yFraction};
        $self->{angleFraction} = 0.0 unless exists $self->{angleFraction};
        $self->{impulseFrame} = -1;
        $self->{frameX} = 0.0 unless exists $self->{frameX};
        $self->{frameY} = 0.0 unless exists $self->{frameY};
    }

    sub new {
        my ($class) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
        return $self;
    }
    }


use java::lang::Object ();
use java::util::WeakHashMap ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

