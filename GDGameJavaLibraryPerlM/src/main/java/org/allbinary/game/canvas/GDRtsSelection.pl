# Generated Code Do Not Modify

# Tracks the drag preview independently of the committed selection. 
package org::allbinary::game::canvas::GDRtsSelection;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{selected} = 'java::util::HashSet'->new();
    $self->{preview} = 'java::util::HashSet'->new();
    $self->{startX} = 0 unless exists $self->{startX};
    $self->{startY} = 0 unless exists $self->{startY};
    $self->{dragging} = 0 unless exists $self->{dragging};
    $self->{additive} = 0 unless exists $self->{additive};
    $self->{subtractive} = 0 unless exists $self->{subtractive};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub reset {
    my ($self) = @_;
        $self->{selected}->clear();
        $self->{preview}->clear();
        $self->{dragging} = 0;
}


sub contains {
    my ($self, $unit, $pending) = @_;
        return (($pending ? $self->{preview} : $self->{selected}))->contains($unit);
}


# throws Exception
sub update {
    my ($self, $state, $units, $painter, $x, $y, $button, $add, $subtract, $color) = @_;
        $painter->control()->beginFrame();
        my $pressed = $state->pointerDown($button);
        if ($pressed && !($self->{dragging})) {
            $self->{dragging} = 1;
            $self->{startX} = $x;
            $self->{startY} = $y;
            $self->{additive} = $state->held($add);
            $self->{subtractive} = $state->held($subtract);
            if (!($self->{additive}) && !($self->{subtractive})) {
                $self->{selected}->clear();
            }
        }
        if (!($self->{dragging})) {
            return;
        }
        my $left = List::Util::min($self->{startX}, $x);
        my $right = List::Util::max($self->{startX}, $x);
        my $top = List::Util::min($self->{startY}, $y);
        my $bottom = List::Util::max($self->{startY}, $y);
        my $box = $left != $right && $top != $bottom;
        if ($pressed && $box) {
            $painter->control()->rectangle($left, $top, $right, $bottom, $color);
        }
        $self->{preview}->clear();
        for my $unit (@{java::lang::Object::jforeach($units)}) {
            if ($unit->isDestroyed()) {
                $self->{selected}->remove($unit);
                next;
            }
            my $anyType = $unit->{gdObject};
            my $centerX = (((($anyType->CenterX() - $unit->spriteOriginX()) & 4294967295) ^ 2147483648) - 2147483648);
            my $centerY = (((($anyType->CenterY() - $unit->spriteOriginY()) & 4294967295) ^ 2147483648) - 2147483648);
            my $contains = ($box ? $centerX >= $left && $centerX <= $right && $centerY >= $top && $centerY <= $bottom : $unit->pathContains($x, $y));
            if ($contains) {
                $self->{preview}->add($unit);
            }
        }
        if (!($pressed)) {
            if ($self->{subtractive}) {
                $self->{selected}->removeAll($self->{preview});
            } else {
                $self->{selected}->addAll($self->{preview});
            }
            $self->{preview}->clear();
            $self->{dragging} = 0;
        }
}

use java::lang::Object ();
use java::util::ArrayList ();
use java::util::HashSet ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();

1;

