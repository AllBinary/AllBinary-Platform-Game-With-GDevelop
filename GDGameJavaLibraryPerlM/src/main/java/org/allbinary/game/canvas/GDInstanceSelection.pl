# Generated Code Do Not Modify

# Picks are scoped by the generated condition/action IDs, including parent event picks. 
package org::allbinary::game::canvas::GDInstanceSelection;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{members} = 'java::util::IdentityHashMap'->new();
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub reset {
    my ($self) = @_;
        $self->{members}->clear();
}


sub include {
    my ($self, $layer) = @_;
        $self->{members}->put($layer, 1);
}


sub includes {
    my ($self, $layer) = @_;
        return java::lang::Object::jequals(1, $self->{members}->get($layer));
}


sub consider {
    my ($self, $layer) = @_;
        if (!($self->{members}->containsKey($layer))) {
            $self->{members}->put($layer, 0);
        }
}


sub restrict {
    my ($self, $layers) = @_;
        for (my $i = (((($layers->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $i >= 0; $i--) {
            my $layer = $layers->get($i);
            if (java::lang::Object::jequals(0, $self->{members}->get($layer))) {
                $layers->remove($i);
            }
        }
}


# throws Exception
sub choose {
    my ($self, $layers, $random) = @_;
        my $live = 0;
        for my $layer (@{java::lang::Object::jforeach($layers)}) {
            $self->consider($layer);
            if (!($layer->isDestroyed())) {
                (++$live > 2147483647 && ($live = -2147483648));
            }
        }
        if ($live == 0) {
            return 0;
        }
        my $index = $random->nextInt($live);
        for my $layer (@{java::lang::Object::jforeach($layers)}) {
            if (!($layer->isDestroyed()) && ($index-- + 0 * ($index < -2147483648 && ($index = 2147483647))) == 0) {
                $self->include($layer);
                return 1;
            }
        }
        return 0;
}


# throws Exception
sub facing {
    my ($self, $subjects, $targets, $tolerance, $inverted) = @_;
        my $matched = 0;
        if (!($inverted)) {
            for my $layer (@{java::lang::Object::jforeach($targets)}) {
                $self->consider($layer);
            }
        }
        for my $first (@{java::lang::Object::jforeach($subjects)}) {
            $self->consider($first);
            if ($first->isDestroyed()) {
                next;
            }
            my $subject = $first->{gdObject};
            my $x = $subject->X() + $subject->{width} * 0.5;
            my $y = $subject->Y() + $subject->{height} * 0.5;
            my $any = 0;
            for my $second (@{java::lang::Object::jforeach($targets)}) {
                if (java::lang::Object::jsame($first, $second)
             || $second->isDestroyed()) {
                    next;
                }
                my $target = $second->{gdObject};
                my $dx = $target->X() + $target->{width} * 0.5 - $x;
                my $dy = $target->Y() + $target->{height} * 0.5 - $y;
                my $angle = ((atan2($dy, $dx)) * 180 / 3.14159265358979);
                my $delta = 'Math'->IEEEremainder($subject->Angle() - $angle, 360.0);
                if (abs($delta) <= $tolerance * 0.5) {
                    $any = 1;
                    if (!($inverted)) {
                        $self->include($second);
                    }
                }
            }
            if ($any != $inverted) {
                $self->include($first);
                $matched = 1;
            }
        }
        return $matched;
}

use java::lang::Object ();
use java::util::ArrayList ();
use java::util::IdentityHashMap ();
use java::util::Random ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();

1;

