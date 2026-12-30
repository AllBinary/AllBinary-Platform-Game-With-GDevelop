# Generated Code Do Not Modify

# Native implementation of the supplied Absorbus event functions. 
package org::allbinary::game::canvas::GDAbsorbus;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

our $REFERENCE_DIAMETER = 124;


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    return $self;
}


sub selected {
    my ($class, $candidates, $picked, $slot, $newest) = @_;
        if ($slot >= 0 && $slot < scalar(@{$picked}) && $candidates->contains($picked->[$slot])) {
            return $picked->[$slot];
        }
        for my $candidate (@{java::lang::Object::jforeach($picked)}) {
            if (defined($candidate) && $candidates->contains($candidate)) {
                return $candidate;
            }
        }
        return $candidates->get(($newest ? (((($candidates->size() - 1) & 4294967295) ^ 2147483648) - 2147483648) : 0));
}


# throws Exception
sub execute {
    my ($class, $data, $action, $picked, $sourceSlot, $targetSlot) = @_;
        my $place = ($action eq "Absorbus::PlaceImage");
        my $remove = ($action eq "Absorbus::RemoveWithImage");
        my $sources = 'java::util::ArrayList'->new();
        my $targets = 'java::util::ArrayList'->new();
        $data->collect($data->p(1), $sources);
        $data->collect($data->p(($place || $remove ? 2 : 3)), $targets);
        if ($sources->isEmpty() || $targets->isEmpty()) {
            return 0;
        }
        my $first = 'org::allbinary::game::canvas::GDAbsorbus'->selected($sources, $picked, $sourceSlot, $place);
        if ($first->isDestroyed()) {
            return 0;
        }
        if ($remove) {
            my $attached = 0;
            for my $image (@{java::lang::Object::jforeach($targets)}) {
                if (!($image->isDestroyed()) && $data->{state}->attached($image, $first)) {
                    $image->setDestroyed(1);
                    $attached = 1;
                }
            }
            if ($attached) {
                $first->setDestroyed(1);
            }
            return $attached;
        }
        my $second = 'org::allbinary::game::canvas::GDAbsorbus'->selected($targets, $picked, $targetSlot, $place);
        if (java::lang::Object::jsame($second, $first)
             || $second->isDestroyed()) {
            return 0;
        }
        if ($place) {
            my $scale = $first->{gdObject}->{width} / $org::allbinary::game::canvas::GDAbsorbus::REFERENCE_DIAMETER;
            $second->{gdObject}->{scaleX} = $scale;
            $second->{gdObject}->{scaleY} = $scale;
            $second->setScalable();
            'org::allbinary::game::canvas::GDAbsorbus'->center($second, $first->{gdObject}->CenterX(), $first->{gdObject}->CenterY());
            return 1;
        }
        my $physics = $data->{state}->physics();
        if (!($physics->ready())) {
            return 0;
        }
        my $dx = (((($second->{gdObject}->CenterX() - $first->{gdObject}->CenterX()) & 4294967295) ^ 2147483648) - 2147483648);
        my $dy = (((($second->{gdObject}->CenterY() - $first->{gdObject}->CenterY()) & 4294967295) ^ 2147483648) - 2147483648);
        my $vx = $physics->velocity($first, 1);
        my $vy = $physics->velocity($first, 0);
        my $otherX = $physics->velocity($second, 1);
        my $otherY = $physics->velocity($second, 0);
        if (($action eq "Absorbus::AreGoingNearer")) {
            return $dx * ($vx - $otherX) + $dy * ($vy - $otherY) > 0.0;
        }
        my $diameter = $first->{gdObject}->{width};
        my $other = $second->{gdObject}->{width};
        my $reduced = java::lang::Object::jfmax(0, 2.0 * 'Math'->hypot($dx, $dy) - $diameter);
        if ($reduced >= $other || $diameter <= 0.0) {
            return 0;
        }
        my $original = $diameter * $diameter;
        my $transferred = $other * $other - $reduced * $reduced;
        my $total = $original + $transferred;
        'org::allbinary::game::canvas::GDAbsorbus'->resize($physics, $first, int(java::lang::Object::jround_long(sqrt($total))));
        'org::allbinary::game::canvas::GDAbsorbus'->resize($physics, $second, int(java::lang::Object::jround_long($reduced)));
        $physics->velocity($first, do { my $jl = ($vx * $original + $otherX * $transferred); my $jr = $total; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, do { my $jl = ($vy * $original + $otherY * $transferred); my $jr = $total; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        return 1;
}


# throws Exception
sub center {
    my ($class, $layer, $x, $y) = @_;
        $layer->setPosition((((($layer->getXP() + $x - $layer->{gdObject}->CenterX()) & 4294967295) ^ 2147483648) - 2147483648), (((($layer->getYP() + $y - $layer->{gdObject}->CenterY()) & 4294967295) ^ 2147483648) - 2147483648), $layer->getZP());
        $layer->updateGDObject(0);
}


# throws Exception
sub resize {
    my ($class, $physics, $layer, $size) = @_;
        my $anyType = $layer->{gdObject};
        my $x = $anyType->CenterX();
        my $y = $anyType->CenterY();
        $anyType->{scaleX} *= do { my $jl = $size; my $jr = List::Util::max(1, $anyType->{width}); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        $anyType->{scaleY} *= do { my $jl = $size; my $jr = List::Util::max(1, $anyType->{height}); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        $anyType->updateSize($size, $size);
        $layer->updateSize();
        $layer->setScalable();
        'org::allbinary::game::canvas::GDAbsorbus'->center($layer, $x, $y);
        $physics->resizeCircle($layer, $size);
}

use java::lang::Object ();
use java::util::ArrayList ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();

1;

