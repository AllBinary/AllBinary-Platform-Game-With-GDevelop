# Generated Code Do Not Modify

# Cell paths with rectangular obstacle costs, in layer coordinates. 
package org::allbinary::game::canvas::GDPathMotion;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $GRID, 'java::lang::LazyStatic', sub { do {
        package org::allbinary::game::canvas::GDPathMotion::AnonymousN66021 { our @ISA = ('org::allbinary::game::canvas::Navigation', 'java::lang::Object');
        

        sub findPath {
            my ($self, $x, $y, $tx, $ty) = @_;
            return [(0.0) x (0)];
        }
        }
        my $anonymous = 'org::allbinary::game::canvas::GDPathMotion::AnonymousN66021'->can('new') ? 'org::allbinary::game::canvas::GDPathMotion::AnonymousN66021'->new() : bless({}, 'org::allbinary::game::canvas::GDPathMotion::AnonymousN66021'); $anonymous
    } };
tie our $factory, 'java::lang::LazyStatic', sub { do {
        package org::allbinary::game::canvas::GDPathMotion::AnonymousN66159 { our @ISA = ('org::allbinary::game::canvas::NavigationFactory', 'java::lang::Object');
        

        sub bake {
            my ($self, $cells, $columns, $rows) = @_;
            return $org::allbinary::game::canvas::GDPathMotion::GRID;
        }
        }
        my $anonymous = 'org::allbinary::game::canvas::GDPathMotion::AnonymousN66159'->can('new') ? 'org::allbinary::game::canvas::GDPathMotion::AnonymousN66159'->new() : bless({}, 'org::allbinary::game::canvas::GDPathMotion::AnonymousN66159'); $anonymous
    } };
tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDPathMotion'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{provider} = $org::allbinary::game::canvas::GDPathMotion::GRID;
    $self->{obstacles} = 'java::util::ArrayList'->new();
    $self->{speedLimits} = 'java::util::WeakHashMap'->new();
    $self->{grids} = 'java::util::WeakHashMap'->new();
    $self->{routes} = 'java::util::WeakHashMap'->new();
    $self->{navigationCells} = "";
    $self->{originX} = 0 unless exists $self->{originX};
    $self->{originY} = 0 unless exists $self->{originY};
    $self->{columns} = 0 unless exists $self->{columns};
    $self->{rows} = 0 unless exists $self->{rows};
    $self->{cellWidth} = 0 unless exists $self->{cellWidth};
    $self->{cellHeight} = 0 unless exists $self->{cellHeight};
    $self->{navigationObstacles} = "";
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub registerNavigation {
    my ($class, $factory) = @_;
        $org::allbinary::game::canvas::GDPathMotion::factory = $factory;
}


sub movingAround {
    my ($self, $layer, $angle, $tolerance) = @_;
        my $route = $self->{routes}->get($layer);
        return defined($route) && $route->{speed} > 0.0 && abs('Math'->IEEEremainder($route->{heading} - $angle, 360)) <= $tolerance;
}


sub speed {
    my ($self, $layer) = @_;
        my $route = $self->{routes}->get($layer);
        return (!defined($route) ? 0.0 : $route->{speed});
}


sub found {
    my ($self, $layer) = @_;
        my $route = $self->{routes}->get($layer);
        return defined($route) && !($route->{pending}) && !($route->{failedRefresh}) && !($route->{points}->isEmpty());
}


