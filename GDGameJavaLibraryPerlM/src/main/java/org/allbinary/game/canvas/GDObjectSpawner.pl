# Generated Code Do Not Modify

# Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
package org::allbinary::game::canvas::GDObjectSpawner;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{children} = 'java::util::ArrayList'->new();
    $self->{maximum} = 0 unless exists $self->{maximum};
    $self->{offsetX} = 0 unless exists $self->{offsetX};
    $self->{offsetY} = 0 unless exists $self->{offsetY};
    $self->{last} = 0 unless exists $self->{last};
    $self->{full} = 0 unless exists $self->{full};
    $self->{unlimited} = 0 unless exists $self->{unlimited};
    $self->{capacity} = 0 unless exists $self->{capacity};
    $self->{period} = 0.0 unless exists $self->{period};
    $self->{spawned} = 0 unless exists $self->{spawned};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub configure {
    my ($self, $period, $capacity, $maximum, $offsetX, $offsetY, $unlimited) = @_;
        $self->{period} = $period;
        $self->{capacity} = $capacity;
        $self->{maximum} = $maximum;
        $self->{offsetX} = $offsetX;
        $self->{offsetY} = $offsetY;
        $self->{unlimited} = $unlimited;
}


sub capacity {
    my ($self) = @_;
        return $self->{capacity};
}


sub period {
    my ($self) = @_;
        return $self->{period};
}


sub active {
    my ($self) = @_;
        return $self->{children}->size();
}


# throws Exception
sub spawn {
    my ($self, $state, $owner, $target) = @_;
        $self->{spawned} = 0;
        my $now = $state->sceneTime();
        for (my $i = (((($self->{children}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $i >= 0; $i--) {
            my $child = $self->{children}->get($i);
            if ($child->isDestroyed() || !($target->{instances}->contains($child))) {
                $self->{children}->remove($i);
            }
        }
        if ($self->{maximum} > 0 && $self->{children}->size() >= $self->{maximum}) {
            $self->{full} = 1;
            return;
        }
        if ($self->{full} || $now < $self->{last}) {
            $self->{last} = $now;
            $self->{full} = 0;
        }
        if ((!($self->{unlimited}) && $self->{capacity} <= 0) || do { use integer; $now - $self->{last} } <= 1000.0 * $self->{period}) {
            return;
        }
        my $child = $target->create($state, (((($owner->{gdObject}->BoundingBoxCenterX() + $self->{offsetX}) & 4294967295) ^ 2147483648) - 2147483648), (((($owner->{gdObject}->BoundingBoxCenterY() + $self->{offsetY}) & 4294967295) ^ 2147483648) - 2147483648), $owner->{gdObject}->{gdLayerName});
        $child->{linkedGDGameLayerList}->add($owner);
        $owner->{linkedGDGameLayerList}->add($child);
        $self->{children}->add($child);
        if (!($self->{unlimited})) {
            (--$self->{capacity} < -2147483648 && ($self->{capacity} = 2147483647));
        }
        $self->{last} = $now;
        $self->{spawned} = 1;
}

use java::lang::Object ();
use java::util::ArrayList ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();

1;

