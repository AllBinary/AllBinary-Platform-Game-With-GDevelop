# Generated Code Do Not Modify

# LinkTools searches expand from the targets through the caller's eligible objects. 
package org::allbinary::game::canvas::GDLinkedGrid;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

our $DISTANCE = "__linkTools.weightSum";


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    return $self;
}


sub enqueue {
    my ($class, $open, $node) = @_;
        my $left = 0;
        my $right = $open->size();
        while ($left < $right) {
            my $middle = int(((((($left + $right) & 4294967295) ^ 2147483648) - 2147483648)) / 2);
            my $current = $open->get($middle);
            if ($current->{cost} < $node->{cost} || ($current->{cost} == $node->{cost} && $current->{depth} < $node->{depth})) {
                $right = $middle;
            } else {
                $left = (((($middle + 1) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
        $open->add($left, $node);
}


# throws Exception
sub pathAction {
    my ($class, $data, $operation) = @_;
        $data->collect($data->p(0), $data->{selection});
        my $terrain = 'java::util::ArrayList'->new();
        my $destinations = 'java::util::ArrayList'->new();
        if (($operation eq "MoveTo")) {
            $data->collect($data->p(2), $terrain);
            $data->collect($data->p(3), $destinations);
        }
        my $result = 0;
        for ($data->{selected} = 0; (0 + $data->{selected}) < $data->{selection}->size(); (++$data->{selected} > 2147483647 && ($data->{selected} = -2147483648))) {
            my $actor = $data->{selection}->get($data->{selected});
            if ($actor->isDestroyed()) {
                next;
            }
            if (($operation eq "MoveTo")) {
                my $motion = 'org::allbinary::game::canvas::Motion'->new();
                if ($motion->route($data, $actor, $terrain, $destinations, $data->text($data->p(4)))) {
                    $data->{state}->{linkMotion}->put($actor, $motion);
                    $result = 1;
                } else {
                    $data->{state}->{linkMotion}->remove($actor);
                }
                next;
            }
            my $motion = $data->{state}->{linkMotion}->get($actor);
            if (!defined($motion)) {
                next;
            }
            if (($operation eq "ForgetPath")) {
                $data->{state}->{linkMotion}->remove($actor);
                $result = 1;
            } elsif (($operation eq "HasReachedNode") && $motion->{atNode} || ($operation eq "HasReachedDestination") && $motion->arrived() || ($operation eq "IsMoving") && $motion->moving()) {
                $result = 1;
            }
        }
        return $result;
}


# throws Exception
sub reach {
    my ($class, $data, $node, $weighted) = @_;
        my $matches = $data->{state}->picks($node);
        $matches->reset();
        my $candidates = 'java::util::ArrayList'->new();
        $data->collectScene($data->p(1), $candidates);
        for my $layer (@{java::lang::Object::jforeach($candidates)}) {
            $matches->consider($layer);
        }
        $data->collect($data->p(1), $candidates);
        my $available = 'java::util::IdentityHashMap'->new();
        for my $layer (@{java::lang::Object::jforeach($candidates)}) {
            if (!($layer->isDestroyed())) {
                $available->put($layer, 1);
            }
        }
        my $targets = 'java::util::ArrayList'->new();
        $data->collect($data->p(2), $targets);
        if ($targets->isEmpty() || $available->isEmpty()) {
            return 0;
        }
        my $initial = ($weighted ? $data->text($data->p(3)) : "");
        my $limit = $data->n(($weighted ? 4 : 3));
        my $costClass = $data->text($data->p(($weighted ? 5 : 4)));
        my $maxDepth = ($weighted ? $data->n(6) : 2147483647);
        my $skipFirst = $weighted && ((lc("yes") eq lc($data->p(7))) || (lc("true") eq lc($data->p(7))));
        my $path = "linktools_Cost." . ($costClass // 'null');
        my $open = 'java::util::ArrayList'->new();
        for my $target (@{java::lang::Object::jforeach($targets)}) {
            if ($target->isDestroyed()) {
                next;
            }
            my $start = ((length($initial) == 0) ? 0 : $data->numericVariable($target->{gdObject}, $initial));
            $data->{variables}->set($target->{gdObject}, $org::allbinary::game::canvas::GDLinkedGrid::DISTANCE, $start);
            'org::allbinary::game::canvas::GDLinkedGrid'->enqueue($open, 'org::allbinary::game::canvas::GDLinkedGrid::Node'->new($target, $start, 0));
        }
        my $found = 0;
        while (!($open->isEmpty())) {
            my $current = $open->remove((((($open->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            if ($current->{depth} >= $maxDepth) {
                next;
            }
            my $links = $current->{layer}->{linkedGDGameLayerList};
            for (my $i = 0; $i < $links->size(); $i++) {
                my $next = $links->get($i);
                if (!($available->containsKey($next))) {
                    next;
                }
                if (!((length($costClass) == 0)) && !($data->{variables}->has($next->{gdObject}, $path))) {
                    next;
                }
                my $terrain = ((length($costClass) == 0) ? 1 : $data->numericVariable($next->{gdObject}, $path));
                my $cost = ($terrain == 0.0 || $weighted ? $terrain : 1);
                if ($current->{cost} + $cost > $limit) {
                    next;
                }
                my $sum = ($skipFirst && $current->{depth} == 0 ? $current->{cost} : $current->{cost} + $cost);
                $available->remove($next);
                $matches->include($next);
                $found = 1;
                $data->{variables}->set($next->{gdObject}, $org::allbinary::game::canvas::GDLinkedGrid::DISTANCE, $sum);
                'org::allbinary::game::canvas::GDLinkedGrid'->enqueue($open, 'org::allbinary::game::canvas::GDLinkedGrid::Node'->new($next, $sum, (((($current->{depth} + 1) & 4294967295) ^ 2147483648) - 2147483648)));
            }
        }
        return $found;
}


# throws Exception
sub snap {
    my ($class, $data) = @_;
        my $width = $data->n(2);
        my $height = $data->n(3);
        if (!(($width > 0.0 && $height > 0.0))) {
            return 0;
        }
        my $offsetX = $data->n(4);
        my $offsetY = $data->n(5);
        $data->collect($data->p(1), $data->{selection});
        for my $layer (@{java::lang::Object::jforeach($data->{selection})}) {
            if ($layer->isDestroyed()) {
                next;
            }
            my $x = do { my $jl = ($layer->{gdObject}->X() - $offsetX); my $jr = $width; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            my $y = do { my $jl = ($layer->{gdObject}->Y() - $offsetY); my $jr = $height; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            my $col = java::lang::Object::jround_long(2.0 * $x);
            my $row = java::lang::Object::jround_long(2.0 * $y);
            if (do { use integer; (do { use integer; $col + $row }) % 2 } != 0) {
                my $dx = $x - $col * 0.5;
                my $dy = $y - $row * 0.5;
                if (abs($dx) > abs($dy)) {
                    $col = do { use integer; $col + (($dx > 0.0 ? 1 : -1)) };
                } else {
                    $row = do { use integer; $row + (($dy > 0.0 ? 1 : -1)) };
                }
            }
            $layer->setPosition(int(java::lang::Object::jround_long($offsetX + $col * 0.5 * $width)), int(java::lang::Object::jround_long($offsetY + $row * 0.5 * $height)), $layer->getZP());
            $layer->updateGDObject(0);
        }
        return 1;
}


# throws Exception
sub linkIsometric {
    my ($class, $data) = @_;
        my $width = $data->n(3);
        my $height = $data->n(4);
        if (!(($width > 0.0 && $height > 0.0))) {
            return 0;
        }
        my $diagonal = (lc("yes") eq lc($data->p(5))) || (lc("true") eq lc($data->p(5)));
        my $neighbors = 'java::util::ArrayList'->new();
        $data->collect($data->p(1), $data->{selection});
        $data->collect($data->p(2), $neighbors);
        for my $source (@{java::lang::Object::jforeach($data->{selection})}) {
            if ($source->isDestroyed()) {
                next;
            }
            for my $neighbor (@{java::lang::Object::jforeach($neighbors)}) {
                if (java::lang::Object::jsame($source, $neighbor)
             || $neighbor->isDestroyed()) {
                    next;
                }
                my $x = ((((abs((((($source->{gdObject}->X() - $neighbor->{gdObject}->X()) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
                my $y = ((((abs((((($source->{gdObject}->Y() - $neighbor->{gdObject}->Y()) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
                if ('org::allbinary::game::canvas::GDLinkedGrid'->inCell($x - $width * 0.5, $y - $height * 0.5, $width, $height) || ($diagonal && ('org::allbinary::game::canvas::GDLinkedGrid'->inCell($x - $width, $y, $width, $height) || 'org::allbinary::game::canvas::GDLinkedGrid'->inCell($x, $y - $height, $width, $height)))) {
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstruction'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstruction'))->link($source, $neighbor);
                }
            }
        }
        return 1;
}


sub inCell {
    my ($class, $x, $y, $width, $height) = @_;
        return do { my $jl = abs($x); my $jr = $width; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } + do { my $jl = abs($y); my $jr = $height; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } < 0.5;
}
{
    package org::allbinary::game::canvas::GDLinkedGrid::Node;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{layer} = undef unless exists $self->{layer};
        $self->{cost} = 0.0 unless exists $self->{cost};
        $self->{depth} = 0 unless exists $self->{depth};
    }
    

    sub new {
        my ($class, $layer, $cost, $depth) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{layer} = $layer;
            $self->{cost} = $cost;
            $self->{depth} = $depth;
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::Motion;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{path} = 'java::util::ArrayList'->new();
        $self->{next} = 0 unless exists $self->{next};
        $self->{x} = 0.0 unless exists $self->{x};
        $self->{y} = 0.0 unless exists $self->{y};
        $self->{speed} = 0.0 unless exists $self->{speed};
        $self->{atNode} = 0 unless exists $self->{atNode};
    }

    sub new {
        my ($class) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
        return $self;
    }
    

    sub moving {
        my ($self) = @_;
            return (0 + $self->{next}) < $self->{path}->size();
    }
    

    sub arrived {
        my ($self) = @_;
            return $self->{atNode} && !($self->moving());
    }
    

    # throws Exception
    sub route {
        my ($self, $data, $actor, $terrain, $destinations, $costClass) = @_;
            $self->{path}->clear();
            $self->{next} = 0;
            $self->{atNode} = 0;
            $self->{speed} = 0.0;
            $self->{x} = $actor->{gdObject}->X();
            $self->{y} = $actor->{gdObject}->Y();
            my $toward = 'java::util::IdentityHashMap'->new();
            my $available = 'java::util::IdentityHashMap'->new();
            for my $cell (@{java::lang::Object::jforeach($terrain)}) {
                if (!($cell->isDestroyed())) {
                    $available->put($cell, 1);
                }
            }
            my $open = 'java::util::ArrayList'->new();
            for my $destination (@{java::lang::Object::jforeach($destinations)}) {
                if (!($destination->isDestroyed())) {
                    $open->add('org::allbinary::game::canvas::GDLinkedGrid::Node'->new($destination, 0, 0));
                    $available->remove($destination);
                }
            }
            my $field = "linktools_Cost." . ($costClass // 'null');
            while (!($open->isEmpty()) && !($toward->containsKey($actor))) {
                my $current = $open->remove((((($open->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
                my $linked = $current->{layer}->{linkedGDGameLayerList};
                for (my $i = 0; $i < $linked->size(); $i++) {
                    my $adjacent = $linked->get($i);
                    if (java::lang::Object::jsame($adjacent, $actor)
            ) {
                        $toward->put($actor, $current->{layer});
                        last;
                    }
                    if (!defined($available->remove($adjacent))) {
                        next;
                    }
                    if (!((length($costClass) == 0)) && !($data->{variables}->has($adjacent->{gdObject}, $field))) {
                        next;
                    }
                    my $weight = ((length($costClass) == 0) ? 1 : $data->numericVariable($adjacent->{gdObject}, $field));
                    $toward->put($adjacent, $current->{layer});
                    'org::allbinary::game::canvas::GDLinkedGrid'->enqueue($open, 'org::allbinary::game::canvas::GDLinkedGrid::Node'->new($adjacent, $current->{cost} + $weight, (((($current->{depth} + 1) & 4294967295) ^ 2147483648) - 2147483648)));
                }
            }
            my $step = $actor;
            while ($toward->containsKey($step)) {
                my $destination = $toward->get($step);
                if ($destination->{gdObject}->X() != $step->{gdObject}->X() || $destination->{gdObject}->Y() != $step->{gdObject}->Y()) {
                    $self->{path}->add([$destination->{gdObject}->X(), $destination->{gdObject}->Y()]);
                }
                $step = $destination;
            }
            return $self->moving();
    }
    

    # throws Exception
    sub step {
        my ($self, $actor, $millis, $acceleration, $maximum, $rotate, $rotationSpeed, $offset) = @_;
            if (!($self->moving())) {
                return;
            }
            my $dt = $millis / 1000.0;
            $self->{speed} = java::lang::Object::jfmin($maximum, $self->{speed} + $acceleration * $dt);
            my $target = $self->{path}->get($self->{next});
            my $dx = $target->[0] - $self->{x};
            my $dy = $target->[1] - $self->{y};
            my $remaining = 'Math'->hypot($dx, $dy);
            my $travel = $self->{speed} * $dt;
            $self->{atNode} = $remaining <= $travel;
            if ($self->{atNode}) {
                $self->{x} = $target->[0];
                $self->{y} = $target->[1];
                (++$self->{next} > 2147483647 && ($self->{next} = -2147483648));
                if (!($self->moving())) {
                    $self->{speed} = 0.0;
                }
            } else {
                $self->{x} += do { my $jl = $dx * $travel; my $jr = $remaining; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                $self->{y} += do { my $jl = $dy * $travel; my $jr = $remaining; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            }
            if ($rotate) {
                my $heading = ((atan2($dy, $dx)) * 180 / 3.14159265358979) + $offset;
                my $angle = $actor->{gdObject}->Angle();
                my $turn = 'Math'->IEEEremainder($heading - $angle, 360);
                my $maxTurn = $rotationSpeed * $dt;
                $actor->{gdObject}->setAngle(((int(java::lang::Object::jround_long($angle + java::lang::Object::jfmax(-$maxTurn, java::lang::Object::jfmin($maxTurn, $turn)))) + 32768) % 65536 - 32768), $actor);
            }
            $actor->setPosition(int(java::lang::Object::jround_long($self->{x})), int(java::lang::Object::jround_long($self->{y})), $actor->getZP());
            $actor->updateGDObject(0);
    }
    }


use java::lang::Object ();
use java::util::ArrayList ();
use java::util::IdentityHashMap ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::game::canvas::GDInstruction ();

1;

