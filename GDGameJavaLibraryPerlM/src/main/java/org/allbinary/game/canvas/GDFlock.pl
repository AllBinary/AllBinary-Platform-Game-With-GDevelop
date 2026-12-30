# Generated Code Do Not Modify

# Integrates one flock per object collection. All steering uses the same pre-step positions. 
package org::allbinary::game::canvas::GDFlock;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{flock} = 'java::util::WeakHashMap'->new();
    $self->{stepped} = 'java::util::IdentityHashMap'->new();
    $self->{birds} = [(undef) x (0)];
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub bird {
    my ($self, $layer) = @_;
        if (!($self->{flock}->containsKey($layer))) {
            my $bird = 'org::allbinary::game::canvas::Bird'->new();
            $bird->{x} = $layer->getXP();
            $bird->{y} = $layer->getYP();
            $self->{flock}->put($layer, $bird);
        }
        return $self->{flock}->get($layer);
}


sub set {
    my ($self, $layer, $key, $value) = @_;
        my $bird = $self->bird($layer);
        $bird->{changed} = (((((0 + $bird->{changed}) | ('org::allbinary::game::canvas::GDFlock'->settingMask($key))) & 4294967295) ^ 2147483648) - 2147483648);
        'org::allbinary::game::canvas::GDFlock'->apply($bird, $key, $value);
}


sub settingMask {
    my ($class, $key) = @_;
        for my $switch_value ($key) {
            my $switch_start = 8;
                $switch_start = 0 if $switch_value eq "MaxSpeed";
                $switch_start = 1 if $switch_value eq "MaxAcceleration";
                $switch_start = 2 if $switch_value eq "AlignmentWeight";
                $switch_start = 3 if $switch_value eq "SeparationWeight";
                $switch_start = 4 if $switch_value eq "CohesionWeight";
                $switch_start = 5 if $switch_value eq "AlignmentRadius";
                $switch_start = 6 if $switch_value eq "SeparationRadius";
                $switch_start = 7 if $switch_value eq "CohesionRadius";
            if ($switch_start <= 0) {
                return 1;
            }
            if ($switch_start <= 1) {
                return 2;
            }
            if ($switch_start <= 2) {
                return 4;
            }
            if ($switch_start <= 3) {
                return 8;
            }
            if ($switch_start <= 4) {
                return 16;
            }
            if ($switch_start <= 5) {
                return 32;
            }
            if ($switch_start <= 6) {
                return 64;
            }
            if ($switch_start <= 7) {
                return 128;
            }
            if ($switch_start <= 8) {
                return 0;
            }
        }
}


sub needsConfiguration {
    my ($self, $layer) = @_;
        return !($self->bird($layer)->{configured});
}


sub initial {
    my ($self, $layer, $key, $value) = @_;
        my $bird = $self->bird($layer);
        if (((((((0 + $bird->{changed}) & 'org::allbinary::game::canvas::GDFlock'->settingMask($key)) & 4294967295) ^ 2147483648) - 2147483648)) == 0) {
            'org::allbinary::game::canvas::GDFlock'->apply($bird, $key, $value);
        }
}


sub apply {
    my ($class, $bird, $key, $value) = @_;
        for my $switch_value ($key) {
            my $switch_start = 8;
                $switch_start = 0 if $switch_value eq "MaxSpeed";
                $switch_start = 1 if $switch_value eq "MaxAcceleration";
                $switch_start = 2 if $switch_value eq "AlignmentWeight";
                $switch_start = 3 if $switch_value eq "SeparationWeight";
                $switch_start = 4 if $switch_value eq "CohesionWeight";
                $switch_start = 5 if $switch_value eq "AlignmentRadius";
                $switch_start = 6 if $switch_value eq "SeparationRadius";
                $switch_start = 7 if $switch_value eq "CohesionRadius";
            if ($switch_start <= 0) {
                $bird->{speed} = java::lang::Object::jfmax(0, $value);
                last;
            }
            if ($switch_start <= 1) {
                $bird->{acceleration} = java::lang::Object::jfmax(0, $value);
                last;
            }
            if ($switch_start <= 2) {
                $bird->{alignment} = $value;
                last;
            }
            if ($switch_start <= 3) {
                $bird->{separation} = $value;
                last;
            }
            if ($switch_start <= 4) {
                $bird->{cohesion} = $value;
                last;
            }
            if ($switch_start <= 5) {
                $bird->{alignmentRadius} = java::lang::Object::jfmax(0, $value);
                last;
            }
            if ($switch_start <= 6) {
                $bird->{separationRadius} = java::lang::Object::jfmax(0, $value);
                last;
            }
            if ($switch_start <= 7) {
                $bird->{cohesionRadius} = java::lang::Object::jfmax(0, $value);
                last;
            }
        }
}


