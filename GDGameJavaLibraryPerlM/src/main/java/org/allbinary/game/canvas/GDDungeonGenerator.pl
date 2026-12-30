# Generated Code Do Not Modify

# Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
package org::allbinary::game::canvas::GDDungeonGenerator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

our $CORRIDOR = -1;
our $FLOOR = -2;
our $MAX_CELLS = 65536;

sub _init_fields {
    my ($self) = @_;
    $self->{random} = undef unless exists $self->{random};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{tiles} = undef unless exists $self->{tiles};
    $self->{rooms} = 'java::util::ArrayList'->new();
    $self->{steps} = 0 unless exists $self->{steps};
    $self->{restarts} = 0 unless exists $self->{restarts};
}


sub new {
    my ($class, $width, $height, $random) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        if ($width < 3 || $height < 3 || $width > $org::allbinary::game::canvas::GDDungeonGenerator::MAX_CELLS / $height) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Invalid dungeon grid");
        }
        $self->{width} = $width;
        $self->{height} = $height;
        $self->{tiles} = [(0) x ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))];
        $self->{random} = $random;
    return $self;
}


sub range {
    my ($self, $min, $max) = @_;
        return (((($min + $self->{random}->nextInt(List::Util::max(1, (((($max - $min + 1) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648);
}


sub free {
    my ($self, $x, $y, $w, $h) = @_;
        for (my $row = (((($y - 1) & 4294967295) ^ 2147483648) - 2147483648); $row <= (((($y + $h) & 4294967295) ^ 2147483648) - 2147483648); $row++) {
            for (my $col = (((($x - 1) & 4294967295) ^ 2147483648) - 2147483648); $col <= (((($x + $w) & 4294967295) ^ 2147483648) - 2147483648); $col++) {
                if ($self->{tiles}->[(((($row * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + $col] != 0) {
                    return 0;
                }
            }
        }
        return 1;
}


sub rooms {
    my ($self, $count, $minW, $maxW, $minH, $maxH, $attempts, $thickness, $loop, $extra) = @_;
        if ($minW > (((($self->{width} - 2) & 4294967295) ^ 2147483648) - 2147483648) || $minH > (((($self->{height} - 2) & 4294967295) ^ 2147483648) - 2147483648)) {
            return;
        }
        for (my $attempt = 0; $attempt < $attempts && $self->{rooms}->size() < $count; (++$attempt > 2147483647 && ($attempt = -2147483648))) {
            my $w = $self->range(List::Util::max(1, $minW), List::Util::min((((($self->{width} - 2) & 4294967295) ^ 2147483648) - 2147483648), $maxW));
            my $h = $self->range(List::Util::max(1, $minH), List::Util::min((((($self->{height} - 2) & 4294967295) ^ 2147483648) - 2147483648), $maxH));
            my $x = $self->range(1, (((($self->{width} - $w - 1) & 4294967295) ^ 2147483648) - 2147483648));
            my $y = $self->range(1, (((($self->{height} - $h - 1) & 4294967295) ^ 2147483648) - 2147483648));
            if (!($self->free($x, $y, $w, $h))) {
                next;
            }
            $self->{rooms}->add([$x, $y, $w, $h]);
            for (my $row = $y; $row < (((($y + $h) & 4294967295) ^ 2147483648) - 2147483648); $row++) {
                for (my $col = $x; $col < (((($x + $w) & 4294967295) ^ 2147483648) - 2147483648); $col++) {
                    do { my $ja = $self->{tiles}; my $ji = (((($row * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + $col; $ja->[$ji] = $self->{rooms}->size() };
                }
            }
        }
        my $size = $self->{rooms}->size();
        if ($size < 2) {
            return;
        }
        for (my $i = 1; $i < $size; $i++) {
            $self->join((((($i - 1) & 4294967295) ^ 2147483648) - 2147483648), $i, $thickness);
        }
        if ($loop && $size > 2) {
            $self->join((((($size - 1) & 4294967295) ^ 2147483648) - 2147483648), 0, $thickness);
        }
        for (my $i = 0; $i < $extra; $i++) {
            my $start = $self->{random}->nextInt($size);
            $self->join($start, do { use integer; ((((($start + $self->range(1, (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) % $size }, $thickness);
        }
}


sub join {
    my ($self, $from, $to, $thickness) = @_;
        my $a = $self->{rooms}->get($from);
        my $b = $self->{rooms}->get($to);
        my $x = (((($a->[0] + int($a->[2] / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        my $y = (((($a->[1] + int($a->[3] / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        my $targetX = (((($b->[0] + int($b->[2] / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        my $targetY = (((($b->[1] + int($b->[3] / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        my $horizontal = $self->{random}->nextBoolean();
        my $size = List::Util::max(1, List::Util::min($thickness, List::Util::min($self->{width}, $self->{height})));
        while ($x != $targetX || $y != $targetY) {
            if ($x != $targetX && ($horizontal || $y == $targetY)) {
                $x = (((($x + (($x < $targetX ? 1 : -1))) & 4294967295) ^ 2147483648) - 2147483648);
            } else {
                $y = (((($y + (($y < $targetY ? 1 : -1))) & 4294967295) ^ 2147483648) - 2147483648);
            }
            for (my $row = List::Util::max(1, (((($y - int($size / 2)) & 4294967295) ^ 2147483648) - 2147483648)); $row < List::Util::min((((($self->{height} - 1) & 4294967295) ^ 2147483648) - 2147483648), (((($y + int(((((($size + 1) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) & 4294967295) ^ 2147483648) - 2147483648)); $row++) {
                for (my $col = List::Util::max(1, (((($x - int($size / 2)) & 4294967295) ^ 2147483648) - 2147483648)); $col < List::Util::min((((($self->{width} - 1) & 4294967295) ^ 2147483648) - 2147483648), (((($x + int(((((($size + 1) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) & 4294967295) ^ 2147483648) - 2147483648)); $col++) {
                    my $cell = (((((((($row * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + $col) & 4294967295) ^ 2147483648) - 2147483648);
                    if ($self->{tiles}->[$cell] == 0) {
                        $self->{tiles}->[$cell] = $org::allbinary::game::canvas::GDDungeonGenerator::CORRIDOR;
                    }
                }
            }
            (++$self->{steps} > 2147483647 && ($self->{steps} = -2147483648));
        }
}


sub cave {
    my ($self, $fraction, $brush, $border) = @_;
        my $margin = List::Util::max(1, $border);
        if ($margin > int((((((List::Util::min($self->{width}, $self->{height}) - 1) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) {
            return;
        }
        my $target = List::Util::min(((((((((($self->{width} - ((((2 * $margin) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) * ((((($self->{height} - ((((2 * $margin) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648), int(java::lang::Object::jround_long(java::lang::Object::jfmin(1, $fraction) * scalar(@{$self->{tiles}}))));
        my $frontier = [(0) x (scalar(@{$self->{tiles}}))];
        my $queued = [(0) x (scalar(@{$self->{tiles}}))];
        my $center = ((((((((int($self->{height} / 2) * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + int($self->{width} / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        my $head = $center;
        $frontier->[0] = $head;
        $queued->[$head] = 1;
        my $active = 1;
        my $carved = 0;
        my $retraced = 0;
        my $directions = [1, -1, $self->{width}, ((((-($self->{width})) & 4294967295) ^ 2147483648) - 2147483648)];
        my $size = List::Util::max(1, List::Util::min($brush, List::Util::min($self->{width}, $self->{height})));
        while ($carved < $target && $active > 0) {
            if ($retraced >= (((($size * 4) & 4294967295) ^ 2147483648) - 2147483648)) {
                my $index = $self->{random}->nextInt($active);
                $head = $frontier->[$index];
                do { my $ja = $frontier; my $ji = $index; $ja->[$ji] = $frontier->[--$active] };
                if ($self->{tiles}->[$head] != 0) {
                    next;
                }
                (++$self->{restarts} > 2147483647 && ($self->{restarts} = -2147483648));
            }
            my $previous = $carved;
            my $x = do { use integer; $head % $self->{width} };
            my $y = ((((int($head / $self->{width})) & 4294967295) ^ 2147483648) - 2147483648);
            for (my $row = List::Util::max($margin, (((($y - int($size / 2)) & 4294967295) ^ 2147483648) - 2147483648)); $row < List::Util::min((((($self->{height} - $margin) & 4294967295) ^ 2147483648) - 2147483648), (((($y + int(((((($size + 1) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) & 4294967295) ^ 2147483648) - 2147483648)); $row++) {
                for (my $col = List::Util::max($margin, (((($x - int($size / 2)) & 4294967295) ^ 2147483648) - 2147483648)); $col < List::Util::min((((($self->{width} - $margin) & 4294967295) ^ 2147483648) - 2147483648), (((($x + int(((((($size + 1) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) & 4294967295) ^ 2147483648) - 2147483648)); $col++) {
                    my $cell = (((((((($row * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + $col) & 4294967295) ^ 2147483648) - 2147483648);
                    if ($self->{tiles}->[$cell] != 0) {
                        next;
                    }
                    $self->{tiles}->[$cell] = $org::allbinary::game::canvas::GDDungeonGenerator::FLOOR;
                    (++$carved > 2147483647 && ($carved = -2147483648));
                    for my $delta (@{java::lang::Object::jforeach($directions)}) {
                        my $next = (((($cell + $delta) & 4294967295) ^ 2147483648) - 2147483648);
                        my $nx = do { use integer; $next % $self->{width} };
                        my $ny = ((((int($next / $self->{width})) & 4294967295) ^ 2147483648) - 2147483648);
                        if (!($queued->[$next]) && $self->{tiles}->[$next] == 0 && $nx >= $margin && $nx < (((($self->{width} - $margin) & 4294967295) ^ 2147483648) - 2147483648) && $ny >= $margin && $ny < (((($self->{height} - $margin) & 4294967295) ^ 2147483648) - 2147483648)) {
                            $frontier->[$active++] = $next;
                            $queued->[$next] = 1;
                        }
                    }
                }
            }
            (++$self->{steps} > 2147483647 && ($self->{steps} = -2147483648));
            $retraced = ($previous == $carved ? (((($retraced + 1) & 4294967295) ^ 2147483648) - 2147483648) : 0);
            my $next = (((($head + $directions->[$self->{random}->nextInt(4)]) & 4294967295) ^ 2147483648) - 2147483648);
            if (do { use integer; $next % $self->{width} } < $margin || do { use integer; $next % $self->{width} } >= (((($self->{width} - $margin) & 4294967295) ^ 2147483648) - 2147483648) || ((((int($next / $self->{width})) & 4294967295) ^ 2147483648) - 2147483648) < $margin || ((((int($next / $self->{width})) & 4294967295) ^ 2147483648) - 2147483648) >= (((($self->{height} - $margin) & 4294967295) ^ 2147483648) - 2147483648)) {
                $head = $center;
                (++$self->{restarts} > 2147483647 && ($self->{restarts} = -2147483648));
            } else {
                $head = $next;
            }
        }
}


sub neighbors {
    my ($self, $cell) = @_;
        my $count = 0;
        for (my $dy = -1; $dy <= 1; $dy++) {
            for (my $dx = -1; $dx <= 1; $dx++) {
                my $x = ((((do { use integer; $cell % $self->{width} } + $dx) & 4294967295) ^ 2147483648) - 2147483648);
                my $y = ((((((((int($cell / $self->{width})) & 4294967295) ^ 2147483648) - 2147483648) + $dy) & 4294967295) ^ 2147483648) - 2147483648);
                if (($dx == 0 && $dy == 0) || $x < 0 || $y < 0 || $x >= $self->{width} || $y >= $self->{height}) {
                    next;
                }
                my $adjacent = $self->{tiles}->[(((($y * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + $x];
                if ($adjacent != 0) {
                    (++$count > 2147483647 && ($count = -2147483648));
                }
            }
        }
        return $count;
}


sub entrance {
    my ($self, $cell) = @_;
        return $self->{tiles}->[$cell] == $org::allbinary::game::canvas::GDDungeonGenerator::CORRIDOR && ($self->{tiles}->[$cell - 1] > 0 || $self->{tiles}->[$cell + 1] > 0 || $self->{tiles}->[$cell - $self->{width}] > 0 || $self->{tiles}->[$cell + $self->{width}] > 0);
}


sub enabled {
    my ($class, $value) = @_;
        return (lc("yes") eq lc($value)) || (lc("true") eq lc($value)) || ("1" eq ($value // "\x{110000}"));
}


# throws Exception
sub generate {
    my ($class, $call, $cave, $objects, $images) = @_;
        my $tile = java::lang::Object::jd2i($call->n(1));
        my $width = java::lang::Object::jd2i($call->n(2));
        my $height = java::lang::Object::jd2i($call->n(3));
        if ($tile <= 0 || $width < 3 || $height < 3 || $width > $org::allbinary::game::canvas::GDDungeonGenerator::MAX_CELLS / $height || $tile > ((((int(2147483647 / List::Util::max($width, $height))) & 4294967295) ^ 2147483648) - 2147483648)) {
            return 0;
        }
        my $map = 'org::allbinary::game::canvas::GDDungeonGenerator'->new($width, $height, $call->{state}->{instanceRandom});
        my $layer = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstructionOperands'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstructionOperands'))->unquote($call->p(($cave ? 6 : 8)));
        my $clear = 'org::allbinary::game::canvas::GDDungeonGenerator'->enabled($call->p(($cave ? 11 : 19)));
        my $floor = $call->p(5);
        my $wall = $call->p(($cave ? 12 : 20));
        if (!($objects->containsKey($floor)) || (!($cave) && !($objects->containsKey($call->p(6))))) {
            return 0;
        }
        if ($cave) {
            $map->cave($call->n(8), java::lang::Object::jd2i($call->n(9)), java::lang::Object::jd2i($call->n(10)));
        } else {
            $map->rooms(java::lang::Object::jd2i($call->n(7)), java::lang::Object::jd2i($call->n(9)), java::lang::Object::jd2i($call->n(10)), java::lang::Object::jd2i($call->n(11)), java::lang::Object::jd2i($call->n(12)), java::lang::Object::jd2i($call->n(15)), java::lang::Object::jd2i($call->n(17)), 'org::allbinary::game::canvas::GDDungeonGenerator'->enabled($call->p(16)), java::lang::Object::jd2i($call->n(18)));
        }
        $call->{variables}->set($call->{scene}, "__DungeonGenerator.StepsTaken", $map->{steps});
        $call->{variables}->set($call->{scene}, "__DungeonGenerator.WalkerRestarts", $map->{restarts});
        my $state = $call->{state};
        if ($state->{dungeonLayers}->add($layer)) {
            $state->centerWorldView($layer, int(((((((((($width * $tile) & 4294967295) ^ 2147483648) - 2147483648) - $call->{util}->SceneWindowWidth()) & 4294967295) ^ 2147483648) - 2147483648)) / 2), int(((((((((($height * $tile) & 4294967295) ^ 2147483648) - 2147483648) - $call->{util}->SceneWindowHeight()) & 4294967295) ^ 2147483648) - 2147483648)) / 2));
            my $preview = $call->numericVariable($call->{scene}, "ZoomTarget");
            if ($preview > 0.0) {
                $state->setCameraZoom($layer, $preview);
            }
        }
        for (my $i = 0; $i < $map->{rooms}->size(); $i++) {
            my $bounds = $map->{rooms}->get($i);
            my $room = 'org::allbinary::game::canvas::GDDungeonGenerator'->place($state, $objects->get($floor), $images->get($floor), $layer, (((($tile * $bounds->[0]) & 4294967295) ^ 2147483648) - 2147483648), (((($tile * $bounds->[1]) & 4294967295) ^ 2147483648) - 2147483648), (((($tile * $bounds->[2]) & 4294967295) ^ 2147483648) - 2147483648), (((($tile * $bounds->[3]) & 4294967295) ^ 2147483648) - 2147483648));
            $state->{variables}->set($room->{gdObject}, "__DungeonGenerator.RoomID", (((($i + 1) & 4294967295) ^ 2147483648) - 2147483648));
            $state->{variables}->set($room->{gdObject}, "__DungeonGenerator.RoomWidth", $bounds->[2]);
            $state->{variables}->set($room->{gdObject}, "__DungeonGenerator.RoomHeight", $bounds->[3]);
            $state->{variables}->set($room->{gdObject}, "__DungeonGenerator.Visited", 1);
        }
        for (my $cell = 0; $cell < scalar(@{$map->{tiles}}); $cell++) {
            my $kind = $map->{tiles}->[$cell];
            if ($kind > 0) {
                next;
            }
            my $name = undef;
            if ($kind == $org::allbinary::game::canvas::GDDungeonGenerator::FLOOR) {
                $name = $floor;
            } elsif ($kind == $org::allbinary::game::canvas::GDDungeonGenerator::CORRIDOR) {
                $name = $call->p(6);
            } elsif ($objects->containsKey($wall) && $map->neighbors($cell) != 0) {
                $name = $wall;
            } elsif (!($clear) && $objects->containsKey($call->p(4))) {
                $name = $call->p(4);
            } else {
                next;
            }
            my $item = 'org::allbinary::game::canvas::GDDungeonGenerator'->place($state, $objects->get($name), $images->get($name), $layer, (((($tile * (do { use integer; $cell % $width })) & 4294967295) ^ 2147483648) - 2147483648), (((($tile * (((((int($cell / $width)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648), $tile, $tile);
            if ($kind == $org::allbinary::game::canvas::GDDungeonGenerator::CORRIDOR) {
                $state->{variables}->set(do { my $jc = $item->{gdObject}; $jc }, "__DungeonGenerator.IsRoomEntrance", ($map->entrance($cell) ? 1 : 0));
            } elsif ($kind == $org::allbinary::game::canvas::GDDungeonGenerator::FLOOR && 'org::allbinary::game::canvas::GDDungeonGenerator'->enabled($call->p(13))) {
                $state->{variables}->set(do { my $jc = $item->{gdObject}; $jc }, "__DungeonGenerator.Neighbors", $map->neighbors($cell));
            }
        }
        return 1;
}


# throws Exception
sub place {
    my ($class, $state, $factory, $image, $layer, $x, $y, $width, $height) = @_;
        my $item = $factory->createSized($state, $x, $y, $layer, $width, $height, ((length($image) == 0) ? ($org::allbinary::game::layout::GDObject::NO_SHARED_FRAME // java::lang::Object::jstatic('org::allbinary::game::layout::GDObject', 'NO_SHARED_FRAME')) : $state->worldImage($image)));
        $item->setTextGeometry($width, $height);
        $item->{viewZoom} = $state->cameraZoom($layer);
        $item->{viewOriginX} = $state->cameraLeft($layer);
        $item->{viewOriginY} = $state->cameraTop($layer);
        return $item;
}

use java::lang::Object ();
use java::util::ArrayList ();
use java::util::HashMap ();
use java::util::Random ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::canvas::GDInstructionOperands ();

1;