sub paint {
    my ($self, $layer, $graphics, $x, $y) = @_;
        my $route = $self->{routes}->get($layer);
        if (!defined($route) || $route->{pending}) {
            return;
        }
        my $previous = $graphics->getColor();
        $graphics->setColor(0x4a4a4a);
        my $startX = (((($x + int($layer->{gdObject}->{width} / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        my $startY = (((($y + int($layer->{gdObject}->{height} / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        for (my $index = $route->{next}; $index < $route->{points}->size(); $index++) {
            my $node = $route->{points}->get($index);
            my $nextX = (((($x + $node->[0] - $layer->{gdObject}->X() + int($layer->{gdObject}->{width} / 2)) & 4294967295) ^ 2147483648) - 2147483648);
            my $nextY = (((($y + $node->[1] - $layer->{gdObject}->Y() + int($layer->{gdObject}->{height} / 2)) & 4294967295) ^ 2147483648) - 2147483648);
            $graphics->drawLine($startX, $startY, $nextX, $nextY);
            $graphics->drawLine($startX, (((($startY + 1) & 4294967295) ^ 2147483648) - 2147483648), $nextX, (((($nextY + 1) & 4294967295) ^ 2147483648) - 2147483648));
            $startX = $nextX;
            $startY = $nextY;
        }
        $graphics->setColor($previous);
}


sub limit {
    my ($self, $layer) = @_;
        return $self->{speedLimits}->getOrDefault($layer, 0.0);
}


sub setSpeedLimit {
    my ($self, $layer, $limit) = @_;
        $self->{speedLimits}->put($layer, java::lang::Object::jfmax(0, $limit));
}


sub containsObstacle {
    my ($self, $obstacle) = @_;
        return !((length($self->{navigationCells}) == 0)) && (index($self->{navigationObstacles}, "|" . ($obstacle->{gdObject}->{name} // 'null') . "|") >= 0);
}


# throws Exception
sub traversable {
    my ($self, $x, $y) = @_;
        return $self->cost($x, $y, 0, 0) > 0.0;
}


sub setNavigation {
    my ($self, $cells, $x, $y, $width, $height, $cellWidth, $cellHeight, $obstacles) = @_;
        if ($self->{columns} == $width && $self->{rows} == $height && $self->{originX} == $x && $self->{originY} == $y && $self->{cellWidth} == $cellWidth && $self->{cellHeight} == $cellHeight && ($self->{navigationCells} eq ($cells // "\x{110000}")) && ($self->{navigationObstacles} eq ($obstacles // "\x{110000}"))) {
            return;
        }
        if (length($cells) != (((($width * $height) & 4294967295) ^ 2147483648) - 2147483648) || $cellWidth < 1 || $cellHeight < 1) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Invalid scene navigation dimensions");
        }
        $self->{provider} = $org::allbinary::game::canvas::GDPathMotion::factory->bake($cells, $width, $height);
        $self->{navigationCells} = $cells;
        $self->{navigationObstacles} = $obstacles;
        $self->{originX} = $x;
        $self->{originY} = $y;
        $self->{columns} = $width;
        $self->{rows} = $height;
        $self->{cellWidth} = $cellWidth;
        $self->{cellHeight} = $cellHeight;
}


sub distanceSquared {
    my ($self, $layer) = @_;
        my $route = $self->{routes}->get($layer);
        if (!defined($route)) {
            return 0;
        }
        my $dx = (((($layer->{gdObject}->X() - $route->{targetX}) & 4294967295) ^ 2147483648) - 2147483648);
        my $dy = (((($layer->{gdObject}->Y() - $route->{targetY}) & 4294967295) ^ 2147483648) - 2147483648);
        return java::lang::Object::jd2i(($dx * $dx + $dy * $dy));
}


sub moving {
    my ($self, $layer) = @_;
        return $self->found($layer) && $self->speed($layer) > 0.0;
}


sub reached {
    my ($self, $layer) = @_;
        return !($self->{routes}->containsKey($layer));
}


# throws Exception
sub stepNavigation {
    my ($self, $layer, $state, $behavior, $elapsed, $speed, $acceleration, $rotate, $rotation, $offset, $prefix, $directions, $directionOffset) = @_;
        if (!($state->enabled($layer, $behavior))) {
            $self->{routes}->remove($layer);
            return;
        }
        my $width = List::Util::max(1, $self->{cellWidth});
        my $height = List::Util::max(1, $self->{cellHeight});
        $self->step($layer, $elapsed, $width, $height, 1, $speed, $acceleration, $rotate, $rotation, $offset, 0, $self->{originX}, $self->{originY});
        if (!($self->moving($layer)) || $directions <= 0 || (length($prefix) == 0)) {
            return;
        }
        my $route = $self->{routes}->get($layer);
        my $angle = $route->{heading} - $directionOffset;
        my $direction = 'Math'->floorMod(int(java::lang::Object::jround_long($angle * $directions / 360.0)), $directions);
        my $animation = $layer->{gdObject}->getAnimation(($prefix // 'null') . $direction);
        if ($layer->{gdObject}->setAnimation($animation)) {
            $layer->resetAnimation();
        }
}


sub clear {
    my ($self) = @_;
        $self->{provider} = $org::allbinary::game::canvas::GDPathMotion::GRID;
        $self->{navigationCells} = "";
        $self->{obstacles}->clear();
        $self->{speedLimits}->clear();
        $self->{grids}->clear();
        $self->{routes}->clear();
}


sub beginFrame {
    my ($self) = @_;
        $self->{obstacles}->clear();
}


sub obstacles {
    my ($self, $objects, $blocked, $cost) = @_;
        $self->{obstacles}->add('org::allbinary::game::canvas::GDPathMotion::Obstacle'->new($objects, ($blocked ? -1 : java::lang::Object::jfmax(1, $cost))));
}


# throws Exception
sub destination {
    my ($self, $layer, $x, $y) = @_;
        my $previous = $self->{routes}->get($layer);
        if (defined($previous) && $previous->{targetX} == $x && $previous->{targetY} == $y) {
            $previous->{failedRefresh} = 0;
            return;
        }
        my $route = 'org::allbinary::game::canvas::GDPathMotion::Route'->new($layer->{gdObject}, $x, $y);
        if (defined($previous) && java::lang::Object::jround_long($previous->{x}) == $layer->{gdObject}->X() && java::lang::Object::jround_long($previous->{y}) == $layer->{gdObject}->Y()) {
            $route->{x} = $previous->{x};
            $route->{y} = $previous->{y};
            $route->{speed} = $previous->{speed};
            $route->{angle} = $previous->{angle};
            $route->{heading} = $previous->{heading};
        }
        $self->{routes}->put($layer, $route);
        my $grid = $self->{grids}->get($layer);
        if (defined($grid)) {
            $self->plan($route, $layer, $grid->[0], $grid->[1], $grid->[2] != 0, $grid->[3], $grid->[4], $grid->[5]);
            if ($route->{points}->isEmpty() && defined($previous) && (0 + $previous->{next}) < $previous->{points}->size() && java::lang::Object::jround_long($previous->{x}) == $layer->{gdObject}->X() && java::lang::Object::jround_long($previous->{y}) == $layer->{gdObject}->Y()) {
                $previous->{failedRefresh} = 1;
                $self->{routes}->put($layer, $previous);
            }
        }
}


# throws Exception
sub cellCost {
    my ($self, $costs, $index, $x, $y, $borderX, $borderY) = @_;
        if ($costs->[$index] == 0.0) {
            $costs->[$index] = $self->cost($x, $y, $borderX, $borderY);
        }
        return $costs->[$index];
}


# throws Exception
sub cost {
    my ($self, $x, $y, $borderX, $borderY) = @_;
        if (!((length($self->{navigationCells}) == 0))) {
            my $col = 'Math'->floorDiv((((($x - $self->{originX}) & 4294967295) ^ 2147483648) - 2147483648), $self->{cellWidth});
            my $row = 'Math'->floorDiv((((($y - $self->{originY}) & 4294967295) ^ 2147483648) - 2147483648), $self->{cellHeight});
            if ($col < 0 || $row < 0 || $col >= $self->{columns} || $row >= $self->{rows}) {
                return -1;
            }
            return ((((((($row * $self->{columns}) & 4294967295) ^ 2147483648) - 2147483648) + $col) >= 0 && ((((($row * $self->{columns}) & 4294967295) ^ 2147483648) - 2147483648) + $col) < length($self->{navigationCells}) ? substr($self->{navigationCells}, (((($row * $self->{columns}) & 4294967295) ^ 2147483648) - 2147483648) + $col, 1) : java::lang::Object::jsioobe((((($row * $self->{columns}) & 4294967295) ^ 2147483648) - 2147483648) + $col, $self->{navigationCells})) eq "1" ? -1 : 1);
        }
        my $rate = 1.0;
        for my $set (@{java::lang::Object::jforeach($self->{obstacles})}) {
            for (my $i = 0; $i < $set->{objects}->size(); $i++) {
                my $obstacle = $set->{objects}->get($i);
                if ($obstacle->isDestroyed()) {
                    next;
                }
                my $obj = $obstacle->{gdObject};
                if ($x >= (((($obj->X() - $borderX) & 4294967295) ^ 2147483648) - 2147483648) && $x < (((($obj->X() + $obj->{width} + $borderX) & 4294967295) ^ 2147483648) - 2147483648) && $y >= (((($obj->Y() - $borderY) & 4294967295) ^ 2147483648) - 2147483648) && $y < (((($obj->Y() + $obj->{height} + $borderY) & 4294967295) ^ 2147483648) - 2147483648)) {
                    if ($set->{cost} < 0.0) {
                        return -1;
                    }
                    $rate = java::lang::Object::jfmax($rate, $set->{cost});
                }
            }
        }
        return $rate;
}


# throws Exception
sub plan {
    my ($self, $route, $layer, $width, $height, $diagonal, $border, $offsetX, $offsetY) = @_;
        $route->{pending} = 0;
        my $obj = $layer->{gdObject};
        if (!java::lang::Object::jsame($self->{provider}, $org::allbinary::game::canvas::GDPathMotion::GRID)
            ) {
            $self->findRoute($obj->X(), $obj->Y(), $route->{targetX}, $route->{targetY}, $route->{points});
            return;
        }
        my $halfWidth = ($layer->hasPathOrigin() || !((length($self->{navigationCells}) == 0)) ? 0 : int($obj->{width} / 2));
        my $halfHeight = ($layer->hasPathOrigin() || !((length($self->{navigationCells}) == 0)) ? 0 : int($obj->{height} / 2));
        my $borderX = (((($halfWidth + $border) & 4294967295) ^ 2147483648) - 2147483648);
        my $borderY = (((($halfHeight + $border) & 4294967295) ^ 2147483648) - 2147483648);
        my $sx = 'Math'->floorDiv((((($obj->X() + $halfWidth - $offsetX) & 4294967295) ^ 2147483648) - 2147483648), $width);
        my $sy = 'Math'->floorDiv((((($obj->Y() + $halfHeight - $offsetY) & 4294967295) ^ 2147483648) - 2147483648), $height);
        my $tx = 'Math'->floorDiv((((($route->{targetX} + $halfWidth - $offsetX) & 4294967295) ^ 2147483648) - 2147483648), $width);
        my $ty = 'Math'->floorDiv((((($route->{targetY} + $halfHeight - $offsetY) & 4294967295) ^ 2147483648) - 2147483648), $height);
        if (($sx != $tx || $sy != $ty) && $self->cost((((($offsetX + (((($tx * $width) & 4294967295) ^ 2147483648) - 2147483648) + int($width / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($offsetY + (((($ty * $height) & 4294967295) ^ 2147483648) - 2147483648) + int($height / 2)) & 4294967295) ^ 2147483648) - 2147483648), $borderX, $borderY) < 0.0) {
            return;
        }
        my $left = ((((List::Util::min($sx, $tx) - 32) & 4294967295) ^ 2147483648) - 2147483648);
        my $top = ((((List::Util::min($sy, $ty) - 32) & 4294967295) ^ 2147483648) - 2147483648);
        my $cols = ((((((((abs((((($tx - $sx) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) + 65) & 4294967295) ^ 2147483648) - 2147483648);
        my $rows = ((((((((abs((((($ty - $sy) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) + 65) & 4294967295) ^ 2147483648) - 2147483648);
        if ($cols < 1 || $rows < 1 || do { use integer; $cols * $rows } > 1000000) {
            return;
        }
        my $size = (((($cols * $rows) & 4294967295) ^ 2147483648) - 2147483648);
        my $start = ((((((((((((($sy - $top) & 4294967295) ^ 2147483648) - 2147483648)) * $cols) & 4294967295) ^ 2147483648) - 2147483648) + $sx - $left) & 4294967295) ^ 2147483648) - 2147483648);
        my $end = ((((((((((((($ty - $top) & 4294967295) ^ 2147483648) - 2147483648)) * $cols) & 4294967295) ^ 2147483648) - 2147483648) + $tx - $left) & 4294967295) ^ 2147483648) - 2147483648);
        my $distances = [(0.0) x ($size)];
        my $costs = [(0.0) x ($size)];
        my $parent = [(0) x ($size)];
        my $visited = [(0) x ($size)];
        my $queue = 'java::util::PriorityQueue'->new();
        $queue->add('org::allbinary::game::canvas::GDPathMotion::Node'->new($start, 0));
        while (!($queue->isEmpty())) {
            my $id = $queue->remove()->{id};
            if ($visited->[$id]) {
                next;
            }
            $visited->[$id] = 1;
            if ($id == $end) {
                last;
            }
            my $x = do { use integer; $id % $cols };
            my $y = ((((int($id / $cols)) & 4294967295) ^ 2147483648) - 2147483648);
            for (my $dy = -1; $dy <= 1; $dy++) {
                for (my $dx = -1; $dx <= 1; $dx++) {
                    if ((!($diagonal) && (((($dx * $dy) & 4294967295) ^ 2147483648) - 2147483648) != 0) || (((($x + $dx) & 4294967295) ^ 2147483648) - 2147483648) < 0 || (((($x + $dx) & 4294967295) ^ 2147483648) - 2147483648) >= $cols || (((($y + $dy) & 4294967295) ^ 2147483648) - 2147483648) < 0 || (((($y + $dy) & 4294967295) ^ 2147483648) - 2147483648) >= $rows) {
                        next;
                    }
                    my $next = (((($id + $dx + (((($dy * $cols) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
                    if ($visited->[$next]) {
                        next;
                    }
                    my $px = (((($offsetX + ((((((((($x + $dx + $left) & 4294967295) ^ 2147483648) - 2147483648)) * $width) & 4294967295) ^ 2147483648) - 2147483648) + int($width / 2)) & 4294967295) ^ 2147483648) - 2147483648);
                    my $py = (((($offsetY + ((((((((($y + $dy + $top) & 4294967295) ^ 2147483648) - 2147483648)) * $height) & 4294967295) ^ 2147483648) - 2147483648) + int($height / 2)) & 4294967295) ^ 2147483648) - 2147483648);
                    my $cost = $self->cellCost($costs, $next, $px, $py, $borderX, $borderY);
                    if ($cost < 0.0 || ((((($dx * $dy) & 4294967295) ^ 2147483648) - 2147483648) != 0 && ($self->cellCost($costs, (((($next - $dx) & 4294967295) ^ 2147483648) - 2147483648), (((($px - (((($dx * $width) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), $py, $borderX, $borderY) < 0.0 || $self->cellCost($costs, (((($next - (((($dy * $cols) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), $px, (((($py - (((($dy * $height) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), $borderX, $borderY) < 0.0))) {
                        next;
                    }
                    my $d = $distances->[$id] + 'Math'->hypot((((($dx * $width) & 4294967295) ^ 2147483648) - 2147483648), (((($dy * $height) & 4294967295) ^ 2147483648) - 2147483648)) * $cost;
                    if ($distances->[$next] != 0.0 && $distances->[$next] <= $d) {
                        next;
                    }
                    $distances->[$next] = $d;
                    $parent->[$next] = $id;
                    $queue->add('org::allbinary::game::canvas::GDPathMotion::Node'->new($next, $d + 'Math'->hypot(((((((((($tx - $x - $dx - $left) & 4294967295) ^ 2147483648) - 2147483648)) * $width) & 4294967295) ^ 2147483648) - 2147483648), ((((((((($ty - $y - $dy - $top) & 4294967295) ^ 2147483648) - 2147483648)) * $height) & 4294967295) ^ 2147483648) - 2147483648))));
                }
            }
        }
        if (!($visited->[$end])) {
            return;
        }
        $route->{points}->add([$route->{targetX}, $route->{targetY}]);
        if ($end != $start) {
            for (my $v = $parent->[$end]; $v != $start; $v = $parent->[$v]) {
                $route->{points}->add([(((($offsetX + (((((((((do { use integer; $v % $cols } + $left) & 4294967295) ^ 2147483648) - 2147483648)) * $width) & 4294967295) ^ 2147483648) - 2147483648) + int($width / 2) - $halfWidth) & 4294967295) ^ 2147483648) - 2147483648), (((($offsetY + (((((((((((((int($v / $cols)) & 4294967295) ^ 2147483648) - 2147483648) + $top) & 4294967295) ^ 2147483648) - 2147483648)) * $height) & 4294967295) ^ 2147483648) - 2147483648) + int($height / 2) - $halfHeight) & 4294967295) ^ 2147483648) - 2147483648)]);
            }
        }
        'java::util::Collections'->reverse($route->{points});
}


# throws Exception
sub findRoute {
    my ($self, $x, $y, $tx, $ty, $points) = @_;
        if (!($self->traversable($x, $y)) || !($self->traversable($tx, $ty))) {
            return;
        }
        my $path = $self->{provider}->findPath('Math'->floorDiv((((($x - $self->{originX}) & 4294967295) ^ 2147483648) - 2147483648), $self->{cellWidth}) + 0.5, 'Math'->floorDiv((((($y - $self->{originY}) & 4294967295) ^ 2147483648) - 2147483648), $self->{cellHeight}) + 0.5, 'Math'->floorDiv((((($tx - $self->{originX}) & 4294967295) ^ 2147483648) - 2147483648), $self->{cellWidth}) + 0.5, 'Math'->floorDiv((((($ty - $self->{originY}) & 4294967295) ^ 2147483648) - 2147483648), $self->{cellHeight}) + 0.5);
        if (scalar(@{$path}) == 0) {
            return;
        }
        for (my $i = 3; $i < ((((scalar(@{$path}) - 3) & 4294967295) ^ 2147483648) - 2147483648); $i = (((($i + (3)) & 4294967295) ^ 2147483648) - 2147483648)) {
            $points->add([$self->{originX} + java::lang::Object::jround_int($path->[$i] * $self->{cellWidth}), $self->{originY} + java::lang::Object::jround_int($path->[$i + 1] * $self->{cellHeight})]);
        }
        $points->add([$tx, $ty]);
}


# throws Exception
sub step {
    my ($self, $layer, $milliseconds, $cellWidth, $cellHeight, $diagonal, $speed, $acceleration, $rotate, $rotationSpeed, $offset, $border, $offsetX, $offsetY) = @_;
        my $route = $self->{routes}->get($layer);
        if (!($self->{grids}->containsKey($layer))) {
            $self->{grids}->put($layer, [List::Util::max(1, $cellWidth), List::Util::max(1, $cellHeight), ($diagonal ? 1 : 0), $border, $offsetX, $offsetY]);
        }
        if (!defined($route) || $milliseconds <= 0) {
            return;
        }
        my $obj = $layer->{gdObject};
        if ($route->{pending}) {
            $self->plan($route, $layer, List::Util::max(1, $cellWidth), List::Util::max(1, $cellHeight), $diagonal, $border, $offsetX, $offsetY);
        }
        my $seconds = $milliseconds * 0.001;
        my $limitSpeed = $self->{speedLimits}->getOrDefault($layer, $speed);
        $route->{speed} = ($acceleration > 0.0 ? java::lang::Object::jfmin($limitSpeed, $route->{speed} + $acceleration * $seconds) : $limitSpeed);
        my $remaining = $route->{speed} * $seconds;
        while ((0 + $route->{next}) < $route->{points}->size() && $remaining > 0.0) {
            my $point = $route->{points}->get($route->{next});
            my $dx = $point->[0] - $route->{x};
            my $dy = $point->[1] - $route->{y};
            my $distance = 'Math'->hypot($dx, $dy);
            if ($distance > 0.0) {
                $route->{heading} = ((atan2($dy, $dx)) * 180 / 3.14159265358979);
            }
            if ($rotate && $distance > 0.0) {
                my $turn = 'Math'->IEEEremainder($route->{heading} + $offset - $route->{angle}, 360);
                my $limit = $rotationSpeed * $seconds;
                $route->{angle} += java::lang::Object::jfmax(-$limit, java::lang::Object::jfmin($turn, $limit));
                $obj->setAngle(((int(java::lang::Object::jround_long($route->{angle})) + 32768) % 65536 - 32768), $layer);
            }
            if ($distance <= $remaining) {
                $route->{x} = $point->[0];
                $route->{y} = $point->[1];
                $remaining -= $distance;
                (++$route->{next} > 2147483647 && ($route->{next} = -2147483648));
            } else {
                $route->{x} += do { my $jl = $dx * $remaining; my $jr = $distance; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                $route->{y} += do { my $jl = $dy * $remaining; my $jr = $distance; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                last;
            }
        }
        if (!($route->{points}->isEmpty())) {
            $obj->setX_jsig_INT(int(java::lang::Object::jround_long($route->{x})));
            $obj->setY_jsig_INT(int(java::lang::Object::jround_long($route->{y})));
            $layer->updatePosition();
        }
        if ((0 + $route->{next}) >= $route->{points}->size()) {
            $self->{routes}->remove($layer);
        }
}
{
    # Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
    # Java interface
    package org::allbinary::game::canvas::Navigation;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    
    

    sub findPath {
        my ($self, $startX, $startY, $endX, $endY) = @_;
        die "abstract method findPath";
    }
    }

{
    # Java interface
    package org::allbinary::game::canvas::NavigationFactory;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    
    

    sub bake {
        my ($self, $cells, $columns, $rows) = @_;
        die "abstract method bake";
    }
    }

{
    package org::allbinary::game::canvas::GDPathMotion::Obstacle;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{objects} = undef unless exists $self->{objects};
        $self->{cost} = 0.0 unless exists $self->{cost};
    }
    

    sub new {
        my ($class, $objects, $cost) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{objects} = $objects;
            $self->{cost} = $cost;
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::GDPathMotion::Node;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{id} = 0 unless exists $self->{id};
        $self->{score} = 0.0 unless exists $self->{score};
    }
    

    sub new {
        my ($class, $id, $score) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{id} = $id;
            $self->{score} = $score;
        return $self;
    }
    

    sub compareTo {
        my ($self, $other) = @_;
            return (((('Double'->compare($self->{score}, $other->{score})) & 4294967295) ^ 2147483648) - 2147483648);
    }
    }

{
    package org::allbinary::game::canvas::GDPathMotion::Route;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{points} = 'java::util::ArrayList'->new();
        $self->{x} = 0.0 unless exists $self->{x};
        $self->{y} = 0.0 unless exists $self->{y};
        $self->{speed} = 0.0 unless exists $self->{speed};
        $self->{angle} = 0.0 unless exists $self->{angle};
        $self->{heading} = 0.0 unless exists $self->{heading};
        $self->{targetX} = 0 unless exists $self->{targetX};
        $self->{targetY} = 0 unless exists $self->{targetY};
        $self->{next} = 0 unless exists $self->{next};
        $self->{pending} = 1;
        $self->{failedRefresh} = 0 unless exists $self->{failedRefresh};
    }
    

    sub new {
        my ($class, $anyType, $x, $y) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{x} = $anyType->X();
            $self->{y} = $anyType->Y();
            $self->{angle} = $anyType->Angle();
            $self->{targetX} = $x;
            $self->{targetY} = $y;
        return $self;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
use java::util::ArrayList ();
use java::util::Collections ();
# use java::util::PriorityQueue ();
use java::util::WeakHashMap ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