sub seek_j3 {
    my ($self, $layer, $target, $weight) = @_;
        $self->seek($layer, $target->{gdObject}->CenterX(), $target->{gdObject}->CenterY(), $weight);
}


sub seek_j4 {
    my ($self, $layer, $x, $y, $weight) = @_;
        $self->bird($layer)->point($x - $layer->{gdObject}->CenterX(), $y - $layer->{gdObject}->CenterY(), $weight);
}

sub seek {
    my ($invocant, @arguments) = @_;
    return seek_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return seek_j4($invocant, @arguments) if scalar(@arguments) == 4;
    die "No method seek takes " . scalar(@arguments) . " arguments";
}


sub avoid {
    my ($self, $layer, $x, $y, $radius, $weight) = @_;
        my $bird = $self->bird($layer);
        my $speed = 'Math'->hypot($bird->{vx}, $bird->{vy});
        if ($speed == 0.0 || $radius <= 0.0) {
            return;
        }
        my $dx = $x - $layer->{gdObject}->CenterX();
        my $dy = $y - $layer->{gdObject}->CenterY();
        my $distance = do { my $jl = ($bird->{vy} * $dx - $bird->{vx} * $dy); my $jr = $speed; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        if ($distance > 0.0 && $distance < $radius) {
            $bird->point(-$dy, $dx, $weight);
        } elsif ($distance < 0.0 && $distance > -$radius) {
            $bird->point($dy, -$dx, $weight);
        }
}


# throws Exception
sub step {
    my ($self, $layers, $frame, $elapsed, $rotate) = @_;
        if ($self->{stepped}->containsKey($layers) && $self->{stepped}->get($layers) == $frame) {
            return;
        }
        $self->{stepped}->put($layers, $frame);
        my $size = $layers->size();
        if (scalar(@{$self->{birds}}) < $size) {
            $self->{birds} = [(undef) x ($size)];
        }
        for (my $i = 0; $i < $size; $i++) {
            my $layer = $layers->get($i);
            my $bird = $self->bird($layer);
            if ($layer->getXP() != java::lang::Object::jround_long($bird->{x})) {
                $bird->{x} = $layer->getXP();
            }
            if ($layer->getYP() != java::lang::Object::jround_long($bird->{y})) {
                $bird->{y} = $layer->getYP();
            }
            $bird->{rotate} = $rotate;
            $bird->{configured} = 1;
            $self->{birds}->[$i] = $bird;
        }
        for (my $i = 0; $i < $size; $i++) {
            $self->{birds}->[$i]->steer($self->{birds}, $size);
        }
        my $seconds = List::Util::max(0, $elapsed) * 0.001;
        for (my $i = 0; $i < $size; $i++) {
            $self->{birds}->[$i]->move($layers->get($i), $seconds);
        }
}


sub remove {
    my ($self, $layer) = @_;
        $self->{flock}->remove($layer);
}


sub clear {
    my ($self) = @_;
        $self->{flock}->clear();
        $self->{stepped}->clear();
        $self->{birds} = [(undef) x (0)];
}
{
    package org::allbinary::game::canvas::Bird;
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
        $self->{ax} = 0.0 unless exists $self->{ax};
        $self->{ay} = 0.0 unless exists $self->{ay};
        $self->{requestX} = 0.0 unless exists $self->{requestX};
        $self->{requestY} = 0.0 unless exists $self->{requestY};
        $self->{speed} = 360.0;
        $self->{acceleration} = 360.0;
        $self->{cohesion} = 1.0;
        $self->{separation} = 10.0;
        $self->{alignment} = 1.0;
        $self->{cohesionRadius} = 64.0;
        $self->{separationRadius} = 32.0;
        $self->{alignmentRadius} = 48.0;
        $self->{rotate} = 1;
        $self->{configured} = 0 unless exists $self->{configured};
        $self->{changed} = 0 unless exists $self->{changed};
    }

    sub new {
        my ($class) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
        return $self;
    }
    

    sub point {
        my ($self, $dx, $dy, $weight) = @_;
            my $length = 'Math'->hypot($dx, $dy);
            if ($length > 0.0) {
                $self->{requestX} += do { my $jl = $weight * $dx; my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                $self->{requestY} += do { my $jl = $weight * $dy; my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            }
    }
    

    sub steer {
        my ($self, $neighbors, $size) = @_;
            my $separateX = 0.0;
            my $separateY = 0.0;
            my $alignX = 0.0;
            my $alignY = 0.0;
            my $gatherX = 0.0;
            my $gatherY = 0.0;
            my $close = $self->{separationRadius} * $self->{separationRadius};
            my $parallel = $self->{alignmentRadius} * $self->{alignmentRadius};
            my $gather = $self->{cohesionRadius} * $self->{cohesionRadius};
            for (my $i = 0; $i < $size; $i++) {
                my $other = $neighbors->[$i];
                if (java::lang::Object::jsame($other, $self)
            ) {
                    next;
                }
                my $dx = $other->{x} - $self->{x};
                my $dy = $other->{y} - $self->{y};
                my $distance = $dx * $dx + $dy * $dy;
                if ($distance < $close && $distance > 0.0) {
                    $separateX -= do { my $jl = $dx; my $jr = $distance; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                    $separateY -= do { my $jl = $dy; my $jr = $distance; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                }
                if ($distance < $parallel) {
                    $alignX += $other->{vx};
                    $alignY += $other->{vy};
                }
                if ($distance < $gather) {
                    $gatherX += $dx;
                    $gatherY += $dy;
                }
            }
            $self->point($separateX, $separateY, $self->{separation});
            $self->point($alignX, $alignY, $self->{alignment});
            $self->point($gatherX, $gatherY, $self->{cohesion});
            my $desired = 'Math'->hypot($self->{requestX}, $self->{requestY});
            my $factor = ($desired > 0.0 ? do { my $jl = $self->{speed}; my $jr = $desired; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } : 0);
            $self->{ax} = $self->{requestX} * $factor - $self->{vx};
            $self->{ay} = $self->{requestY} * $factor - $self->{vy};
            my $length = 'Math'->hypot($self->{ax}, $self->{ay});
            if ($length > $self->{acceleration}) {
                $self->{ax} *= do { my $jl = $self->{acceleration}; my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                $self->{ay} *= do { my $jl = $self->{acceleration}; my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            }
            $self->{requestX} = 0.0;
            $self->{requestY} = 0.0;
    }
    

    # throws Exception
    sub move {
        my ($self, $layer, $seconds) = @_;
            my $oldX = $self->{vx};
            my $oldY = $self->{vy};
            $self->{vx} += $self->{ax} * $seconds;
            $self->{vy} += $self->{ay} * $seconds;
            my $length = 'Math'->hypot($self->{vx}, $self->{vy});
            if ($length > $self->{speed}) {
                $self->{vx} *= do { my $jl = $self->{speed}; my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                $self->{vy} *= do { my $jl = $self->{speed}; my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            }
            $self->{x} += ($oldX + $self->{vx}) * $seconds * 0.5;
            $self->{y} += ($oldY + $self->{vy}) * $seconds * 0.5;
            my $anyType = $layer->{gdObject};
            $anyType->setX_jsig_INT(int(java::lang::Object::jround_long($self->{x})));
            $anyType->setY_jsig_INT(int(java::lang::Object::jround_long($self->{y})));
            if ($self->{rotate} && $length > 0.0) {
                my $heading = ((int('Math'->floorMod(int(java::lang::Object::jround_long(((atan2($self->{vy}, $self->{vx})) * 180 / 3.14159265358979))), 360)) + 32768) % 65536 - 32768);
                if (scalar(@{$layer->{worldImage}}) > 0) {
                    $anyType->setAngle($heading);
                } else {
                    $anyType->setAngle($heading, $layer);
                }
            }
            $layer->updatePosition();
    }
    }


use java::lang::Object ();
use java::util::IdentityHashMap ();
use java::util::WeakHashMap ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

