# Generated Code Do Not Modify

# One running flash per behavior and object, advanced in layer time. 
package org::allbinary::game::canvas::GDFlash;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{kind} = undef unless exists $self->{kind};
    $self->{halfPeriod} = 0.0 unless exists $self->{halfPeriod};
    $self->{elapsed} = 0 unless exists $self->{elapsed};
    $self->{duration} = 0 unless exists $self->{duration};
    $self->{running} = 0 unless exists $self->{running};
    $self->{original} = 0 unless exists $self->{original};
    $self->{opacity} = 0.0 unless exists $self->{opacity};
    $self->{target} = 0.0 unless exists $self->{target};
    $self->{color} = undef unless exists $self->{color};
    $self->{tint} = undef unless exists $self->{tint};
    $self->{effect} = "";
}


sub new {
    my ($class, $kind, $period) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{kind} = $kind;
        $self->{halfPeriod} = $period;
    return $self;
}


sub running {
    my ($self) = @_;
        return $self->{running};
}


sub period_j0 {
    my ($self) = @_;
        return $self->{halfPeriod};
}


sub period_j1 {
    my ($self, $seconds) = @_;
        $self->{halfPeriod} = java::lang::Object::jfmax(0.001, $seconds);
}

sub period {
    my ($invocant, @arguments) = @_;
    return period_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return period_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method period takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub start {
    my ($self, $layer, $state, $seconds, $tint, $target, $effect) = @_;
        if ($self->{running} && !(($self->{effect} eq ($effect // "\x{110000}")))) {
            $self->stop($layer, $state);
        }
        if (!($self->{running})) {
            $self->{color} = $layer->{gdObject}->{basicColor};
            $self->{opacity} = $layer->{gdObject}->{opacity};
            $self->{original} = (($self->{kind} eq "FlashEffect") ? (lc($state->effects($layer)->getOrDefault($effect, "false")) eq 'true' ? 1 : 0) : $layer->isVisible());
            $self->{running} = 1;
            $self->{elapsed} = 0;
        }
        $self->{tint} = $tint;
        $self->{effect} = $effect;
        $self->{target} = java::lang::Object::jfmax(0, java::lang::Object::jfmin(255, $target));
        $self->{duration} = ($seconds > 0.0 ? $self->{elapsed} + List::Util::max(1, java::lang::Object::jround_long($seconds * 1000.0)) : 0);
        $self->step($layer, $state, 0);
}


# throws Exception
sub stop {
    my ($self, $layer, $state) = @_;
        if ($self->{running}) {
            $self->{running} = 0;
            $self->apply($layer, $state, 0, 0);
        }
}


# throws Exception
sub step {
    my ($self, $layer, $state, $delta) = @_;
        if (!($self->{running})) {
            return;
        }
        $self->{elapsed} = do { use integer; $self->{elapsed} + ($delta) };
        if ($self->{duration} > 0 && $self->{elapsed} >= $self->{duration}) {
            $self->stop($layer, $state);
            return;
        }
        my $phase = java::lang::Object::jdrem(do { my $jl = $self->{elapsed}; my $jr = java::lang::Object::jfmax(1.0, 1000.0 * $self->{halfPeriod}); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, 2.0);
        my $t = ($phase <= 1.0 ? $phase : 2.0 - $phase);
        my $ease = ($t < 0.5 ? 4.0 * $t * $t * $t : 1.0 - 4.0 * (1.0 - $t) * (1.0 - $t) * (1.0 - $t));
        $self->apply($layer, $state, $phase < 1.0, $ease);
}


# throws Exception
sub apply {
    my ($self, $layer, $state, $on, $ease) = @_;
        for my $switch_value ($self->{kind}) {
            my $switch_start = 4;
                $switch_start = 0 if $switch_value eq "Flash";
                $switch_start = 1 if $switch_value eq "FlashColor";
                $switch_start = 2 if $switch_value eq "FlashOpacity";
                $switch_start = 3 if $switch_value eq "FlashEffect";
            if ($switch_start <= 0) {
                $layer->setVisible($on != $self->{original});
                last;
            }
            if ($switch_start <= 1) {
                $layer->{gdObject}->{basicColor} = ($on ? $self->{tint} : $self->{color});
                $layer->setBasicColor($layer->{gdObject}->{basicColor});
                last;
            }
            if ($switch_start <= 2) {
                $layer->{gdObject}->{opacity} = ($self->{opacity} + ($self->{target} - $self->{opacity}) * $ease);
                $layer->updateGDObject(0);
                last;
            }
            if ($switch_start <= 3) {
                $state->effects($layer)->put($self->{effect}, ("" . (($on != $self->{original} ? "true" : "false"))));
                last;
            }
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::graphics::color::BasicColor ();

1;

