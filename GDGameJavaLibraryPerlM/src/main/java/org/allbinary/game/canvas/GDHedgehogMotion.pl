# Generated Code Do Not Modify

# Fixed-step ground and air motion on a Tiled polygon profile. 
package org::allbinary::game::canvas::GDHedgehogMotion;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{bodies} = 'java::util::IdentityHashMap'->new();
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub body {
    my ($self, $layer) = @_;
        if (!($self->{bodies}->containsKey($layer))) {
            $self->{bodies}->put($layer, 'org::allbinary::game::canvas::GDHedgehogMotion::Body'->new($layer));
        }
        return $self->{bodies}->get($layer);
}


sub reset {
    my ($self) = @_;
        $self->{bodies}->clear();
}


sub control {
    my ($self, $layer, $control) = @_;
        my $body = $self->body($layer);
        if (("Left" eq ($control // "\x{110000}"))) {
            $body->{left} = 1;
        } elsif (("Right" eq ($control // "\x{110000}"))) {
            $body->{right} = 1;
        } elsif (("Jump" eq ($control // "\x{110000}"))) {
            $body->{jump} = 1;
        }
}


sub approach {
    my ($class, $value, $target, $change) = @_;
        return ($value < $target ? java::lang::Object::jfmin($target, $value + $change) : java::lang::Object::jfmax($target, $value - $change));
}


# throws Exception
sub step {
    my ($self, $layer, $state, $profile, $milliseconds, $name, $controls, $gravity, $jump, $maxSpeed, $fallLimit, $acceleration, $airAcceleration, $friction, $braking, $jumpReducer, $originToFoot, $sensor) = @_;
        my $body = $self->body($layer);
        my $anyType = $layer->{gdObject};
        my $foot = $anyType->{height};
        if ($controls) {
            $body->{left} |= $state->held("Left");
            $body->{right} |= $state->held("Right");
            $body->{jump} |= $state->held("Space");
        }
        if (java::lang::Object::jround_long($body->{x}) != $layer->getXP() || java::lang::Object::jround_long($body->{y}) != $layer->getYP()) {
            $body->{x} = $layer->getXP();
            $body->{y} = $layer->getYP();
            $body->{grounded} = 0;
        }
        if (!($body->{placed})) {
            $body->{y} -= $foot - $originToFoot;
            $body->{placed} = 1;
        }
        my $direction = (((((($body->{right} ? 1 : 0)) - (($body->{left} ? 1 : 0))) & 4294967295) ^ 2147483648) - 2147483648);
        if (!($body->{jump}) && $body->{previousJump} && $body->{vy} < -$jump * $jumpReducer) {
            $body->{vy} = -$jump * $jumpReducer;
        }
        my $steps = List::Util::max(1, java::lang::Object::jd2i(POSIX::ceil(List::Util::min(100, $milliseconds) / 8.0)));
        my $dt = do { my $jl = List::Util::min(100, $milliseconds) * 0.001; my $jr = $steps; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        for (my $i = 0; $i < $steps; $i++) {
            my $bottom = $body->{y} + $foot;
            my $rate = ($body->{grounded} ? (($direction == 0 ? $friction : (($body->{vx} * $direction < 0.0 ? $braking : $acceleration)))) : $airAcceleration);
            if ($direction != 0 || $body->{grounded}) {
                $body->{vx} = 'org::allbinary::game::canvas::GDHedgehogMotion'->approach($body->{vx}, $direction * $maxSpeed, $rate * $dt);
            }
            if ($body->{grounded} && $body->{jump} && !($body->{previousJump})) {
                $body->{vy} = -$jump;
                $body->{grounded} = 0;
            }
            my $dx = $body->{vx} * $dt;
            $body->{x} += $dx;
            $body->{vy} = java::lang::Object::jfmin($fallLimit, $body->{vy} + $gravity * $dt);
            my $dy = $body->{vy} * $dt;
            my $snap = ($body->{grounded} ? java::lang::Object::jfmax(3, abs($dx) + 1.0) : 1);
            my $surface = $profile->support($body->{x} + $sensor, $bottom, $snap, java::lang::Object::jfmax($snap, $dy));
            if ($body->{vy} >= 0.0 && 'Double'->isFinite($surface)) {
                $body->{y} = $surface - $foot;
                $body->{vy} = 0.0;
                $body->{grounded} = 1;
            } else {
                $body->{grounded} = 0;
                $body->{y} += $dy;
            }
        }
        $anyType->setX_jsig_INT(int(java::lang::Object::jround_long($body->{x})));
        $anyType->setY_jsig_INT(int(java::lang::Object::jround_long($body->{y})));
        $layer->updatePosition();
        my $prefix = "__behavior." . ($name // 'null') . ".";
        $state->{variables}->set($anyType, ($prefix // 'null') . "GroundSpeed", $body->{vx});
        $state->{variables}->set($anyType, ($prefix // 'null') . "SpeedX", $body->{vx});
        $state->{variables}->set($anyType, ($prefix // 'null') . "SpeedY", $body->{vy});
        $state->{variables}->set($anyType, ($prefix // 'null') . "IsOnFloor", $body->{grounded});
        $state->{variables}->set($anyType, ($prefix // 'null') . "IsJumping", !($body->{grounded}) && $body->{vy} < 0.0);
        $state->{variables}->set($anyType, ($prefix // 'null') . "IsLeftKeyPressed", $body->{left});
        $state->{variables}->set($anyType, ($prefix // 'null') . "IsRightKeyPressed", $body->{right});
        $body->{previousJump} = $body->{jump};
        $body->{left} = 0;
        $body->{right} = 0;
        $body->{jump} = 0;
}
{
    package org::allbinary::game::canvas::GDHedgehogMotion::Body;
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
        $self->{grounded} = 0 unless exists $self->{grounded};
        $self->{placed} = 0 unless exists $self->{placed};
        $self->{left} = 0 unless exists $self->{left};
        $self->{right} = 0 unless exists $self->{right};
        $self->{jump} = 0 unless exists $self->{jump};
        $self->{previousJump} = 0 unless exists $self->{previousJump};
    }
    

    sub new {
        my ($class, $layer) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{x} = $layer->getXP();
            $self->{y} = $layer->getYP();
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::Profile;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{edges} = 'java::util::ArrayList'->new();
    }
    

    sub new {
        my ($class, $encoded) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            my $index = 0;
            while ($index < length($encoded)) {
                my $edge = [(0) x (4)];
                for (my $i = 0; $i < scalar(@{$edge}); $i++) {
                    my $end = index($encoded, ",", $index);
                    $edge->[$i] = java::lang::Object::jparse_int((($index) >= 0 && ($end) <= length($encoded) && ($index) <= ($end) ? substr($encoded, ($index), ($end) - ($index)) : java::lang::Object::jsubstring($encoded, ($index), ($end))));
                    $index = (((($end + 1) & 4294967295) ^ 2147483648) - 2147483648);
                }
                $self->{edges}->add($edge);
            }
        return $self;
    }
    

    sub support {
        my ($self, $x, $bottom, $above, $below) = @_;
            my $nearest = (9**9**9);
            for (my $i = 0; $i < $self->{edges}->size(); $i++) {
                my $edge = $self->{edges}->get($i);
                if ($x < $edge->[0] || $x >= $edge->[2]) {
                    next;
                }
                my $y = $edge->[1] + do { my $jl = ($x - $edge->[0]) * ((((($edge->[3] - $edge->[1]) & 4294967295) ^ 2147483648) - 2147483648)); my $jr = ((((($edge->[2] - $edge->[0]) & 4294967295) ^ 2147483648) - 2147483648)); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                if ($bottom - $above <= $y && $y <= $bottom + $below) {
                    $nearest = java::lang::Object::jfmin($nearest, $y);
                }
            }
            return $nearest;
    }
    }


use java::lang::Object ();
use java::util::ArrayList ();
use java::util::IdentityHashMap ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();

1;

